# ============================================================
# Config.ps1 — Configuration centrale du projet
# Équivalent de group_vars/ dans Ansible
# ============================================================

# --- Hôte Hyper-V ---
$Config = @{

    # Connexion à HYPERV1
    HyperVHost     = "192.168.100.2"
    HyperVUser     = "Administrateur"
    # HyperVPass   = défini au runtime via Get-Credential (ne jamais stocker en clair)

    # Groupe
    GroupeId       = "G2"
    GroupeNum      = 2

    # Réseau
    LanSubnet      = "10.31.2.0/24"
    DnsPrimary     = "10.31.2.11"
    DnsSecondary   = "10.31.2.12"

    # Domaine
    DomainName     = "G2-KAHN.local"
    DomainNetbios  = "G2-KAHN"

    # Chemins sur HYPERV1
    HyperVRoot     = "C:\HYPER-V"
    IsoPath        = "C:\Binaires\ISO\en-us_windows_server_2022_updated_jan_2024_x64_dvd_2b7a0c9f.iso"
    RemoteScripts  = "C:\HYPER-V\scripts"
    # Sources CSV (les switches comme les VM sont définis en CSV dans data/)
    SwitchCsvRemotePath = "C:\HYPER-V\Switches.csv"
    CsvRemotePath       = "C:\HYPER-V\VMs_G2.csv"

    # VM existantes à reconnecter, et switch cible (doit exister dans Switches.csv)
    VMsToReconnect  = @("G2-CL1", "G2-DC1", "G2-DC2")
    ReconnectSwitch = "SWITCH-LAN-VM2"

    # Nouvelles VM à joindre au domaine (IP après install OS)
    VMsToJoin      = @(
        @{ Name = "KAHN-G2-SRV1"; IP = "10.31.2.33"  }
        @{ Name = "KAHN-G2-RTR";  IP = "10.31.2.254" }
    )
}
