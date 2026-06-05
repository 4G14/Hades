"""
Client WinRM — interroge l'hôte Hyper-V directement via PowerShell.
Utilisé pour les lectures en temps réel (dashboard, état des VM, switches).
"""

import os
import json
import winrm
from typing import Optional


# ---------------------------------------------------------------------------
# Configuration depuis les variables d'environnement
# ---------------------------------------------------------------------------

HYPERV_HOST     = os.getenv("HYPERV_HOST",     "192.168.100.2")
HYPERV_USER     = os.getenv("HYPERV_USER",     "Administrateur")
HYPERV_PASSWORD = os.getenv("HYPERV_PASSWORD", "")
HYPERV_PORT     = int(os.getenv("HYPERV_PORT", "5985"))
TRANSPORT       = "ntlm"


def _get_session() -> winrm.Session:
    """Crée une session WinRM vers l'hôte Hyper-V."""
    return winrm.Session(
        target=f"http://{HYPERV_HOST}:{HYPERV_PORT}/wsman",
        auth=(HYPERV_USER, HYPERV_PASSWORD),
        transport=TRANSPORT,
        server_cert_validation="ignore",
    )


def _run_ps(script: str) -> dict:
    """Exécute un script PowerShell et retourne stdout/stderr/code."""
    try:
        session = _get_session()
        result  = session.run_ps(script)
        return {
            "success":  result.status_code == 0,
            "stdout":   result.std_out.decode("utf-8", errors="replace"),
            "stderr":   result.std_err.decode("utf-8", errors="replace"),
            "code":     result.status_code,
        }
    except Exception as exc:
        return {"success": False, "stdout": "", "stderr": str(exc), "code": -1}


# ---------------------------------------------------------------------------
# Lecture — VM
# ---------------------------------------------------------------------------

def get_vms() -> list[dict]:
    """Retourne la liste complète des VM avec leurs métriques."""
    ps = """
    $vms = Get-VM | ForEach-Object {
        $vm = $_
        $disks = (Get-VMHardDiskDrive -VMName $vm.Name | Measure-Object).Count
        [PSCustomObject]@{
            Name             = $vm.Name
            State            = $vm.State.ToString()
            CPUUsage         = $vm.CPUUsage
            MemAssignedGB    = [math]::Round($vm.MemoryAssigned / 1GB, 2)
            MemDemandGB      = [math]::Round($vm.MemoryDemand   / 1GB, 2)
            MemStartupGB     = [math]::Round($vm.MemoryStartup  / 1GB, 2)
            ProcessorCount   = $vm.ProcessorCount
            UptimeMinutes    = [math]::Round($vm.Uptime.TotalMinutes, 0)
            Generation       = $vm.Generation
            DiskCount        = $disks
            CheckpointType   = $vm.CheckpointType.ToString()
            AutoStartAction  = $vm.AutomaticStartAction.ToString()
            AutoStopAction   = $vm.AutomaticStopAction.ToString()
        }
    }
    $vms | ConvertTo-Json -Depth 3
    """
    result = _run_ps(ps)
    if not result["success"] or not result["stdout"].strip():
        return []
    try:
        data = json.loads(result["stdout"])
        return data if isinstance(data, list) else [data]
    except json.JSONDecodeError:
        return []


def get_vm_nics(vm_name: str) -> list[dict]:
    """Retourne les cartes réseau d'une VM."""
    ps = f"""
    Get-VMNetworkAdapter -VMName "{vm_name}" | Select-Object Name, SwitchName,
        @{{N="MAC";E={{$_.MacAddress}}}},
        @{{N="IPAddresses";E={{($_.IPAddresses -join ", ")}}}} |
    ConvertTo-Json -Depth 2
    """
    result = _run_ps(ps)
    if not result["success"] or not result["stdout"].strip():
        return []
    try:
        data = json.loads(result["stdout"])
        return data if isinstance(data, list) else [data]
    except json.JSONDecodeError:
        return []


def get_host_info() -> dict:
    """Retourne les infos de l'hôte Hyper-V (CPU, RAM, nom)."""
    ps = """
    $cs  = Get-WmiObject Win32_ComputerSystem
    $os  = Get-WmiObject Win32_OperatingSystem
    $cpu = Get-WmiObject Win32_Processor | Select-Object -First 1
    [PSCustomObject]@{
        Hostname       = $env:COMPUTERNAME
        Domain         = $cs.Domain
        TotalRAM_GB    = [math]::Round($cs.TotalPhysicalMemory / 1GB, 1)
        FreeRAM_GB     = [math]::Round($os.FreePhysicalMemory  / 1MB, 1)
        CPUName        = $cpu.Name
        CPUCores       = $cpu.NumberOfCores
        OSCaption      = $os.Caption
        Uptime_Hours   = [math]::Round((New-TimeSpan -Start $os.ConvertToDateTime($os.LastBootUpTime)).TotalHours, 1)
    } | ConvertTo-Json
    """
    result = _run_ps(ps)
    if not result["success"] or not result["stdout"].strip():
        return {}
    try:
        return json.loads(result["stdout"])
    except json.JSONDecodeError:
        return {}


# ---------------------------------------------------------------------------
# Lecture — Switches
# ---------------------------------------------------------------------------

def get_switches() -> list[dict]:
    """Retourne la liste des switches virtuels."""
    ps = """
    Get-VMSwitch | Select-Object Name,
        @{N="Type";E={$_.SwitchType.ToString()}},
        @{N="NIC";E={$_.NetAdapterInterfaceDescription}},
        AllowManagementOS |
    ConvertTo-Json -Depth 2
    """
    result = _run_ps(ps)
    if not result["success"] or not result["stdout"].strip():
        return []
    try:
        data = json.loads(result["stdout"])
        return data if isinstance(data, list) else [data]
    except json.JSONDecodeError:
        return []


# ---------------------------------------------------------------------------
# Actions — VM
# ---------------------------------------------------------------------------

def start_vm(name: str) -> dict:
    return _run_ps(f'Start-VM -Name "{name}" | Out-Null; Write-Output "OK"')

def stop_vm(name: str, force: bool = False) -> dict:
    flag = "-Force" if force else ""
    return _run_ps(f'Stop-VM -Name "{name}" {flag} | Out-Null; Write-Output "OK"')

def restart_vm(name: str) -> dict:
    return _run_ps(f'Restart-VM -Name "{name}" -Force | Out-Null; Write-Output "OK"')

def checkpoint_vm(name: str, checkpoint_name: str) -> dict:
    return _run_ps(f'Checkpoint-VM -Name "{name}" -SnapshotName "{checkpoint_name}"; Write-Output "OK"')


# ---------------------------------------------------------------------------
# Actions — Switches
# ---------------------------------------------------------------------------

def create_switch_private(name: str) -> dict:
    return _run_ps(f'New-VMSwitch -Name "{name}" -SwitchType Private; Write-Output "OK"')

def create_switch_external(name: str, nic: str) -> dict:
    return _run_ps(
        f'New-VMSwitch -Name "{name}" -SwitchType External '
        f'-NetAdapterName "{nic}" -AllowManagementOS $false; Write-Output "OK"'
    )

def delete_switch(name: str) -> dict:
    return _run_ps(f'Remove-VMSwitch -Name "{name}" -Force; Write-Output "OK"')


# ---------------------------------------------------------------------------
# Test de connectivité
# ---------------------------------------------------------------------------

def test_connection() -> tuple[bool, str]:
    """Retourne (ok, message) pour l'indicateur de connexion."""
    result = _run_ps("Write-Output $env:COMPUTERNAME")
    if result["success"] and result["stdout"].strip():
        return True, f"Connecté à {result['stdout'].strip()}"
    return False, result["stderr"] or "Impossible de joindre l'hôte Hyper-V"
