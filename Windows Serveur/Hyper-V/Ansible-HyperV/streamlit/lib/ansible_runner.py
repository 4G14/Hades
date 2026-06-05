"""
Wrapper ansible-runner — déclenche les playbooks Ansible depuis Streamlit.
Utilisé pour les opérations d'écriture complexes (créer VM, jonction domaine…).
"""

import os
import json
import subprocess
import tempfile
from pathlib import Path
from typing import Generator, Optional

# Répertoire racine du projet Ansible (dans le conteneur)
ANSIBLE_ROOT = Path("/app")
VAULT_PASS   = os.getenv("ANSIBLE_VAULT_PASSWORD", "")


# ---------------------------------------------------------------------------
# Exécution d'un playbook
# ---------------------------------------------------------------------------

def run_playbook(
    playbook: str,
    extra_vars: Optional[dict] = None,
    limit: Optional[str] = None,
) -> Generator[str, None, dict]:
    """
    Lance un playbook Ansible et yield les lignes de sortie en temps réel.
    Retourne un dict final {success, returncode, stdout, stderr}.

    Utilisation dans Streamlit :
        for line in run_playbook("01_switches.yml"):
            st.write(line)
    """
    playbook_path = ANSIBLE_ROOT / "playbooks" / playbook

    cmd = [
        "ansible-playbook",
        str(playbook_path),
        "-i", str(ANSIBLE_ROOT / "inventory" / "hosts.yml"),
    ]

    # Passer le mot de passe vault via fichier temporaire (évite l'affichage)
    vault_file = None
    if VAULT_PASS:
        vault_file = tempfile.NamedTemporaryFile(mode="w", suffix=".vaultpass", delete=False)
        vault_file.write(VAULT_PASS)
        vault_file.close()
        cmd += ["--vault-password-file", vault_file.name]

    if extra_vars:
        cmd += ["--extra-vars", json.dumps(extra_vars)]

    if limit:
        cmd += ["--limit", limit]

    env = os.environ.copy()
    env["ANSIBLE_FORCE_COLOR"] = "0"
    env["ANSIBLE_NOCOLOR"]     = "1"

    stdout_lines = []
    stderr_lines = []

    try:
        proc = subprocess.Popen(
            cmd,
            cwd=str(ANSIBLE_ROOT),
            stdout=subprocess.PIPE,
            stderr=subprocess.STDOUT,
            text=True,
            env=env,
        )

        for line in iter(proc.stdout.readline, ""):
            line = line.rstrip("\n")
            stdout_lines.append(line)
            yield line

        proc.wait()
        success = proc.returncode == 0

    except FileNotFoundError:
        yield "ERREUR : ansible-playbook introuvable dans le conteneur."
        success = False
        proc    = type("P", (), {"returncode": -1})()

    finally:
        if vault_file:
            os.unlink(vault_file.name)

    return {
        "success":    success,
        "returncode": proc.returncode,
        "stdout":     "\n".join(stdout_lines),
        "stderr":     "\n".join(stderr_lines),
    }


def run_playbook_sync(
    playbook: str,
    extra_vars: Optional[dict] = None,
    limit: Optional[str] = None,
) -> dict:
    """Version synchrone — collecte tout puis retourne le résultat."""
    lines = []
    result = {}
    gen = run_playbook(playbook, extra_vars=extra_vars, limit=limit)
    try:
        while True:
            lines.append(next(gen))
    except StopIteration as e:
        result = e.value or {}

    result["output"] = "\n".join(lines)
    return result


# ---------------------------------------------------------------------------
# Playbooks disponibles
# ---------------------------------------------------------------------------

PLAYBOOKS = {
    "01_switches.yml":   "Créer les switches virtuels",
    "02_vms.yml":        "Créer les VM depuis le CSV",
    "03_network.yml":    "Reconnecter les NIC",
    "04_domain_join.yml":"Joindre les VM au domaine",
    "site.yml":          "Déploiement complet (toutes étapes)",
}
