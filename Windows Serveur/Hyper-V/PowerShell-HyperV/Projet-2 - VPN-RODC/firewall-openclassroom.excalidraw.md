---

excalidraw-plugin: parsed
tags: [excalidraw]

---
==⚠  Switch to EXCALIDRAW VIEW in the MORE OPTIONS menu of this document. ⚠== You can decompress Drawing data with the command palette: 'Decompress current Excalidraw file'. For more info check in plugin settings under 'Saving'



# Protégez vos réseau privés grâce au Firewall
Un firewall est soit physique, soit logiciel.

Un firewall logiciel est installé sur un OS (Windows, Linux, iOS) et consomme du processeur en plus de l'OS.
Il est soumis aux failles de sécurité de l'OS. N'étant qu'un logiciel comme un autre, une faille dans l'OS pourrait 
par exemple, permettre de désactiver le firewall.

Un firewall métriel fonctionne théoriquement de la même façon, mais il n'est dédié qu'à sa tâche et sa charge CPU 
n'est pas un problème étant donné qu'il est installé sur une machine dédiée.

Pour sécuriser un réseau d'entreprise, on utilise, bien évidemment, un firewall physique mais on configure aussi les firewalls 
logiciels de chaque PC et serveur.

Un firewall se base sur les couches 3 (IP) et 4 (TCP/UDP) du modèle OSI mais aussi sur la couche 7., la couche applicative, donc sur des protocoles comme HTTP.

Un firewall qui se base sur les couches 3 et 4 vous permet de contrôler les adresses IP sur les ports, pour par exemple bloquer ssh ou telnet, alors qu'un firewall qui se base sur la couche 7 vous permet de bloquer l'utilisation d'un logiciel peer-to-peer par exemple.

### Ce qu'il faut retenir

- Un firewall permet de sécuriser un réseau d'un autre réseau, il doit donc être placé entre deux réseaux.
- Le passage par le firewall doit être obligatoire.
- Un firewall peut être physique (matériel) ou logique (logiciel).
- Un firewall ne protège pas contre les virus.
- Un firewall peut soit se baser sur des adresses IP ainsi que les ports, soit sur les applications.
- Un firewall ne protège pas votre réseau d'une personne à l'intérieur du réseau.
- Un firewall ne se configure pas tout seul, mais demande une étude préalable.


# Définissez une politique de sécurité

Une politique de sécurité c'est le fait d'exposer les besoins de l'entreprise (son utilisation d'internet) et d'en déduire les règles qui lui permettent son bon fonctionnement, tout en sécurisant un maximum l'entreprise.

C'est donc en concertation avec d'autres membres de l'entreprise que sera crée la politique de sécurité. L'administrateur système et cloud ne peut pas le faire seul. Il doit se concerter avec tous les services de l'entreprise afin d'établir les services utilisés par l'entreprise sur le web et sur les serveurs de l'entreprise.

Il existe deux façons de procéder: 

- Tout autoriser et bloquer les services dangereux 
- Tout bloquer et autoriser les services nécessaires à l'entreprise.

> [!INFO] La politique de sécurité englobe, en plus des règles firewall, les bons usages des utilisateurs de votre réseau. On appelle cela la sensibilisation et elle n'est pas de moindre importance.

### Bloquez tout et autorisez petit à petit

Votre politique commence donc comme ceci : tout est interdit !

Vous autorisez petit à petit ce qui est sroti des réunions avec les différents service de l'entreprise. Par exemple, si une réunion a conclu que :

- Les utilisateurs ont besoin d'accèder au Web = Ouverture port HTTP
- Les utilisateurs ont besoin d'accéder à leurs mails = ouverture port POP ou IMAP
- Le serveur doit être accessible depuis Internet : "ouverture port HTTP"

Il est évidemment possible d'affiner cela, en définissant sur quels sites les utilisateurs ont le droit d’aller, ou plutôt leur interdire certains sites. Définir des utilisateurs avec des droits différents, si par exemple l’équipe R&D a besoin de télécharger certains fichiers, vous les regrouperez et leurs autoriserez le téléchargement FTP, mais il restera bloqué pour les autres utilisateurs.

De plus, si votre réseau interne est composé de plusieurs sous-réseaux (un réseau composé des serveurs et un pour les utilisateurs par exemple), il faudra établir quels utilisateurs ont le droit d’accéder au réseau des serveurs et si les serveurs ont le droit d’accéder aux autres réseaux.

### Ce qu’il faut retenir

- Une politique de sécurité est une suite de règles vous permettant d’établir ce que les utilisateurs de votre réseau peuvent ou ne peuvent pas faire.
    
- La politique de sécurité est une tâche à faire avec l’ensemble des services de l’entreprise.
    
- La meilleure façon de procéder est d’interdire tout et de permettre seulement ce qui a été autorisé par la politique de sécurité.
    
- Si la politique de sécurité est mal définie, la configuration du firewall ne pourra pas être correcte.
















# Bloquez tout et autorisez petit à petit


# Choisissez la bonne architecture

Prendre en compte :

- Son matériel : a-t-il des serveurs ?
- Ses besoins : ses serveurs sont-ils accessibles depuis Internet ?
- Le degré de confidentialité de ses données : possède-t-il les données personnelles de ses clients ?
- Le risque : est-ce une entreprise à risque (qu’un pirate voudrait plus particulièrement attaquer qu’un autre) ?
- Le besoin de contrôle : quel contrôle votre client veut-il avoir sur ce qui se passe sur son réseau ?



# LAN FW WAN
- On filtre au niveau des adresses IP (couche 3) et des ports TCP/UDP (couche 4).
    
- On autorise les règles définies dans la politique de sécurité.
    
- Cette solution est peu coûteuse, un hardware peu puissant combiné à un firewall open source est suffisant.
    
- Il faut que l’administrateur cloud et infrastructure ait une bonne connaissance des règles à appliquer.
    
- Elle ne permet pas de filtrage sur les services tels que HTTP ou FTP (il est impossible d'empêcher du peer-to-peer par exemple).
    

Je vous conseille d’utiliser cette architecture lorsque le client ne possède pas de serveur interne ouvert sur l’extérieur.

# aaaa

Il s’agit en fait, de la même architecture mais on ajoute un filtre, au niveau de la couche applicative. On va donc pouvoir filtrer des protocoles tel que HTTP et non pas le port HTTP (80, 443). Ceci va par exemple vous permettre d'empêcher l’utilisation du peer-to-peer.


> [!QUESTION]  Au fait, c’est quoi un proxy ?


> [!INFO] Un proxy est un matériel ou un logiciel servant d'intermédiaire entre deux réseaux. Une des utilisations les plus courantes de proxy concerne l’utilisation d’Internet (HTTP). Un utilisateur, pour se rendre sur Internet, va d’abord passer par le proxy et c’est le proxy qui va envoyer la requête HTTP vers Internet.

# archi proxy
- Filtre la couche applicative et donc les protocoles HTTP et autre.
    
- Contrôle le réseau par utilisateur et donc permet de garder un historique.
    
- Permet de faire circuler le trafic HTTP et FTP via le proxy, en cas d’attaque, l’attaque se ferait sur le proxy et non sur le poste utilisateur.
    
- Permet de voir les attaques potentielles (IDS que nous verrons plus tard dans ce cours).
    
- Est très coûteux, plus vous avez d’utilisateurs et plus votre connexion Internet est puissante, plus vous devrez avoir un firewall puissant. Il faudra dans ce cas un investissement beaucoup plus conséquent que pour firewall de couches 3 et 4. Je me suis déjà retrouvé à configurer cette architecture avec le matériel existant d’un client, le firewall n’étant pas assez puissant nous n’avons pas eu d’autres choix que de revenir en arrière et d’acheter un nouveau routeur. L’ordre de prix peut passer de 1 à 10.

Enfin, notez qu’il est tout à fait possible de combiner le filtrage de niveau réseau et transport et filtrage de niveau applicatif.

Je vous conseille d’utiliser cette architecture pour un client ayant besoin de contrôler l’utilisation de son réseau, comme une école par exemple ou un réseau wifi libre-service. C’est dans ces cas-là que l’on trouve le plus souvent des utilisateurs dangereux (pirates), imprudents (téléchargements) ou dans l'illégalité (peer-to-peer).

# La zone démilitarisée (DMZ)
La DMZ vous permet de rendre votre serveur accessible sur le Web tout en sécurisant votre LAN. Ceci est possible grâce à l’ajout d’un deuxième firewall entre le LAN et les serveurs. L’idée est la suivante :

- une règle permet au Web de se rendre sur le serveur, par le routeur/firewall externe. L’accès est autorisé selon le protocole voulu (HTTP par exemple). Tous les autres services doivent être désactivés et la connexion ssh ne doit pas pouvoir se faire depuis le WAN.
    
- Une autre règle permet au LAN de se rendre sur le serveur (par SSH par exemple), tout en empêchant le serveur de se rendre sur le LAN. Ainsi, même s’il venait à se faire pirater, le serveur ne pourrait pas contaminer le LAN.
    

Notez qu’il est encore une fois possible d’y ajouter les concepts des deux premières architectures.

Vous l’avez compris, mais je vous le redis quand même, c’est cette architecture que je vous conseille d’utiliser si votre client dispose d’un serveur accessible depuis le WEB.

Vous pouvez ajouter à toutes ces architectures l’architecture NAT que vous pouvez consulter [ici](https://openclassrooms.com/en/courses/2557196-administrez-une-architecture-reseau-avec-cisco). Le NAT, en cachant les adresses IP du LAN, protège les utilisateurs contre les attaques directes et contre l’écoute du réseau depuis l’extérieur.

Voilà, vous avez pu, au cours de cette première partie, mieux visualiser ce qu’est un firewall et ce qu’il peut faire. Avec les quelques architectures vues dans ce chapitre, vous pouvez de plus répondre à la majorité des besoins que vous rencontrerez dans votre carrière. Dans la prochaine partie, vous rentrerez un peu plus au cœur des firewalls et apprendrez à rédiger des règles firewall ainsi qu’à vous protéger contre les principales attaques.

### Ce qu’il faut retenir

- Il n’existe pas d’architecture parfaite, mais une architecture en fonction des besoins.
    
- L’architecture simple, basée sur les couches réseau et transport vous permet de filtrer un grand nombre d’attaques et est très peu coûteux. Cependant, vous ne pouvez pas filtrer au niveau applicatif.
    
- L’architecture par proxy, basée sur la couche applicative, vous permet justement de filtrer sur les protocoles tels que HTTP, ou FTP. Elle vous permet aussi de voir d'éventuelles attaques et de journaliser les actions des utilisateurs locaux. Elle est cependant très coûteuse et le firewall doit, par conséquent, être bien dimensionné.
    
- L’architecture DMZ vous permet de rendre un serveur accessible depuis le Web et de sécuriser votre LAN, grâce à l’ajout d’un deuxième routeur/firewall.
    
- L’architecture NAT protège aussi le LAN contre les attaques directes et contre l’écoute du réseau.

# fnctionnement paquet fw

```
SI le paquet est à destination du firewall

        ALORS il passe par la chaîne INPUT

        SI il n’est pas rejeté

        ALORS il est transmis au processus destinataire

SINON SI le paquet est destiné à un autre terminal

        ALORS il passe par la chaîne FORWARD

        SI il n’est rejeté

        ALORS il est transmis au terminal destinataire
```

# Excalidraw Data

## Text Elements
Différent types de Firewalls ^ivkRUIqo

Bloquer ou limiter l'accès de certains utilisateurs ou serveurs vers Internet. ^s2EI7S7A

Protégez vos données en installant un firewall ^Rdf5WERC

"Placez votre firewall au bon endroit" ^Qocuxyf7

Le firewall est simplement positionné entre le LAN et le WAN. ^y2lR3My4

L’architecture proxy (couche application)

 ^bOasQdTF

La zone démilitarisée (DMZ) ^zMzgZAv0

La DMZ est une architecture qui permet de sécuriser votre réseau local, alors même que vous voulez le rendre accessible sur Internet.

Imaginez que votre client souhaite vendre ses produits sur le Web, vous configurerez le PAT ( regardez notre cours sur CISCO ici) sur le routeur relié à Internet. Mais en rendant son serveur accessible depuis Internet, vous rendez son LAN vulnérable aux attaques venues de l’extérieur. ^mRqCQwyN

Sécurisez une entreprise grâce au firewall OPNSense ^NOVuS2ab

    1. Réseau & Transport (layer 3-4)
    2. Application (layer 7) ^PMvTLUX7

Filtrez le IP, les ports ^OMPBhjYf

Iptables est un module du noyau Linux depuis la version 2.4. Au 12 avril 2018, nous sommes à la version 4.16.2 ^36ftQJ3M

Fonctionnement ^jEMwp5SW

Lorsque le pasquet arrive sur votre firewall, après avoir été routé vers sa destinaion par le routeur, il peut prendre deux chemins, appelés chaînes :

        - INPUT, si le paquet lui est destiné
        - ou FORWARD, si le paquet ne fait que traverser le firewall vers un autre terminal

Un paquet émis par votre firewall va quant à lui passer par la chaîne OUTPUT.

Algorithme explicatif : ^aGg2Qnmm

SI le paquet est à destination du firewall

        ALORS il passe par la chaîne INPUT

        SI il n’est pas rejeté

        ALORS il est transmis au processus destinataire

SINON SI le paquet est destiné à un autre terminal

        ALORS il passe par la chaîne FORWARD

        SI il n’est rejeté

        ALORS il est transmis au terminal destinataire ^cDPnPdX4

## Element Links
2x7TK3nn: [[firewall-openclassroom.excalidraw#Protégez vos réseau privés grâce au Firewall]]

oKi2rRxf: [[firewall-openclassroom.excalidraw#Définissez une politique de sécurité]]

Dwy4I0fc: [[firewall-openclassroom.excalidraw#Choisissez la bonne architecture]]

JD0lPwu4: [[firewall-openclassroom.excalidraw#LAN FW WAN]]

W9UIw0bU: [[firewall-openclassroom.excalidraw#aaaa]]

AnTxOcw5: [[firewall-openclassroom.excalidraw#archi proxy]]

b4Y3VzdP: [[firewall-openclassroom.excalidraw#La zone démilitarisée (DMZ)]]

## Embedded Files
2ef5c7f598d868f787368d88e336eaf1c0184ca1: [[Pasted Image 20260530232554_968.png]]

dc451fd587f747cdc541c7d0401fae7e5d1c726a: [[Pasted Image 20260530232851_574.png]]

85f5dd307c54d329b29df914c5d99f69275e548d: [[Pasted Image 20260530233140_641.png]]

30022cbf91f7e50a6933278cf6a2091445b376d7: [[Pasted Image 20260530233604_196.png]]

e0d9aec504277a5cc1126b4ca2de03ff57ccf3bc: [[Pasted Image 20260530235927_838.png]]

%%
## Drawing
```json
{
	"type": "excalidraw",
	"version": 2,
	"source": "https://github.com/zsviczian/obsidian-excalidraw-plugin/releases/tag2.23.8",
	"elements": [
		{
			"id": "ivkRUIqo",
			"type": "text",
			"x": -9.352836307273662,
			"y": -172.36282359060698,
			"width": 250.439697265625,
			"height": 25,
			"angle": 0,
			"strokeColor": "#1e1e1e",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 2,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"groupIds": [],
			"frameId": null,
			"index": "a0",
			"roundness": null,
			"seed": 463637366,
			"version": 268,
			"versionNonce": 482110390,
			"isDeleted": false,
			"boundElements": [],
			"updated": 1780159379315,
			"locked": false,
			"text": "Différent types de Firewalls",
			"rawText": "Différent types de Firewalls",
			"fontSize": 20,
			"fontFamily": 6,
			"textAlign": "left",
			"verticalAlign": "top",
			"containerId": null,
			"originalText": "Différent types de Firewalls",
			"autoResize": true,
			"lineHeight": 1.25,
			"hasTextLink": false,
			"link": null
		},
		{
			"id": "s2EI7S7A",
			"type": "text",
			"x": -12.823849842473237,
			"y": -201.24330462407397,
			"width": 670.6389770507812,
			"height": 25,
			"angle": 0,
			"strokeColor": "#1e1e1e",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 2,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"groupIds": [],
			"frameId": null,
			"index": "a1",
			"roundness": null,
			"seed": 2124291894,
			"version": 341,
			"versionNonce": 960724662,
			"isDeleted": false,
			"boundElements": [],
			"updated": 1780159376307,
			"locked": false,
			"text": "Bloquer ou limiter l'accès de certains utilisateurs ou serveurs vers Internet.",
			"rawText": "Bloquer ou limiter l'accès de certains utilisateurs ou serveurs vers Internet.",
			"fontSize": 20,
			"fontFamily": 6,
			"textAlign": "left",
			"verticalAlign": "top",
			"containerId": null,
			"originalText": "Bloquer ou limiter l'accès de certains utilisateurs ou serveurs vers Internet.",
			"autoResize": true,
			"lineHeight": 1.25,
			"hasTextLink": false,
			"link": null
		},
		{
			"id": "Rdf5WERC",
			"type": "text",
			"x": -1.2438791966446843,
			"y": -353.26967613900115,
			"width": 1200.2606201171875,
			"height": 71.84465211230248,
			"angle": 0,
			"strokeColor": "#1e1e1e",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 2,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"groupIds": [],
			"frameId": null,
			"index": "a2",
			"roundness": null,
			"seed": 958819434,
			"version": 505,
			"versionNonce": 1745468150,
			"isDeleted": false,
			"boundElements": [],
			"updated": 1780177703256,
			"locked": false,
			"text": "Protégez vos données en installant un firewall",
			"rawText": "Protégez vos données en installant un firewall",
			"fontSize": 57.47572168984198,
			"fontFamily": 6,
			"textAlign": "left",
			"verticalAlign": "top",
			"containerId": null,
			"originalText": "Protégez vos données en installant un firewall",
			"autoResize": true,
			"lineHeight": 1.25,
			"hasTextLink": false,
			"link": null
		},
		{
			"id": "Qocuxyf7",
			"type": "text",
			"x": -46.736925518454825,
			"y": -122.67224847026682,
			"width": 320.13970947265625,
			"height": 23,
			"angle": 0,
			"strokeColor": "#1e1e1e",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 2,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"groupIds": [],
			"frameId": null,
			"index": "a4",
			"roundness": null,
			"seed": 1777877098,
			"version": 116,
			"versionNonce": 969099830,
			"isDeleted": false,
			"boundElements": [],
			"updated": 1780159381170,
			"locked": false,
			"text": "\"Placez votre firewall au bon endroit\"",
			"rawText": "\"Placez votre firewall au bon endroit\"",
			"fontSize": 20,
			"fontFamily": 7,
			"textAlign": "left",
			"verticalAlign": "top",
			"containerId": null,
			"originalText": "\"Placez votre firewall au bon endroit\"",
			"autoResize": true,
			"lineHeight": 1.15,
			"hasTextLink": false,
			"link": null
		},
		{
			"id": "2x7TK3nn",
			"type": "embeddable",
			"x": -30.59790895400215,
			"y": -77.40362530075788,
			"width": 1073.726028751927,
			"height": 820.1484023305763,
			"angle": 0,
			"strokeColor": "transparent",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": null,
			"seed": 9545,
			"version": 659,
			"versionNonce": 37472036,
			"updated": 1780159783898,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": "[[firewall-openclassroom.excalidraw#Protégez vos réseau privés grâce au Firewall]]",
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"scale": [
				1,
				1
			],
			"customData": {
				"mdProps": {
					"useObsidianDefaults": false,
					"backgroundMatchCanvas": false,
					"backgroundMatchElement": true,
					"backgroundColor": "#fff",
					"backgroundOpacity": 60,
					"borderMatchElement": true,
					"borderColor": "#fff",
					"borderOpacity": 0,
					"filenameVisible": false
				}
			},
			"index": "a7"
		},
		{
			"id": "oKi2rRxf",
			"type": "embeddable",
			"x": -13.28092590451547,
			"y": 782.1309593052333,
			"width": 1212.9436812367628,
			"height": 1194.022876546945,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": null,
			"seed": 79363,
			"version": 562,
			"versionNonce": 57370581,
			"updated": 1780176131077,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": "[[firewall-openclassroom.excalidraw#Définissez une politique de sécurité]]",
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"scale": [
				1,
				1
			],
			"customData": {
				"mdProps": {
					"useObsidianDefaults": false,
					"backgroundMatchCanvas": false,
					"backgroundMatchElement": true,
					"backgroundColor": "#fff",
					"backgroundOpacity": 60,
					"borderMatchElement": true,
					"borderColor": "#fff",
					"borderOpacity": 0,
					"filenameVisible": true
				}
			},
			"index": "a8"
		},
		{
			"id": "Dwy4I0fc",
			"type": "embeddable",
			"x": -21.716683020695655,
			"y": 2021.903875287853,
			"width": 1219.7677014022029,
			"height": 331.6989682956406,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": null,
			"seed": 49144,
			"version": 291,
			"versionNonce": 1196296925,
			"updated": 1780176369410,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": "[[firewall-openclassroom.excalidraw#Choisissez la bonne architecture]]",
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"scale": [
				1,
				1
			],
			"customData": {
				"mdProps": {
					"useObsidianDefaults": false,
					"backgroundMatchCanvas": false,
					"backgroundMatchElement": true,
					"backgroundColor": "#fff",
					"backgroundOpacity": 60,
					"borderMatchElement": true,
					"borderColor": "#fff",
					"borderOpacity": 0,
					"filenameVisible": true
				}
			},
			"index": "a9"
		},
		{
			"id": "yeZ0LKIL",
			"type": "image",
			"x": 72.26225498765791,
			"y": 2482.7972118625507,
			"width": 889.5151102012275,
			"height": 650.1701693328837,
			"angle": 0,
			"strokeColor": "transparent",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 2,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"groupIds": [
				"Tvxq6ajAw5V7BvDvicycq"
			],
			"frameId": null,
			"index": "aA",
			"roundness": null,
			"seed": 1349988714,
			"version": 565,
			"versionNonce": 208865386,
			"isDeleted": false,
			"boundElements": [],
			"updated": 1780177743209,
			"link": null,
			"locked": false,
			"status": "pending",
			"fileId": "2ef5c7f598d868f787368d88e336eaf1c0184ca1",
			"scale": [
				1,
				1
			],
			"crop": {
				"x": 65.51245813282344,
				"y": 40.35153810862175,
				"width": 889.5151102012275,
				"height": 650.1701693328837,
				"naturalWidth": 1024,
				"naturalHeight": 768
			},
			"hasTextLink": false
		},
		{
			"id": "y2lR3My4",
			"type": "text",
			"x": 159.62541271006754,
			"y": 2433.0778116629194,
			"width": 723.603515625,
			"height": 32.199999999999996,
			"angle": 0,
			"strokeColor": "#1e1e1e",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 2,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"groupIds": [
				"Tvxq6ajAw5V7BvDvicycq"
			],
			"frameId": null,
			"index": "aB",
			"roundness": null,
			"seed": 1490553322,
			"version": 202,
			"versionNonce": 445279018,
			"isDeleted": false,
			"boundElements": [],
			"updated": 1780177743209,
			"locked": false,
			"text": "Le firewall est simplement positionné entre le LAN et le WAN.",
			"rawText": "Le firewall est simplement positionné entre le LAN et le WAN.",
			"fontSize": 28,
			"fontFamily": 7,
			"textAlign": "left",
			"verticalAlign": "top",
			"containerId": null,
			"originalText": "Le firewall est simplement positionné entre le LAN et le WAN.",
			"autoResize": true,
			"lineHeight": 1.15,
			"hasTextLink": false,
			"link": null
		},
		{
			"id": "JD0lPwu4",
			"type": "embeddable",
			"x": 89.71806970589864,
			"y": 3099.664662315129,
			"width": 1138.346328189243,
			"height": 254.48001730859934,
			"angle": 0,
			"strokeColor": "#e03131",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": null,
			"seed": 15421,
			"version": 898,
			"versionNonce": 489125366,
			"updated": 1780177743209,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": "[[firewall-openclassroom.excalidraw#LAN FW WAN]]",
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"scale": [
				1,
				1
			],
			"customData": {
				"mdProps": {
					"useObsidianDefaults": false,
					"backgroundMatchCanvas": false,
					"backgroundMatchElement": true,
					"backgroundColor": "#fff",
					"backgroundOpacity": 60,
					"borderMatchElement": true,
					"borderColor": "#fff",
					"borderOpacity": 0,
					"filenameVisible": false
				}
			},
			"index": "aC"
		},
		{
			"id": "bOasQdTF",
			"type": "text",
			"x": 70.89608095100459,
			"y": 3402.140055981753,
			"width": 493.2477722167969,
			"height": 96.6,
			"angle": 0,
			"strokeColor": "#1e1e1e",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 2,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"groupIds": [],
			"frameId": null,
			"index": "aE",
			"roundness": null,
			"seed": 1152600490,
			"version": 569,
			"versionNonce": 1163208874,
			"isDeleted": false,
			"boundElements": [],
			"updated": 1780177743209,
			"locked": false,
			"text": "L’architecture proxy (couche application)\n\n",
			"rawText": "L’architecture proxy (couche application)\n\n",
			"fontSize": 28,
			"fontFamily": 7,
			"textAlign": "left",
			"verticalAlign": "top",
			"containerId": null,
			"originalText": "L’architecture proxy (couche application)\n\n",
			"autoResize": true,
			"lineHeight": 1.15,
			"hasTextLink": false,
			"link": null
		},
		{
			"id": "4U9HDSPG",
			"type": "image",
			"x": 79.92882944307985,
			"y": 4150.490343647868,
			"width": 1225.8531851874511,
			"height": 749.6335765224783,
			"angle": 0,
			"strokeColor": "transparent",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 2,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"groupIds": [],
			"frameId": null,
			"index": "aG",
			"roundness": null,
			"seed": 1823607594,
			"version": 814,
			"versionNonce": 1790870378,
			"isDeleted": false,
			"boundElements": [],
			"updated": 1780177743209,
			"link": null,
			"locked": false,
			"status": "pending",
			"fileId": "dc451fd587f747cdc541c7d0401fae7e5d1c726a",
			"scale": [
				1,
				1
			],
			"crop": {
				"x": 154.03901993075124,
				"y": 140.3501961494585,
				"width": 782.2153541310818,
				"height": 478.34022916734057,
				"naturalWidth": 1024,
				"naturalHeight": 768
			},
			"hasTextLink": false
		},
		{
			"id": "W9UIw0bU",
			"type": "embeddable",
			"x": 95.47594067713862,
			"y": 3509.1724457385376,
			"width": 436.4285542598249,
			"height": 560.2185330536148,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": null,
			"seed": 90178,
			"version": 1109,
			"versionNonce": 934184502,
			"updated": 1780177743209,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": "[[firewall-openclassroom.excalidraw#aaaa]]",
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"scale": [
				1,
				1
			],
			"customData": {
				"mdProps": {
					"useObsidianDefaults": false,
					"backgroundMatchCanvas": false,
					"backgroundMatchElement": true,
					"backgroundColor": "#fff",
					"backgroundOpacity": 60,
					"borderMatchElement": true,
					"borderColor": "#fff",
					"borderOpacity": 0,
					"filenameVisible": false
				}
			},
			"index": "aH"
		},
		{
			"id": "rWfBKiBn",
			"type": "image",
			"x": 618.7923804220427,
			"y": 3585.144169350057,
			"width": 597.8846082096026,
			"height": 404.72829224468273,
			"angle": 0,
			"strokeColor": "transparent",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 2,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"groupIds": [],
			"frameId": null,
			"index": "aI",
			"roundness": null,
			"seed": 1860317034,
			"version": 742,
			"versionNonce": 1427124458,
			"isDeleted": false,
			"boundElements": [],
			"updated": 1780177743209,
			"link": null,
			"locked": false,
			"status": "pending",
			"fileId": "85f5dd307c54d329b29df914c5d99f69275e548d",
			"scale": [
				1,
				1
			],
			"crop": {
				"x": 133.26048643975514,
				"y": 114.7480008414907,
				"width": 752.8248526246161,
				"height": 509.61257871234534,
				"naturalWidth": 1024,
				"naturalHeight": 768
			},
			"hasTextLink": false
		},
		{
			"id": "AnTxOcw5",
			"type": "embeddable",
			"x": 74.57266051923239,
			"y": 4911.480321778817,
			"width": 1229.870215029499,
			"height": 427.0482173013614,
			"angle": 0,
			"strokeColor": "#e03131",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": null,
			"seed": 40407,
			"version": 1057,
			"versionNonce": 376341430,
			"updated": 1780177743209,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": "[[firewall-openclassroom.excalidraw#archi proxy]]",
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"scale": [
				1,
				1
			],
			"customData": {
				"mdProps": {
					"useObsidianDefaults": false,
					"backgroundMatchCanvas": false,
					"backgroundMatchElement": true,
					"backgroundColor": "#fff",
					"backgroundOpacity": 60,
					"borderMatchElement": true,
					"borderColor": "#fff",
					"borderOpacity": 0,
					"filenameVisible": false
				}
			},
			"index": "aJ"
		},
		{
			"id": "zMzgZAv0",
			"type": "text",
			"x": 104.852315059062,
			"y": 5420.395034861212,
			"width": 338.54779052734375,
			"height": 32.199999999999996,
			"angle": 0,
			"strokeColor": "#1e1e1e",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 2,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"groupIds": [],
			"frameId": null,
			"index": "aL",
			"roundness": null,
			"seed": 1767744246,
			"version": 545,
			"versionNonce": 636780138,
			"isDeleted": false,
			"boundElements": [],
			"updated": 1780177743209,
			"locked": false,
			"text": "La zone démilitarisée (DMZ)",
			"rawText": "La zone démilitarisée (DMZ)",
			"fontSize": 28,
			"fontFamily": 7,
			"textAlign": "left",
			"verticalAlign": "top",
			"containerId": null,
			"originalText": "La zone démilitarisée (DMZ)",
			"autoResize": true,
			"lineHeight": 1.15,
			"hasTextLink": false,
			"link": null
		},
		{
			"id": "mRqCQwyN",
			"type": "text",
			"x": 104.72686290998058,
			"y": 5474.932631148879,
			"width": 1000.0500777919583,
			"height": 150,
			"angle": 0,
			"strokeColor": "#e03131",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 2,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"groupIds": [],
			"frameId": null,
			"index": "aM",
			"roundness": null,
			"seed": 922514422,
			"version": 435,
			"versionNonce": 812458282,
			"isDeleted": false,
			"boundElements": [],
			"updated": 1780177743209,
			"locked": false,
			"text": "La DMZ est une architecture qui permet de sécuriser votre réseau local, alors même que vous voulez le rendre\naccessible sur Internet.\n\nImaginez que votre client souhaite vendre ses produits sur le Web, vous configurerez le PAT ( regardez notre\ncours sur CISCO ici) sur le routeur relié à Internet. Mais en rendant son serveur accessible depuis Internet, vous\nrendez son LAN vulnérable aux attaques venues de l’extérieur.",
			"rawText": "La DMZ est une architecture qui permet de sécuriser votre réseau local, alors même que vous voulez le rendre accessible sur Internet.\n\nImaginez que votre client souhaite vendre ses produits sur le Web, vous configurerez le PAT ( regardez notre cours sur CISCO ici) sur le routeur relié à Internet. Mais en rendant son serveur accessible depuis Internet, vous rendez son LAN vulnérable aux attaques venues de l’extérieur.",
			"fontSize": 20,
			"fontFamily": 6,
			"textAlign": "left",
			"verticalAlign": "top",
			"containerId": null,
			"originalText": "La DMZ est une architecture qui permet de sécuriser votre réseau local, alors même que vous voulez le rendre accessible sur Internet.\n\nImaginez que votre client souhaite vendre ses produits sur le Web, vous configurerez le PAT ( regardez notre cours sur CISCO ici) sur le routeur relié à Internet. Mais en rendant son serveur accessible depuis Internet, vous rendez son LAN vulnérable aux attaques venues de l’extérieur.",
			"autoResize": false,
			"lineHeight": 1.25,
			"hasTextLink": false,
			"link": null
		},
		{
			"id": "nO7jRXNz",
			"type": "image",
			"x": 135.17547258468062,
			"y": 5635.364794916009,
			"width": 968.491149434634,
			"height": 576.8553154887377,
			"angle": 0,
			"strokeColor": "transparent",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 2,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"groupIds": [],
			"frameId": null,
			"index": "aN",
			"roundness": null,
			"seed": 101280362,
			"version": 779,
			"versionNonce": 289631210,
			"isDeleted": false,
			"boundElements": [],
			"updated": 1780177743209,
			"link": null,
			"locked": false,
			"status": "pending",
			"fileId": "30022cbf91f7e50a6933278cf6a2091445b376d7",
			"scale": [
				1,
				1
			],
			"crop": {
				"x": 0,
				"y": 98.5341452205904,
				"width": 1023.9999999999999,
				"height": 609.9176470588202,
				"naturalWidth": 1024,
				"naturalHeight": 768
			},
			"hasTextLink": false
		},
		{
			"id": "b4Y3VzdP",
			"type": "embeddable",
			"x": 85.72351731653066,
			"y": 6219.795576828617,
			"width": 1320.6842283582616,
			"height": 911.8725518322842,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "#ffffff",
			"fillStyle": "hachure",
			"strokeWidth": 1,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": null,
			"seed": 36903,
			"version": 746,
			"versionNonce": 2122473142,
			"updated": 1780177743209,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": "[[firewall-openclassroom.excalidraw#La zone démilitarisée (DMZ)]]",
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"scale": [
				1,
				1
			],
			"customData": {
				"mdProps": {
					"useObsidianDefaults": false,
					"backgroundMatchCanvas": false,
					"backgroundMatchElement": true,
					"backgroundColor": "#fff",
					"backgroundOpacity": 60,
					"borderMatchElement": true,
					"borderColor": "#fff",
					"borderOpacity": 0,
					"filenameVisible": false
				}
			},
			"index": "aO"
		},
		{
			"id": "NOVuS2ab",
			"type": "text",
			"x": 1523.3626017475472,
			"y": -209.235407426376,
			"width": 1376.52099609375,
			"height": 71.84465211230248,
			"angle": 0,
			"strokeColor": "#1e1e1e",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 2,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"groupIds": [],
			"frameId": null,
			"index": "aP",
			"roundness": null,
			"seed": 773846122,
			"version": 755,
			"versionNonce": 105165622,
			"isDeleted": false,
			"boundElements": [],
			"updated": 1780247596343,
			"locked": false,
			"text": "Sécurisez une entreprise grâce au firewall OPNSense",
			"rawText": "Sécurisez une entreprise grâce au firewall OPNSense",
			"fontSize": 57.47572168984198,
			"fontFamily": 6,
			"textAlign": "left",
			"verticalAlign": "top",
			"containerId": null,
			"originalText": "Sécurisez une entreprise grâce au firewall OPNSense",
			"autoResize": true,
			"lineHeight": 1.25,
			"hasTextLink": false,
			"link": null
		},
		{
			"id": "PMvTLUX7",
			"type": "text",
			"x": 2580.3593654894526,
			"y": -116.39269965299746,
			"width": 321.67962646484375,
			"height": 50,
			"angle": 0,
			"strokeColor": "#1e1e1e",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 2,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"groupIds": [],
			"frameId": null,
			"index": "aQ",
			"roundness": null,
			"seed": 217448246,
			"version": 681,
			"versionNonce": 1048033718,
			"isDeleted": false,
			"boundElements": [],
			"updated": 1780247593546,
			"locked": false,
			"text": "    1. Réseau & Transport (layer 3-4)\n    2. Application (layer 7)",
			"rawText": "    1. Réseau & Transport (layer 3-4)\n    2. Application (layer 7)",
			"fontSize": 20,
			"fontFamily": 6,
			"textAlign": "left",
			"verticalAlign": "top",
			"containerId": null,
			"originalText": "    1. Réseau & Transport (layer 3-4)\n    2. Application (layer 7)",
			"autoResize": true,
			"lineHeight": 1.25,
			"hasTextLink": false,
			"link": null
		},
		{
			"id": "OMPBhjYf",
			"type": "text",
			"x": 1530.2291404330465,
			"y": -85.36778209759225,
			"width": 180.49978637695312,
			"height": 23,
			"angle": 0,
			"strokeColor": "#1e1e1e",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 2,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"groupIds": [],
			"frameId": null,
			"index": "aR",
			"roundness": null,
			"seed": 2088557674,
			"version": 434,
			"versionNonce": 1577613738,
			"isDeleted": false,
			"boundElements": [],
			"updated": 1780178161709,
			"locked": false,
			"text": "Filtrez le IP, les ports",
			"rawText": "Filtrez le IP, les ports",
			"fontSize": 20,
			"fontFamily": 7,
			"textAlign": "left",
			"verticalAlign": "top",
			"containerId": null,
			"originalText": "Filtrez le IP, les ports",
			"autoResize": true,
			"lineHeight": 1.15,
			"hasTextLink": false,
			"link": null
		},
		{
			"id": "rWcC4PyZ",
			"type": "rectangle",
			"x": 1754.5001328821104,
			"y": -38.468232394961916,
			"width": 1113.0462814063012,
			"height": 54.751481968924956,
			"angle": 0,
			"strokeColor": "#1e1e1e",
			"backgroundColor": "#e7f5ff",
			"fillStyle": "solid",
			"strokeWidth": 0.5,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"groupIds": [],
			"frameId": null,
			"index": "aRV",
			"roundness": {
				"type": 3
			},
			"seed": 1818324458,
			"version": 1206,
			"versionNonce": 1738290614,
			"isDeleted": false,
			"boundElements": [
				{
					"id": "36ftQJ3M",
					"type": "text"
				}
			],
			"updated": 1780178170441,
			"locked": false,
			"link": null,
			"hasTextLink": false
		},
		{
			"id": "36ftQJ3M",
			"type": "text",
			"x": 1807.243976710261,
			"y": -23.592491410499438,
			"width": 1007.55859375,
			"height": 25,
			"angle": 0,
			"strokeColor": "#1e1e1e",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 2,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"groupIds": [],
			"frameId": null,
			"index": "aS",
			"roundness": null,
			"seed": 455251958,
			"version": 814,
			"versionNonce": 255550326,
			"isDeleted": false,
			"boundElements": [],
			"updated": 1780178367937,
			"link": null,
			"locked": false,
			"text": "Iptables est un module du noyau Linux depuis la version 2.4. Au 12 avril 2018, nous sommes à la version 4.16.2",
			"rawText": "Iptables est un module du noyau Linux depuis la version 2.4. Au 12 avril 2018, nous sommes à la version 4.16.2",
			"fontSize": 20,
			"fontFamily": 6,
			"textAlign": "center",
			"verticalAlign": "middle",
			"containerId": "rWcC4PyZ",
			"originalText": "Iptables est un module du noyau Linux depuis la version 2.4. Au 12 avril 2018, nous sommes à la version 4.16.2",
			"autoResize": true,
			"lineHeight": 1.25,
			"hasTextLink": false
		},
		{
			"id": "jEMwp5SW",
			"type": "text",
			"x": 1533.9223141362115,
			"y": 35.51877865338466,
			"width": 137.19985961914062,
			"height": 23,
			"angle": 0,
			"strokeColor": "#1e1e1e",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 2,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"groupIds": [],
			"frameId": null,
			"index": "aU",
			"roundness": null,
			"seed": 25876918,
			"version": 354,
			"versionNonce": 1499013610,
			"isDeleted": false,
			"boundElements": [],
			"updated": 1780178161709,
			"locked": false,
			"text": "Fonctionnement",
			"rawText": "Fonctionnement",
			"fontSize": 20,
			"fontFamily": 7,
			"textAlign": "left",
			"verticalAlign": "top",
			"containerId": null,
			"originalText": "Fonctionnement",
			"autoResize": true,
			"lineHeight": 1.15,
			"hasTextLink": false,
			"link": null
		},
		{
			"id": "pyz1A3po",
			"type": "rectangle",
			"x": 1575.1386407610767,
			"y": 86.03982775963382,
			"width": 1325.6222641463141,
			"height": 262.59521841911413,
			"angle": 0,
			"strokeColor": "#1e1e1e",
			"backgroundColor": "#fff5f5",
			"fillStyle": "solid",
			"strokeWidth": 0.5,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"groupIds": [],
			"frameId": null,
			"index": "aV",
			"roundness": {
				"type": 3
			},
			"seed": 845791606,
			"version": 646,
			"versionNonce": 2138203062,
			"isDeleted": false,
			"boundElements": [
				{
					"type": "text",
					"id": "aGg2Qnmm"
				}
			],
			"updated": 1780246853099,
			"link": null,
			"locked": false,
			"hasTextLink": false
		},
		{
			"id": "aGg2Qnmm",
			"type": "text",
			"x": 1580.1386407610767,
			"y": 117.33743696919089,
			"width": 1313.2779541015625,
			"height": 200,
			"angle": 0,
			"strokeColor": "#1e1e1e",
			"backgroundColor": "#fff5f5",
			"fillStyle": "solid",
			"strokeWidth": 0.5,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"groupIds": [],
			"frameId": null,
			"index": "aW",
			"roundness": null,
			"seed": 641644522,
			"version": 779,
			"versionNonce": 897254582,
			"isDeleted": false,
			"boundElements": [],
			"updated": 1780246852631,
			"locked": false,
			"text": "Lorsque le pasquet arrive sur votre firewall, après avoir été routé vers sa destinaion par le routeur, il peut prendre deux chemins, appelés chaînes :\n\n        - INPUT, si le paquet lui est destiné\n        - ou FORWARD, si le paquet ne fait que traverser le firewall vers un autre terminal\n\nUn paquet émis par votre firewall va quant à lui passer par la chaîne OUTPUT.\n\nAlgorithme explicatif :",
			"rawText": "Lorsque le pasquet arrive sur votre firewall, après avoir été routé vers sa destinaion par le routeur, il peut prendre deux chemins, appelés chaînes :\n\n        - INPUT, si le paquet lui est destiné\n        - ou FORWARD, si le paquet ne fait que traverser le firewall vers un autre terminal\n\nUn paquet émis par votre firewall va quant à lui passer par la chaîne OUTPUT.\n\nAlgorithme explicatif :",
			"fontSize": 20,
			"fontFamily": 6,
			"textAlign": "left",
			"verticalAlign": "middle",
			"containerId": "pyz1A3po",
			"originalText": "Lorsque le pasquet arrive sur votre firewall, après avoir été routé vers sa destinaion par le routeur, il peut prendre deux chemins, appelés chaînes :\n\n        - INPUT, si le paquet lui est destiné\n        - ou FORWARD, si le paquet ne fait que traverser le firewall vers un autre terminal\n\nUn paquet émis par votre firewall va quant à lui passer par la chaîne OUTPUT.\n\nAlgorithme explicatif :",
			"autoResize": true,
			"lineHeight": 1.25,
			"hasTextLink": false,
			"link": null
		},
		{
			"id": "ZTwJ4vV8",
			"type": "image",
			"x": 2137.016986691131,
			"y": 362.6725946718891,
			"width": 723.0123102996869,
			"height": 374.84697731481106,
			"angle": 0,
			"strokeColor": "transparent",
			"backgroundColor": "#ffc9c9",
			"fillStyle": "solid",
			"strokeWidth": 0.5,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"groupIds": [],
			"frameId": null,
			"index": "ai",
			"roundness": null,
			"seed": 972924342,
			"version": 1318,
			"versionNonce": 499873334,
			"isDeleted": false,
			"boundElements": [],
			"updated": 1780247603341,
			"link": null,
			"locked": false,
			"status": "pending",
			"fileId": "e0d9aec504277a5cc1126b4ca2de03ff57ccf3bc",
			"scale": [
				1,
				1
			],
			"crop": {
				"x": 0,
				"y": 165.65008384446196,
				"width": 1024,
				"height": 530.8945633460432,
				"naturalWidth": 1024,
				"naturalHeight": 768
			},
			"hasTextLink": false
		},
		{
			"id": "oX92Fcne",
			"type": "rectangle",
			"x": 1569.2863392723414,
			"y": 379.45758888121344,
			"width": 455.2696435901083,
			"height": 319.75644885659005,
			"angle": 0,
			"strokeColor": "#e03131",
			"backgroundColor": "#ffc9c9",
			"fillStyle": "solid",
			"strokeWidth": 2,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 50,
			"groupIds": [],
			"frameId": null,
			"index": "aj",
			"roundness": {
				"type": 3
			},
			"seed": 1329168630,
			"version": 729,
			"versionNonce": 200965110,
			"isDeleted": false,
			"boundElements": [
				{
					"id": "cDPnPdX4",
					"type": "text"
				}
			],
			"updated": 1780247615461,
			"locked": false,
			"link": null,
			"hasTextLink": false
		},
		{
			"id": "cDPnPdX4",
			"type": "text",
			"x": 1574.2863392723414,
			"y": 389.33581330950847,
			"width": 378.99169921875,
			"height": 300,
			"angle": 0,
			"strokeColor": "#1e1e1e",
			"backgroundColor": "#1e1e1e",
			"fillStyle": "solid",
			"strokeWidth": 0.5,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"groupIds": [],
			"frameId": null,
			"index": "ak",
			"roundness": null,
			"seed": 1860268586,
			"version": 583,
			"versionNonce": 1418253290,
			"isDeleted": false,
			"boundElements": [],
			"updated": 1780247619005,
			"link": null,
			"locked": false,
			"text": "SI le paquet est à destination du firewall\n\n        ALORS il passe par la chaîne INPUT\n\n        SI il n’est pas rejeté\n\n        ALORS il est transmis au processus destinataire\n\nSINON SI le paquet est destiné à un autre terminal\n\n        ALORS il passe par la chaîne FORWARD\n\n        SI il n’est rejeté\n\n        ALORS il est transmis au terminal destinataire",
			"rawText": "SI le paquet est à destination du firewall\n\n        ALORS il passe par la chaîne INPUT\n\n        SI il n’est pas rejeté\n\n        ALORS il est transmis au processus destinataire\n\nSINON SI le paquet est destiné à un autre terminal\n\n        ALORS il passe par la chaîne FORWARD\n\n        SI il n’est rejeté\n\n        ALORS il est transmis au terminal destinataire",
			"fontSize": 16,
			"fontFamily": 6,
			"textAlign": "left",
			"verticalAlign": "middle",
			"containerId": "oX92Fcne",
			"originalText": "SI le paquet est à destination du firewall\n\n        ALORS il passe par la chaîne INPUT\n\n        SI il n’est pas rejeté\n\n        ALORS il est transmis au processus destinataire\n\nSINON SI le paquet est destiné à un autre terminal\n\n        ALORS il passe par la chaîne FORWARD\n\n        SI il n’est rejeté\n\n        ALORS il est transmis au terminal destinataire",
			"autoResize": true,
			"lineHeight": 1.25,
			"hasTextLink": false
		},
		{
			"id": "S2fepRnA",
			"type": "text",
			"x": 1706.99520012037,
			"y": 877.9141319758598,
			"width": 376.5604248046875,
			"height": 20,
			"angle": 0,
			"strokeColor": "#1e1e1e",
			"backgroundColor": "#ffc9c9",
			"fillStyle": "solid",
			"strokeWidth": 2,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"groupIds": [],
			"frameId": null,
			"index": "al",
			"roundness": null,
			"seed": 1327146611,
			"version": 37,
			"versionNonce": 145013341,
			"isDeleted": true,
			"boundElements": null,
			"updated": 1780305007811,
			"locked": false,
			"text": "📍(ontology:: Sécurité physique#Table des matières",
			"rawText": "(ontology:: [[Sécurité physique#Table des matières]]",
			"fontSize": 16,
			"fontFamily": 6,
			"textAlign": "left",
			"verticalAlign": "top",
			"containerId": null,
			"originalText": "📍(ontology:: Sécurité physique#Table des matières",
			"autoResize": true,
			"lineHeight": 1.25,
			"hasTextLink": true
		}
	],
	"appState": {
		"theme": "light",
		"viewBackgroundColor": "#ffffff",
		"currentItemStrokeColor": "#1e1e1e",
		"currentItemBackgroundColor": "#ffc9c9",
		"currentItemFillStyle": "solid",
		"currentItemStrokeWidth": 2,
		"currentItemStrokeStyle": "solid",
		"currentItemRoughness": 1,
		"currentItemOpacity": 100,
		"currentItemFontFamily": 6,
		"currentItemFontSize": 16,
		"currentItemTextAlign": "left",
		"currentItemStartArrowhead": null,
		"currentItemEndArrowhead": "arrow",
		"currentItemArrowType": "round",
		"currentItemFrameRole": null,
		"scrollX": -908.2982304234001,
		"scrollY": 399.0066382261605,
		"zoom": {
			"value": 0.5
		},
		"currentItemRoundness": "round",
		"gridSize": 20,
		"gridStep": 5,
		"gridModeEnabled": false,
		"gridColor": {
			"Bold": "rgba(217, 217, 217, 0.5)",
			"Regular": "rgba(230, 230, 230, 0.5)"
		},
		"currentStrokeOptions": null,
		"frameRendering": {
			"enabled": true,
			"clip": true,
			"name": true,
			"outline": true,
			"markerName": true,
			"markerEnabled": true
		},
		"objectsSnapModeEnabled": false,
		"activeTool": {
			"type": "selection",
			"customType": null,
			"locked": false,
			"fromSelection": false,
			"lastActiveTool": null
		},
		"disableContextMenu": false,
		"bindingPreference": "enabled",
		"isBindingEnabled": true,
		"isMidpointSnappingEnabled": true,
		"boxSelectionMode": "contain"
	},
	"files": {}
}
```
%%