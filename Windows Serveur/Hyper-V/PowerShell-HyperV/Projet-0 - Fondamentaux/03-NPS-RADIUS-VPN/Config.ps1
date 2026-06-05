# ============================================================
#  Config.ps1 — Configuration centralisée — NPS / RADIUS / VPN
# ============================================================

$Config = @{

    # ── Domaine ───────────────────────────────────────────────
    DomainName    = "g2-kahn.local"

    # ── Serveur NPS / RADIUS ──────────────────────────────────
    NpsServerIp   = "10.31.2.11"       # G2-DC1 dans le lab AYNE
    SharedSecret  = 'Pa$$w0rd'         # Secret partagé RADIUS (à changer en prod)

    # ── Routeur / VPN (RTR) ───────────────────────────────────
    Rtr = @{
        Name      = "G2-KAHN-RTR"
        LanIp     = "10.31.2.254"       # Interface LAN (client RADIUS)
        WanAlias  = "WAN"               # Carte exposée côté Internet
        VpnPoolStart = "172.16.0.100"
        VpnPoolEnd   = "172.16.0.110"
    }

    # ── VPN — clé pré-partagée L2TP/IPsec ─────────────────────
    L2tpPresharedKey = 'Pa$$w0rd'

    # ── Ports VPN à ouvrir (L2TP/IPsec) ───────────────────────
    L2tpFirewallPorts = @(
        @{ DisplayName = "L2TP UDP 1701";      Port = 1701 },
        @{ DisplayName = "IPsec IKE UDP 500";  Port = 500  },
        @{ DisplayName = "IPsec NAT-T UDP 4500"; Port = 4500 }
    )
}
