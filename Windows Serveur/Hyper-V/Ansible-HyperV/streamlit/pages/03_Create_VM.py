"""
Page 3 — Créer une VM Hyper-V via formulaire Streamlit → Ansible
"""

import io
import csv
import streamlit as st
from lib import winrm_client  as wc
from lib import ansible_runner as ar

st.set_page_config(page_title="Créer une VM", page_icon="➕", layout="wide")

st.title("➕ Créer une nouvelle VM")
st.caption("Le formulaire génère le CSV et déclenche le playbook Ansible de création.")

# ---- Récupération des switches disponibles ----
@st.cache_data(ttl=30)
def get_switch_names():
    switches = wc.get_switches()
    return [s.get("Name", "") for s in switches] if switches else ["SWITCH-LAN-VM2", "SWITCH-WAN"]

switch_names = get_switch_names()

# ---- Formulaire ----
with st.form("form_create_vm"):
    st.subheader("Informations générales")
    col1, col2, col3 = st.columns(3)

    with col1:
        vm_name   = st.text_input("Nom de la VM *",   placeholder="ex: KAHN-G2-SRV2")
        vm_host   = st.text_input("Hostname *",        placeholder="ex: SRV2")
        vm_role   = st.text_input("Rôle",              placeholder="ex: IIS, DNS, AD DS…")

    with col2:
        vm_gen    = st.selectbox("Génération",         [2, 1])
        vm_path   = st.text_input("Chemin Hyper-V",    value="C:\\HYPER-V")
        vm_ip     = st.text_input("Adresse IP",        placeholder="ex: 10.31.2.40/24")

    with col3:
        vm_os     = st.text_input("OS",                value="WIN2022-DATA-US-GUI")
        vm_cpu    = st.number_input("Nombre de vCPU",  min_value=1, max_value=16, value=2)
        vm_auto_start = st.selectbox("Action démarrage auto", ["Start", "StartIfRunning", "Nothing"])

    st.divider()
    st.subheader("Mémoire")
    mc1, mc2, mc3, mc4 = st.columns(4)
    with mc1:
        mem_start  = st.selectbox("Mémoire démarrage", ["1GB", "2GB", "4GB", "8GB"], index=1)
    with mc2:
        mem_min    = st.selectbox("Mémoire minimum",   ["512MB", "1GB", "2GB"], index=0)
    with mc3:
        mem_max    = st.selectbox("Mémoire maximum",   ["2GB", "4GB", "8GB", "16GB"], index=1)
    with mc4:
        dynamic_mem = st.checkbox("Mémoire dynamique", value=True)

    st.divider()
    st.subheader("Cartes réseau")

    nic_col1, nic_col2 = st.columns(2)
    with nic_col1:
        nic1_name   = st.text_input("Carte 1 — Nom",   value="LAN1")
        nic1_switch = st.selectbox("Carte 1 — Switch", switch_names, key="nic1_sw")
    with nic_col2:
        add_nic2    = st.checkbox("Ajouter une 2ème carte réseau")
        nic2_name   = st.text_input("Carte 2 — Nom",   value="LAN2", disabled=not add_nic2)
        nic2_switch = st.selectbox("Carte 2 — Switch", switch_names, key="nic2_sw", disabled=not add_nic2)

    st.divider()
    st.subheader("Disques VHD")

    disk_col1, disk_col2 = st.columns(2)
    with disk_col1:
        disk1_size = st.number_input("Disque 1 — Taille (GB)", min_value=10, max_value=2048, value=127)
    with disk_col2:
        add_disk2  = st.checkbox("Ajouter un 2ème disque")
        disk2_size = st.number_input("Disque 2 — Taille (GB)", min_value=10, max_value=2048,
                                     value=127, disabled=not add_disk2)

    st.divider()
    st.subheader("Paramètres avancés")
    adv1, adv2, adv3 = st.columns(3)
    with adv1:
        auto_stop      = st.selectbox("Action arrêt auto", ["ShutDown", "Save", "TurnOff"])
        start_delay    = st.number_input("Délai démarrage (s)", min_value=0, max_value=3600, value=300)
    with adv2:
        checkpoints    = st.checkbox("Checkpoints automatiques", value=False)
        svc_disable    = st.text_input("Service d'intégration à désactiver", value="Time Synchronization")
    with adv3:
        svc_enable     = st.text_input("Service d'intégration à activer",   value="Guest Service Interface")
        join_domain    = st.checkbox("Joindre au domaine après création")

    st.divider()
    submitted = st.form_submit_button("🚀 Créer la VM via Ansible", type="primary", use_container_width=True)


# ---- Traitement du formulaire ----
if submitted:
    if not vm_name or not vm_host:
        st.error("Le nom de la VM et le hostname sont obligatoires.")
        st.stop()

    # Construction des lignes CSV
    snap_path  = f"{vm_path}\\{vm_name}"
    disk1_path = f"{vm_path}\\{vm_name}\\{vm_name}_Disk1.vhdx"
    disk2_path = f"{vm_path}\\{vm_name}\\{vm_name}_Disk2.vhdx"

    csv_rows = []

    # Ligne principale (1ère carte + 1er disque)
    csv_rows.append({
        "VMName":                    vm_name,
        "OS":                        vm_os,
        "Hostname":                  vm_host,
        "ROLES":                     vm_role,
        "VMPath":                    vm_path,
        "VMNetworkAdapter":          nic1_name,
        "SwitchName":                nic1_switch,
        "IPAddress":                 vm_ip,
        "DynamicMemoryEnabled":      str(dynamic_mem).lower(),
        "MemoryStartupBytes":        mem_start,
        "MemoryMinimumBytes":        mem_min,
        "MemoryMaximumBytes":        mem_max,
        "ProcessorCount":            str(vm_cpu),
        "SnapshotLocation":          snap_path,
        "SmartPagingFilePath":       snap_path,
        "VHDPath":                   disk1_path,
        "VHDSizeBytes":              f"{disk1_size}GB",
        "VMGeneration":              str(vm_gen),
        "AutomaticStartAction":      vm_auto_start,
        "AutomaticStopAction":       auto_stop,
        "AutomaticStartDelay":       str(start_delay),
        "AutomaticCheckpointsEnabled": str(checkpoints).lower(),
        "IntegrationServiceToDisable": svc_disable,
        "IntegrationServiceToEnable":  svc_enable,
    })

    # Ligne disque 2 (si ajouté)
    if add_disk2:
        csv_rows.append({k: "" for k in csv_rows[0].keys()})
        csv_rows[-1]["VMName"]    = vm_name
        csv_rows[-1]["VHDPath"]   = disk2_path
        csv_rows[-1]["VHDSizeBytes"] = f"{disk2_size}GB"

    # Ligne NIC 2 (si ajoutée)
    if add_nic2:
        csv_rows.append({k: "" for k in csv_rows[0].keys()})
        csv_rows[-1]["VMName"]            = vm_name
        csv_rows[-1]["VMNetworkAdapter"]  = nic2_name
        csv_rows[-1]["SwitchName"]        = nic2_switch

    # Afficher le CSV généré
    with st.expander("📄 CSV généré", expanded=True):
        fieldnames = list(csv_rows[0].keys())
        buf = io.StringIO()
        writer = csv.DictWriter(buf, fieldnames=fieldnames)
        writer.writeheader()
        writer.writerows(csv_rows)
        csv_content = buf.getvalue()
        st.code(csv_content, language="text")

        st.download_button(
            "⬇️ Télécharger le CSV",
            data=csv_content,
            file_name=f"VM_{vm_name}.csv",
            mime="text/csv",
        )

    # ---- Lancement du playbook Ansible ----
    st.subheader("Exécution Ansible")

    # Écrire le CSV dans le répertoire du rôle (accessible via volume Docker)
    csv_dest = f"/app/roles/hyperv_vms/files/VM_{vm_name}.csv"
    try:
        with open(csv_dest, "w") as f:
            f.write(csv_content)
        st.success(f"CSV écrit dans le conteneur : `{csv_dest}`")
    except Exception as e:
        st.warning(f"Impossible d'écrire le CSV dans le conteneur ({e}). Le playbook utilisera le CSV existant.")

    log_area  = st.empty()
    log_lines = []

    extra_vars = {
        "csv_remote":    f"C:\\HYPER-V\\VM_{vm_name}.csv",
        "iso_path":      "C:\\Binaires\\ISO\\en-us_windows_server_2022_updated_jan_2024_x64_dvd_2b7a0c9f.iso",
    }

    with st.spinner("⏳ Ansible en cours d'exécution..."):
        gen = ar.run_playbook("02_vms.yml", extra_vars=extra_vars)
        try:
            while True:
                line = next(gen)
                log_lines.append(line)
                log_area.code("\n".join(log_lines[-50:]), language="bash")
        except StopIteration as e:
            result = e.value or {}

    if result.get("success"):
        st.success(f"✅ VM **{vm_name}** créée avec succès !")

        if join_domain:
            st.info("Jonction au domaine — en attente de l'installation de l'OS…")
            st.code(
                f"ansible-playbook playbooks/04_domain_join.yml --limit {vm_name} --ask-vault-pass",
                language="bash"
            )
    else:
        st.error("❌ Le playbook a retourné une erreur. Consultez les logs ci-dessus.")

    # ---- Logs complets ----
    with st.expander("📋 Logs complets"):
        st.code("\n".join(log_lines), language="bash")
