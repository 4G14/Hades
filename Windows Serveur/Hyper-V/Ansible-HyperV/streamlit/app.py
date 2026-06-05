"""
HyperV Manager — Application principale Streamlit
Groupe 2 — TP Evaluation AYNE
"""

import streamlit as st
from lib import winrm_client as wc

# ---- Configuration globale de la page ----
st.set_page_config(
    page_title="HyperV Manager — G2",
    page_icon="🖥️",
    layout="wide",
    initial_sidebar_state="expanded",
)

# ---- CSS personnalisé ----
st.markdown("""
<style>
    .metric-card {
        background: #1A1F2E;
        border: 1px solid #0078D4;
        border-radius: 8px;
        padding: 16px;
        text-align: center;
    }
    .status-running  { color: #00C851; font-weight: bold; }
    .status-off      { color: #FF4444; font-weight: bold; }
    .status-paused   { color: #FFAA00; font-weight: bold; }
    .status-other    { color: #AAAAAA; font-weight: bold; }
    .sidebar-header  { font-size: 0.8em; color: #888; text-transform: uppercase; letter-spacing: 1px; }
</style>
""", unsafe_allow_html=True)


# ---- Sidebar ----
with st.sidebar:
    st.image(
        "https://img.icons8.com/color/96/windows-10.png",
        width=60,
    )
    st.title("HyperV Manager")
    st.caption("Groupe 2 — G2-KAHN.local")
    st.divider()

    # Indicateur de connexion
    st.markdown('<p class="sidebar-header">Connexion</p>', unsafe_allow_html=True)

    if "connection_ok" not in st.session_state:
        st.session_state.connection_ok   = False
        st.session_state.connection_msg  = "Non testé"

    if st.button("🔄 Tester la connexion", use_container_width=True):
        with st.spinner("Connexion à HYPERV1..."):
            ok, msg = wc.test_connection()
            st.session_state.connection_ok  = ok
            st.session_state.connection_msg = msg

    if st.session_state.connection_ok:
        st.success(st.session_state.connection_msg)
    else:
        st.warning(st.session_state.connection_msg)

    st.divider()
    st.markdown('<p class="sidebar-header">Navigation</p>', unsafe_allow_html=True)
    st.page_link("app.py",               label="🏠 Accueil",           icon=None)
    st.page_link("pages/01_Dashboard.py", label="📊 Tableau de bord",  icon=None)
    st.page_link("pages/02_Switches.py",  label="🔌 Switches virtuels", icon=None)
    st.page_link("pages/03_Create_VM.py", label="➕ Créer une VM",      icon=None)

    st.divider()
    st.caption("🐳 Conteneur Docker actif")


# ---- Page d'accueil ----
st.title("🖥️ HyperV Manager — Groupe 2")
st.markdown("**Infrastructure Hyper-V** — TP Scripts PowerShell / Ansible")

st.divider()

col1, col2, col3 = st.columns(3)

with col1:
    st.info("""
    **📊 Tableau de bord**
    Visualisez l'état de toutes vos VM en temps réel : CPU, RAM, uptime, cartes réseau.
    Démarrez, arrêtez ou redémarrez vos VM en un clic.
    """)

with col2:
    st.info("""
    **🔌 Switches virtuels**
    Consultez les switches existants et créez-en de nouveaux (Private, External, Internal) directement depuis l'interface.
    """)

with col3:
    st.info("""
    **➕ Créer une VM**
    Remplissez le formulaire pour générer le CSV et déclencher le playbook Ansible de création de VM Hyper-V.
    """)

st.divider()

# Résumé rapide si connexion active
if st.session_state.connection_ok:
    st.subheader("Résumé de l'infrastructure")

    col_host, col_vms, col_sw = st.columns(3)

    with st.spinner("Chargement des données..."):
        host_info = wc.get_host_info()
        vms       = wc.get_vms()
        switches  = wc.get_switches()

    with col_host:
        if host_info:
            st.metric("Hôte Hyper-V",    host_info.get("Hostname", "—"))
            st.metric("RAM totale",       f"{host_info.get('TotalRAM_GB', '—')} GB")
            st.metric("RAM libre",        f"{host_info.get('FreeRAM_GB', '—')} GB")
            st.metric("Uptime",           f"{host_info.get('Uptime_Hours', '—')} h")

    with col_vms:
        running = sum(1 for v in vms if v.get("State") == "Running")
        off     = sum(1 for v in vms if v.get("State") == "Off")
        st.metric("Total VM",         len(vms))
        st.metric("VM démarrées ✅",  running)
        st.metric("VM éteintes 🔴",   off)

    with col_sw:
        st.metric("Switches virtuels", len(switches))
        for sw in switches:
            t = sw.get("Type", "?")
            icon = {"Private": "🔒", "External": "🌐", "Internal": "🔁"}.get(t, "🔌")
            st.caption(f"{icon} **{sw.get('Name')}** — {t}")
else:
    st.info("👆 Cliquez sur **Tester la connexion** dans la barre latérale pour charger les données.")
