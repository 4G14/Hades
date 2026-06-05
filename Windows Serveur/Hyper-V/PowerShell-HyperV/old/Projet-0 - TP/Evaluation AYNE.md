- TP Note  à rendre pour le 05/05/2026 par email :  
    
- Objet du TP : Rédiger une procédure qui sera adressée par email avec l'objet "[ESI 1 2025-2026][GX][Windows avancé] : TP scripts PowerShell création et configuration VM Hyper-V" dans lequel vous décrivez les éléments suivants :    
    
A l'aide de plusieurs scripts Windows PowerShell (version 5.1) :    

- Créer des switch virtuels :    
    
|                |          |          |
| -------------- | -------- | -------- |
| Non du switch  | Type     | NICName1 |
| SWITCH-LAN-VM2 | Private  |          |
| SWITCH-WAN     | External | LAN-VM   |

- Créer et installer les machines virtuelles ci-dessous à l'aide d'un fichier CSV qui contient les données ci-dessous :  
    
|              |                     |          |                  |            |                  |                |                |                      |                    |                    |                    |                |                    |                     |                                    |              |              |                      |                     |                     |                             |                             |                            |
| ------------ | ------------------- | -------- | ---------------- | ---------- | ---------------- | -------------- | -------------- | -------------------- | ------------------ | ------------------ | ------------------ | -------------- | ------------------ | ------------------- | ---------------------------------- | ------------ | ------------ | -------------------- | ------------------- | ------------------- | --------------------------- | --------------------------- | -------------------------- |
| VMName       | OS                  | Hostname | ROLES            | VMPath     | VMNetworkAdapter | SwitchName     | IPAddress      | DynamicMemoryEnabled | MemoryStartupBytes | MemoryMinimumBytes | MemoryMaximumBytes | ProcessorCount | SnapshotLocation   | SmartPagingFilePath | VHDPath                            | VHDSizeBytes | VMGeneration | AutomaticStartAction | AutomaticStopAction | AutomaticStartDelay | AutomaticCheckpointsEnabled | IntegrationServiceToDisable | IntegrationServiceToEnable |
| KAHN-GX-SRV1 | WIN2022-DATA-US-GUI | SRV1     | IIS              | C:\HYPER-V | LAN1             | SWITCH-LAN-VM2 | 10.31.X.33/24  | true                 | 2GB                | 2GB                | 4GB                | 4              | C:\HYPER-V\$VMName | C:\HYPER-V\$VMName  | $VMPath\$VMName\$VMName_Disk1.vhdx | 127GB        | 2            | Start                | ShutDown            | 300                 | $false                      | Time Synchronization        | Guest Service Interface    |
| KAHN-GX-SRV1 |                     |          |                  |            |                  |                |                |                      |                    |                    |                    |                |                    |                     | $VMPath\$VMName\$VMName_Disk2.vhdx | 127GB        |              |                      |                     |                     |                             |                             |                            |
| KAHN-GX-RTR  | WIN2022-DATA-US-GUI | RTR      | NAT Router / VPN | C:\HYPER-V | LAN1             | SWITCH-LAN-VM2 | 10.31.X.254/24 | true                 | 1GB                | 512MB              | 4GB                | 2              | C:\HYPER-V\$VMName | C:\HYPER-V\$VMName  | $VMPath\$VMName\$VMName_Disk1.vhdx | 127GB        | 2            | Start                | ShutDown            | 300                 | $false                      | Time Synchronization        | Guest Service Interface    |
| KAHN-GX-RTR  |                     |          |                  |            | LAN2             | SWITCH-WAN     | DHCP           |                      |                    |                    |                    |                |                    |                     |                                    |              |              |                      |                     |                     |                             |                             |                            |

- Connecter la carte réseau virtuelle des VM ci-dessous au nouveau switch virtuel SWITCH-LAN-VM2 :      

- GX-CL1  
- GX-DC1  
- GX-DC2  

- Joindre les VM KAHN-GX-SRV1 et KAHN-GX-RTR au domaine Gx-KAHN.local