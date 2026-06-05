# ============================================================
#  Config.ps1 — Configuration centralisée — RSAT / Admin distante
# ============================================================

$Config = @{

    # ── Capacités RSAT à installer (postes Win10/11) ──────────
    RsatCapabilities = @(
        "Rsat.ActiveDirectory.DS-LDS.Tools",
        "Rsat.Dns.Tools",
        "Rsat.DHCP.Tools",
        "Rsat.GroupPolicy.Management.Tools",
        "Rsat.ServerManager.Tools"
    )

    # ── Hôtes à déclarer en TrustedHosts (admin distante WinRM) ─
    TrustedHosts = @("10.31.2.11", "10.31.2.12", "10.31.2.254")
}
