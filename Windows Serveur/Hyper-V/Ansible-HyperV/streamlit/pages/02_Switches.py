"""
Page 2 — Gestion des switches virtuels Hyper-V
"""

import streamlit as st
from lib import winrm_client as wc
from lib import ansible_runner as ar

st.set_page_config(page_title="Switches virtuels", page_icon="🔌", layout="wide")

st.title("🔌 Switches virtuels")
st.caption("Création et gestion des switches via WinRM / Ansible")

# ---- Chargement ----
@st.cache_data(ttl=15)
def load_switches():
    return wc.get_switches()

if st.button("🔄 Rafraîchir"):
    st.cache_data.clear()

switches = load_switches()

# ---- Tableau des switches existants ----
st.subheader("Switches existants")

if not switches:
    st.info("Aucun switch virtuel détecté — vérifiez la connexion.")
else:
    type_icons = {"Private": "🔒 Private", "External": "🌐 External", "Internal": "🔁 Internal"}

    for sw in switches:
        sw_type = sw.get("Type", "Unknown")
        icon    = type_icons.get(sw_type, f"❓ {sw_type}")
        nic     = sw.get("NIC") or "—"
        mgmt    = "✅" if sw.get("AllowManagementOS") else "❌"

        with st.container(border=True):
            c1, c2, c3, c4, c5 = st.columns([3, 2, 3, 2, 1])
            c1.markdown(f"**{sw.get('Name')}**")
            c2.markdown(icon)
            c3.caption(f"Carte physique : `{nic}`")
            c4.caption(f"Accès hôte : {mgmt}")

            # Bouton suppression (avec confirmation)
            with c5:
                if sw.get("Name") not in ("Default Switch", "SWITCH-LAN-VM2", "SWITCH-WAN"):
                    if st.button("🗑️", key=f"del_{sw['Name']}", help=f"Supprimer {sw['Name']}"):
                        st.session_state[f"confirm_del_{sw['Name']}"] = True

            if st.session_state.get(f"confirm_del_{sw['Name']}"):
                st.warning(f"⚠️ Confirmer la suppression de **{sw['Name']}** ?")
                cc1, cc2 = st.columns(2)
                with cc1:
                    if st.button("✅ Confirmer", key=f"yes_del_{sw['Name']}", type="primary"):
                        r = wc.delete_switch(sw["Name"])
                        if r["success"]:
                            st.success(f"Switch `{sw['Name']}` supprimé.")
                            st.cache_data.clear()
                            st.session_state.pop(f"confirm_del_{sw['Name']}", None)
                            st.rerun()
                        else:
                            st.error(r["stderr"])
                with cc2:
                    if st.button("❌ Annuler", key=f"no_del_{sw['Name']}"):
                        st.session_state.pop(f"confirm_del_{sw['Name']}", None)
                        st.rerun()

st.divider()

# ---- Créer un nouveau switch ----
st.subheader("Créer un nouveau switch")

with st.form("form_create_switch"):
    col1, col2 = st.columns(2)

    with col1:
        sw_name = st.text_input(
            "Nom du switch *",
            placeholder="ex: SWITCH-LAN-VM3",
            help="Nom unique du switch virtuel Hyper-V",
        )
        sw_type = st.selectbox(
            "Type *",
            options=["Private", "External", "Internal"],
            help=(
                "**Private** : isolé, VM↔VM uniquement\n"
                "**External** : connecté à une carte physique\n"
                "**Internal** : VM↔VM + accès hôte"
            ),
        )

    with col2:
        sw_nic = st.text_input(
            "Carte physique (External seulement)",
            placeholder="ex: LAN-VM",
            help="Nom de la carte réseau physique de l'hôte.",
            disabled=(sw_type != "External"),
        )
        use_ansible = st.checkbox(
            "Via Ansible (recommandé)",
            value=True,
            help="Utilise le playbook 01_switches.yml. Sinon, commande WinRM directe.",
        )

    submitted = st.form_submit_button("🔌 Créer le switch", type="primary", use_container_width=True)

if submitted:
    if not sw_name:
        st.error("Le nom du switch est obligatoire.")
    elif sw_type == "External" and not sw_nic:
        st.error("La carte physique est obligatoire pour un switch External.")
    else:
        st.info(f"Création du switch **{sw_name}** ({sw_type})...")

        if use_ansible:
            # Via Ansible (playbook 01_switches.yml avec extra-vars)
            log_area = st.empty()
            log_lines = []

            with st.spinner("Ansible en cours..."):
                extra = {
                    "switch_lan": {"name": sw_name, "type": sw_type},
                    "switch_wan": {"name": sw_name, "type": sw_type, "nic": sw_nic},
                }
                for line in ar.run_playbook("01_switches.yml", extra_vars={"dynamic_switch_name": sw_name}):
                    log_lines.append(line)
                    log_area.code("\n".join(log_lines[-30:]), language="bash")

            st.success(f"Switch **{sw_name}** créé via Ansible !")

        else:
            # Via WinRM directement
            with st.spinner("Exécution WinRM..."):
                if sw_type == "Private":
                    result = wc.create_switch_private(sw_name)
                elif sw_type == "External":
                    result = wc.create_switch_external(sw_name, sw_nic)
                else:
                    result = wc._run_ps(
                        f'New-VMSwitch -Name "{sw_name}" -SwitchType Internal; Write-Output "OK"'
                    )

            if result["success"]:
                st.success(f"Switch **{sw_name}** créé avec succès !")
                st.cache_data.clear()
                st.rerun()
            else:
                st.error(f"Erreur : {result['stderr']}")

st.divider()

# ---- Reconnexion NIC des VM existantes ----
st.subheader("Reconnecter les NIC des VM existantes")
st.caption("Reconnecte G2-CL1, G2-DC1, G2-DC2 vers SWITCH-LAN-VM2 via le playbook Ansible.")

with st.expander("⚙️ Lancer le playbook 03_network.yml"):
    st.warning("Cette opération modifie les connexions réseau des VM existantes.")

    col_run, col_log = st.columns([1, 3])
    with col_run:
        run_net = st.button("▶ Exécuter", type="primary", use_container_width=True)

    if run_net:
        log_area_net = st.empty()
        log_lines_net = []
        with st.spinner("Ansible — reconnexion NIC..."):
            for line in ar.run_playbook("03_network.yml"):
                log_lines_net.append(line)
                log_area_net.code("\n".join(log_lines_net[-40:]), language="bash")
        st.success("Reconnexion terminée !")
