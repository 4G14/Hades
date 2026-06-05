# ============================================================
#  Config.ps1 — Configuration centralisée — Hyper-V / VMs
# ============================================================

$Config = @{

    # ── Chemins ───────────────────────────────────────────────
    HyperVRoot = "C:\HYPERV"
    IsoPath    = "C:\Binaires\ISO\en-us_windows_server_2022_updated_jan_2024_x64_dvd_2b7a0c9f.iso"
    CsvPath    = "$PSScriptRoot\data\VMs.csv"

    # ── Switches virtuels à créer ─────────────────────────────
    Switches = @(
        @{ Name = "SWITCH-VM-LAN"; Type = "Private" },
        @{ Name = "SWITCH-VM-WAN"; Type = "External"; NIC = "LAN-VM" }
    )

    # ── Clonage de VM (02b) ───────────────────────────────────
    Clone = @{
        SourceVM = "G2-DC1"
        NewVM    = "G2-DC2"
    }

    # ── Live Migration (03) ───────────────────────────────────
    Migration = @{
        VMName          = "test-live-migration"
        DestinationHost = "192.168.100.2"
        DestinationPath = "C:\VMs\test-live-migration"
        AuthType        = "Kerberos"   # recommandé en domaine AD
    }
}
