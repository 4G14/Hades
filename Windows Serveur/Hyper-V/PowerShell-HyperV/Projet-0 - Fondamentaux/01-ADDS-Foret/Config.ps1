# ============================================================
#  Config.ps1 — Configuration centralisée — ADDS + Forêt
# ============================================================
# Importé par Deploy-All.ps1 et utilisable par chaque script.
# ============================================================

$Config = @{

    # ── Domaine / Forêt ───────────────────────────────────────
    DomainName        = "g2-kahn.local"
    DomainNetbiosName = "G2-KAHN"
    ForestMode        = "WinThreshold"   # Windows Server 2016+
    DomainMode        = "WinThreshold"

    # ── Chemins AD ────────────────────────────────────────────
    DatabasePath      = "C:\Windows\NTDS"      # Base AD (NTDS.dit)
    LogPath           = "C:\Windows\NTDS"      # Journaux transactionnels
    SysvolPath        = "C:\Windows\SYSVOL"    # GPO + scripts de connexion

    # ── Contrôleur principal (G2-DC1) ─────────────────────────
    DC1 = @{
        Name           = "G2-DC1"
        InterfaceAlias = "Ethernet"
        IPAddress      = "10.31.2.11"
        PrefixLength   = 24
        Gateway        = "10.31.2.1"
        DnsServers     = @("127.0.0.1")
    }

    # ── Contrôleur secondaire (G2-DC2) ────────────────────────
    DC2 = @{
        Name           = "G2-DC2"
        InterfaceAlias = "Ethernet"
        IPAddress      = "10.31.2.12"
        PrefixLength   = 24
        Gateway        = "10.31.2.1"
        # Le DNS de DC2 pointe vers DC1 le temps de la promotion
        DnsServers     = @("10.31.2.11")
    }
}
