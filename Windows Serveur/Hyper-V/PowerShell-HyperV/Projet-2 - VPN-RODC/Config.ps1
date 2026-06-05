# ============================================================
#  Config.ps1 — Configuration centralisée du projet AD Inter-Sites
# ============================================================
# Ce fichier regroupe l'ensemble des variables du projet.
# Il est importé par Deploy-All.ps1 et par chaque script individuel.
# ============================================================

$Config = @{

    # ── Hôte Hyper-V ──────────────────────────────────────────
    HyperVHost       = "192.168.100.2"           # IP de l'hôte Hyper-V
    HyperVUser       = "Administrateur"          # Utilisateur Hyper-V
    # HyperVPass     = défini au runtime via Get-Credential

    # ── Hyper-V — Chemins ─────────────────────────────────────
    HyperVRoot       = "C:\HYPER-V"
    IsoWinSrv2019    = "C:\Binaires\ISO\Windows_Server_2019.iso"
    IsoOPNsense      = "C:\Binaires\ISO\OPNsense.iso"
    RemoteScripts    = "C:\HYPER-V\scripts"
    CsvRemotePath    = "C:\HYPER-V\VMs.csv"

    # ── Hyper-V — Switches virtuels ───────────────────────────
    SwitchParis      = @{ Name = "SWITCH-LAN-PARIS";  Type = "Private" }
    SwitchNantes     = @{ Name = "SWITCH-LAN-NANTES"; Type = "Private" }
    SwitchWan        = @{ Name = "SWITCH-WAN";        Type = "Internal" }

    # ── Domaine Active Directory ──────────────────────────────
    DomainName       = "hygie31.local"
    DomainNetBIOS    = "HYGIE31"
    DSRMPassword     = ""                        # Renseigné interactivement via Get-Credential
    ForestLevel      = "WinThreshold"            # Windows Server 2016 functional level
    DomainLevel      = "WinThreshold"

    # ── Site de Paris (Principal) ─────────────────────────────
    Paris = @{
        SiteName     = "Paris"
        ServerName   = "SRV-DC-PARIS"
        IP           = "10.10.1.10"
        Mask         = 24
        Gateway      = "10.10.1.1"
        DNS1         = "127.0.0.1"
        DNS2         = "10.10.2.10"
        Subnet       = "10.10.1.0/24"
        Description  = "Site principal - Siège Paris"
    }

    # ── Site de Nantes (Secondaire — RODC Core) ───────────────
    Nantes = @{
        SiteName     = "Nantes"
        ServerName   = "SRV-RODC-NANTES"
        IP           = "10.10.2.10"
        Mask         = 24
        Gateway      = "10.10.2.1"
        DNS1         = "10.10.1.10"
        DNS2         = "127.0.0.1"
        Subnet       = "10.10.2.0/24"
        Description  = "Site secondaire - Agence Nantes (RODC Core)"
    }

    # ── Stockage (Disque D: sur Paris) ────────────────────────
    Storage = @{
        DiskNumber   = 1                         # Numéro du disque à initialiser
        DriveLetter  = "D"
        Label        = "DATA"
        FileSystem   = "NTFS"
    }

    # ── VPN OPNsense ──────────────────────────────────────────
    VPN = @{
        Type              = "IPsec"
        Phase1Encryption  = "AES-256"
        Phase1Hash        = "SHA256"
        Phase1DHGroup     = 14                   # 2048-bit MODP
        Phase2Encryption  = "AES-256"
        Phase2Hash        = "SHA256"
        Phase2PFS         = 14
        ParisPublicIP     = "203.0.113.1"        # Remplacer par l'IP publique réelle
        NantesPublicIP    = "198.51.100.1"       # Remplacer par l'IP publique réelle
        ParisSubnet       = "10.10.1.0/24"
        NantesSubnet      = "10.10.2.0/24"
        PSK               = ""                   # Renseigné interactivement
    }

    # ── GPO ───────────────────────────────────────────────────
    GPO = @{
        RestrictLogonHours = @{
            Name         = "GPO-Restriction-Horaires"
            StartDeny    = 20                    # 20h00
            EndDeny      = 6                     # 06h00
        }
        BlockUSB = @{
            Name         = "GPO-Blocage-USB"
            ExemptGroup  = "GG-IT-Service"       # Groupe IT autorisé USB
        }
        DeployFlux = @{
            Name         = "GPO-Deploy-Flux"
            InstallerPath = "\\SRV-DC-PARIS\Software$\flux\flux-setup.msi"
            TargetUser   = "ana.garcia"
        }
    }

    # ── Chemins ───────────────────────────────────────────────
    Paths = @{
        ScriptsLocal     = "$PSScriptRoot\scripts"
        DataLocal        = "$PSScriptRoot\data"
        ScriptsRemote    = "C:\Deploy-AD"
    }

    # ── Unités d'Organisation (OU) ────────────────────────────
    OUs = @(
        "OU=Paris,DC=hygie31,DC=local"
        "OU=Nantes,DC=hygie31,DC=local"
        "OU=Utilisateurs,OU=Paris,DC=hygie31,DC=local"
        "OU=Utilisateurs,OU=Nantes,DC=hygie31,DC=local"
        "OU=Ordinateurs,OU=Paris,DC=hygie31,DC=local"
        "OU=Ordinateurs,OU=Nantes,DC=hygie31,DC=local"
        "OU=Groupes,OU=Paris,DC=hygie31,DC=local"
        "OU=Groupes,OU=Nantes,DC=hygie31,DC=local"
        "OU=Service-IT,OU=Paris,DC=hygie31,DC=local"
    )
}
