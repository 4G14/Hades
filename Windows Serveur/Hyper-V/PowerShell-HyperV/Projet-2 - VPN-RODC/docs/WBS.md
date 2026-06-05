 réation d'un GIT.
Deploiement des scripts sur hyperviseur
Execution des scripts switchs et VMs (Sans WAN pour le moment)
J'installe Windows expérience de bureau - Datacenter, l'OS est installe sur un disque de 60Go : Les machines étant inacessible directement sur le réseau, je vais utiliser cette installation pour configurer correctement les firewall s avant de faire une ouverture vers le web. En attendant, je ne pourrais pas faire les mises à jours Windows.

Je lance l'installation en parralèlle de WS 2019 Standard core i(CDC)i aussi 60Go pour l'installi

MDP administrateur : `Pa$$w0rd31!`

Je vais configurer le FW-Paris 1st

Je mets un IP static sur mon serveur vanilla 10.10.1.10
Pour le moment pas besoin de DNS.

J'installer le FW Paris :

installer
opnsense

Pour le projet POC je fait une install UFS en mode stripe
Je lance les installations pour les OS Clients, pour les client il faut ajouter "TPM" qui est obligatoire pour W11 Pro