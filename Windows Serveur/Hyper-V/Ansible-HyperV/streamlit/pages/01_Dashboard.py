"""
Page 1 — Tableau de bord des VM Hyper-V
"""

import streamlit as st
import plotly.graph_objects as go
import pandas as pd
from lib import winrm_client as wc

st.set_page_config(page_title="Tableau de bord", page_icon="📊", layout="wide")

# CSS
st.markdown("""
<style>
    .vm-card { background:#1A1F2E; border-radius:8px; padding:12px; border-left:4px solid #0078D4; }
    .running { border-left-color: #00C851 !important; }
    .off     { border-left-color: #FF4444 !important; }
    .paused  { border-left-color: #FFAA00 !important; }
</style>
""", unsafe_allow_html=True)

st.title("📊 Tableau de bord des VM")
st.caption("Données en temps réel depuis HYPERV1 via WinRM")

# Bouton de rafraîchissement
col_refresh, col_auto, _ = st.columns([1, 2, 5])
with col_refresh:
    refresh = st.button("🔄 Rafraîchir", type="primary")
with col_auto:
    auto_refresh = st.toggle("Auto (30s)", value=False)

if auto_refresh:
    st.empty()  # placeholder pour le rechargement automatique

# Chargement des données
@st.cache_data(ttl=30)
def load_data():
    return wc.get_vms(), wc.get_host_info()

if refresh:
    st.cache_data.clear()

vms, host_info = load_data()

# ---- Métriques hôte ----
if host_info:
    st.subheader("🖥️ Hôte Hyper-V")
    m1, m2, m3, m4, m5 = st.columns(5)
    m1.metric("Hostname",      host_info.get("Hostname", "—"))
    m2.metric("RAM totale",    f"{host_info.get('TotalRAM_GB','—')} GB")
    m3.metric("RAM libre",     f"{host_info.get('FreeRAM_GB','—')} GB")
    m4.metric("Cœurs CPU",     host_info.get("CPUCores", "—"))
    m5.metric("Uptime",        f"{host_info.get('Uptime_Hours','—')} h")
    st.divider()

if not vms:
    st.warning("Aucune VM détectée — vérifiez la connexion WinRM.")
    st.stop()

# ---- Métriques globales VM ----
running = [v for v in vms if v.get("State") == "Running"]
off     = [v for v in vms if v.get("State") == "Off"]
paused  = [v for v in vms if v.get("State") not in ("Running", "Off")]

st.subheader(f"🗂️ {len(vms)} machines virtuelles")
c1, c2, c3, c4 = st.columns(4)
c1.metric("Total",       len(vms))
c2.metric("✅ Démarrées", len(running))
c3.metric("🔴 Éteintes",  len(off))
c4.metric("⏸️ Autres",   len(paused))

# ---- Graphique RAM consommée ----
if running:
    fig = go.Figure()
    fig.add_trace(go.Bar(
        x=[v["Name"] for v in running],
        y=[v.get("MemAssignedGB", 0) for v in running],
        name="RAM assignée (GB)",
        marker_color="#0078D4",
    ))
    fig.add_trace(go.Bar(
        x=[v["Name"] for v in running],
        y=[v.get("MemDemandGB", 0) for v in running],
        name="RAM demandée (GB)",
        marker_color="#00C851",
    ))
    fig.update_layout(
        title="Consommation RAM — VM actives",
        barmode="group",
        plot_bgcolor="#0E1117",
        paper_bgcolor="#0E1117",
        font_color="#FAFAFA",
        height=300,
        margin=dict(t=40, b=20),
    )
    st.plotly_chart(fig, use_container_width=True)

st.divider()

# ---- Cartes VM ----
st.subheader("Détail par VM")

# Filtres
col_f1, col_f2, _ = st.columns([2, 2, 4])
with col_f1:
    filter_state = st.selectbox("Filtrer par état", ["Tous", "Running", "Off", "Paused"])
with col_f2:
    filter_search = st.text_input("Rechercher", placeholder="Nom de VM...")

filtered_vms = vms
if filter_state != "Tous":
    filtered_vms = [v for v in filtered_vms if v.get("State") == filter_state]
if filter_search:
    filtered_vms = [v for v in filtered_vms if filter_search.lower() in v["Name"].lower()]

# Affichage en grille 2 colonnes
cols = st.columns(2)
for idx, vm in enumerate(filtered_vms):
    state     = vm.get("State", "Unknown")
    color_map = {"Running": "🟢", "Off": "🔴", "Paused": "🟡"}
    icon      = color_map.get(state, "⚪")
    uptime    = vm.get("UptimeMinutes", 0)
    uptime_str = f"{uptime // 60}h {uptime % 60}m" if uptime else "—"

    with cols[idx % 2]:
        with st.expander(f"{icon} **{vm['Name']}** — {state}", expanded=(state == "Running")):
            # Métriques
            mc1, mc2, mc3 = st.columns(3)
            mc1.metric("CPU",       f"{vm.get('CPUUsage', 0)} %")
            mc2.metric("RAM",       f"{vm.get('MemAssignedGB', 0)} GB")
            mc3.metric("vCPU",      vm.get("ProcessorCount", "—"))

            mc4, mc5, mc6 = st.columns(3)
            mc4.metric("Uptime",    uptime_str)
            mc5.metric("Génération", vm.get("Generation", "—"))
            mc6.metric("Disques",   vm.get("DiskCount", "—"))

            # Cartes réseau
            nics = wc.get_vm_nics(vm["Name"])
            if nics:
                st.caption("**Cartes réseau :**")
                for nic in nics:
                    sw = nic.get("SwitchName") or "Non connectée"
                    ip = nic.get("IPAddresses") or "—"
                    st.caption(f"  🔌 `{nic.get('Name')}` → `{sw}` | IP: `{ip}`")

            # Actions
            st.caption("**Actions :**")
            a1, a2, a3, a4 = st.columns(4)

            with a1:
                if st.button("▶ Start", key=f"start_{vm['Name']}",
                             disabled=(state == "Running"), use_container_width=True):
                    with st.spinner(f"Démarrage de {vm['Name']}..."):
                        r = wc.start_vm(vm["Name"])
                    if r["success"]:
                        st.success("Démarrée !")
                        st.cache_data.clear()
                    else:
                        st.error(r["stderr"])

            with a2:
                if st.button("⏹ Stop", key=f"stop_{vm['Name']}",
                             disabled=(state == "Off"), use_container_width=True):
                    with st.spinner(f"Arrêt de {vm['Name']}..."):
                        r = wc.stop_vm(vm["Name"])
                    if r["success"]:
                        st.success("Éteinte !")
                        st.cache_data.clear()
                    else:
                        st.error(r["stderr"])

            with a3:
                if st.button("🔁 Restart", key=f"restart_{vm['Name']}",
                             disabled=(state == "Off"), use_container_width=True):
                    with st.spinner(f"Redémarrage de {vm['Name']}..."):
                        r = wc.restart_vm(vm["Name"])
                    if r["success"]:
                        st.success("Redémarrée !")
                        st.cache_data.clear()
                    else:
                        st.error(r["stderr"])

            with a4:
                cp_name = st.text_input("Snapshot", key=f"cp_name_{vm['Name']}",
                                        placeholder="Nom...", label_visibility="collapsed")
                if st.button("📸 Snap", key=f"snap_{vm['Name']}", use_container_width=True):
                    if cp_name:
                        with st.spinner("Création du snapshot..."):
                            r = wc.checkpoint_vm(vm["Name"], cp_name)
                        if r["success"]:
                            st.success("Snapshot créé !")
                        else:
                            st.error(r["stderr"])
                    else:
                        st.warning("Entrez un nom de snapshot.")

# ---- Tableau récapitulatif ----
st.divider()
st.subheader("Tableau récapitulatif")

df = pd.DataFrame([{
    "Nom":        v.get("Name"),
    "État":       v.get("State"),
    "CPU %":      v.get("CPUUsage", 0),
    "RAM (GB)":   v.get("MemAssignedGB", 0),
    "vCPU":       v.get("ProcessorCount"),
    "Uptime (min)": v.get("UptimeMinutes", 0),
    "Génération": v.get("Generation"),
} for v in vms])

st.dataframe(
    df,
    use_container_width=True,
    hide_index=True,
    column_config={
        "État": st.column_config.TextColumn("État", width="small"),
        "CPU %": st.column_config.ProgressColumn("CPU %", min_value=0, max_value=100),
        "RAM (GB)": st.column_config.NumberColumn("RAM (GB)", format="%.2f"),
    }
)
