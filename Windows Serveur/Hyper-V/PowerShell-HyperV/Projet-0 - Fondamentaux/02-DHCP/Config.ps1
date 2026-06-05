# ============================================================
#  Config.ps1 — Configuration centralisée — DHCP
# ============================================================

$Config = @{

    # ── Domaine ───────────────────────────────────────────────
    DomainName   = "g2-kahn.local"
    DnsServers   = @("10.31.2.11", "10.31.2.12")

    # ── Étendue DHCP ──────────────────────────────────────────
    Scope = @{
        Name           = "Plage test"
        NetworkId      = "10.31.2.0"      # = ScopeId
        SubnetMask     = "255.255.255.0"
        StartRange     = "10.31.2.100"
        EndRange       = "10.31.2.200"
        Gateway        = "10.31.2.1"       # Option 003
        # Plage d'exclusion (optionnelle) — laisser à $null pour ignorer
        ExclusionStart = "10.31.2.195"
        ExclusionEnd   = "10.31.2.200"
        # État final de l'étendue : "Active" ou "InActive"
        State          = "Active"
    }
}
