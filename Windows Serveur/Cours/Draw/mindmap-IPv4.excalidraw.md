---
excalidraw-plugin: parsed
tags:
  - excalidraw
  - mindmap
type: Mindmap
---
==⚠  Switch to EXCALIDRAW VIEW in the MORE OPTIONS menu of this document. ⚠== You can decompress Drawing data with the command palette: 'Decompress current Excalidraw file'. For more info check in plugin settings under 'Saving'


# Excalidraw Data

## Text Elements
IPv4 ^uHhYosQ0

Comprendre l'adressage IPv4 ^EQMBNeF4

Subnetting et Supernetting ^vBvy4udp

Configuration et dépannage d'IPv4 ^xdJTd5fm

Vue d'ensemble de TCP/IP ^xXQWqKAi

La suite de protocoles TCP/IP ^dYh5OL5V

Les protocoles dans la suite TCP/IP ^mFVUT82r

Applications utilisant TCP/IP ^H60SKkzE

Qu'est-ce qu'un socket ? ^8kn8OrNt

Un socket est une combinaison d'une adresse IP, d'un protocole de transport et d'un port. ^xhXbOQ1U

IPv4 Addressing ^5F9oW0l1

Public and Private IPv4 ^08TCUOy0

Comment la notation décimale pointée est liée aux nombres binaires ^VzktvQVf

Implémentations IPv4 simples ^Q8FPdmzE

Implémentations IPv4 plus complexes ^vUNQSJeX

Chaque ordinateur connecté au réseau doit se voir attribuer une adresse IPv4 unique. ^I3fJuZuA

Les communications réseau d'un ordinateur sont dirigées vers son adresses IPv4 ^mlzMAhqR

Chaque adresse IPv4 contient ^k0xkMBms

Un identifiant de réseau (Network ID) ^XVZd2HgW

Un identifiant d'hôte (Host ID) ^EqeOfr5o

Le masque de sous-réseau indique quelle partie de l'adresse IPv4 correspond à l'ID réseau (255) et quelle partie correspond à l'ID hôte (0) ^MTlg6Iph

Une configuration IPv4 permet d'identifier un ordinateur auprès des autres ordinateurs d'un réseau. ^XOcZ3OrY

Public ^SBY6noF5

Private ^uJCKnOd4

Requis pour les appareils et les hôtes qui se connectent directement à Internet ^B3LMUeJH

Doit être globalement unique ^DJfFFdpY

Doit être attribué par l'IANA ou un RIR ^DNit6zVh

Non routable sur internet ^FWVjCbG3

10.0.0.0/8 ^aSqPAPgE

172.16.0.0/12 ^CCTiAsVn

192.168.0.0/16 ^Jov742qD

Peut être attribué localement par une organisation ^kDaQZ50w

Doit être traduit pour accéder à Internet ^Lu9EFNjS

La notation décimale pointée est basée sur le système de nombres décimaux, mais les ordinateurs utilisent les adresses IP en binaire ^0CM0qiwB

Dans un octet de 8 bits, chaque position de bit possède une valeur décimale : ^YqygUsta

Un bit réglé à 0 a toujours une valeur de 0 ^HNlpWgSi

Un bit réglé à 1 peut être converti en valeur décimale ^wZ6LNPij

Le bit de poids faible représente la valeur décimale 1 ^wnGl7lO4

Le bit de poids fort représenter la valeur décimale 128 ^UEb2NFC7

Si tous les bits d'un octet sont réglés à 1, alors la valeur décimale de l'octet est 255, qui est la valeur maximale possible pour un octet : ^NwB0Vg1R

128 + 64 + 32 + 16 + 8 + 4 + 2 + 1 = 255 ^xZqdJAmf

Comment les bits sont utilisés dans un masque de sous-réseau ou une longueur de préfixe ^FcyFwE3m

Les avantages de l'utilisation du sous-réseautage ^AFi2xK95

Calcul des adresses de sous-réseau ^v4pPcxFB

Calcul des adresses des hôtes ^5cpvznsm

Discussion : création d'un plan de sous-réseautage pour un nouveau bureau ^oEM7YIvP

Qu'est-ce que le supernetting ? ^dhYOmVib

Lorsque vous subdivisez un réseau en sous-réseaux, vous créez un identifiant unique pour chaque sous-réseau, dérivé de l’identifiant du réseau principal. ^91ivALbC

Utiliser une seule adresse réseau sur plusieurs sites ^pHFHy3nC

Réduire la congestion du réseau en segmentant le trafic ^RGOCdxxl

Augmenter la sécurité en utilisant des pare-feu ^cEhg89U2

Surmonter les limitations des technologies actuelles ^HUKvRwP0

Lors de la détermination des adresses de sous-réseau, vous devez : ^fvMQCrpi

Choisir le nombre de bits de sous-réseau en fonction du nombre de sous-réseau nécessaires ^vnPp2Bry

Utiliser 2^n pour déterminer le nombre de sous-réseaux disponibles à partir de n bits.  ^gqBPP1Pq

Pour cinq emplacements, les trois bits de sous-réseau suivants sont nécessaires ^nQi1vSZz

5 emplacements = 5 sous-réseaux nécessaires ^7oU4eBOF

2² = 4 sous-réseaux (pas suffisant) ^cIzuGRxL

2³ = 8 sous-réseaux ^rmkWML7B

Lors de la détermination des adresses d’hôtes, vous devez ^c9FCd53D

Choisir le nombre de bits d’hôtes en fonction du nombre d’hôtes nécessaires sur chaque sous-réseau ^TvkeHj6f

Utiliser 2ⁿ − 2 pour déterminer le nombre d’hôtes disponibles sur chaque sous-réseau ^gP06paUd

Pour des sous-réseaux contenant 100 hôtes, sept bits d’hôtes sont nécessaires ^qsW5KTPs

2⁶ − 2 = 62 hôtes (pas suffisant) ^Cg27cwuc

2⁷ − 2 = 126 hôtes ^1yAIj3eg

Combien de sous-réseaux sont nécessaires ? ^Up969K3U

Combien de bits sont nécessaires pour créer ce nombre de sous-réseaux ^UNgUpBYy

Combien d'hôtes sont nécessaires sur chaque sous-réseau ? ^NXnTHxeT

Combien de bits sont nécessaires pour prendre en charge ce nombre d'hôtes ? ^R2s3kNxI

Quel masque de sous)réseau approprié permettrait de satisfaire ces exigences ? ^jJIVHzFM

Le supernetting combine plusieurs petits réseaux en un réseau plus grand ^Pqq5QG6f

Les réseaux que vous combinez doivent être contigus ^CuO9fQlg

Le tableau suivant montre un exemple de supernetting de réseaux de classe C ^ScPISCx6

Configuration manuelle d'IPv4 ^n4wPoXFW

Configuration automatique d'IPv4 ^9auwvUIG

Utilisation des cmdlets Windows PowerShell pour dépanner IPv4 ^U7MbMM33

Outil de dépannage IPv4 ^CNAZ6fB8

Le processus de dépannage IPv4 ^4hud0U9u

Qu'est-ce que Microsoft Message Analyzer ^eUVI6cSe

Démonstration : comment capturer le analyser le trafic réseau à l'aide de Microsoft Message Analyzer ^776d2Gkt

Ipconfig ^IYE9CF3E

ping ^rMetPveJ

tracert ^jN8JY9ts

pathping ^Rqxp7SB2

telnet ^pQo7JG1z

netstat ^Jqd7PthP

resource monitor ^OkmAyF8W

windows network diagnostics ^lvRX8usm

event viewer ^Ut359vVx

PowerShell ^do8dHJsN

netsh ^EqeGnUXk

New-NetIPAddress –InterfaceAlias “Local Area Connection” –IPAddress 10.10.0.10 -PrefixLength 24 –DefaultGateway 10.10.0.1 ^VeomlVo1

Set-DNSClientServerAddresses –InterfaceAlias “Local Area Connection” –ServerAddresses 10.12.0.1,10.12.0.2 ^E7ePXLU6

Netsh interface ipv4 set address name="Local Area Connection" source=static addr=10.10.0.10 mask=255.255.255.0 gateway=10.10.0.1 ^FmDTIKDM

Set-NetIPInterface –InterfaceAlias "Local Area Connection" –Dhcp Enabled Restart-NetAdapter –Name "Local Area Connection" ^YhBbzqz2

Get-NetAdapter ^m7aqlPXd

Restart-NetAdapter ^HPY1UOgC

Get-NetIPInterface ^cvJktkxR

Get-NetIPAddress ^kMVe1iCW

Get-NetRoute ^mZJxkw5u

Get-NetConnectionProfile ^2Q8dyJM8

Get-DNSClientCache ^EwVuJwLW

Get-DNSClientServerAddress ^SK17auom

Register-DnsClient ^ZgCHZlS5

Set-DnsClient ^qT24YryD

Set-DnsClientGlobalSetting ^tu5LUUDe

Set-DnsClientServerAddress ^enrVJJwI

Set-NetIPAddress ^SWX0fnDW

Set-NetIPv4Protocol ^GHQ87EKB

Set-NetIPInterface ^6f8UbUgq

Test-Connection ^d5LrGCgn

Test-NetConnection ^blqTBK0V

Resolve-Dnsname ^28ausXFP

Vérifiez que la configuration réseau est correct ^9OFNHdMP

Identifier le chemin réseau entre les hôtes ^ZmArn7TE

Voir si l'hôte distant répond ^K7DT2gYu

Tester un service sur un hote distant ^ushmxhTh

Voir si la passerelle par défaut répond ^PEEqgSMd

Powershell : Get-NetIPAddress ^RooeYOiT

netsh: ipconfig ^dGGF0i5y

Powershell : Test-NetConnection -TraceRoute ^hlHuoV8E

netsh: tracert ^qRlU6KF7

Powershell: Test-NetConnection ^yoybynIE

netsh: ping ^Vgp2as3q

Powershell : Test-NetConnection -Port ^QXtreYEW

netsh: Telnet ^LDIYouDr

Powershell: Test-NetConnection ^KSQnNFx8

netsh: ping ^h9VnD69c

Capturer les données des messages ^eFKRObyS

Save message data ^Is86kUrl

Import message data ^HxWgEmjp

View message data ^aC00tQxh

Filter message data ^oS1pt1F4

Create charts from captured data ^wpjR1HKp

HTTP ^LhcXwB1s

HTTPS ^IfQNBJA2

FTP ^MwkbpuGq

RDP ^7yjDuo09

SMB ^RtHLw1hd

SMTP ^mt1chYg7

POP3 ^SaBXGOmg

## Embedded Files
66edfca77087e519267a87cf2527628fab2e29d2: [[Capture d’écran 2026-03-15 à 10.09.32.png]]

c09f100ffa94f99f9a36e057327f596cf928a82b: [[Capture d’écran 2026-03-15 à 10.09.40.png]]

c04ff89604ae2074ba2cfb38121918796610c0d3: [[cIPv4Windows.png]]

8b174d273aaf8e65c8c56952582d92961d5fc40c: [[_IPv4.excalidraw#^group=9NpzSYVa]]

e9f9c6d0ce14e1516f56ddc0f711d89fd38f3c12: [[_IPv4.excalidraw#^group=REgNHYxvXOFrayK_7khqP]]

16a95b448353833c15b28bbd8dc2e76e38218e6a: [[_IPv4.excalidraw#^group=9OyguZ5m]]

73b580d870ca59fd3f235a8bc4da16c01b0215fb: [[_IPv4.excalidraw#^group=Mna3-phrauy4jytKHYAKo]]

78163474900cb75120466da0ab1e4bb97d9f8041: [[_IPv4.excalidraw#^group=h2ERqntzXYTXCqxJ-zyEZ]]

3432892c38112cebb24b0132ae28f9131d237e27: [[_IPv4.excalidraw#^group=CqQll5rd]]

a3c688b47b82e6d9699127e7c8be49454f39d8f8: [[_IPv4.excalidraw#^group=tLsHsOqW_twXCiBDWlJt-]]

556c337f860e75c521f53c4efe0459d0aa992799: [[_IPv4.excalidraw#^group=OTALAGEN]]

3896c95cbb6a99f9cb215e557a1bbaae8276e0be: [[_IPv4.excalidraw#^group=XDIvVtgT7-5YlHvViJgoH]]

dd50bdcf5ce9951fecde36ff8b5fa27daea5ac17: [[_IPv4.excalidraw#^group=3LCyRh5C]]

c4a50414038417863a10e6576feed034a36daf7a: [[_IPv4.excalidraw#^group=nb8VGMCE]]

0e3a9b5d5486fb7b878db7e9250c570c9104c716: [[1773341473209-networkingconcepts.png]]

%%
## Drawing
```json
{
	"type": "excalidraw",
	"version": 2,
	"source": "https://github.com/zsviczian/obsidian-excalidraw-plugin/releases/tag2.23.5",
	"elements": [
		{
			"id": "ISQuedJx",
			"type": "rectangle",
			"x": 2798.5517602279715,
			"y": 335.8139755820688,
			"width": 122.75446071090525,
			"height": 100,
			"angle": 0,
			"strokeColor": "#1e1e1e",
			"backgroundColor": "#a5d8ff",
			"fillStyle": "solid",
			"strokeWidth": 2,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"groupIds": [],
			"frameId": null,
			"index": "aa",
			"roundness": {
				"type": 3
			},
			"seed": 1755837080,
			"version": 596,
			"versionNonce": 348583217,
			"isDeleted": false,
			"boundElements": [
				{
					"id": "uHhYosQ0",
					"type": "text"
				},
				{
					"id": "l9wm6ibr",
					"type": "arrow"
				},
				{
					"id": "nPxFufCy",
					"type": "arrow"
				},
				{
					"id": "Sys4e0FB",
					"type": "arrow"
				},
				{
					"id": "VlxrxdE5",
					"type": "arrow"
				}
			],
			"updated": 1773700344786,
			"locked": false,
			"customData": {
				"growthMode": "Right-Left",
				"autoLayoutDisabled": false,
				"arrowType": "curved",
				"fontsizeScale": "Normal Scale",
				"multicolor": true,
				"boxChildren": false,
				"roundedCorners": false,
				"maxWrapWidth": 490,
				"isSolidArrow": true,
				"centerText": true,
				"fillSweep": false,
				"branchScale": "Hierarchical",
				"baseStrokeWidth": 3.6,
				"layoutSettings": {
					"GAP_X": 120,
					"GAP_Y": 25,
					"GAP_MULTIPLIER": 0.6,
					"ROOT_RADIUS_FACTOR": 0.8,
					"MIN_RADIUS": 350,
					"RADIAL_ASPECT_RATIO": 0.7,
					"RADIAL_POLE_GAP_BONUS": 2,
					"RADIAL_START_ANGLE": 280,
					"RADIAL_MAX_SWEEP": 340,
					"DIRECTIONAL_ARC_SPAN_RADIANS": 1,
					"GAP_MULTIPLIER_DIRECTIONAL": 1.5,
					"RADIUS_PADDING_PER_NODE": 7,
					"INDICATOR_OFFSET": 10,
					"INDICATOR_OPACITY": 40,
					"CONTAINER_PADDING": 10,
					"MANUAL_GAP_MULTIPLIER": 1.3,
					"MANUAL_JITTER_RANGE": 300
				},
				"isFolded": false
			},
			"link": null,
			"hasTextLink": false
		},
		{
			"id": "uHhYosQ0",
			"type": "text",
			"x": 2817.575001935963,
			"y": 363.3139755820688,
			"width": 84.70797729492188,
			"height": 45,
			"angle": 0,
			"strokeColor": "#ffffff",
			"backgroundColor": "#a5d8ff",
			"fillStyle": "solid",
			"strokeWidth": 2,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"groupIds": [],
			"frameId": null,
			"index": "ab",
			"roundness": null,
			"seed": 568844440,
			"version": 606,
			"versionNonce": 994805978,
			"isDeleted": false,
			"boundElements": [],
			"updated": 1773700344786,
			"link": null,
			"locked": false,
			"text": "IPv4",
			"rawText": "IPv4",
			"fontSize": 36,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"containerId": "ISQuedJx",
			"originalText": "IPv4",
			"autoResize": true,
			"lineHeight": 1.25,
			"hasTextLink": false
		},
		{
			"text": "Vue d'ensemble de TCP/IP",
			"fontSize": 28,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "xXQWqKAi",
			"type": "text",
			"x": 1787.624624525809,
			"y": -738.0432561554563,
			"width": 402.04710606941546,
			"height": 35,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 2.95,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": null,
			"seed": 97869,
			"version": 333,
			"versionNonce": 104948966,
			"updated": 1773700344786,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "l9wm6ibr",
					"type": "arrow"
				},
				{
					"id": "YMmPm68H",
					"type": "arrow"
				},
				{
					"id": "nfG92OAs",
					"type": "arrow"
				},
				{
					"id": "kUKprYvB",
					"type": "arrow"
				},
				{
					"id": "ozI8LLoz",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Vue d'ensemble de TCP/IP",
			"rawText": "Vue d'ensemble de TCP/IP",
			"lineHeight": 1.25,
			"autoResize": false,
			"customData": {
				"mindmapOrder": 2
			},
			"index": "ac"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					-196.96000987758194,
					-268.40611434224894
				],
				[
					-399.92001975516433,
					-821.5847302110114
				],
				[
					-596.4050296327468,
					-1089.2936354170058
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "ISQuedJx",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "xXQWqKAi",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "l9wm6ibr",
			"type": "arrow",
			"x": 2792.551760227971,
			"y": 377.63078198993645,
			"width": 596.4050296327468,
			"height": 1089.2936354170058,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 2.79,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 88713,
			"version": 765,
			"versionNonce": 1256377254,
			"updated": 1779834643213,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "ad",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Comprendre l'adressage IPv4",
			"fontSize": 28,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "EQMBNeF4",
			"type": "text",
			"x": 1776.9628942269028,
			"y": 989.9984110440198,
			"width": 387.183837890625,
			"height": 35,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 2.09,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": null,
			"seed": 67854,
			"version": 261,
			"versionNonce": 436450903,
			"updated": 1773700344786,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "nPxFufCy",
					"type": "arrow"
				},
				{
					"id": "qmbxUtKW",
					"type": "arrow"
				},
				{
					"id": "kIfacWHM",
					"type": "arrow"
				},
				{
					"id": "xFlKMS1Z",
					"type": "arrow"
				},
				{
					"id": "87Jc9bKR",
					"type": "arrow"
				},
				{
					"id": "Foo3VWjm",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Comprendre l'adressage IPv4",
			"rawText": "Comprendre l'adressage IPv4",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 3
			},
			"index": "ae"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					-205.46834270348077,
					150.99285814324904
				],
				[
					-416.936685406962,
					461.8350758742245
				],
				[
					-622.3600281104427,
					612.789103259418
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "ISQuedJx",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "EQMBNeF4",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "nPxFufCy",
			"type": "arrow",
			"x": 2792.551760227971,
			"y": 390.2422263043075,
			"width": 622.3600281104427,
			"height": 612.789103259418,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 2.79,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 4198,
			"version": 659,
			"versionNonce": 1786852243,
			"updated": 1774270918669,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "af",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Subnetting et Supernetting",
			"fontSize": 28,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "vBvy4udp",
			"type": "text",
			"x": 3619.595209297884,
			"y": -793.605853723542,
			"width": 371.2518615722656,
			"height": 35,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 2.09,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": null,
			"seed": 94774,
			"version": 265,
			"versionNonce": 735284517,
			"updated": 1773700344786,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "Sys4e0FB",
					"type": "arrow"
				},
				{
					"id": "OAcpKKaf",
					"type": "arrow"
				},
				{
					"id": "xZ3u6LbY",
					"type": "arrow"
				},
				{
					"id": "NyKpp3ow",
					"type": "arrow"
				},
				{
					"id": "qdE8zTya",
					"type": "arrow"
				},
				{
					"id": "QxdwKX0a",
					"type": "arrow"
				},
				{
					"id": "RROBOdTF",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Subnetting et Supernetting",
			"rawText": "Subnetting et Supernetting",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 0
			},
			"index": "ag"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					226.76299611966957,
					-282.986988364038
				],
				[
					459.5259922393387,
					-863.9469030168434
				],
				[
					686.2439883590082,
					-1146.8343858737283
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "ISQuedJx",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "vBvy4udp",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "Sys4e0FB",
			"type": "arrow",
			"x": 2927.3062209388763,
			"y": 378.32100661970406,
			"width": 686.2439883590082,
			"height": 1146.8343858737283,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 2.79,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 88874,
			"version": 612,
			"versionNonce": 689333990,
			"updated": 1779834643215,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "ah",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Configuration et dépannage d'IPv4",
			"fontSize": 28,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "xdJTd5fm",
			"type": "text",
			"x": 3639.275515650184,
			"y": 1155.247613677716,
			"width": 473.8998107910156,
			"height": 35,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 1.98,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": null,
			"seed": 48778,
			"version": 250,
			"versionNonce": 981885793,
			"updated": 1773700344786,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "VlxrxdE5",
					"type": "arrow"
				},
				{
					"id": "FvEqvmQg",
					"type": "arrow"
				},
				{
					"id": "C8uDZTKD",
					"type": "arrow"
				},
				{
					"id": "6pMmNu8Y",
					"type": "arrow"
				},
				{
					"id": "kgKU00ZO",
					"type": "arrow"
				},
				{
					"id": "X2bbVXyv",
					"type": "arrow"
				},
				{
					"id": "sGiUTXLu",
					"type": "arrow"
				},
				{
					"id": "qURzbIqv",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Configuration et dépannage d'IPv4",
			"rawText": "Configuration et dépannage d'IPv4",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 1
			},
			"index": "ai"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					233.3230982371033,
					191.78157703777984
				],
				[
					472.6461964742057,
					585.2483960856034
				],
				[
					705.9792947113083,
					777.0232175287764
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "ISQuedJx",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "xdJTd5fm",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "VlxrxdE5",
			"type": "arrow",
			"x": 2927.306220938876,
			"y": 390.7658080682007,
			"width": 705.9792947113083,
			"height": 777.0232175287764,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 2.79,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 13791,
			"version": 632,
			"versionNonce": 211921619,
			"updated": 1774270918670,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "aj",
			"moveMidPointsWithElement": false
		},
		{
			"text": "La suite de protocoles TCP/IP",
			"fontSize": 20,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "dYh5OL5V",
			"type": "text",
			"x": 1359.9248259418246,
			"y": -1215.6845132524677,
			"width": 307.6997985839844,
			"height": 25,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 1.98,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": null,
			"seed": 77405,
			"version": 234,
			"versionNonce": 801811367,
			"updated": 1773700344786,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "YMmPm68H",
					"type": "arrow"
				},
				{
					"id": "zTQfwKq6",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "La suite de protocoles TCP/IP",
			"rawText": "La suite de protocoles TCP/IP",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 0
			},
			"index": "ak"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					-33.71664749198408,
					-101.60462282382238
				],
				[
					-73.71664749198408,
					-342.92525137232803
				],
				[
					-108.5807291388769,
					-448.00920055243853
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "xXQWqKAi",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "dYh5OL5V",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "YMmPm68H",
			"type": "arrow",
			"x": 1781.341272017793,
			"y": -739.5989476058868,
			"width": 108.5807291388769,
			"height": 448.00920055243853,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 1.98,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 37860,
			"version": 441,
			"versionNonce": 1638169049,
			"updated": 1773700344825,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "al",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Les protocoles dans la suite TCP/IP",
			"fontSize": 20,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "mFVUT82r",
			"type": "text",
			"x": 1303.6648772113558,
			"y": -936.7756929525073,
			"width": 363.9597473144531,
			"height": 25,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 1.98,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": null,
			"seed": 908,
			"version": 233,
			"versionNonce": 429415088,
			"updated": 1773700344786,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "nfG92OAs",
					"type": "arrow"
				},
				{
					"id": "WXO5JIO3",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Les protocoles dans la suite TCP/IP",
			"rawText": "Les protocoles dans la suite TCP/IP",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 1
			},
			"index": "am"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					-33.52500000000009,
					-42.64837894180175
				],
				[
					-73.52500000000009,
					-144.5145973403272
				],
				[
					-107.53500000000008,
					-187.77898157611514
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "xXQWqKAi",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "mFVUT82r",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "nfG92OAs",
			"type": "arrow",
			"x": 1781.149624525809,
			"y": -728.8279864129173,
			"width": 107.53500000000008,
			"height": 187.77898157611514,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 1.98,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 15666,
			"version": 437,
			"versionNonce": 1116329657,
			"updated": 1773700344825,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "an",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Applications utilisant TCP/IP",
			"fontSize": 20,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "H60SKkzE",
			"type": "text",
			"x": 1376.324850355887,
			"y": -675.2922654066333,
			"width": 291.2997741699219,
			"height": 25,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 1.98,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": null,
			"seed": 97207,
			"version": 240,
			"versionNonce": 971426490,
			"updated": 1773700344786,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "kUKprYvB",
					"type": "arrow"
				},
				{
					"id": "7boqreBW",
					"type": "arrow"
				},
				{
					"id": "kt0o991v",
					"type": "arrow"
				},
				{
					"id": "jowOARwu",
					"type": "arrow"
				},
				{
					"id": "RjL1hGDB",
					"type": "arrow"
				},
				{
					"id": "NMIcloGM",
					"type": "arrow"
				},
				{
					"id": "VustJf7N",
					"type": "arrow"
				},
				{
					"id": "8y28H3mz",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Applications utilisant TCP/IP",
			"rawText": "Applications utilisant TCP/IP",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 2
			},
			"index": "ao"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					-33.52500000000009,
					12.085556435364111
				],
				[
					-73.52500000000009,
					40.961051809775626
				],
				[
					-107.53500000000008,
					53.229937596674745
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "xXQWqKAi",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "H60SKkzE",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "kUKprYvB",
			"type": "arrow",
			"x": 1781.149624525809,
			"y": -718.1910649036147,
			"width": 107.53500000000008,
			"height": 53.229937596674745,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 1.98,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 50561,
			"version": 434,
			"versionNonce": 477140889,
			"updated": 1773700344825,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "ap",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Qu'est-ce qu'un socket ?",
			"fontSize": 20,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "8kn8OrNt",
			"type": "text",
			"x": 1428.9448302142855,
			"y": -341.63443585549567,
			"width": 238.67979431152344,
			"height": 25,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 1.98,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": null,
			"seed": 60091,
			"version": 232,
			"versionNonce": 368700622,
			"updated": 1773700344787,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "ozI8LLoz",
					"type": "arrow"
				},
				{
					"id": "mIrrTrwW",
					"type": "arrow"
				},
				{
					"type": "arrow",
					"id": "34RUzl3T"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Qu'est-ce qu'un socket ?",
			"rawText": "Qu'est-ce qu'un socket ?",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 3
			},
			"index": "aq"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					-33.52500000000009,
					81.92709955776198
				],
				[
					-73.52500000000009,
					277.63150970774234
				],
				[
					-107.76568927707604,
					361.3451769185246
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "xXQWqKAi",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "8kn8OrNt",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "ozI8LLoz",
			"type": "arrow",
			"x": 1781.149624525809,
			"y": -704.6181506382281,
			"width": 107.76568927707604,
			"height": 361.3451769185246,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 1.98,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 76045,
			"version": 432,
			"versionNonce": 294403193,
			"updated": 1773700344826,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "ar",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Un socket est une combinaison d'une adresse IP, d'un\nprotocole de transport et d'un port.",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "xhXbOQ1U",
			"type": "text",
			"x": 891.9448302142855,
			"y": -537.7922654066333,
			"width": 417,
			"height": 40,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": null,
			"seed": 54091,
			"version": 230,
			"versionNonce": 316885445,
			"updated": 1773700344787,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "mIrrTrwW",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Un socket est une combinaison d'une adresse IP, d'un protocole de transport et d'un port.",
			"rawText": "Un socket est une combinaison d'une adresse IP, d'un protocole de transport et d'un port.",
			"lineHeight": 1.25,
			"autoResize": false,
			"customData": {
				"mindmapOrder": 0
			},
			"index": "b0p"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					-34.00999999999999,
					-40.079789928922764
				],
				[
					-74.00999999999999,
					-134.40870470449158
				],
				[
					-108.42499999999973,
					-174.94212713662114
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "8kn8OrNt",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "xhXbOQ1U",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "mIrrTrwW",
			"type": "arrow",
			"x": 1422.9548302142855,
			"y": -336.2191033143573,
			"width": 108.42499999999973,
			"height": 174.94212713662114,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 2843,
			"version": 430,
			"versionNonce": 832587097,
			"updated": 1773700344826,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "b0q",
			"moveMidPointsWithElement": false
		},
		{
			"text": "IPv4 Addressing",
			"fontSize": 20,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "5F9oW0l1",
			"type": "text",
			"x": 1497.3830144661606,
			"y": 264.7532190754092,
			"width": 159.5798797607422,
			"height": 25,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 1.98,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": null,
			"seed": 81167,
			"version": 236,
			"versionNonce": 275699152,
			"updated": 1773700344787,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "qmbxUtKW",
					"type": "arrow"
				},
				{
					"id": "J3Wuun3G",
					"type": "arrow"
				},
				{
					"id": "F9gDnryQ",
					"type": "arrow"
				},
				{
					"id": "wRxqHrNZ",
					"type": "arrow"
				},
				{
					"id": "XE6iSuf7",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "IPv4 Addressing",
			"rawText": "IPv4 Addressing",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 0
			},
			"index": "b18"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					-35.353332171491274,
					-161.20016833512992
				],
				[
					-75.35333217149127,
					-526.3227643194352
				],
				[
					-111.60653691606967,
					-691.715018272931
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "EQMBNeF4",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "5F9oW0l1",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "qmbxUtKW",
			"type": "arrow",
			"x": 1772.316226398394,
			"y": 986.1372813869971,
			"width": 111.60653691606967,
			"height": 691.715018272931,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 1.98,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 36134,
			"version": 440,
			"versionNonce": 1207972409,
			"updated": 1773700344827,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "b19",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Public and Private IPv4",
			"fontSize": 20,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "08TCUOy0",
			"type": "text",
			"x": 1425.58305719077,
			"y": 813.0677241927422,
			"width": 231.3798370361328,
			"height": 25,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 1.98,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": null,
			"seed": 1109,
			"version": 228,
			"versionNonce": 853756512,
			"updated": 1773700344787,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "kIfacWHM",
					"type": "arrow"
				},
				{
					"id": "97BbEM4h",
					"type": "arrow"
				},
				{
					"id": "aJBRP2PK",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Public and Private IPv4",
			"rawText": "Public and Private IPv4",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 1,
				"isFolded": false
			},
			"index": "b1A"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					-33.955000000000155,
					-38.574735227641895
				],
				[
					-73.95500000000015,
					-129.54007865328072
				],
				[
					-107.96500000000037,
					-168.1872392178219
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "EQMBNeF4",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "08TCUOy0",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "kIfacWHM",
			"type": "arrow",
			"x": 1770.917894226903,
			"y": 1000.5904745588423,
			"width": 107.96500000000037,
			"height": 168.1872392178219,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 1.98,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 23951,
			"version": 427,
			"versionNonce": 1771012889,
			"updated": 1773700344828,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "b1B",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Comment la notation décimale pointée est liée aux\nnombres binaires",
			"fontSize": 20,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "VzktvQVf",
			"type": "text",
			"x": 1169.9628942269028,
			"y": 1176.7995525704803,
			"width": 487,
			"height": 50,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 1.98,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": null,
			"seed": 83664,
			"version": 226,
			"versionNonce": 711074067,
			"updated": 1773700344787,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "xFlKMS1Z",
					"type": "arrow"
				},
				{
					"id": "0oZOn2oZ",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Comment la notation décimale pointée est liée aux nombres binaires",
			"rawText": "Comment la notation décimale pointée est liée aux nombres binaires",
			"lineHeight": 1.25,
			"autoResize": false,
			"customData": {
				"mindmapOrder": 2
			},
			"index": "b1C"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					-33.955000000000155,
					41.19150260564959
				],
				[
					-73.95500000000015,
					138.34207336887982
				],
				[
					-107.96500000000015,
					179.59723285792074
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "EQMBNeF4",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "VzktvQVf",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "xFlKMS1Z",
			"type": "arrow",
			"x": 1770.917894226903,
			"y": 1014.8821938199853,
			"width": 107.96500000000015,
			"height": 179.59723285792074,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 1.98,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 92635,
			"version": 426,
			"versionNonce": 1119991801,
			"updated": 1773700344828,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "b1D",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Implémentations IPv4 simples",
			"fontSize": 20,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "Q8FPdmzE",
			"type": "text",
			"x": 1371.2230870979965,
			"y": 1580.736573040167,
			"width": 285.73980712890625,
			"height": 25,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 1.98,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": null,
			"seed": 74634,
			"version": 223,
			"versionNonce": 950603440,
			"updated": 1773700344787,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "87Jc9bKR",
					"type": "arrow"
				},
				{
					"id": "HrYjohD8",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Implémentations IPv4 simples",
			"rawText": "Implémentations IPv4 simples",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 3
			},
			"index": "b1G"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					-34.54491467227854,
					126.33670578549965
				],
				[
					-74.54491467227854,
					419.2057867835733
				],
				[
					-110.06918671449239,
					549.1646759796113
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "EQMBNeF4",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "Q8FPdmzE",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "87Jc9bKR",
			"type": "arrow",
			"x": 1771.5078088991813,
			"y": 1027.596245757557,
			"width": 110.06918671449239,
			"height": 549.1646759796113,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 1.98,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 35935,
			"version": 437,
			"versionNonce": 630870233,
			"updated": 1773700344828,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "b1H",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Implémentations IPv4 plus complexes",
			"fontSize": 20,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "vUNQSJeX",
			"type": "text",
			"x": 1297.2631261604965,
			"y": 1934.7499366310396,
			"width": 359.69976806640625,
			"height": 25,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 1.98,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": null,
			"seed": 23010,
			"version": 222,
			"versionNonce": 166772618,
			"updated": 1773700344787,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "Foo3VWjm",
					"type": "arrow"
				},
				{
					"id": "5qaaiqv2",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Implémentations IPv4 plus complexes",
			"rawText": "Implémentations IPv4 plus complexes",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 4
			},
			"index": "b1I"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					-36.24983490236377,
					212.7011768001356
				],
				[
					-76.24983490236377,
					682.5769395936455
				],
				[
					-113.27032904866269,
					899.8220706502243
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "EQMBNeF4",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "vUNQSJeX",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "Foo3VWjm",
			"type": "arrow",
			"x": 1773.2127291292666,
			"y": 1029.7351156406392,
			"width": 113.27032904866269,
			"height": 899.8220706502243,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 1.98,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 50463,
			"version": 439,
			"versionNonce": 1470942649,
			"updated": 1773700344828,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "b1J",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Chaque ordinateur connecté au réseau doit se voir attribuer\nune adresse IPv4 unique.",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "I3fJuZuA",
			"type": "text",
			"x": 905.3830144661606,
			"y": -106.06128604192372,
			"width": 472,
			"height": 40,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": null,
			"seed": 16457,
			"version": 220,
			"versionNonce": 824322368,
			"updated": 1773700344787,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "J3Wuun3G",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Chaque ordinateur connecté au réseau doit se voir attribuer une adresse IPv4 unique.",
			"rawText": "Chaque ordinateur connecté au réseau doit se voir attribuer une adresse IPv4 unique.",
			"lineHeight": 1.25,
			"autoResize": false,
			"customData": {
				"mindmapOrder": 0
			},
			"index": "b1K"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					-34.08804549043134,
					-77.37343436063506
				],
				[
					-74.08804549043134,
					-259.03068691930156
				],
				[
					-108.50304549043153,
					-337.0818244121416
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "5F9oW0l1",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "I3fJuZuA",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "J3Wuun3G",
			"type": "arrow",
			"x": 1491.471059956592,
			"y": 263.79802715671104,
			"width": 108.50304549043153,
			"height": 337.0818244121416,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 33017,
			"version": 422,
			"versionNonce": 538750617,
			"updated": 1773700344828,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "b1L",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Les communications réseau d'un ordinateur sont dirigées vers\nson adresses IPv4",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "mlzMAhqR",
			"type": "text",
			"x": 901.3830144661606,
			"y": -56.06128604192372,
			"width": 476,
			"height": 40,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": null,
			"seed": 25512,
			"version": 218,
			"versionNonce": 900509716,
			"updated": 1773700344787,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "F9gDnryQ",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Les communications réseau d'un ordinateur sont dirigées vers son adresses IPv4",
			"rawText": "Les communications réseau d'un ordinateur sont dirigées vers son adresses IPv4",
			"lineHeight": 1.25,
			"autoResize": false,
			"customData": {
				"mindmapOrder": 1
			},
			"index": "b1M"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					-34.00999999999999,
					-66.57448025011988
				],
				[
					-74.00999999999999,
					-223.23173280878635
				],
				[
					-108.42499999999995,
					-290.5401860844698
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "5F9oW0l1",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "mlzMAhqR",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "F9gDnryQ",
			"type": "arrow",
			"x": 1491.3930144661606,
			"y": 265.49907304619586,
			"width": 108.42499999999995,
			"height": 290.5401860844698,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 79292,
			"version": 413,
			"versionNonce": 362640249,
			"updated": 1773700344828,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "b1N",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Chaque adresse IPv4 contient",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "k0xkMBms",
			"type": "text",
			"x": 1141.7832219856919,
			"y": 8.938713958076278,
			"width": 235.59979248046875,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": null,
			"seed": 55347,
			"version": 219,
			"versionNonce": 769027382,
			"updated": 1773700344787,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "wRxqHrNZ",
					"type": "arrow"
				},
				{
					"id": "QF3NeKaP",
					"type": "arrow"
				},
				{
					"id": "yNALKsG8",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Chaque adresse IPv4 contient",
			"rawText": "Chaque adresse IPv4 contient",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 2
			},
			"index": "b1O"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					-34.00999999999999,
					-54.8882049861235
				],
				[
					-74.00999999999999,
					-184.04545754478997
				],
				[
					-108.42499999999973,
					-239.57286676464804
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "5F9oW0l1",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "k0xkMBms",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "wRxqHrNZ",
			"type": "arrow",
			"x": 1491.3930144661606,
			"y": 267.5627977821995,
			"width": 108.42499999999973,
			"height": 239.57286676464804,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 95504,
			"version": 410,
			"versionNonce": 745708633,
			"updated": 1773700344829,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "b1P",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Un identifiant de réseau (Network ID)",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "XVZd2HgW",
			"type": "text",
			"x": 721.4954412239731,
			"y": -6.061286041923722,
			"width": 300.28778076171875,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": null,
			"seed": 2822,
			"version": 217,
			"versionNonce": 285700338,
			"updated": 1773700344788,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "QF3NeKaP",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Un identifiant de réseau (Network ID)",
			"rawText": "Un identifiant de réseau (Network ID)",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 0
			},
			"index": "b1Q"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					-34.41500000000019,
					-3.226226754115583
				],
				[
					-74.41500000000019,
					-10.726226754115583
				],
				[
					-108.83000000000015,
					-13.948493235988414
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "k0xkMBms",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "XVZd2HgW",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "QF3NeKaP",
			"type": "arrow",
			"x": 1136.198221985692,
			"y": 18.41494071219186,
			"width": 108.83000000000015,
			"height": 13.948493235988414,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 79523,
			"version": 408,
			"versionNonce": 74426681,
			"updated": 1773700344829,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "b1R",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Un identifiant d'hôte (Host ID)",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "EqeOfr5o",
			"type": "text",
			"x": 774.7594182747544,
			"y": 23.938713958076278,
			"width": 247.0238037109375,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": null,
			"seed": 53530,
			"version": 216,
			"versionNonce": 841017451,
			"updated": 1773700344788,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "yNALKsG8",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Un identifiant d'hôte (Host ID)",
			"rawText": "Un identifiant d'hôte (Host ID)",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 1
			},
			"index": "b1S"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					-34.41500000000019,
					3.2227872799640522
				],
				[
					-74.41500000000019,
					10.722787279964052
				],
				[
					-108.83000000000015,
					13.948921949820473
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "k0xkMBms",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "EqeOfr5o",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "yNALKsG8",
			"type": "arrow",
			"x": 1136.198221985692,
			"y": 19.465926678112226,
			"width": 108.83000000000015,
			"height": 13.948921949820473,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 26481,
			"version": 408,
			"versionNonce": 1995971097,
			"updated": 1773700344829,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "b1T",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Le masque de sous-réseau indique quelle partie de l'adresse\nIPv4 correspond à l'ID réseau (255) et quelle partie\ncorrespond à l'ID hôte (0)",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "MTlg6Iph",
			"type": "text",
			"x": 918.3830144661606,
			"y": 334.7532190754092,
			"width": 459,
			"height": 60,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": null,
			"seed": 52794,
			"version": 219,
			"versionNonce": 164971609,
			"updated": 1773700344788,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "XE6iSuf7",
					"type": "arrow"
				},
				{
					"id": "a4yfo3YM",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Le masque de sous-réseau indique quelle partie de l'adresse IPv4 correspond à l'ID réseau (255) et quelle partie correspond à l'ID hôte (0)",
			"rawText": "Le masque de sous-réseau indique quelle partie de l'adresse IPv4 correspond à l'ID réseau (255) et quelle partie correspond à l'ID hôte (0)",
			"lineHeight": 1.25,
			"autoResize": false,
			"customData": {
				"mindmapOrder": 3
			},
			"index": "b1U"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					-34.00999999999999,
					18.589676779037234
				],
				[
					-74.00999999999999,
					62.339676779037234
				],
				[
					-108.42499999999995,
					81.1439642341823
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "5F9oW0l1",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "MTlg6Iph",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "XE6iSuf7",
			"type": "arrow",
			"x": 1491.3930144661606,
			"y": 280.538542296372,
			"width": 108.42499999999995,
			"height": 81.1439642341823,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 42883,
			"version": 402,
			"versionNonce": 1694461689,
			"updated": 1773700344829,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "b1V",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Une configuration IPv4 permet d'identifier un ordinateur\nauprès des autres ordinateurs d'un réseau.",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "XOcZ3OrY",
			"type": "text",
			"x": 358.3830144661606,
			"y": 344.7532190754092,
			"width": 440,
			"height": 40,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": null,
			"seed": 57372,
			"version": 210,
			"versionNonce": 609962166,
			"updated": 1773700344788,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "a4yfo3YM",
					"type": "arrow"
				},
				{
					"id": "FFTbj4YZ",
					"type": "arrow"
				},
				{
					"id": "sZgbEpDM",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Une configuration IPv4 permet d'identifier un ordinateur auprès des autres ordinateurs d'un réseau.",
			"rawText": "Une configuration IPv4 permet d'identifier un ordinateur auprès des autres ordinateurs d'un réseau.",
			"lineHeight": 1.25,
			"autoResize": false,
			"customData": {
				"mindmapOrder": 0
			},
			"index": "b2V"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					-34.41500000000008,
					-0.0051563331077773
				],
				[
					-74.41500000000008,
					-0.0051563331077773
				],
				[
					-109.23500000000013,
					-0.0016781590991286066
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "MTlg6Iph",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "XOcZ3OrY",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "a4yfo3YM",
			"type": "arrow",
			"x": 912.7980144661607,
			"y": 364.758375408517,
			"width": 109.23500000000013,
			"height": 0.0051563331077773,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 35797,
			"version": 392,
			"versionNonce": 1158227929,
			"updated": 1773700344829,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "b2W",
			"moveMidPointsWithElement": false
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					-34.00999999999999,
					-19.12168969138827
				],
				[
					-74.00999999999999,
					-64.12168969138827
				],
				[
					-108.42499999999995,
					-83.47625886047842
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "08TCUOy0",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "SBY6noF5",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "97BbEM4h",
			"type": "arrow",
			"x": 1419.59305719077,
			"y": 822.1894138841304,
			"width": 108.42499999999995,
			"height": 83.47625886047842,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 87254,
			"version": 394,
			"versionNonce": 1898497209,
			"updated": 1773700344829,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "b3T",
			"moveMidPointsWithElement": false
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					-34.00999999999999,
					13.275351503331308
				],
				[
					-74.00999999999999,
					44.52535150333131
				],
				[
					-108.42499999999995,
					57.968530763891636
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "08TCUOy0",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "uJCKnOd4",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "aJBRP2PK",
			"type": "arrow",
			"x": 1419.59305719077,
			"y": 827.9173726894109,
			"width": 108.42499999999995,
			"height": 57.968530763891636,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 52875,
			"version": 389,
			"versionNonce": 889308569,
			"updated": 1773700344830,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "b3V",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Requis pour les appareils et les hôtes qui se connectent\ndirectement à Internet",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "B3LMUeJH",
			"type": "text",
			"x": 705.1991002815903,
			"y": 685.5677241927422,
			"width": 436,
			"height": 40,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": null,
			"seed": 30987,
			"version": 205,
			"versionNonce": 764262280,
			"updated": 1773700344788,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "75C3VkNx",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Requis pour les appareils et les hôtes qui se connectent directement à Internet",
			"rawText": "Requis pour les appareils et les hôtes qui se connectent directement à Internet",
			"lineHeight": 1.25,
			"autoResize": false,
			"customData": {
				"mindmapOrder": 0
			},
			"index": "b3W"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					-34.414999999999964,
					-6.453817135145982
				],
				[
					-74.41499999999996,
					-21.453817135145982
				],
				[
					-109.2349999999999,
					-27.971980337255673
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "SBY6noF5",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "B3LMUeJH",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "75C3VkNx",
			"type": "arrow",
			"x": 1255.6141002815903,
			"y": 734.5215413278881,
			"width": 109.2349999999999,
			"height": 27.971980337255673,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 80371,
			"version": 383,
			"versionNonce": 466070137,
			"updated": 1773700344830,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "b3X",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Doit être globalement unique",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "DJfFFdpY",
			"type": "text",
			"x": 918.7353093880356,
			"y": 735.5677241927422,
			"width": 222.4637908935547,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": null,
			"seed": 59499,
			"version": 204,
			"versionNonce": 943072904,
			"updated": 1773700344788,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "jluVvAoK",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Doit être globalement unique",
			"rawText": "Doit être globalement unique",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 1
			},
			"index": "b3Y"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					-34.414999999999964,
					2.1489782995995483
				],
				[
					-74.41499999999996,
					7.148978299599548
				],
				[
					-109.2349999999999,
					9.325758662570706
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "SBY6noF5",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "DJfFFdpY",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "jluVvAoK",
			"type": "arrow",
			"x": 1255.6141002815903,
			"y": 735.9187458931426,
			"width": 109.2349999999999,
			"height": 9.325758662570706,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 13720,
			"version": 380,
			"versionNonce": 2117989209,
			"updated": 1773700344830,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "b3Z",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Doit être attribué par l'IANA ou un RIR",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "DNit6zVh",
			"type": "text",
			"x": 826.351382996434,
			"y": 765.5677241927422,
			"width": 314.84771728515625,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": null,
			"seed": 89623,
			"version": 203,
			"versionNonce": 282682366,
			"updated": 1773700344788,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "Xi90EJtV",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Doit être attribué par l'IANA ou un RIR",
			"rawText": "Doit être attribué par l'IANA ou un RIR",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 2
			},
			"index": "b3a"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					-34.414999999999964,
					8.601074875658583
				],
				[
					-74.41499999999996,
					28.601074875658583
				],
				[
					-109.23500000000013,
					37.30096802191429
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "SBY6noF5",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "DNit6zVh",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "Xi90EJtV",
			"type": "arrow",
			"x": 1255.6141002815903,
			"y": 736.9666493170836,
			"width": 109.23500000000013,
			"height": 37.30096802191429,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 24389,
			"version": 380,
			"versionNonce": 1354244153,
			"updated": 1773700344830,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "b3b",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Non routable sur internet",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "FWVjCbG3",
			"type": "text",
			"x": 931.3432500618637,
			"y": 840.5677241927422,
			"width": 197.67984008789062,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": null,
			"seed": 83589,
			"version": 205,
			"versionNonce": 76018430,
			"updated": 1773700344788,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "M63ghJSJ",
					"type": "arrow"
				},
				{
					"id": "AMNrF3sP",
					"type": "arrow"
				},
				{
					"id": "7nx39uQb",
					"type": "arrow"
				},
				{
					"id": "e4KM673j",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Non routable sur internet",
			"rawText": "Non routable sur internet",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 0
			},
			"index": "b3c"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					-34.414999999999964,
					-8.066595759024267
				],
				[
					-74.41499999999996,
					-26.816595759024267
				],
				[
					-109.2349999999999,
					-34.97176197913859
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "uJCKnOd4",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "FWVjCbG3",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "M63ghJSJ",
			"type": "arrow",
			"x": 1243.4380901497543,
			"y": 886.7593199517664,
			"width": 109.2349999999999,
			"height": 34.97176197913859,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 421,
			"version": 378,
			"versionNonce": 823767321,
			"updated": 1773700344830,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "b3d",
			"moveMidPointsWithElement": false
		},
		{
			"text": "10.0.0.0/8",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "aSqPAPgE",
			"type": "text",
			"x": 731.6313359993637,
			"y": 810.5677241927422,
			"width": 79.7119140625,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": null,
			"seed": 94205,
			"version": 201,
			"versionNonce": 301298454,
			"updated": 1773700344788,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "AMNrF3sP",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "10.0.0.0/8",
			"rawText": "10.0.0.0/8",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 0
			},
			"index": "b3e"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					-34.82000000000005,
					-6.527265228133615
				],
				[
					-74.82000000000005,
					-21.527265228133615
				],
				[
					-109.6400000000001,
					-28.052973786334178
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "FWVjCbG3",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "aSqPAPgE",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "AMNrF3sP",
			"type": "arrow",
			"x": 926.1632500618638,
			"y": 849.5949894208758,
			"width": 109.6400000000001,
			"height": 28.052973786334178,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 23706,
			"version": 374,
			"versionNonce": 886449657,
			"updated": 1773700344830,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "b3f",
			"moveMidPointsWithElement": false
		},
		{
			"text": "172.16.0.0/12",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "CCTiAsVn",
			"type": "text",
			"x": 706.5433690804184,
			"y": 840.5677241927422,
			"width": 104.79988098144531,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": null,
			"seed": 7029,
			"version": 200,
			"versionNonce": 211529478,
			"updated": 1773700344788,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "7nx39uQb",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "172.16.0.0/12",
			"rawText": "172.16.0.0/12",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 1
			},
			"index": "b3g"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					-34.82000000000005,
					-0.0017401400235712572
				],
				[
					-74.82000000000005,
					-0.0017401400235712572
				],
				[
					-109.63999999999999,
					4.0395445921603823e-7
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "FWVjCbG3",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "CCTiAsVn",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "7nx39uQb",
			"type": "arrow",
			"x": 926.1632500618638,
			"y": 850.5694643327657,
			"width": 109.63999999999999,
			"height": 0.0017405439780304732,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 29809,
			"version": 371,
			"versionNonce": 1995505369,
			"updated": 1773700344830,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "b3h",
			"moveMidPointsWithElement": false
		},
		{
			"text": "192.168.0.0/16",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "Jov742qD",
			"type": "text",
			"x": 696.1913793343247,
			"y": 870.5677241927422,
			"width": 115.15187072753906,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": null,
			"seed": 54292,
			"version": 199,
			"versionNonce": 289286414,
			"updated": 1773700344788,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "e4KM673j",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "192.168.0.0/16",
			"rawText": "192.168.0.0/16",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 2
			},
			"index": "b3i"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					-34.82000000000005,
					6.5237849480868135
				],
				[
					-74.82000000000005,
					21.523784948086814
				],
				[
					-109.63999999999999,
					28.052396493504943
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "FWVjCbG3",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "Jov742qD",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "e4KM673j",
			"type": "arrow",
			"x": 926.1632500618638,
			"y": 851.5439392446553,
			"width": 109.63999999999999,
			"height": 28.052396493504943,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 57592,
			"version": 369,
			"versionNonce": 1711127481,
			"updated": 1773700344831,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "b3j",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Peut être attribué localement par une organisation",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "kDaQZ50w",
			"type": "text",
			"x": 733.0554387825669,
			"y": 915.5677241927422,
			"width": 395.9676513671875,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": null,
			"seed": 28328,
			"version": 198,
			"versionNonce": 732670213,
			"updated": 1773700344788,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "3nNFWLry",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Peut être attribué localement par une organisation",
			"rawText": "Peut être attribué localement par une organisation",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 1
			},
			"index": "b3k"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					-34.414999999999964,
					8.06315474558346
				],
				[
					-74.41499999999996,
					26.81315474558346
				],
				[
					-109.2349999999999,
					34.967760845020734
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "uJCKnOd4",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "kDaQZ50w",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "3nNFWLry",
			"type": "arrow",
			"x": 1243.4380901497543,
			"y": 889.3795694471587,
			"width": 109.2349999999999,
			"height": 34.967760845020734,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 55192,
			"version": 369,
			"versionNonce": 1377819801,
			"updated": 1773700344831,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "b3l",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Doit être traduit pour accéder à Internet",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "Lu9EFNjS",
			"type": "text",
			"x": 799.7753789681137,
			"y": 945.5677241927422,
			"width": 329.2477111816406,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": null,
			"seed": 29551,
			"version": 197,
			"versionNonce": 107648252,
			"updated": 1773700344788,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "RRQmzC63",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Doit être traduit pour accéder à Internet",
			"rawText": "Doit être traduit pour accéder à Internet",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 2
			},
			"index": "b3m"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					-34.414999999999964,
					14.51505494742662
				],
				[
					-74.41499999999996,
					48.26505494742662
				],
				[
					-109.23499999999967,
					62.944400595036086
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "uJCKnOd4",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "Lu9EFNjS",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "RRQmzC63",
			"type": "arrow",
			"x": 1243.4380901497543,
			"y": 890.4276692453155,
			"width": 109.23499999999967,
			"height": 62.944400595036086,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 88321,
			"version": 371,
			"versionNonce": 990568825,
			"updated": 1773700344831,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "b3n",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Public",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "SBY6noF5",
			"type": "text",
			"x": 1261.1991002815903,
			"y": 725.5677241927422,
			"width": 44.38395690917969,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": null,
			"seed": 50073,
			"version": 212,
			"versionNonce": 942294127,
			"updated": 1773700344788,
			"isDeleted": false,
			"groupIds": [
				"e0-Fz5mzJO_IZJ9elFqeM"
			],
			"boundElements": [
				{
					"id": "97BbEM4h",
					"type": "arrow"
				},
				{
					"id": "75C3VkNx",
					"type": "arrow"
				},
				{
					"id": "jluVvAoK",
					"type": "arrow"
				},
				{
					"id": "Xi90EJtV",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Public",
			"rawText": "Public",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 0,
				"isFolded": false
			},
			"index": "b3nV"
		},
		{
			"id": "2NRMayoD",
			"type": "image",
			"x": 1255.2327083505752,
			"y": 669.21726683344,
			"width": 53.700210504494954,
			"height": 54.610383563893166,
			"angle": 0,
			"strokeColor": "transparent",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": null,
			"seed": 58451,
			"version": 506,
			"versionNonce": 827690813,
			"updated": 1773700344788,
			"isDeleted": false,
			"groupIds": [
				"e0-Fz5mzJO_IZJ9elFqeM"
			],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"fileId": "66edfca77087e519267a87cf2527628fab2e29d2",
			"scale": [
				1,
				1
			],
			"crop": null,
			"index": "b3o",
			"customData": {},
			"status": "pending"
		},
		{
			"text": "Private",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "uJCKnOd4",
			"type": "text",
			"x": 1249.0230901497544,
			"y": 878.0677241927422,
			"width": 56.559967041015625,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": null,
			"seed": 84684,
			"version": 211,
			"versionNonce": 456127326,
			"updated": 1773700344788,
			"isDeleted": false,
			"groupIds": [
				"1gCd7RMcF2nLqOgvPVL9v"
			],
			"boundElements": [
				{
					"id": "aJBRP2PK",
					"type": "arrow"
				},
				{
					"id": "M63ghJSJ",
					"type": "arrow"
				},
				{
					"id": "3nNFWLry",
					"type": "arrow"
				},
				{
					"id": "RRQmzC63",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Private",
			"rawText": "Private",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 1,
				"isFolded": false
			},
			"index": "b3p"
		},
		{
			"id": "sOEpte2a",
			"type": "image",
			"x": 1245.6456857320973,
			"y": 812.9333423181901,
			"width": 57.088760510793335,
			"height": 55.75074268632162,
			"angle": 0,
			"strokeColor": "transparent",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": null,
			"seed": 65444,
			"version": 636,
			"versionNonce": 206742713,
			"updated": 1773700344789,
			"isDeleted": false,
			"groupIds": [
				"1gCd7RMcF2nLqOgvPVL9v"
			],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"fileId": "c09f100ffa94f99f9a36e057327f596cf928a82b",
			"scale": [
				1,
				1
			],
			"crop": null,
			"index": "b3q",
			"customData": {},
			"status": "pending"
		},
		{
			"text": "La notation décimale pointée est basée sur le système de\nnombres décimaux, mais les ordinateurs utilisent les adresses\nIP en binaire",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "0CM0qiwB",
			"type": "text",
			"x": 575.9628942269028,
			"y": 1171.7995525704803,
			"width": 474,
			"height": 60,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": null,
			"seed": 66492,
			"version": 181,
			"versionNonce": 252919554,
			"updated": 1773700344789,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "0oZOn2oZ",
					"type": "arrow"
				},
				{
					"id": "DbqtNwdH",
					"type": "arrow"
				},
				{
					"id": "35N7qGTZ",
					"type": "arrow"
				},
				{
					"id": "IsbELg8q",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "La notation décimale pointée est basée sur le système de nombres décimaux, mais les ordinateurs utilisent les adresses IP en binaire",
			"rawText": "La notation décimale pointée est basée sur le système de nombres décimaux, mais les ordinateurs utilisent les adresses IP en binaire",
			"lineHeight": 1.25,
			"autoResize": false,
			"customData": {
				"mindmapOrder": 0,
				"isFolded": false
			},
			"index": "b3r"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					-34.00999999999999,
					-0.004246080397251717
				],
				[
					-74.00999999999999,
					-0.004246080397251717
				],
				[
					-108.42499999999995,
					0.0009100595771087683
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "VzktvQVf",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "0CM0qiwB",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "0oZOn2oZ",
			"type": "arrow",
			"x": 1163.9728942269028,
			"y": 1201.8037986508775,
			"width": 108.42499999999995,
			"height": 0.005156139974360485,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 42496,
			"version": 338,
			"versionNonce": 1577208409,
			"updated": 1773700344831,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "b3s",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Dans un octet de 8 bits, chaque position de bit possède une\nvaleur décimale :",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "YqygUsta",
			"type": "text",
			"x": -20.03710577309721,
			"y": 1025.5677241927422,
			"width": 476,
			"height": 40,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": null,
			"seed": 45909,
			"version": 180,
			"versionNonce": 214286456,
			"updated": 1773700344789,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "DbqtNwdH",
					"type": "arrow"
				},
				{
					"id": "bTAbT1v3",
					"type": "arrow"
				},
				{
					"id": "CMjuGVyc",
					"type": "arrow"
				},
				{
					"id": "yJ8wULYH",
					"type": "arrow"
				},
				{
					"id": "GGb3WMG9",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Dans un octet de 8 bits, chaque position de bit possède une valeur décimale :",
			"rawText": "Dans un octet de 8 bits, chaque position de bit possède une valeur décimale :",
			"lineHeight": 1.25,
			"autoResize": false,
			"customData": {
				"mindmapOrder": 0
			},
			"index": "b3t"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					-34.414999999999964,
					-33.56987178705651
				],
				[
					-74.41499999999996,
					-111.68578597592557
				],
				[
					-109.23499999999996,
					-145.64184791292587
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "0CM0qiwB",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "YqygUsta",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "DbqtNwdH",
			"type": "arrow",
			"x": 570.3778942269028,
			"y": 1196.3114672631023,
			"width": 109.23499999999996,
			"height": 145.64184791292587,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 11624,
			"version": 336,
			"versionNonce": 64591673,
			"updated": 1773700344831,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "b3u",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Un bit réglé à 0 a toujours une valeur de 0",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "HNlpWgSi",
			"type": "text",
			"x": -476.1328088980972,
			"y": 990.5677241927422,
			"width": 336.095703125,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": null,
			"seed": 85910,
			"version": 174,
			"versionNonce": 381459598,
			"updated": 1773700344789,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "bTAbT1v3",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Un bit réglé à 0 a toujours une valeur de 0",
			"rawText": "Un bit réglé à 0 a toujours une valeur de 0",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 0
			},
			"index": "b3v"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					-34.81999999999999,
					-9.784962894155797
				],
				[
					-74.82,
					-32.2849628941558
				],
				[
					-109.63999999999996,
					-42.06812669586418
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "YqygUsta",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "HNlpWgSi",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "bTAbT1v3",
			"type": "arrow",
			"x": -25.217105773097217,
			"y": 1044.102687086898,
			"width": 109.63999999999996,
			"height": 42.06812669586418,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 82980,
			"version": 333,
			"versionNonce": 250890265,
			"updated": 1773700344832,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "b3w",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Un bit réglé à 1 peut être converti en valeur décimale",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "wZ6LNPij",
			"type": "text",
			"x": -552.0527307730972,
			"y": 1020.5677241927422,
			"width": 412.015625,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": null,
			"seed": 8814,
			"version": 173,
			"versionNonce": 910184555,
			"updated": 1773700344789,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "CMjuGVyc",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Un bit réglé à 1 peut être converti en valeur décimale",
			"rawText": "Un bit réglé à 1 peut être converti en valeur décimale",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 1
			},
			"index": "b3x"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					-34.81999999999999,
					-3.263972872282011
				],
				[
					-74.82,
					-10.763972872282011
				],
				[
					-109.63999999999996,
					-14.023249689844533
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "YqygUsta",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "wZ6LNPij",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "CMjuGVyc",
			"type": "arrow",
			"x": -25.217105773097217,
			"y": 1045.0816970650242,
			"width": 109.63999999999996,
			"height": 14.023249689844533,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 3020,
			"version": 331,
			"versionNonce": 1229315321,
			"updated": 1773700344832,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "b3y",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Le bit de poids faible représente la valeur décimale 1",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "wnGl7lO4",
			"type": "text",
			"x": -545.924740050441,
			"y": 1050.5677241927422,
			"width": 405.88763427734375,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": null,
			"seed": 40860,
			"version": 198,
			"versionNonce": 51797596,
			"updated": 1773700344789,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "yJ8wULYH",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Le bit de poids faible représente la valeur décimale 1",
			"rawText": "Le bit de poids faible représente la valeur décimale 1",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 2
			},
			"index": "b3z"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					-34.81999999999999,
					3.257017149592002
				],
				[
					-74.82,
					10.757017149592002
				],
				[
					-109.63999999999996,
					14.019822318913839
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "YqygUsta",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "wnGl7lO4",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "yJ8wULYH",
			"type": "arrow",
			"x": -25.217105773097217,
			"y": 1046.0607070431502,
			"width": 109.63999999999996,
			"height": 14.019822318913839,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 56812,
			"version": 355,
			"versionNonce": 1917965785,
			"updated": 1773700344832,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "b40",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Le bit de poids fort représenter la valeur décimale 128",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "UEb2NFC7",
			"type": "text",
			"x": -565.2206995230972,
			"y": 1080.5677241927422,
			"width": 425.18359375,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": null,
			"seed": 2413,
			"version": 171,
			"versionNonce": 86190971,
			"updated": 1773700344789,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "GGb3WMG9",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Le bit de poids fort représenter la valeur décimale 128",
			"rawText": "Le bit de poids fort représenter la valeur décimale 128",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 3
			},
			"index": "b41"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					-34.81999999999999,
					9.778007171466015
				],
				[
					-74.82,
					32.278007171466015
				],
				[
					-109.63999999999999,
					42.062472685940065
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "YqygUsta",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "UEb2NFC7",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "GGb3WMG9",
			"type": "arrow",
			"x": -25.217105773097217,
			"y": 1047.0397170212761,
			"width": 109.63999999999999,
			"height": 42.062472685940065,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 52743,
			"version": 328,
			"versionNonce": 220967609,
			"updated": 1773700344832,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "b42",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Si tous les bits d'un octet sont réglés à 1, alors la valeur\ndécimale de l'octet est 255, qui est la valeur maximale possible\npour un octet :",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "NwB0Vg1R",
			"type": "text",
			"x": -31.03710577309721,
			"y": 1125.5677241927422,
			"width": 487,
			"height": 60,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": null,
			"seed": 81295,
			"version": 171,
			"versionNonce": 801739273,
			"updated": 1773700344789,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "35N7qGTZ",
					"type": "arrow"
				},
				{
					"id": "rILNDofn",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Si tous les bits d'un octet sont réglés à 1, alors la valeur décimale de l'octet est 255, qui est la valeur maximale possible pour un octet :",
			"rawText": "Si tous les bits d'un octet sont réglés à 1, alors la valeur décimale de l'octet est 255, qui est la valeur maximale possible pour un octet :",
			"lineHeight": 1.25,
			"autoResize": false,
			"customData": {
				"mindmapOrder": 1
			},
			"index": "b43"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					-34.414999999999964,
					-9.937563572291197
				],
				[
					-74.41499999999996,
					-33.05347776116025
				],
				[
					-109.23499999999996,
					-43.097228145772306
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "0CM0qiwB",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "NwB0Vg1R",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "35N7qGTZ",
			"type": "arrow",
			"x": 570.3778942269028,
			"y": 1200.179159048337,
			"width": 109.23499999999996,
			"height": 43.097228145772306,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 33610,
			"version": 331,
			"versionNonce": 1853289369,
			"updated": 1773700344832,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "b44",
			"moveMidPointsWithElement": false
		},
		{
			"text": "128 + 64 + 32 + 16 + 8 + 4 + 2 + 1 = 255",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "xZqdJAmf",
			"type": "text",
			"x": -478.18877813637846,
			"y": 1125.5677241927422,
			"width": 327.15167236328125,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": null,
			"seed": 91869,
			"version": 170,
			"versionNonce": 750637865,
			"updated": 1773700344789,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "rILNDofn",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "128 + 64 + 32 + 16 + 8 + 4 + 2 + 1 = 255",
			"rawText": "128 + 64 + 32 + 16 + 8 + 4 + 2 + 1 = 255",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 0
			},
			"index": "b45"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					-34.81999999999999,
					-4.3524239238727205
				],
				[
					-74.82,
					-14.35242392387272
				],
				[
					-109.63999999999999,
					-18.699627436624496
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "NwB0Vg1R",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "xZqdJAmf",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "rILNDofn",
			"type": "arrow",
			"x": -36.21710577309722,
			"y": 1154.9201481166149,
			"width": 109.63999999999999,
			"height": 18.699627436624496,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "solid",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 24050,
			"version": 326,
			"versionNonce": 174528633,
			"updated": 1773700344833,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "b46",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Comment les bits sont utilisés dans un masque de\nsous-réseau ou une longueur de préfixe",
			"fontSize": 20,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "FcyFwE3m",
			"type": "text",
			"x": 4110.84707087015,
			"y": -1331.7838198252368,
			"width": 483,
			"height": 50,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.98,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 90116,
			"version": 167,
			"versionNonce": 167402875,
			"updated": 1773700344789,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "OAcpKKaf",
					"type": "arrow"
				},
				{
					"type": "arrow",
					"id": "hTaz2eXD"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Comment les bits sont utilisés dans un masque de sous-réseau ou une longueur de préfixe",
			"rawText": "Comment les bits sont utilisés dans un masque de sous-réseau ou une longueur de préfixe",
			"lineHeight": 1.25,
			"autoResize": false,
			"customData": {
				"mindmapOrder": 0
			},
			"index": "b8t"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.2217146996436,
					-113.40131661800692
				],
				[
					74.2217146996436,
					-378.7402996688543
				],
				[
					108.23171469964382,
					-491.4022442902152
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "vBvy4udp",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "FcyFwE3m",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "OAcpKKaf",
			"type": "arrow",
			"x": 3996.625356170506,
			"y": -795.3740286309588,
			"width": 108.23171469964382,
			"height": 491.4022442902152,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.98,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 75533,
			"version": 343,
			"versionNonce": 46113113,
			"updated": 1773700344833,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "b8u",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Les avantages de l'utilisation du sous-réseautage",
			"fontSize": 20,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "AFi2xK95",
			"type": "text",
			"x": 4110.84707087015,
			"y": -967.6112331290603,
			"width": 483.3396301269531,
			"height": 25,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.98,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 16434,
			"version": 170,
			"versionNonce": 214370057,
			"updated": 1773700344789,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "xZ3u6LbY",
					"type": "arrow"
				},
				{
					"id": "3SL4ect7",
					"type": "arrow"
				},
				{
					"id": "fpItUm2h",
					"type": "arrow"
				},
				{
					"id": "8SRlHjhE",
					"type": "arrow"
				},
				{
					"id": "5lscKw9D",
					"type": "arrow"
				},
				{
					"id": "nsqAjpDS",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Les avantages de l'utilisation du sous-réseautage",
			"rawText": "Les avantages de l'utilisation du sous-réseautage",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 1
			},
			"index": "b8v"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					33.95499999999993,
					-37.95604079620634
				],
				[
					73.95499999999993,
					-127.45873049896548
				],
				[
					107.96500000000015,
					-165.4605164109837
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "vBvy4udp",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "AFi2xK95",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "xZ3u6LbY",
			"type": "arrow",
			"x": 3996.89207087015,
			"y": -782.9011577787153,
			"width": 107.96500000000015,
			"height": 165.4605164109837,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.98,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 96682,
			"version": 327,
			"versionNonce": 1960054329,
			"updated": 1773700344833,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "b8w",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Calcul des adresses de sous-réseau",
			"fontSize": 20,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "v4pPcxFB",
			"type": "text",
			"x": 4110.84707087015,
			"y": -755.1112331290603,
			"width": 344.0397033691406,
			"height": 25,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.98,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 14628,
			"version": 166,
			"versionNonce": 428138300,
			"updated": 1773700344789,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "NyKpp3ow",
					"type": "arrow"
				},
				{
					"id": "6zK9KO9h",
					"type": "arrow"
				},
				{
					"id": "q7iEbKMG",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Calcul des adresses de sous-réseau",
			"rawText": "Calcul des adresses de sous-réseau",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 2
			},
			"index": "b8x"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					33.95499999999993,
					7.098627005559393
				],
				[
					73.95499999999993,
					23.84593730280025
				],
				[
					107.96500000000015,
					30.96164300471753
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "vBvy4udp",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "v4pPcxFB",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "NyKpp3ow",
			"type": "arrow",
			"x": 3996.89207087015,
			"y": -774.830825580481,
			"width": 107.96500000000015,
			"height": 30.96164300471753,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.98,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 41043,
			"version": 322,
			"versionNonce": 126344985,
			"updated": 1773700344833,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "b8y",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Calcul des adresses des hôtes",
			"fontSize": 20,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "5cpvznsm",
			"type": "text",
			"x": 4110.84707087015,
			"y": -550.1112331290603,
			"width": 294.2797546386719,
			"height": 25,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.98,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 58320,
			"version": 162,
			"versionNonce": 38610235,
			"updated": 1773700344789,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "qdE8zTya",
					"type": "arrow"
				},
				{
					"id": "LhNjkGwi",
					"type": "arrow"
				},
				{
					"id": "9a4tNUzr",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Calcul des adresses des hôtes",
			"rawText": "Calcul des adresses des hôtes",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 3
			},
			"index": "b8z"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					33.95499999999993,
					50.563130061380804
				],
				[
					73.95499999999993,
					169.81044035862166
				],
				[
					107.96500000000015,
					220.47030833993801
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "vBvy4udp",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "5cpvznsm",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "qdE8zTya",
			"type": "arrow",
			"x": 3996.89207087015,
			"y": -767.0453286363024,
			"width": 107.96500000000015,
			"height": 220.47030833993801,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.98,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 52356,
			"version": 308,
			"versionNonce": 961451001,
			"updated": 1773700344833,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "b90",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Discussion : création d'un plan de sous-\nréseautage pour un nouveau bureau",
			"fontSize": 20,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "oEM7YIvP",
			"type": "text",
			"x": 4110.84707087015,
			"y": -355.11123312906034,
			"width": 385,
			"height": 50,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.98,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 40253,
			"version": 164,
			"versionNonce": 980241074,
			"updated": 1773700344789,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "QxdwKX0a",
					"type": "arrow"
				},
				{
					"id": "qPpb58Hx",
					"type": "arrow"
				},
				{
					"id": "p5e8kwOd",
					"type": "arrow"
				},
				{
					"id": "gPi77oSX",
					"type": "arrow"
				},
				{
					"id": "bD9NSif0",
					"type": "arrow"
				},
				{
					"id": "dmI6BYCe",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Discussion : création d'un plan de sous-réseautage pour un nouveau bureau",
			"rawText": "Discussion : création d'un plan de sous-réseautage pour un nouveau bureau",
			"lineHeight": 1.25,
			"autoResize": false,
			"customData": {
				"mindmapOrder": 4
			},
			"index": "b91"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					33.95499999999993,
					94.55768803251638
				],
				[
					73.95499999999993,
					317.55499832975727
				],
				[
					107.96500000000015,
					412.2698181058377
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "vBvy4udp",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "oEM7YIvP",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "QxdwKX0a",
			"type": "arrow",
			"x": 3996.89207087015,
			"y": -759.164886607438,
			"width": 107.96500000000015,
			"height": 412.2698181058377,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.98,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 34342,
			"version": 308,
			"versionNonce": 1848356057,
			"updated": 1773700344833,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "b92",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Qu'est-ce que le supernetting ?",
			"fontSize": 20,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "dhYOmVib",
			"type": "text",
			"x": 4110.84707087015,
			"y": -119.43326702736542,
			"width": 302.83978271484375,
			"height": 25,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.98,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 52194,
			"version": 163,
			"versionNonce": 453800244,
			"updated": 1773700344789,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "RROBOdTF",
					"type": "arrow"
				},
				{
					"id": "AwqqtJkb",
					"type": "arrow"
				},
				{
					"id": "7XBjBLnZ",
					"type": "arrow"
				},
				{
					"id": "IIQSKICv",
					"type": "arrow"
				},
				{
					"type": "arrow",
					"id": "UA24bXf7"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Qu'est-ce que le supernetting ?",
			"rawText": "Qu'est-ce que le supernetting ?",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 5
			},
			"index": "b93"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					35.02822251521593,
					146.3605426177942
				],
				[
					75.02822251521593,
					480.94683596588254
				],
				[
					111.00611432864389,
					631.3059600006344
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "vBvy4udp",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "dhYOmVib",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "RROBOdTF",
			"type": "arrow",
			"x": 3995.818848354934,
			"y": -755.1732496672921,
			"width": 111.00611432864389,
			"height": 631.3059600006344,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.98,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 93125,
			"version": 318,
			"versionNonce": 1035119033,
			"updated": 1773700344834,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "b94",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Lorsque vous subdivisez un réseau en sous-réseaux, vous\ncréez un identifiant unique pour chaque sous-réseau, dérivé de\nl’identifiant du réseau principal.",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "91ivALbC",
			"type": "text",
			"x": 4714.186700997103,
			"y": -1045.1112331290603,
			"width": 486,
			"height": 60,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 56275,
			"version": 154,
			"versionNonce": 319809405,
			"updated": 1773700344789,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "3SL4ect7",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Lorsque vous subdivisez un réseau en sous-réseaux, vous créez un identifiant unique pour chaque sous-réseau, dérivé de l’identifiant du réseau principal.",
			"rawText": "Lorsque vous subdivisez un réseau en sous-réseaux, vous créez un identifiant unique pour chaque sous-réseau, dérivé de l’identifiant du réseau principal.",
			"lineHeight": 1.25,
			"autoResize": false,
			"customData": {
				"mindmapOrder": 0
			},
			"index": "bAb"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.01000000000022,
					-12.740480676954803
				],
				[
					74.01000000000022,
					-42.7404806769548
				],
				[
					108.42500000000018,
					-55.625288385588874
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "AFi2xK95",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "91ivALbC",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "3SL4ect7",
			"type": "arrow",
			"x": 4600.176700997103,
			"y": -957.3707524521055,
			"width": 108.42500000000018,
			"height": 55.625288385588874,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 72765,
			"version": 297,
			"versionNonce": 17238681,
			"updated": 1773700344834,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bAc",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Utiliser une seule adresse réseau sur plusieurs sites",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "pHFHy3nC",
			"type": "text",
			"x": 4714.186700997103,
			"y": -975.1112331290603,
			"width": 403.66357421875,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 99379,
			"version": 153,
			"versionNonce": 825892674,
			"updated": 1773700344789,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "fpItUm2h",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Utiliser une seule adresse réseau sur plusieurs sites",
			"rawText": "Utiliser une seule adresse réseau sur plusieurs sites",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 1
			},
			"index": "bAd"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.01000000000022,
					-2.125182662494808
				],
				[
					74.01000000000022,
					-7.125182662494808
				],
				[
					108.42500000000018,
					-9.27223269776664
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "AFi2xK95",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "pHFHy3nC",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "fpItUm2h",
			"type": "arrow",
			"x": 4600.176700997103,
			"y": -955.4860504665655,
			"width": 108.42500000000018,
			"height": 9.27223269776664,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 96520,
			"version": 294,
			"versionNonce": 551309177,
			"updated": 1773700344834,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bAe",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Réduire la congestion du réseau en segmentant le trafic",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "RGOCdxxl",
			"type": "text",
			"x": 4714.186700997103,
			"y": -945.1112331290603,
			"width": 435.87158203125,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 6951,
			"version": 152,
			"versionNonce": 475365017,
			"updated": 1773700344790,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "8SRlHjhE",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Réduire la congestion du réseau en segmentant le trafic",
			"rawText": "Réduire la congestion du réseau en segmentant le trafic",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 2
			},
			"index": "bAf"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.01000000000022,
					4.243996146181189
				],
				[
					74.01000000000022,
					14.243996146181189
				],
				[
					108.42500000000018,
					18.542907462989206
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "AFi2xK95",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "RGOCdxxl",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "8SRlHjhE",
			"type": "arrow",
			"x": 4600.176700997103,
			"y": -954.3552292752415,
			"width": 108.42500000000018,
			"height": 18.542907462989206,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 56328,
			"version": 292,
			"versionNonce": 594933849,
			"updated": 1773700344834,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bAg",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Augmenter la sécurité en utilisant des pare-feu",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "cEhg89U2",
			"type": "text",
			"x": 4714.186700997103,
			"y": -915.1112331290603,
			"width": 366.8636779785156,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 54324,
			"version": 151,
			"versionNonce": 708350930,
			"updated": 1773700344790,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "5lscKw9D",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Augmenter la sécurité en utilisant des pare-feu",
			"rawText": "Augmenter la sécurité en utilisant des pare-feu",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 3
			},
			"index": "bAh"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.01000000000022,
					10.613174954856845
				],
				[
					74.01000000000022,
					35.613174954856845
				],
				[
					108.42499999999927,
					46.35972690592075
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "AFi2xK95",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "cEhg89U2",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "5lscKw9D",
			"type": "arrow",
			"x": 4600.176700997103,
			"y": -953.2244080839172,
			"width": 108.42499999999927,
			"height": 46.35972690592075,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 13613,
			"version": 290,
			"versionNonce": 2057798969,
			"updated": 1773700344834,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bAi",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Surmonter les limitations des technologies actuelles",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "HUKvRwP0",
			"type": "text",
			"x": 4714.186700997103,
			"y": -885.1112331290603,
			"width": 401.1676025390625,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 25098,
			"version": 150,
			"versionNonce": 217663085,
			"updated": 1773700344790,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "nsqAjpDS",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Surmonter les limitations des technologies actuelles",
			"rawText": "Surmonter les limitations des technologies actuelles",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 4
			},
			"index": "bAj"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.01000000000022,
					16.982353763532842
				],
				[
					74.01000000000022,
					56.98235376353284
				],
				[
					108.42500000000018,
					74.17433235145006
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "AFi2xK95",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "HUKvRwP0",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "nsqAjpDS",
			"type": "arrow",
			"x": 4600.176700997103,
			"y": -952.0935868925932,
			"width": 108.42500000000018,
			"height": 74.17433235145006,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 49920,
			"version": 290,
			"versionNonce": 299136537,
			"updated": 1773700344834,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bAk",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Lors de la détermination des adresses de sous-réseau, vous\ndevez :",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "fvMQCrpi",
			"type": "text",
			"x": 4574.88677423929,
			"y": -815.1112331290603,
			"width": 468,
			"height": 40,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 37906,
			"version": 152,
			"versionNonce": 233135949,
			"updated": 1773700344790,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "6zK9KO9h",
					"type": "arrow"
				},
				{
					"id": "RrGWrkIt",
					"type": "arrow"
				},
				{
					"id": "Qy1h8Eh8",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Lors de la détermination des adresses de sous-réseau, vous devez :",
			"rawText": "Lors de la détermination des adresses de sous-réseau, vous devez :",
			"lineHeight": 1.25,
			"autoResize": false,
			"customData": {
				"mindmapOrder": 0
			},
			"index": "bAl"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.01000000000022,
					-11.152064992170494
				],
				[
					74.01000000000022,
					-37.402064992170494
				],
				[
					108.42500000000018,
					-48.67785269555736
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "v4pPcxFB",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "fvMQCrpi",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "6zK9KO9h",
			"type": "arrow",
			"x": 4460.87677423929,
			"y": -744.5841681368898,
			"width": 108.42500000000018,
			"height": 48.67785269555736,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 40630,
			"version": 290,
			"versionNonce": 468732665,
			"updated": 1773700344834,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bAm",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Choisir le nombre de bits de sous-réseau en fonction du\nnombre de sous-réseau nécessaires",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "vnPp2Bry",
			"type": "text",
			"x": 5162.88677423929,
			"y": -840.1112331290603,
			"width": 434,
			"height": 40,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 1061,
			"version": 148,
			"versionNonce": 266942483,
			"updated": 1773700344790,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "RrGWrkIt",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Choisir le nombre de bits de sous-réseau en fonction du nombre de sous-réseau nécessaires",
			"rawText": "Choisir le nombre de bits de sous-réseau en fonction du nombre de sous-réseau nécessaires",
			"lineHeight": 1.25,
			"autoResize": false,
			"customData": {
				"mindmapOrder": 0
			},
			"index": "bAn"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.414999999999964,
					-5.374497088406542
				],
				[
					74.41499999999996,
					-17.874497088406542
				],
				[
					109.23500000000058,
					-23.305747182055143
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "fvMQCrpi",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "vnPp2Bry",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "RrGWrkIt",
			"type": "arrow",
			"x": 5048.47177423929,
			"y": -795.9867360406538,
			"width": 109.23500000000058,
			"height": 23.305747182055143,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 66220,
			"version": 284,
			"versionNonce": 561939417,
			"updated": 1773700344835,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bAo",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Utiliser 2^n pour déterminer le nombre de sous-réseaux\ndisponibles à partir de n bits. ",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "gqBPP1Pq",
			"type": "text",
			"x": 5162.88677423929,
			"y": -790.1112331290603,
			"width": 428,
			"height": 40,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 45605,
			"version": 148,
			"versionNonce": 839116905,
			"updated": 1773700344790,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "Qy1h8Eh8",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Utiliser 2^n pour déterminer le nombre de sous-réseaux disponibles à partir de n bits. ",
			"rawText": "Utiliser 2^n pour déterminer le nombre de sous-réseaux disponibles à partir de n bits. ",
			"lineHeight": 1.25,
			"autoResize": false,
			"customData": {
				"mindmapOrder": 1
			},
			"index": "bAp"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.414999999999964,
					5.367622132105453
				],
				[
					74.41499999999996,
					17.867622132105453
				],
				[
					109.23499999999967,
					23.305910163911562
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "fvMQCrpi",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "gqBPP1Pq",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "Qy1h8Eh8",
			"type": "arrow",
			"x": 5048.47177423929,
			"y": -794.2288552611658,
			"width": 109.23499999999967,
			"height": 23.305910163911562,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 43395,
			"version": 287,
			"versionNonce": 1318232249,
			"updated": 1773700344835,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bAq",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Pour cinq emplacements, les trois bits de sous-réseau suivants\nsont nécessaires",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "nQi1vSZz",
			"type": "text",
			"x": 4574.88677423929,
			"y": -705.1112331290603,
			"width": 487,
			"height": 40,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 74552,
			"version": 147,
			"versionNonce": 942302478,
			"updated": 1773700344790,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "q7iEbKMG",
					"type": "arrow"
				},
				{
					"id": "9ayVjS8U",
					"type": "arrow"
				},
				{
					"id": "xgrIHggt",
					"type": "arrow"
				},
				{
					"id": "4nKqVmIZ",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Pour cinq emplacements, les trois bits de sous-réseau suivants sont nécessaires",
			"rawText": "Pour cinq emplacements, les trois bits de sous-réseau suivants sont nécessaires",
			"lineHeight": 1.25,
			"autoResize": false,
			"customData": {
				"mindmapOrder": 1
			},
			"index": "bAr"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.01000000000022,
					12.209716556843887
				],
				[
					74.01000000000022,
					40.95971655684389
				],
				[
					108.42500000000018,
					53.31600490078483
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "v4pPcxFB",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "nQi1vSZz",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "q7iEbKMG",
			"type": "arrow",
			"x": 4460.87677423929,
			"y": -740.4459496859042,
			"width": 108.42500000000018,
			"height": 53.31600490078483,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 51846,
			"version": 279,
			"versionNonce": 13640089,
			"updated": 1773700344835,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bAs",
			"moveMidPointsWithElement": false
		},
		{
			"text": "5 emplacements = 5 sous-réseaux nécessaires",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "7oU4eBOF",
			"type": "text",
			"x": 5181.88677423929,
			"y": -725.1112331290603,
			"width": 353.0556335449219,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 47167,
			"version": 142,
			"versionNonce": 555794107,
			"updated": 1773700344790,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "9ayVjS8U",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "5 emplacements = 5 sous-réseaux nécessaires",
			"rawText": "5 emplacements = 5 sous-réseaux nécessaires",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 0
			},
			"index": "bAt"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.414999999999964,
					-6.4484030692630085
				],
				[
					74.41499999999996,
					-21.44840306926301
				],
				[
					109.23499999999967,
					-27.96965615641261
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "nQi1vSZz",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "7oU4eBOF",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "9ayVjS8U",
			"type": "arrow",
			"x": 5067.47177423929,
			"y": -686.1628300597973,
			"width": 109.23499999999967,
			"height": 27.96965615641261,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 72330,
			"version": 276,
			"versionNonce": 359302777,
			"updated": 1773700344835,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bAu",
			"moveMidPointsWithElement": false
		},
		{
			"text": "2² = 4 sous-réseaux (pas suffisant)",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "cIzuGRxL",
			"type": "text",
			"x": 5181.88677423929,
			"y": -695.1112331290603,
			"width": 279.77581787109375,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 74457,
			"version": 158,
			"versionNonce": 593189493,
			"updated": 1773700344790,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "xgrIHggt",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "2² = 4 sous-réseaux (pas suffisant)",
			"rawText": "2² = 4 sous-réseaux (pas suffisant)",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 1
			},
			"index": "bAv"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.414999999999964,
					-0.0034373150688224996
				],
				[
					74.41499999999996,
					-0.0034373150688224996
				],
				[
					109.23499999999967,
					-0.0016975319419998414
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "nQi1vSZz",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "cIzuGRxL",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "xgrIHggt",
			"type": "arrow",
			"x": 5067.47177423929,
			"y": -685.1077958139915,
			"width": 109.23499999999967,
			"height": 0.0034373150688224996,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 82308,
			"version": 284,
			"versionNonce": 1998933849,
			"updated": 1773700344835,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bAw",
			"moveMidPointsWithElement": false
		},
		{
			"text": "2³ = 8 sous-réseaux",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "rmkWML7B",
			"type": "text",
			"x": 5181.88677423929,
			"y": -665.1112331290603,
			"width": 156.83197021484375,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 6795,
			"version": 145,
			"versionNonce": 360861915,
			"updated": 1773700344790,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "4nKqVmIZ",
					"type": "arrow"
				}
			],
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "2³ = 8 sous-réseaux",
			"rawText": "2³ = 8 sous-réseaux",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 2
			},
			"index": "bAx",
			"link": null
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.414999999999964,
					6.441528439125136
				],
				[
					74.41499999999996,
					21.441528439125136
				],
				[
					109.23499999999967,
					27.969459968217166
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "nQi1vSZz",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "rmkWML7B",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "4nKqVmIZ",
			"type": "arrow",
			"x": 5067.47177423929,
			"y": -684.0527615681855,
			"width": 109.23499999999967,
			"height": 27.969459968217166,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 13929,
			"version": 276,
			"versionNonce": 1817443385,
			"updated": 1773700344835,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bAy",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Lors de la détermination des adresses d’hôtes, vous devez",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "c9FCd53D",
			"type": "text",
			"x": 4525.126825508822,
			"y": -585.1112331290603,
			"width": 459.3756103515625,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 25000,
			"version": 141,
			"versionNonce": 484899927,
			"updated": 1773700344790,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "LhNjkGwi",
					"type": "arrow"
				},
				{
					"id": "qLuuD6qC",
					"type": "arrow"
				},
				{
					"id": "7UCCYG6S",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Lors de la détermination des adresses d’hôtes, vous devez",
			"rawText": "Lors de la détermination des adresses d’hôtes, vous devez",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 0
			},
			"index": "bAz"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.00999999999931,
					-7.967357794757618
				],
				[
					74.00999999999931,
					-26.717357794757618
				],
				[
					108.42499999999927,
					-34.77240194270314
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "5cpvznsm",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "c9FCd53D",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "LhNjkGwi",
			"type": "arrow",
			"x": 4411.116825508822,
			"y": -539.0188753343027,
			"width": 108.42499999999927,
			"height": 34.77240194270314,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 2831,
			"version": 271,
			"versionNonce": 618269977,
			"updated": 1773700344835,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bB0",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Choisir le nombre de bits d’hôtes en fonction du nombre\nd’hôtes nécessaires sur chaque sous-réseau",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "TvkeHj6f",
			"type": "text",
			"x": 5104.502435860384,
			"y": -620.1112331290603,
			"width": 434,
			"height": 40,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 48073,
			"version": 138,
			"versionNonce": 979274856,
			"updated": 1773700344790,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "qLuuD6qC",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Choisir le nombre de bits d’hôtes en fonction du nombre d’hôtes nécessaires sur chaque sous-réseau",
			"rawText": "Choisir le nombre de bits d’hôtes en fonction du nombre d’hôtes nécessaires sur chaque sous-réseau",
			"lineHeight": 1.25,
			"autoResize": false,
			"customData": {
				"mindmapOrder": 0
			},
			"index": "bB1"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.414999999999964,
					-5.3728940587809575
				],
				[
					74.41499999999996,
					-17.872894058780957
				],
				[
					109.23499999999967,
					-23.30414415242933
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "c9FCd53D",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "TvkeHj6f",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "qLuuD6qC",
			"type": "arrow",
			"x": 4990.087435860384,
			"y": -575.9883390702794,
			"width": 109.23499999999967,
			"height": 23.30414415242933,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 87661,
			"version": 265,
			"versionNonce": 137036281,
			"updated": 1773700344835,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bB2",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Utiliser 2ⁿ − 2 pour déterminer le nombre d’hôtes disponibles\nsur chaque sous-réseau",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "gP06paUd",
			"type": "text",
			"x": 5104.502435860384,
			"y": -570.1112331290603,
			"width": 470,
			"height": 40,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 22131,
			"version": 139,
			"versionNonce": 32470432,
			"updated": 1773700344790,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "7UCCYG6S",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Utiliser 2ⁿ − 2 pour déterminer le nombre d’hôtes disponibles sur chaque sous-réseau",
			"rawText": "Utiliser 2ⁿ − 2 pour déterminer le nombre d’hôtes disponibles sur chaque sous-réseau",
			"lineHeight": 1.25,
			"autoResize": false,
			"customData": {
				"mindmapOrder": 1
			},
			"index": "bB3"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.414999999999964,
					5.369456506599931
				],
				[
					74.41499999999996,
					17.86945650659993
				],
				[
					109.23499999999876,
					23.30717418832387
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "c9FCd53D",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "gP06paUd",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "7UCCYG6S",
			"type": "arrow",
			"x": 4990.087435860384,
			"y": -574.2306896356603,
			"width": 109.23499999999876,
			"height": 23.30717418832387,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 12068,
			"version": 263,
			"versionNonce": 1128946393,
			"updated": 1773700344836,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bB4",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Pour des sous-réseaux contenant 100 hôtes, sept bits\nd’hôtes sont nécessaires",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "qsW5KTPs",
			"type": "text",
			"x": 4525.126825508822,
			"y": -500.11123312906034,
			"width": 430,
			"height": 40,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 29622,
			"version": 138,
			"versionNonce": 103913264,
			"updated": 1773700344790,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "9a4tNUzr",
					"type": "arrow"
				},
				{
					"id": "cYskwZeJ",
					"type": "arrow"
				},
				{
					"id": "BSaU0oNt",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Pour des sous-réseaux contenant 100 hôtes, sept bits d’hôtes sont nécessaires",
			"rawText": "Pour des sous-réseaux contenant 100 hôtes, sept bits d’hôtes sont nécessaires",
			"lineHeight": 1.25,
			"autoResize": false,
			"customData": {
				"mindmapOrder": 1
			},
			"index": "bB5"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.00999999999931,
					12.2112343273958
				],
				[
					74.00999999999931,
					40.9612343273958
				],
				[
					108.42499999999927,
					53.3192815516299
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "5cpvznsm",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "qsW5KTPs",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "9a4tNUzr",
			"type": "arrow",
			"x": 4411.116825508822,
			"y": -535.4474674564561,
			"width": 108.42499999999927,
			"height": 53.3192815516299,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 98332,
			"version": 262,
			"versionNonce": 382441401,
			"updated": 1773700344836,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bB6",
			"moveMidPointsWithElement": false
		},
		{
			"text": "2⁶ − 2 = 62 hôtes (pas suffisant)",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "Cg27cwuc",
			"type": "text",
			"x": 5075.126825508822,
			"y": -505.11123312906034,
			"width": 265.8288879394531,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 91796,
			"version": 135,
			"versionNonce": 567107437,
			"updated": 1773700344790,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "cYskwZeJ",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "2⁶ − 2 = 62 hôtes (pas suffisant)",
			"rawText": "2⁶ − 2 = 62 hôtes (pas suffisant)",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 0
			},
			"index": "bB7"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.414999999999964,
					-3.226379392153433
				],
				[
					74.41499999999996,
					-10.726379392153433
				],
				[
					109.23499999999967,
					-13.986846576239088
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "qsW5KTPs",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "Cg27cwuc",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "cYskwZeJ",
			"type": "arrow",
			"x": 4960.711825508822,
			"y": -480.6348537369069,
			"width": 109.23499999999967,
			"height": 13.986846576239088,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 69171,
			"version": 259,
			"versionNonce": 1691498649,
			"updated": 1773700344837,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bB8",
			"moveMidPointsWithElement": false
		},
		{
			"text": "2⁷ − 2 = 126 hôtes",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "1yAIj3eg",
			"type": "text",
			"x": 5075.126825508822,
			"y": -475.11123312906034,
			"width": 148.8931884765625,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 7094,
			"version": 134,
			"versionNonce": 506173174,
			"updated": 1773700344790,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "BSaU0oNt",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "2⁷ − 2 = 126 hôtes",
			"rawText": "2⁷ − 2 = 126 hôtes",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 1
			},
			"index": "bB9"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.414999999999964,
					3.219503783432799
				],
				[
					74.41499999999996,
					10.719503783432799
				],
				[
					109.23499999999967,
					13.984404479746047
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "qsW5KTPs",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "1yAIj3eg",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "BSaU0oNt",
			"type": "arrow",
			"x": 4960.711825508822,
			"y": -479.58073691249314,
			"width": 109.23499999999967,
			"height": 13.984404479746047,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 38278,
			"version": 257,
			"versionNonce": 2131869049,
			"updated": 1773700344837,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bBA",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Combien de sous-réseaux sont nécessaires ?",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "Up969K3U",
			"type": "text",
			"x": 4615.84707087015,
			"y": -430.11123312906034,
			"width": 343.4076843261719,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 81722,
			"version": 133,
			"versionNonce": 71547616,
			"updated": 1773700344790,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "qPpb58Hx",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Combien de sous-réseaux sont nécessaires ?",
			"rawText": "Combien de sous-réseaux sont nécessaires ?",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 0
			},
			"index": "bBB"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.01000000000022,
					-19.116476641233078
				],
				[
					74.01000000000022,
					-64.11647664123308
				],
				[
					108.42500000000018,
					-83.45658953277655
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "oEM7YIvP",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "Up969K3U",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "qPpb58Hx",
			"type": "arrow",
			"x": 4501.83707087015,
			"y": -333.49475648782726,
			"width": 108.42500000000018,
			"height": 83.45658953277655,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 55046,
			"version": 255,
			"versionNonce": 885892697,
			"updated": 1773700344837,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bBC",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Combien de bits sont nécessaires pour créer ce nombre de\nsous-réseaux",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "UNgUpBYy",
			"type": "text",
			"x": 4615.84707087015,
			"y": -400.11123312906034,
			"width": 449,
			"height": 40,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 92288,
			"version": 132,
			"versionNonce": 365190519,
			"updated": 1773700344790,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "p5e8kwOd",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Combien de bits sont nécessaires pour créer ce nombre de sous-réseaux",
			"rawText": "Combien de bits sont nécessaires pour créer ce nombre de sous-réseaux",
			"lineHeight": 1.25,
			"autoResize": false,
			"customData": {
				"mindmapOrder": 1
			},
			"index": "bBD"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.01000000000022,
					-10.622152428287905
				],
				[
					74.01000000000022,
					-35.622152428287905
				],
				[
					108.42500000000018,
					-46.36134368610095
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "oEM7YIvP",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "UNgUpBYy",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "p5e8kwOd",
			"type": "arrow",
			"x": 4501.83707087015,
			"y": -331.98908070077243,
			"width": 108.42500000000018,
			"height": 46.36134368610095,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 60480,
			"version": 253,
			"versionNonce": 551121721,
			"updated": 1773700344837,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bBE",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Combien d'hôtes sont nécessaires sur chaque sous-réseau ?",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "NXnTHxeT",
			"type": "text",
			"x": 4615.84707087015,
			"y": -350.11123312906034,
			"width": 462.2075500488281,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 47666,
			"version": 131,
			"versionNonce": 563781549,
			"updated": 1773700344790,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "gPi77oSX",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Combien d'hôtes sont nécessaires sur chaque sous-réseau ?",
			"rawText": "Combien d'hôtes sont nécessaires sur chaque sous-réseau ?",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 2
			},
			"index": "bBF"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.01000000000022,
					-2.1278282153427313
				],
				[
					74.01000000000022,
					-7.127828215342731
				],
				[
					108.42500000000018,
					-9.274564371194742
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "oEM7YIvP",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "NXnTHxeT",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "gPi77oSX",
			"type": "arrow",
			"x": 4501.83707087015,
			"y": -330.4834049137176,
			"width": 108.42500000000018,
			"height": 9.274564371194742,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 29564,
			"version": 251,
			"versionNonce": 932750361,
			"updated": 1773700344837,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bBG",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Combien de bits sont nécessaires pour prendre en charge ce\nnombre d'hôtes ?",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "R2s3kNxI",
			"type": "text",
			"x": 4615.84707087015,
			"y": -320.11123312906034,
			"width": 464,
			"height": 40,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 54946,
			"version": 130,
			"versionNonce": 748862031,
			"updated": 1773700344791,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "bD9NSif0",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Combien de bits sont nécessaires pour prendre en charge ce nombre d'hôtes ?",
			"rawText": "Combien de bits sont nécessaires pour prendre en charge ce nombre d'hôtes ?",
			"lineHeight": 1.25,
			"autoResize": false,
			"customData": {
				"mindmapOrder": 3
			},
			"index": "bBH"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.01000000000022,
					6.366495997602442
				],
				[
					74.01000000000022,
					21.366495997602442
				],
				[
					108.42499999999927,
					27.815269420431946
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "oEM7YIvP",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "R2s3kNxI",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "bD9NSif0",
			"type": "arrow",
			"x": 4501.83707087015,
			"y": -328.9777291266628,
			"width": 108.42499999999927,
			"height": 27.815269420431946,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 35981,
			"version": 249,
			"versionNonce": 352237817,
			"updated": 1773700344837,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bBI",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Quel masque de sous)réseau approprié permettrait de\nsatisfaire ces exigences ?",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "jJIVHzFM",
			"type": "text",
			"x": 4615.84707087015,
			"y": -270.11123312906034,
			"width": 415,
			"height": 40,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 16665,
			"version": 129,
			"versionNonce": 282433196,
			"updated": 1773700344791,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "dmI6BYCe",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Quel masque de sous)réseau approprié permettrait de satisfaire ces exigences ?",
			"rawText": "Quel masque de sous)réseau approprié permettrait de satisfaire ces exigences ?",
			"lineHeight": 1.25,
			"autoResize": false,
			"customData": {
				"mindmapOrder": 4
			},
			"index": "bBJ"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.01000000000022,
					16.984401263783752
				],
				[
					74.01000000000022,
					56.98440126378375
				],
				[
					108.42499999999927,
					74.17750491874116
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "oEM7YIvP",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "jJIVHzFM",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "dmI6BYCe",
			"type": "arrow",
			"x": 4501.83707087015,
			"y": -327.0956343928441,
			"width": 108.42499999999927,
			"height": 74.17750491874116,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 28770,
			"version": 247,
			"versionNonce": 177156569,
			"updated": 1773700344837,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bBK",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Le supernetting combine plusieurs petits réseaux en un réseau\nplus grand",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "Pqq5QG6f",
			"type": "text",
			"x": 4533.6868535849935,
			"y": -205.11123312906034,
			"width": 482,
			"height": 40,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 20687,
			"version": 128,
			"versionNonce": 734228152,
			"updated": 1773700344791,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "AwqqtJkb",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Le supernetting combine plusieurs petits réseaux en un réseau plus grand",
			"rawText": "Le supernetting combine plusieurs petits réseaux en un réseau plus grand",
			"lineHeight": 1.25,
			"autoResize": false,
			"customData": {
				"mindmapOrder": 0
			},
			"index": "bBL"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.01000000000022,
					-16.60725619984391
				],
				[
					74.01000000000022,
					-55.69623925069137
				],
				[
					108.42500000000018,
					-72.48815538793238
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "dhYOmVib",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "Pqq5QG6f",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "AwqqtJkb",
			"type": "arrow",
			"x": 4419.676853584993,
			"y": -109.87050235294524,
			"width": 108.42500000000018,
			"height": 72.48815538793238,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 42099,
			"version": 245,
			"versionNonce": 1834847929,
			"updated": 1773700344838,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bBM",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Les réseaux que vous combinez doivent être contigus",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "CuO9fQlg",
			"type": "text",
			"x": 4533.6868535849935,
			"y": -155.11123312906034,
			"width": 414.36761474609375,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 22666,
			"version": 127,
			"versionNonce": 473128139,
			"updated": 1773700344791,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "7XBjBLnZ",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Les réseaux que vous combinez doivent être contigus",
			"rawText": "Les réseaux que vous combinez doivent être contigus",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 1
			},
			"index": "bBN"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.01000000000022,
					-8.111188568032823
				],
				[
					74.01000000000022,
					-27.200171618880283
				],
				[
					108.42500000000018,
					-35.40179654567197
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "dhYOmVib",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "CuO9fQlg",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "7XBjBLnZ",
			"type": "arrow",
			"x": 4419.676853584993,
			"y": -108.36656998475632,
			"width": 108.42500000000018,
			"height": 35.40179654567197,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 20581,
			"version": 243,
			"versionNonce": 604852121,
			"updated": 1773700344838,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bBO",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Le tableau suivant montre un exemple de supernetting de\nréseaux de classe C",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "ScPISCx6",
			"type": "text",
			"x": 4533.6868535849935,
			"y": -125.11123312906034,
			"width": 443,
			"height": 40,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 73364,
			"version": 126,
			"versionNonce": 851983953,
			"updated": 1773700344791,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "IIQSKICv",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Le tableau suivant montre un exemple de supernetting de réseaux de classe C",
			"rawText": "Le tableau suivant montre un exemple de supernetting de réseaux de classe C",
			"lineHeight": 1.25,
			"autoResize": false,
			"customData": {
				"mindmapOrder": 2
			},
			"index": "bBP"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.01000000000022,
					0.3848790637783637
				],
				[
					74.01000000000022,
					1.2958960129309034
				],
				[
					108.42500000000018,
					1.690808251440302
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "dhYOmVib",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "ScPISCx6",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "IIQSKICv",
			"type": "arrow",
			"x": 4419.676853584993,
			"y": -106.86263761656751,
			"width": 108.42500000000018,
			"height": 1.690808251440302,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 58454,
			"version": 241,
			"versionNonce": 1959916665,
			"updated": 1773700344838,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bBQ",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Configuration manuelle d'IPv4",
			"fontSize": 20,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "n4wPoXFW",
			"type": "text",
			"x": 4233.1753264412,
			"y": 314.4543872705807,
			"width": 285.6597900390625,
			"height": 25,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.98,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 41314,
			"version": 130,
			"versionNonce": 326108651,
			"updated": 1773700344791,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "FvEqvmQg",
					"type": "arrow"
				},
				{
					"id": "cSKBbjfF",
					"type": "arrow"
				},
				{
					"id": "4QvQYAjs",
					"type": "arrow"
				},
				{
					"id": "dByQg2cM",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Configuration manuelle d'IPv4",
			"rawText": "Configuration manuelle d'IPv4",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 0
			},
			"index": "bBe"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					35.90545801618191,
					-189.58109705762698
				],
				[
					75.90545801618191,
					-612.4777102611946
				],
				[
					112.62063888709508,
					-806.4209741134882
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "xdJTd5fm",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "n4wPoXFW",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "FvEqvmQg",
			"type": "arrow",
			"x": 4117.269868425018,
			"y": 1150.880404133559,
			"width": 112.62063888709508,
			"height": 806.4209741134882,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.98,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 60610,
			"version": 239,
			"versionNonce": 326040921,
			"updated": 1773700344838,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bBf",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Configuration automatique d'IPv4",
			"fontSize": 20,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "9auwvUIG",
			"type": "text",
			"x": 4233.1753264412,
			"y": 739.2098940788974,
			"width": 327.6597900390625,
			"height": 25,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.98,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 61907,
			"version": 129,
			"versionNonce": 689601883,
			"updated": 1773700344791,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "C8uDZTKD",
					"type": "arrow"
				},
				{
					"id": "SgYIQ4hM",
					"type": "arrow"
				},
				{
					"type": "arrow",
					"id": "w0A25ABe"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Configuration automatique d'IPv4",
			"rawText": "Configuration automatique d'IPv4",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 1
			},
			"index": "bBg"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.01000000000022,
					-89.39389677030931
				],
				[
					74.01000000000022,
					-299.91275656971857
				],
				[
					108.4474098852188,
					-390.4572668593097
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "xdJTd5fm",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "9auwvUIG",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "C8uDZTKD",
			"type": "arrow",
			"x": 4119.1653264412,
			"y": 1156.8820805483206,
			"width": 108.4474098852188,
			"height": 390.4572668593097,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.98,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 55858,
			"version": 237,
			"versionNonce": 1865935417,
			"updated": 1773700344838,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bBh",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Utilisation des cmdlets Windows PowerShell pour\ndépanner IPv4",
			"fontSize": 20,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "U7MbMM33",
			"type": "text",
			"x": 4233.1753264412,
			"y": 1095.0031204860327,
			"width": 471,
			"height": 50,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.98,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 77116,
			"version": 141,
			"versionNonce": 591682569,
			"updated": 1773700344791,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "6pMmNu8Y",
					"type": "arrow"
				},
				{
					"id": "1A5chQSI",
					"type": "arrow"
				},
				{
					"id": "0lvIO2re",
					"type": "arrow"
				},
				{
					"id": "4J6w11zj",
					"type": "arrow"
				},
				{
					"id": "CtGMqObs",
					"type": "arrow"
				},
				{
					"id": "gx3Nk9do",
					"type": "arrow"
				},
				{
					"id": "VxSutO6W",
					"type": "arrow"
				},
				{
					"id": "x00PF0uo",
					"type": "arrow"
				},
				{
					"id": "4uvvimbk",
					"type": "arrow"
				},
				{
					"id": "r3DY3ndd",
					"type": "arrow"
				},
				{
					"id": "2EK0tRLB",
					"type": "arrow"
				},
				{
					"id": "EIZoSJK9",
					"type": "arrow"
				},
				{
					"id": "Ct0CdjKY",
					"type": "arrow"
				},
				{
					"id": "JqlhDTKO",
					"type": "arrow"
				},
				{
					"id": "f1DEX8SU",
					"type": "arrow"
				},
				{
					"id": "n2b1bZKp",
					"type": "arrow"
				},
				{
					"id": "35uFpgjp",
					"type": "arrow"
				},
				{
					"id": "JkRiGRZn",
					"type": "arrow"
				},
				{
					"id": "bBfons1a",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Utilisation des cmdlets Windows PowerShell pour dépanner IPv4",
			"rawText": "Utilisation des cmdlets Windows PowerShell pour dépanner IPv4",
			"lineHeight": 1.25,
			"autoResize": false,
			"customData": {
				"mindmapOrder": 2
			},
			"index": "bBi"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.01000000000022,
					-11.201206584854333
				],
				[
					74.01000000000022,
					-37.573453180695935
				],
				[
					108.01999999999953,
					-48.767522248426076
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "xdJTd5fm",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "U7MbMM33",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "6pMmNu8Y",
			"type": "arrow",
			"x": 4119.1653264412,
			"y": 1170.7626969646494,
			"width": 108.01999999999953,
			"height": 48.767522248426076,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.98,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 88423,
			"version": 235,
			"versionNonce": 1091582745,
			"updated": 1773700344838,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bBj",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Outil de dépannage IPv4",
			"fontSize": 20,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "CNAZ6fB8",
			"type": "text",
			"x": 4233.1753264412,
			"y": 1527.5031204860327,
			"width": 240.4198455810547,
			"height": 25,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.98,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 2782,
			"version": 131,
			"versionNonce": 659365915,
			"updated": 1773700344791,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "kgKU00ZO",
					"type": "arrow"
				},
				{
					"id": "zYG86MfC",
					"type": "arrow"
				},
				{
					"id": "K3Ubmx0L",
					"type": "arrow"
				},
				{
					"id": "6dQv0IdZ",
					"type": "arrow"
				},
				{
					"id": "pKzyOjsx",
					"type": "arrow"
				},
				{
					"id": "DtGeErTn",
					"type": "arrow"
				},
				{
					"id": "foXF7nIt",
					"type": "arrow"
				},
				{
					"id": "icI9VNpZ",
					"type": "arrow"
				},
				{
					"id": "Iqu98NLV",
					"type": "arrow"
				},
				{
					"id": "9p6MytDe",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Outil de dépannage IPv4",
			"rawText": "Outil de dépannage IPv4",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 3
			},
			"index": "bBk"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.01000000000022,
					77.9693985828531
				],
				[
					74.01000000000022,
					261.5971519870115
				],
				[
					108.11785224391042,
					339.84115597130767
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "xdJTd5fm",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "CNAZ6fB8",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "kgKU00ZO",
			"type": "arrow",
			"x": 4119.1653264412,
			"y": 1186.592091796942,
			"width": 108.11785224391042,
			"height": 339.84115597130767,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.98,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 34556,
			"version": 233,
			"versionNonce": 1500213241,
			"updated": 1773700344838,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bBl",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Le processus de dépannage IPv4",
			"fontSize": 20,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "4hud0U9u",
			"type": "text",
			"x": 4233.1753264412,
			"y": 1857.5031204860327,
			"width": 318.6197509765625,
			"height": 25,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.98,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 75413,
			"version": 129,
			"versionNonce": 954574326,
			"updated": 1773700344791,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "X2bbVXyv",
					"type": "arrow"
				},
				{
					"id": "hQEBeqNS",
					"type": "arrow"
				},
				{
					"id": "ZtDqLtQC",
					"type": "arrow"
				},
				{
					"id": "DJbt7LwY",
					"type": "arrow"
				},
				{
					"id": "H7Qdfnuq",
					"type": "arrow"
				},
				{
					"id": "L20dwEKC",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Le processus de dépannage IPv4",
			"rawText": "Le processus de dépannage IPv4",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 4
			},
			"index": "bBm"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					35.20437559573293,
					153.23044375147157
				],
				[
					75.20437559573293,
					501.85819715563
				],
				[
					111.31940559938812,
					659.1173888226504
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "xdJTd5fm",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "4hud0U9u",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "X2bbVXyv",
			"type": "arrow",
			"x": 4117.970950845467,
			"y": 1193.8310466283235,
			"width": 111.31940559938812,
			"height": 659.1173888226504,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.98,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 57383,
			"version": 231,
			"versionNonce": 776800473,
			"updated": 1773700344839,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bBn",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Qu'est-ce que Microsoft Message Analyzer",
			"fontSize": 20,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "eUVI6cSe",
			"type": "text",
			"x": 4233.1753264412,
			"y": 2142.5031204860325,
			"width": 413.45965576171875,
			"height": 25,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.98,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 72399,
			"version": 126,
			"versionNonce": 599948860,
			"updated": 1773700344791,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "sGiUTXLu",
					"type": "arrow"
				},
				{
					"id": "xncQu7pY",
					"type": "arrow"
				},
				{
					"id": "qI1u99sk",
					"type": "arrow"
				},
				{
					"id": "D4A4rHdS",
					"type": "arrow"
				},
				{
					"id": "Pe69alSG",
					"type": "arrow"
				},
				{
					"id": "xu0SVpeD",
					"type": "arrow"
				},
				{
					"id": "JiZAY2FT",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Qu'est-ce que Microsoft Message Analyzer",
			"rawText": "Qu'est-ce que Microsoft Message Analyzer",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 5
			},
			"index": "bBo"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					36.41238119461559,
					223.2713840688973
				],
				[
					76.41238119461559,
					714.3991374730556
				],
				[
					113.55706432787429,
					942.2008604096034
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "xdJTd5fm",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "eUVI6cSe",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "sGiUTXLu",
			"type": "arrow",
			"x": 4116.762945246584,
			"y": 1195.0401063108977,
			"width": 113.55706432787429,
			"height": 942.2008604096034,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.98,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 15368,
			"version": 229,
			"versionNonce": 692618681,
			"updated": 1773700344839,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bBp",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Démonstration : comment capturer le analyser le\ntrafic réseau à l'aide de Microsoft Message\nAnalyzer",
			"fontSize": 20,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "776d2Gkt",
			"type": "text",
			"x": 4233.1753264412,
			"y": 2265.0031204860325,
			"width": 467,
			"height": 75,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.98,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 10475,
			"version": 119,
			"versionNonce": 98066430,
			"updated": 1773700344791,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "qURzbIqv",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Démonstration : comment capturer le analyser le trafic réseau à l'aide de Microsoft Message Analyzer",
			"rawText": "Démonstration : comment capturer le analyser le trafic réseau à l'aide de Microsoft Message Analyzer",
			"lineHeight": 1.25,
			"autoResize": false,
			"customData": {
				"mindmapOrder": 6
			},
			"index": "bBq"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					36.845055793170104,
					259.85091299176065
				],
				[
					76.8450557931701,
					824.7286663959189
				],
				[
					111.26639507648997,
					1067.4933119166494
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "xdJTd5fm",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "776d2Gkt",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "qURzbIqv",
			"type": "arrow",
			"x": 4116.33027064803,
			"y": 1195.3355773880344,
			"width": 111.26639507648997,
			"height": 1067.4933119166494,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.98,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 25047,
			"version": 227,
			"versionNonce": 897672857,
			"updated": 1773700344839,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bBr",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Ipconfig",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "IYE9CF3E",
			"type": "text",
			"x": 4593.595172022255,
			"y": 1410.0031204860327,
			"width": 64.12794494628906,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 5564,
			"version": 118,
			"versionNonce": 100242368,
			"updated": 1773700344791,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "zYG86MfC",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Ipconfig",
			"rawText": "Ipconfig",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 0
			},
			"index": "bBs"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.01000000000113,
					-25.494302284454307
				],
				[
					74.01000000000113,
					-85.4943022844543
				],
				[
					108.42500000000109,
					-111.29969441753929
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "CNAZ6fB8",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "IYE9CF3E",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "zYG86MfC",
			"type": "arrow",
			"x": 4479.585172022254,
			"y": 1535.497422770487,
			"width": 108.42500000000109,
			"height": 111.29969441753929,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 76987,
			"version": 225,
			"versionNonce": 229321593,
			"updated": 1773700344839,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bBt",
			"moveMidPointsWithElement": false
		},
		{
			"text": "ping",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "rMetPveJ",
			"type": "text",
			"x": 4593.595172022255,
			"y": 1440.0031204860327,
			"width": 29.791976928710938,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 6015,
			"version": 117,
			"versionNonce": 730059048,
			"updated": 1773700344791,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "K3Ubmx0L",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "ping",
			"rawText": "ping",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 1
			},
			"index": "bBu"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.01000000000113,
					-19.121257800381272
				],
				[
					74.01000000000113,
					-64.12125780038127
				],
				[
					108.42500000000109,
					-83.4765329706031
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "CNAZ6fB8",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "rMetPveJ",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "K3Ubmx0L",
			"type": "arrow",
			"x": 4479.585172022254,
			"y": 1536.624378286414,
			"width": 108.42500000000109,
			"height": 83.4765329706031,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 84169,
			"version": 223,
			"versionNonce": 1242125401,
			"updated": 1773700344839,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bBv",
			"moveMidPointsWithElement": false
		},
		{
			"text": "tracert",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "jN8JY9ts",
			"type": "text",
			"x": 4593.595172022255,
			"y": 1470.0031204860327,
			"width": 56.591949462890625,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 70902,
			"version": 116,
			"versionNonce": 633950462,
			"updated": 1773700344791,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "6dQv0IdZ",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "tracert",
			"rawText": "tracert",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 2
			},
			"index": "bBw"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.01000000000113,
					-12.748213316308238
				],
				[
					74.01000000000113,
					-42.74821331630824
				],
				[
					108.42500000000109,
					-55.65029218182053
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "CNAZ6fB8",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "jN8JY9ts",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "6dQv0IdZ",
			"type": "arrow",
			"x": 4479.585172022254,
			"y": 1537.751333802341,
			"width": 108.42500000000109,
			"height": 55.65029218182053,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 95330,
			"version": 221,
			"versionNonce": 779051321,
			"updated": 1773700344839,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bBx",
			"moveMidPointsWithElement": false
		},
		{
			"text": "pathping",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "Rqxp7SB2",
			"type": "text",
			"x": 4593.595172022255,
			"y": 1500.0031204860327,
			"width": 65.51994323730469,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 33079,
			"version": 115,
			"versionNonce": 537079285,
			"updated": 1773700344791,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "pKzyOjsx",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "pathping",
			"rawText": "pathping",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 3
			},
			"index": "bBy"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.01000000000113,
					-6.375168832234522
				],
				[
					74.01000000000113,
					-21.37516883223452
				],
				[
					108.42500000000109,
					-27.82520406737808
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "CNAZ6fB8",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "Rqxp7SB2",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "pKzyOjsx",
			"type": "arrow",
			"x": 4479.585172022254,
			"y": 1538.8782893182672,
			"width": 108.42500000000109,
			"height": 27.82520406737808,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 73397,
			"version": 219,
			"versionNonce": 943772185,
			"updated": 1773700344839,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bBz",
			"moveMidPointsWithElement": false
		},
		{
			"text": "telnet",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "pQo7JG1z",
			"type": "text",
			"x": 4593.595172022255,
			"y": 1530.0031204860327,
			"width": 46.895965576171875,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 58221,
			"version": 114,
			"versionNonce": 109476801,
			"updated": 1773700344791,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "DtGeErTn",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "telnet",
			"rawText": "telnet",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 4
			},
			"index": "bC0"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.01000000000113,
					-0.002124348161260059
				],
				[
					74.01000000000113,
					-0.002124348161260059
				],
				[
					108.42500000000109,
					-0.00040379987808591977
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "CNAZ6fB8",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "pQo7JG1z",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "DtGeErTn",
			"type": "arrow",
			"x": 4479.585172022254,
			"y": 1540.005244834194,
			"width": 108.42500000000109,
			"height": 0.002124348161260059,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 23190,
			"version": 217,
			"versionNonce": 1819354873,
			"updated": 1773700344840,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bC1",
			"moveMidPointsWithElement": false
		},
		{
			"text": "netstat",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "Jqd7PthP",
			"type": "text",
			"x": 4593.595172022255,
			"y": 1560.0031204860327,
			"width": 61.45594787597656,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 91123,
			"version": 113,
			"versionNonce": 814166518,
			"updated": 1773700344792,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "foXF7nIt",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "netstat",
			"rawText": "netstat",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 5
			},
			"index": "bC2"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.01000000000113,
					6.370920135911774
				],
				[
					74.01000000000113,
					21.370920135911774
				],
				[
					108.42500000000109,
					27.82446186460129
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "CNAZ6fB8",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "Jqd7PthP",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "foXF7nIt",
			"type": "arrow",
			"x": 4479.585172022254,
			"y": 1541.132200350121,
			"width": 108.42500000000109,
			"height": 27.82446186460129,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 90324,
			"version": 215,
			"versionNonce": 1703141337,
			"updated": 1773700344840,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bC3",
			"moveMidPointsWithElement": false
		},
		{
			"text": "resource monitor",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "OkmAyF8W",
			"type": "text",
			"x": 4593.595172022255,
			"y": 1590.0031204860327,
			"width": 129.13587951660156,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 83696,
			"version": 112,
			"versionNonce": 438346987,
			"updated": 1773700344792,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "icI9VNpZ",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "resource monitor",
			"rawText": "resource monitor",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 6
			},
			"index": "bC4"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.01000000000113,
					12.743964619985263
				],
				[
					74.01000000000113,
					42.74396461998526
				],
				[
					108.42500000000018,
					55.64714471121101
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "CNAZ6fB8",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "OkmAyF8W",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "icI9VNpZ",
			"type": "arrow",
			"x": 4479.585172022254,
			"y": 1542.2591558660474,
			"width": 108.42500000000018,
			"height": 55.64714471121101,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 9658,
			"version": 213,
			"versionNonce": 562855097,
			"updated": 1773700344841,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bC5",
			"moveMidPointsWithElement": false
		},
		{
			"text": "windows network diagnostics",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "lvRX8usm",
			"type": "text",
			"x": 4593.595172022255,
			"y": 1620.0031204860327,
			"width": 224.81582641601562,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 38899,
			"version": 111,
			"versionNonce": 298620200,
			"updated": 1773700344792,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "Iqu98NLV",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "windows network diagnostics",
			"rawText": "windows network diagnostics",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 7
			},
			"index": "bC6"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.01000000000113,
					19.11700910405807
				],
				[
					74.01000000000113,
					64.11700910405807
				],
				[
					108.42500000000109,
					83.46629229133237
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "CNAZ6fB8",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "lvRX8usm",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "Iqu98NLV",
			"type": "arrow",
			"x": 4479.585172022254,
			"y": 1543.3861113819746,
			"width": 108.42500000000109,
			"height": 83.46629229133237,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 97630,
			"version": 211,
			"versionNonce": 271482265,
			"updated": 1773700344841,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bC7",
			"moveMidPointsWithElement": false
		},
		{
			"text": "event viewer",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "Ut359vVx",
			"type": "text",
			"x": 4593.595172022255,
			"y": 1650.0031204860327,
			"width": 96.41593933105469,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 97236,
			"version": 110,
			"versionNonce": 849760163,
			"updated": 1773700344792,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "9p6MytDe",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "event viewer",
			"rawText": "event viewer",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 8
			},
			"index": "bC8"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.01000000000113,
					25.49005358813156
				],
				[
					74.01000000000113,
					85.49005358813156
				],
				[
					108.42500000000018,
					111.29680388295401
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "CNAZ6fB8",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "Ut359vVx",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "9p6MytDe",
			"type": "arrow",
			"x": 4479.585172022254,
			"y": 1544.5130668979011,
			"width": 108.42500000000018,
			"height": 111.29680388295401,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 78591,
			"version": 209,
			"versionNonce": 1620927097,
			"updated": 1773700344841,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bC9",
			"moveMidPointsWithElement": false
		},
		{
			"id": "DDgpp8eu",
			"type": "image",
			"x": 4638.8351164802625,
			"y": 5.492106869399322,
			"width": 401.4811387142748,
			"height": 435.9245608023627,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 63426,
			"version": 171,
			"versionNonce": 635562944,
			"updated": 1773700344792,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "cSKBbjfF",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"fileId": "c04ff89604ae2074ba2cfb38121918796610c0d3",
			"scale": [
				1,
				1
			],
			"crop": null,
			"customData": {
				"mindmapOrder": 0
			},
			"index": "bCA",
			"status": "pending"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.01000000000022,
					-21.986642625709813
				],
				[
					74.01000000000022,
					-73.73664262570983
				],
				[
					108.42500000000109,
					-95.93905526653677
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "n4wPoXFW",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "DDgpp8eu",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "cSKBbjfF",
			"type": "arrow",
			"x": 4524.825116480262,
			"y": 323.0660298962905,
			"width": 108.42500000000109,
			"height": 95.93905526653677,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 87065,
			"version": 267,
			"versionNonce": 261925721,
			"updated": 1773700344841,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bCB",
			"moveMidPointsWithElement": false
		},
		{
			"text": "PowerShell",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "do8dHJsN",
			"type": "text",
			"x": 4638.8351164802625,
			"y": 498.416667671762,
			"width": 81.37594604492188,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 28797,
			"version": 107,
			"versionNonce": 348811593,
			"updated": 1773700344792,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "4QvQYAjs",
					"type": "arrow"
				},
				{
					"id": "mSU9OAli",
					"type": "arrow"
				},
				{
					"id": "lTFOL0xj",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "PowerShell",
			"rawText": "PowerShell",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 1
			},
			"index": "bCC"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.01000000000022,
					38.54242529997869
				],
				[
					74.01000000000022,
					129.27356550056936
				],
				[
					108.42500000000018,
					168.2987493474726
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "n4wPoXFW",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "do8dHJsN",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "4QvQYAjs",
			"type": "arrow",
			"x": 4524.825116480262,
			"y": 333.77753207089734,
			"width": 108.42500000000018,
			"height": 168.2987493474726,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 637,
			"version": 200,
			"versionNonce": 897570873,
			"updated": 1773700344841,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bCD",
			"moveMidPointsWithElement": false
		},
		{
			"text": "netsh",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "EqeGnUXk",
			"type": "text",
			"x": 4638.8351164802625,
			"y": 608.4166676717621,
			"width": 43.615966796875,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 34975,
			"version": 105,
			"versionNonce": 12342923,
			"updated": 1773700344792,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "dByQg2cM",
					"type": "arrow"
				},
				{
					"id": "DiQtTgFT",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "netsh",
			"rawText": "netsh",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 2
			},
			"index": "bCE"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.01000000000022,
					61.90761406268766
				],
				[
					74.01000000000022,
					207.63875426327834
				],
				[
					108.42800336265645,
					270.33078938334666
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "n4wPoXFW",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "EqeGnUXk",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "dByQg2cM",
			"type": "arrow",
			"x": 4524.825116480262,
			"y": 337.9123433081884,
			"width": 108.42800336265645,
			"height": 270.33078938334666,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 63142,
			"version": 198,
			"versionNonce": 338323737,
			"updated": 1773700344841,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bCF",
			"moveMidPointsWithElement": false
		},
		{
			"text": "New-NetIPAddress –InterfaceAlias “Local Area Connection”\n–IPAddress 10.10.0.10 -PrefixLength 24 –DefaultGateway\n10.10.0.1",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "VeomlVo1",
			"type": "text",
			"x": 4840.211062525184,
			"y": 453.416667671762,
			"width": 464,
			"height": 60,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 51194,
			"version": 103,
			"versionNonce": 6688298,
			"updated": 1773700344792,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "mSU9OAli",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "New-NetIPAddress –InterfaceAlias “Local Area Connection” –IPAddress 10.10.0.10 -PrefixLength 24 –DefaultGateway 10.10.0.1",
			"rawText": "New-NetIPAddress –InterfaceAlias “Local Area Connection” –IPAddress 10.10.0.10 -PrefixLength 24 –DefaultGateway 10.10.0.1",
			"lineHeight": 1.25,
			"autoResize": false,
			"customData": {
				"mindmapOrder": 0
			},
			"index": "bCG"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.414771118164026,
					-5.377965403100347
				],
				[
					74.41477111816403,
					-17.877965403100347
				],
				[
					109.23477111816283,
					-23.307069642182796
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "do8dHJsN",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "VeomlVo1",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "mSU9OAli",
			"type": "arrow",
			"x": 4725.79629140702,
			"y": 507.54463307486236,
			"width": 109.23477111816283,
			"height": 23.307069642182796,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 29659,
			"version": 197,
			"versionNonce": 360227040,
			"updated": 1773956425366,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bCH",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Set-DNSClientServerAddresses –InterfaceAlias “Local Area\nConnection” –ServerAddresses 10.12.0.1,10.12.0.2",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "E7ePXLU6",
			"type": "text",
			"x": 4840.211062525184,
			"y": 523.4166676717621,
			"width": 461,
			"height": 40,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 85875,
			"version": 102,
			"versionNonce": 680168876,
			"updated": 1773700344792,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "lTFOL0xj",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Set-DNSClientServerAddresses –InterfaceAlias “Local Area Connection” –ServerAddresses 10.12.0.1,10.12.0.2",
			"rawText": "Set-DNSClientServerAddresses –InterfaceAlias “Local Area Connection” –ServerAddresses 10.12.0.1,10.12.0.2",
			"lineHeight": 1.25,
			"autoResize": false,
			"customData": {
				"mindmapOrder": 1
			},
			"index": "bCI"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.41500000000087,
					7.525029608991488
				],
				[
					74.41500000000087,
					25.025029608991517
				],
				[
					109.23500000000058,
					32.63661425768396
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "do8dHJsN",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "E7ePXLU6",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "lTFOL0xj",
			"type": "arrow",
			"x": 4725.7960625251835,
			"y": 509.64163806277054,
			"width": 109.23500000000058,
			"height": 32.63661425768396,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 92695,
			"version": 194,
			"versionNonce": 1731442393,
			"updated": 1773700344842,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bCJ",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Netsh interface ipv4 set address name=\"Local Area\nConnection\" source=static addr=10.10.0.10\nmask=255.255.255.0 gateway=10.10.0.1",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "FmDTIKDM",
			"type": "text",
			"x": 4802.4510832771375,
			"y": 588.4166676717621,
			"width": 397,
			"height": 60,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 14506,
			"version": 101,
			"versionNonce": 335766128,
			"updated": 1773700344792,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "DiQtTgFT",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Netsh interface ipv4 set address name=\"Local Area Connection\" source=static addr=10.10.0.10 mask=255.255.255.0 gateway=10.10.0.1",
			"rawText": "Netsh interface ipv4 set address name=\"Local Area Connection\" source=static addr=10.10.0.10 mask=255.255.255.0 gateway=10.10.0.1",
			"lineHeight": 1.25,
			"autoResize": false,
			"customData": {
				"mindmapOrder": 0
			},
			"index": "bCK"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.414999999999964,
					-0.001720562390005398
				],
				[
					74.41499999999996,
					-0.001720562390005398
				],
				[
					109.23499999999967,
					0.0034972589222661554
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "EqeGnUXk",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "FmDTIKDM",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "DiQtTgFT",
			"type": "arrow",
			"x": 4688.036083277138,
			"y": 618.4183882341521,
			"width": 109.23499999999967,
			"height": 0.005217821312271553,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 53667,
			"version": 192,
			"versionNonce": 757691321,
			"updated": 1773700344842,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bCL",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Set-NetIPInterface –InterfaceAlias \"Local Area Connection\"\n–Dhcp Enabled Restart-NetAdapter –Name \"Local Area\nConnection\"",
			"fontSize": 16,
			"fontFamily": 6,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "YhBbzqz2",
			"type": "text",
			"x": 4703.545392449465,
			"y": 791.0329848182209,
			"width": 472,
			"height": 60,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 87284,
			"version": 116,
			"versionNonce": 1567400285,
			"updated": 1774274383945,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "SgYIQ4hM",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Set-NetIPInterface –InterfaceAlias \"Local Area Connection\" –Dhcp Enabled Restart-NetAdapter –Name \"Local Area Connection\"",
			"rawText": "Set-NetIPInterface –InterfaceAlias \"Local Area Connection\" –Dhcp Enabled Restart-NetAdapter –Name \"Local Area Connection\"",
			"lineHeight": 1.25,
			"autoResize": false,
			"customData": {
				"mindmapOrder": 1
			},
			"index": "bCe"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.00999999999931,
					12.803465361236647
				],
				[
					74.00999999999931,
					42.9500785648043
				],
				[
					131.13527596920176,
					55.79119462790641
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "9auwvUIG",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "YhBbzqz2",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "SgYIQ4hM",
			"type": "arrow",
			"x": 4566.825116480263,
			"y": 753.9797353194446,
			"width": 131.13527596920176,
			"height": 55.79119462790641,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 85823,
			"version": 204,
			"versionNonce": 493514173,
			"updated": 1774274383945,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bCf",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Get-NetAdapter",
			"fontSize": 16,
			"fontFamily": 6,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "m7aqlPXd",
			"type": "text",
			"x": 4824.1753264412,
			"y": 855.0031204860327,
			"width": 117.63189697265625,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 62411,
			"version": 98,
			"versionNonce": 696337305,
			"updated": 1773700344792,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "1A5chQSI",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Get-NetAdapter",
			"rawText": "Get-NetAdapter",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 0
			},
			"index": "bCg"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.01000000000022,
					-54.14393426740094
				],
				[
					74.01000000000022,
					-181.64393426740094
				],
				[
					108.42500000000018,
					-236.47561462804606
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "U7MbMM33",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "m7aqlPXd",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "1A5chQSI",
			"type": "arrow",
			"x": 4710.1653264412,
			"y": 1110.3970547534336,
			"width": 108.42500000000018,
			"height": 236.47561462804606,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 3379,
			"version": 186,
			"versionNonce": 78158201,
			"updated": 1773700344842,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bCh",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Restart-NetAdapter",
			"fontSize": 16,
			"fontFamily": 6,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "HPY1UOgC",
			"type": "text",
			"x": 4824.1753264412,
			"y": 885.0031204860327,
			"width": 144.73590087890625,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 9373,
			"version": 97,
			"versionNonce": 178916405,
			"updated": 1773700344792,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "0lvIO2re",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Restart-NetAdapter",
			"rawText": "Restart-NetAdapter",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 1
			},
			"index": "bCi"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.01000000000022,
					-47.77455920653529
				],
				[
					74.01000000000022,
					-160.2745592065353
				],
				[
					108.42500000000018,
					-208.65213405404654
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "U7MbMM33",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "HPY1UOgC",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "0lvIO2re",
			"type": "arrow",
			"x": 4710.1653264412,
			"y": 1111.527679692568,
			"width": 108.42500000000018,
			"height": 208.65213405404654,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 77902,
			"version": 184,
			"versionNonce": 455672409,
			"updated": 1773700344842,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bCj",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Get-NetIPInterface",
			"fontSize": 16,
			"fontFamily": 6,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "cvJktkxR",
			"type": "text",
			"x": 4824.1753264412,
			"y": 915.0031204860327,
			"width": 136.6238250732422,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 14406,
			"version": 96,
			"versionNonce": 378916636,
			"updated": 1773700344792,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "4J6w11zj",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Get-NetIPInterface",
			"rawText": "Get-NetIPInterface",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 2
			},
			"index": "bCk"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.01000000000022,
					-41.40518414566873
				],
				[
					74.01000000000022,
					-138.90518414566873
				],
				[
					108.42500000000018,
					-180.83276278087158
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "U7MbMM33",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "cvJktkxR",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "4J6w11zj",
			"type": "arrow",
			"x": 4710.1653264412,
			"y": 1112.6583046317014,
			"width": 108.42500000000018,
			"height": 180.83276278087158,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 11589,
			"version": 182,
			"versionNonce": 1533628217,
			"updated": 1773700344842,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bCl",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Get-NetIPAddress",
			"fontSize": 16,
			"fontFamily": 6,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "kMVe1iCW",
			"type": "text",
			"x": 4824.1753264412,
			"y": 945.0031204860327,
			"width": 132.11187744140625,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 17383,
			"version": 95,
			"versionNonce": 246790944,
			"updated": 1773700344792,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "CtGMqObs",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Get-NetIPAddress",
			"rawText": "Get-NetIPAddress",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 3
			},
			"index": "bCm"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.01000000000022,
					-35.03580908480308
				],
				[
					74.01000000000022,
					-117.53580908480308
				],
				[
					108.42500000000018,
					-153.01294858809445
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "U7MbMM33",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "kMVe1iCW",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "CtGMqObs",
			"type": "arrow",
			"x": 4710.1653264412,
			"y": 1113.7889295708358,
			"width": 108.42500000000018,
			"height": 153.01294858809445,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 35043,
			"version": 180,
			"versionNonce": 1271726105,
			"updated": 1773700344842,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bCn",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Get-NetRoute",
			"fontSize": 16,
			"fontFamily": 6,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "mZJxkw5u",
			"type": "text",
			"x": 4824.1753264412,
			"y": 975.0031204860327,
			"width": 101.48788452148438,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 59086,
			"version": 94,
			"versionNonce": 971477061,
			"updated": 1773700344792,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "gx3Nk9do",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Get-NetRoute",
			"rawText": "Get-NetRoute",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 4
			},
			"index": "bCo"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.01000000000022,
					-28.666434023937427
				],
				[
					74.01000000000022,
					-96.16643402393743
				],
				[
					108.42500000000018,
					-125.19520588072703
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "U7MbMM33",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "mZJxkw5u",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "gx3Nk9do",
			"type": "arrow",
			"x": 4710.1653264412,
			"y": 1114.91955450997,
			"width": 108.42500000000018,
			"height": 125.19520588072703,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 87143,
			"version": 178,
			"versionNonce": 1514640633,
			"updated": 1773700344843,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bCp",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Get-NetConnectionProfile",
			"fontSize": 16,
			"fontFamily": 6,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "2Q8dyJM8",
			"type": "text",
			"x": 4824.1753264412,
			"y": 1005.0031204860327,
			"width": 187.0238037109375,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 15195,
			"version": 93,
			"versionNonce": 117800339,
			"updated": 1773700344792,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "VxSutO6W",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Get-NetConnectionProfile",
			"rawText": "Get-NetConnectionProfile",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 5
			},
			"index": "bCq"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.01000000000022,
					-22.297058963070867
				],
				[
					74.01000000000022,
					-74.79705896307087
				],
				[
					108.42500000000018,
					-97.36993625820071
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "U7MbMM33",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "2Q8dyJM8",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "VxSutO6W",
			"type": "arrow",
			"x": 4710.1653264412,
			"y": 1116.0501794491036,
			"width": 108.42500000000018,
			"height": 97.36993625820071,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 45610,
			"version": 176,
			"versionNonce": 1784450521,
			"updated": 1773700344843,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bCr",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Get-DNSClientCache",
			"fontSize": 16,
			"fontFamily": 6,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "EwVuJwLW",
			"type": "text",
			"x": 4824.1753264412,
			"y": 1035.0031204860327,
			"width": 153.3278350830078,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 77134,
			"version": 92,
			"versionNonce": 47169309,
			"updated": 1773700344792,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "x00PF0uo",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Get-DNSClientCache",
			"rawText": "Get-DNSClientCache",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 6
			},
			"index": "bCs"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.01000000000022,
					-15.927683902205217
				],
				[
					74.01000000000022,
					-53.42768390220522
				],
				[
					108.42500000000018,
					-69.55192583058897
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "U7MbMM33",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "EwVuJwLW",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "x00PF0uo",
			"type": "arrow",
			"x": 4710.1653264412,
			"y": 1117.180804388238,
			"width": 108.42500000000018,
			"height": 69.55192583058897,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 91741,
			"version": 174,
			"versionNonce": 589261497,
			"updated": 1773700344843,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bCt",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Get-DNSClientServerAddress",
			"fontSize": 16,
			"fontFamily": 6,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "SK17auom",
			"type": "text",
			"x": 4824.1753264412,
			"y": 1065.0031204860327,
			"width": 216.591796875,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 96714,
			"version": 91,
			"versionNonce": 934277687,
			"updated": 1773700344792,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "4uvvimbk",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Get-DNSClientServerAddress",
			"rawText": "Get-DNSClientServerAddress",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 7
			},
			"index": "bCu"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.01000000000022,
					-9.558308841339567
				],
				[
					74.01000000000022,
					-32.05830884133957
				],
				[
					108.42500000000018,
					-41.73068226260784
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "U7MbMM33",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "SK17auom",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "4uvvimbk",
			"type": "arrow",
			"x": 4710.1653264412,
			"y": 1118.3114293273723,
			"width": 108.42500000000018,
			"height": 41.73068226260784,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 723,
			"version": 172,
			"versionNonce": 2100538265,
			"updated": 1773700344843,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bCv",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Register-DnsClient",
			"fontSize": 16,
			"fontFamily": 6,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "ZgCHZlS5",
			"type": "text",
			"x": 4824.1753264412,
			"y": 1095.0031204860327,
			"width": 138.1758575439453,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 36188,
			"version": 90,
			"versionNonce": 750872094,
			"updated": 1773700344792,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "r3DY3ndd",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Register-DnsClient",
			"rawText": "Register-DnsClient",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 8
			},
			"index": "bCw"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.01000000000022,
					-3.1889337804734623
				],
				[
					74.01000000000022,
					-10.688933780473462
				],
				[
					108.42500000000018,
					-13.912543312744674
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "U7MbMM33",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "ZgCHZlS5",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "r3DY3ndd",
			"type": "arrow",
			"x": 4710.1653264412,
			"y": 1119.4420542665061,
			"width": 108.42500000000018,
			"height": 13.912543312744674,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 40072,
			"version": 170,
			"versionNonce": 281858169,
			"updated": 1773700344843,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bCx",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Set-DnsClient",
			"fontSize": 16,
			"fontFamily": 6,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "qT24YryD",
			"type": "text",
			"x": 4824.1753264412,
			"y": 1125.0031204860327,
			"width": 102.49589538574219,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 83450,
			"version": 89,
			"versionNonce": 533948561,
			"updated": 1773700344792,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "2EK0tRLB",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Set-DnsClient",
			"rawText": "Set-DnsClient",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 9
			},
			"index": "bCy"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.01000000000022,
					3.180441280392415
				],
				[
					74.01000000000022,
					10.680441280392415
				],
				[
					108.42500000000018,
					13.907777999018663
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "U7MbMM33",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "qT24YryD",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "2EK0tRLB",
			"type": "arrow",
			"x": 4710.1653264412,
			"y": 1120.5726792056403,
			"width": 108.42500000000018,
			"height": 13.907777999018663,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 72508,
			"version": 168,
			"versionNonce": 598628697,
			"updated": 1773700344843,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bCz",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Set-DnsClientGlobalSetting",
			"fontSize": 16,
			"fontFamily": 6,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "tu5LUUDe",
			"type": "text",
			"x": 4824.1753264412,
			"y": 1155.0031204860327,
			"width": 202.70379638671875,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 39238,
			"version": 88,
			"versionNonce": 508005186,
			"updated": 1773700344793,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "EIZoSJK9",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Set-DnsClientGlobalSetting",
			"rawText": "Set-DnsClientGlobalSetting",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 10
			},
			"index": "bD0"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.01000000000022,
					9.549816341258293
				],
				[
					74.01000000000022,
					32.04981634125829
				],
				[
					108.42500000000018,
					41.72606259753434
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "U7MbMM33",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "tu5LUUDe",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "EIZoSJK9",
			"type": "arrow",
			"x": 4710.1653264412,
			"y": 1121.7033041447744,
			"width": 108.42500000000018,
			"height": 41.72606259753434,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 20414,
			"version": 166,
			"versionNonce": 1999357497,
			"updated": 1773700344843,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bD1",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Set-DnsClientServerAddress",
			"fontSize": 16,
			"fontFamily": 6,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "enrVJJwI",
			"type": "text",
			"x": 4824.1753264412,
			"y": 1185.0031204860327,
			"width": 209.95181274414062,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 9126,
			"version": 87,
			"versionNonce": 806322383,
			"updated": 1773700344793,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "Ct0CdjKY",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Set-DnsClientServerAddress",
			"rawText": "Set-DnsClientServerAddress",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 11
			},
			"index": "bD2"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.01000000000022,
					15.91919140212417
				],
				[
					74.01000000000022,
					53.41919140212417
				],
				[
					108.42500000000018,
					69.54468614663074
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "U7MbMM33",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "enrVJJwI",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "Ct0CdjKY",
			"type": "arrow",
			"x": 4710.1653264412,
			"y": 1122.8339290839085,
			"width": 108.42500000000018,
			"height": 69.54468614663074,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 38588,
			"version": 164,
			"versionNonce": 1445500697,
			"updated": 1773700344843,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bD3",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Set-NetIPAddress",
			"fontSize": 16,
			"fontFamily": 6,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "SWX0fnDW",
			"type": "text",
			"x": 4824.1753264412,
			"y": 1215.0031204860327,
			"width": 130.33587646484375,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 14328,
			"version": 86,
			"versionNonce": 836133354,
			"updated": 1773700344793,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "JqlhDTKO",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Set-NetIPAddress",
			"rawText": "Set-NetIPAddress",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 12
			},
			"index": "bD4"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.01000000000022,
					22.288566462990048
				],
				[
					74.01000000000022,
					74.78856646299005
				],
				[
					108.42500000000018,
					97.36784289135562
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "U7MbMM33",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "SWX0fnDW",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "JqlhDTKO",
			"type": "arrow",
			"x": 4710.1653264412,
			"y": 1123.9645540230426,
			"width": 108.42500000000018,
			"height": 97.36784289135562,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 37599,
			"version": 162,
			"versionNonce": 1662536697,
			"updated": 1773700344844,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bD5",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Set-NetIPv4Protocol",
			"fontSize": 16,
			"fontFamily": 6,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "GHQ87EKB",
			"type": "text",
			"x": 4824.1753264412,
			"y": 1245.0031204860327,
			"width": 149.5358123779297,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 13990,
			"version": 85,
			"versionNonce": 236499690,
			"updated": 1773700344793,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "f1DEX8SU",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Set-NetIPv4Protocol",
			"rawText": "Set-NetIPv4Protocol",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 13
			},
			"index": "bD6"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.01000000000022,
					28.657941523855925
				],
				[
					74.01000000000022,
					96.15794152385592
				],
				[
					108.42500000000109,
					125.18679896485332
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "U7MbMM33",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "GHQ87EKB",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "f1DEX8SU",
			"type": "arrow",
			"x": 4710.1653264412,
			"y": 1125.0951789621768,
			"width": 108.42500000000109,
			"height": 125.18679896485332,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 15580,
			"version": 160,
			"versionNonce": 637428953,
			"updated": 1773700344844,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bD7",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Set-NetIPInterface",
			"fontSize": 16,
			"fontFamily": 6,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "6f8UbUgq",
			"type": "text",
			"x": 4824.1753264412,
			"y": 1275.0031204860327,
			"width": 134.8478240966797,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 80671,
			"version": 84,
			"versionNonce": 310367762,
			"updated": 1773700344793,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "n2b1bZKp",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Set-NetIPInterface",
			"rawText": "Set-NetIPInterface",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 14
			},
			"index": "bD8"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.01000000000022,
					35.027316584722485
				],
				[
					74.01000000000022,
					117.52731658472248
				],
				[
					108.42500000000018,
					153.00783147077072
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "U7MbMM33",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "6f8UbUgq",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "n2b1bZKp",
			"type": "arrow",
			"x": 4710.1653264412,
			"y": 1126.2258039013102,
			"width": 108.42500000000018,
			"height": 153.00783147077072,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 25328,
			"version": 158,
			"versionNonce": 1517183417,
			"updated": 1773700344844,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bD9",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Test-Connection",
			"fontSize": 16,
			"fontFamily": 6,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "d5LrGCgn",
			"type": "text",
			"x": 4824.1753264412,
			"y": 1305.0031204860327,
			"width": 118.35189819335938,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 70210,
			"version": 83,
			"versionNonce": 60222274,
			"updated": 1773700344793,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "35uFpgjp",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Test-Connection",
			"rawText": "Test-Connection",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 15
			},
			"index": "bDA"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.01000000000022,
					41.39669164558791
				],
				[
					74.01000000000022,
					138.8966916455879
				],
				[
					108.42500000000018,
					180.82965233512505
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "U7MbMM33",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "d5LrGCgn",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "35uFpgjp",
			"type": "arrow",
			"x": 4710.1653264412,
			"y": 1127.3564288404448,
			"width": 108.42500000000018,
			"height": 180.82965233512505,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 17570,
			"version": 156,
			"versionNonce": 2106311321,
			"updated": 1773700344845,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bDB",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Test-NetConnection",
			"fontSize": 16,
			"fontFamily": 6,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "blqTBK0V",
			"type": "text",
			"x": 4824.1753264412,
			"y": 1335.0031204860327,
			"width": 144.4638671875,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 4621,
			"version": 82,
			"versionNonce": 168827030,
			"updated": 1773700344793,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "JkRiGRZn",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Test-NetConnection",
			"rawText": "Test-NetConnection",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 16
			},
			"index": "bDC"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.01000000000022,
					47.76606670645356
				],
				[
					74.01000000000022,
					160.26606670645356
				],
				[
					108.42500000000018,
					208.64697680454856
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "U7MbMM33",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "blqTBK0V",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "JkRiGRZn",
			"type": "arrow",
			"x": 4710.1653264412,
			"y": 1128.4870537795791,
			"width": 108.42500000000018,
			"height": 208.64697680454856,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 61864,
			"version": 154,
			"versionNonce": 470419321,
			"updated": 1773700344845,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bDD",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Resolve-Dnsname",
			"fontSize": 16,
			"fontFamily": 6,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "28ausXFP",
			"type": "text",
			"x": 4824.1753264412,
			"y": 1365.0031204860327,
			"width": 132.99188232421875,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 38360,
			"version": 81,
			"versionNonce": 765529774,
			"updated": 1773700344793,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "bBfons1a",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Resolve-Dnsname",
			"rawText": "Resolve-Dnsname",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 17
			},
			"index": "bDE"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.01000000000022,
					54.13544176731921
				],
				[
					74.01000000000022,
					181.6354417673192
				],
				[
					108.42500000000018,
					236.4680275614544
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "U7MbMM33",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "28ausXFP",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "bBfons1a",
			"type": "arrow",
			"x": 4710.1653264412,
			"y": 1129.6176787187135,
			"width": 108.42500000000018,
			"height": 236.4680275614544,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 86478,
			"version": 152,
			"versionNonce": 1613541465,
			"updated": 1773700344845,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bDF",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Vérifiez que la configuration réseau est correct",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "9OFNHdMP",
			"type": "text",
			"x": 4671.7950774177625,
			"y": 1710.0031204860327,
			"width": 369.4556884765625,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 27409,
			"version": 79,
			"versionNonce": 632496634,
			"updated": 1773700344793,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "hQEBeqNS",
					"type": "arrow"
				},
				{
					"id": "ULS3VIlY",
					"type": "arrow"
				},
				{
					"id": "7oW7l6Es",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Vérifiez que la configuration réseau est correct",
			"rawText": "Vérifiez que la configuration réseau est correct",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 0
			},
			"index": "bDG"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.00999999999931,
					-31.861121668370743
				],
				[
					74.00999999999931,
					-106.86112166837074
				],
				[
					108.42499999999927,
					-139.09369215207153
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "4hud0U9u",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "9OFNHdMP",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "hQEBeqNS",
			"type": "arrow",
			"x": 4557.785077417763,
			"y": 1864.3642421544034,
			"width": 108.42499999999927,
			"height": 139.09369215207153,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 18596,
			"version": 145,
			"versionNonce": 1606892857,
			"updated": 1773700344845,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bDH",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Identifier le chemin réseau entre les hôtes",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "ZmArn7TE",
			"type": "text",
			"x": 4671.7950774177625,
			"y": 1785.0031204860327,
			"width": 330.57568359375,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 47979,
			"version": 78,
			"versionNonce": 304533547,
			"updated": 1773700344793,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "ZtDqLtQC",
					"type": "arrow"
				},
				{
					"id": "E3CLheDW",
					"type": "arrow"
				},
				{
					"id": "Cgh7wBZE",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Identifier le chemin réseau entre les hôtes",
			"rawText": "Identifier le chemin réseau entre les hôtes",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 1
			},
			"index": "bDI"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.00999999999931,
					-15.931622800776267
				],
				[
					74.00999999999931,
					-53.43162280077627
				],
				[
					108.42500000000018,
					-69.54861358765856
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "4hud0U9u",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "ZmArn7TE",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "ZtDqLtQC",
			"type": "arrow",
			"x": 4557.785077417763,
			"y": 1867.184743286809,
			"width": 108.42500000000018,
			"height": 69.54861358765856,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 71738,
			"version": 143,
			"versionNonce": 708652569,
			"updated": 1773700344845,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bDJ",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Voir si l'hôte distant répond",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "K7DT2gYu",
			"type": "text",
			"x": 4671.7950774177625,
			"y": 1860.0031204860327,
			"width": 218.83180236816406,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 60226,
			"version": 77,
			"versionNonce": 246393827,
			"updated": 1773700344793,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "DJbt7LwY",
					"type": "arrow"
				},
				{
					"id": "T2nZNGKJ",
					"type": "arrow"
				},
				{
					"id": "29D2EhNJ",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Voir si l'hôte distant répond",
			"rawText": "Voir si l'hôte distant répond",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 2
			},
			"index": "bDK"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.00999999999931,
					-0.0021239331824745022
				],
				[
					74.00999999999931,
					-0.0021239331824745022
				],
				[
					108.42500000000018,
					-0.0004041240547394409
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "4hud0U9u",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "K7DT2gYu",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "DJbt7LwY",
			"type": "arrow",
			"x": 4557.785077417763,
			"y": 1870.0052444192152,
			"width": 108.42500000000018,
			"height": 0.0021239331824745022,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 86515,
			"version": 141,
			"versionNonce": 377619193,
			"updated": 1773700344845,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bDL",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Tester un service sur un hote distant",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "ushmxhTh",
			"type": "text",
			"x": 4671.7950774177625,
			"y": 1935.0031204860327,
			"width": 297.103759765625,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 78368,
			"version": 79,
			"versionNonce": 149199531,
			"updated": 1773700344793,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "H7Qdfnuq",
					"type": "arrow"
				},
				{
					"id": "TRQtQjtv",
					"type": "arrow"
				},
				{
					"id": "rcSN4XTE",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Tester un service sur un hote distant",
			"rawText": "Tester un service sur un hote distant",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 3
			},
			"index": "bDM"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.00999999999931,
					15.927374934412
				],
				[
					74.00999999999931,
					53.427374934412
				],
				[
					108.42499999999927,
					69.54915233271413
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "4hud0U9u",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "ushmxhTh",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "H7Qdfnuq",
			"type": "arrow",
			"x": 4557.785077417763,
			"y": 1872.8257455516207,
			"width": 108.42499999999927,
			"height": 69.54915233271413,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 76909,
			"version": 139,
			"versionNonce": 1360608217,
			"updated": 1773700344846,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bDN",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Voir si la passerelle par défaut répond",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "PEEqgSMd",
			"type": "text",
			"x": 4671.7950774177625,
			"y": 2010.0031204860327,
			"width": 296.38372802734375,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 64865,
			"version": 75,
			"versionNonce": 742235415,
			"updated": 1773700344793,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "L20dwEKC",
					"type": "arrow"
				},
				{
					"id": "re0WuKOa",
					"type": "arrow"
				},
				{
					"id": "4nwtUnYr",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Voir si la passerelle par défaut répond",
			"rawText": "Voir si la passerelle par défaut répond",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 4
			},
			"index": "bDO"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.00999999999931,
					31.856873802004884
				],
				[
					74.00999999999931,
					106.85687380200488
				],
				[
					108.42499999999927,
					139.0987671206533
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "4hud0U9u",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "PEEqgSMd",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "L20dwEKC",
			"type": "arrow",
			"x": 4557.785077417763,
			"y": 1875.6462466840278,
			"width": 108.42499999999927,
			"height": 139.0987671206533,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 6615,
			"version": 137,
			"versionNonce": 706107577,
			"updated": 1773700344846,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bDP",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Powershell : Get-NetIPAddress",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "RooeYOiT",
			"type": "text",
			"x": 5161.250765894325,
			"y": 1695.0031204860327,
			"width": 241.40780639648438,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 55564,
			"version": 72,
			"versionNonce": 291259742,
			"updated": 1773700344793,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "ULS3VIlY",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Powershell : Get-NetIPAddress",
			"rawText": "Powershell : Get-NetIPAddress",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 0
			},
			"index": "bDQ"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.414999999999964,
					-3.2251481266964674
				],
				[
					74.41499999999996,
					-10.725148126696467
				],
				[
					109.23500000000058,
					-13.985814251055444
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "9OFNHdMP",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "RooeYOiT",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "ULS3VIlY",
			"type": "arrow",
			"x": 5046.835765894325,
			"y": 1719.4782686127292,
			"width": 109.23500000000058,
			"height": 13.985814251055444,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 14333,
			"version": 135,
			"versionNonce": 589093273,
			"updated": 1773700344846,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bDR",
			"moveMidPointsWithElement": false
		},
		{
			"text": "netsh: ipconfig",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "dGGF0i5y",
			"type": "text",
			"x": 5161.250765894325,
			"y": 1725.0031204860327,
			"width": 113.55191040039062,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 76421,
			"version": 71,
			"versionNonce": 214504792,
			"updated": 1773700344793,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "7oW7l6Es",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "netsh: ipconfig",
			"rawText": "netsh: ipconfig",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 1
			},
			"index": "bDS"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.414999999999964,
					3.2217098024668758
				],
				[
					74.41499999999996,
					10.721709802466876
				],
				[
					109.23499999999967,
					13.986898881322304
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "9OFNHdMP",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "dGGF0i5y",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "7oW7l6Es",
			"type": "arrow",
			"x": 5046.835765894325,
			"y": 1720.5314106835658,
			"width": 109.23499999999967,
			"height": 13.986898881322304,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 37731,
			"version": 133,
			"versionNonce": 1029717625,
			"updated": 1773700344846,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bDT",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Powershell : Test-NetConnection -TraceRoute",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "hlHuoV8E",
			"type": "text",
			"x": 5122.3707610115125,
			"y": 1770.0031204860327,
			"width": 358.39971923828125,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 7820,
			"version": 70,
			"versionNonce": 180098422,
			"updated": 1773700344793,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "E3CLheDW",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Powershell : Test-NetConnection -TraceRoute",
			"rawText": "Powershell : Test-NetConnection -TraceRoute",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 0
			},
			"index": "bDU"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.414999999999054,
					-3.2254613522716227
				],
				[
					74.41499999999905,
					-10.725461352271623
				],
				[
					109.23499999999876,
					-13.985174651443685
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "ZmArn7TE",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "hlHuoV8E",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "E3CLheDW",
			"type": "arrow",
			"x": 5007.9557610115135,
			"y": 1794.4785818383043,
			"width": 109.23499999999876,
			"height": 13.985174651443685,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 18957,
			"version": 131,
			"versionNonce": 128190297,
			"updated": 1773700344846,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bDV",
			"moveMidPointsWithElement": false
		},
		{
			"text": "netsh: tracert",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "qRlU6KF7",
			"type": "text",
			"x": 5122.3707610115125,
			"y": 1800.0031204860327,
			"width": 110.8319091796875,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 38480,
			"version": 69,
			"versionNonce": 935729457,
			"updated": 1773700344793,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "Cgh7wBZE",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "netsh: tracert",
			"rawText": "netsh: tracert",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 1
			},
			"index": "bDW"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.414145507812464,
					3.2220114601871046
				],
				[
					74.41414550781246,
					10.722011460187105
				],
				[
					109.23414550781217,
					13.987222733697536
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "ZmArn7TE",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "qRlU6KF7",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "Cgh7wBZE",
			"type": "arrow",
			"x": 5007.9566155037,
			"y": 1795.5311090258456,
			"width": 109.23414550781217,
			"height": 13.987222733697536,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 30948,
			"version": 130,
			"versionNonce": 2139257056,
			"updated": 1773956430823,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bDX",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Powershell: Test-NetConnection",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "yoybynIE",
			"type": "text",
			"x": 5010.626879785927,
			"y": 1845.0031204860327,
			"width": 247.18382263183594,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 4939,
			"version": 68,
			"versionNonce": 209772270,
			"updated": 1773700344793,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "T2nZNGKJ",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Powershell: Test-NetConnection",
			"rawText": "Powershell: Test-NetConnection",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 0
			},
			"index": "bDY"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.414999999999964,
					-3.2263619235127408
				],
				[
					74.41499999999996,
					-10.72636192351274
				],
				[
					109.23499999999967,
					-13.986980992798408
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "K7DT2gYu",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "yoybynIE",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "T2nZNGKJ",
			"type": "arrow",
			"x": 4896.211879785927,
			"y": 1869.4794824095454,
			"width": 109.23499999999967,
			"height": 13.986980992798408,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 85266,
			"version": 127,
			"versionNonce": 1057670425,
			"updated": 1773700344846,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bDZ",
			"moveMidPointsWithElement": false
		},
		{
			"text": "netsh: ping",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "Vgp2as3q",
			"type": "text",
			"x": 5010.626879785927,
			"y": 1875.0031204860327,
			"width": 84.03193664550781,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 80768,
			"version": 67,
			"versionNonce": 17343588,
			"updated": 1773700344793,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "29D2EhNJ",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "netsh: ping",
			"rawText": "netsh: ping",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 1
			},
			"index": "bDa"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.414999999999964,
					3.222922305257498
				],
				[
					74.41499999999996,
					10.722922305257498
				],
				[
					109.23499999999967,
					13.988352304240607
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "K7DT2gYu",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "Vgp2as3q",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "29D2EhNJ",
			"type": "arrow",
			"x": 4896.211879785927,
			"y": 1870.5301981807752,
			"width": 109.23499999999967,
			"height": 13.988352304240607,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 76420,
			"version": 125,
			"versionNonce": 193247737,
			"updated": 1773700344846,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bDb",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Powershell : Test-NetConnection -Port",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "QXtreYEW",
			"type": "text",
			"x": 5088.8988371833875,
			"y": 1920.0031204860327,
			"width": 302.7677917480469,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 73592,
			"version": 63,
			"versionNonce": 140956228,
			"updated": 1773700344793,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "TRQtQjtv",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Powershell : Test-NetConnection -Port",
			"rawText": "Powershell : Test-NetConnection -Port",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 0
			},
			"index": "bDc"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.414999999999964,
					-3.2257310579366276
				],
				[
					74.41499999999996,
					-10.725731057936628
				],
				[
					109.23500000000058,
					-13.98589737454563
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "ushmxhTh",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "QXtreYEW",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "TRQtQjtv",
			"type": "arrow",
			"x": 4974.483837183388,
			"y": 1944.4788515439693,
			"width": 109.23500000000058,
			"height": 13.98589737454563,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 27407,
			"version": 118,
			"versionNonce": 581767897,
			"updated": 1773700344847,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bDd",
			"moveMidPointsWithElement": false
		},
		{
			"text": "netsh: Telnet",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "LDIYouDr",
			"type": "text",
			"x": 5088.8988371833875,
			"y": 1950.0031204860327,
			"width": 104.71992492675781,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 71669,
			"version": 62,
			"versionNonce": 581203066,
			"updated": 1773700344793,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "rcSN4XTE",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "netsh: Telnet",
			"rawText": "netsh: Telnet",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 1
			},
			"index": "bDe"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.414999999999964,
					3.222292112246123
				],
				[
					74.41499999999996,
					10.722292112246123
				],
				[
					109.23499999999967,
					13.987553267488465
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "ushmxhTh",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "LDIYouDr",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "rcSN4XTE",
			"type": "arrow",
			"x": 4974.483837183388,
			"y": 1945.5308283737866,
			"width": 109.23499999999967,
			"height": 13.987553267488465,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 31221,
			"version": 116,
			"versionNonce": 1763135417,
			"updated": 1773700344847,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bDf",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Powershell: Test-NetConnection",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "KSQnNFx8",
			"type": "text",
			"x": 5088.178805445106,
			"y": 1995.0031204860327,
			"width": 247.18382263183594,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 37494,
			"version": 61,
			"versionNonce": 239890918,
			"updated": 1773700344794,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "re0WuKOa",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Powershell: Test-NetConnection",
			"rawText": "Powershell: Test-NetConnection",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 0
			},
			"index": "bDg"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.414999999999964,
					-3.225736860209281
				],
				[
					74.41499999999996,
					-10.725736860209281
				],
				[
					109.23499999999967,
					-13.986355929495176
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "PEEqgSMd",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "KSQnNFx8",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "re0WuKOa",
			"type": "arrow",
			"x": 4973.763805445106,
			"y": 2019.478857346242,
			"width": 109.23499999999967,
			"height": 13.986355929495176,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 51520,
			"version": 114,
			"versionNonce": 1692856473,
			"updated": 1773700344847,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bDh",
			"moveMidPointsWithElement": false
		},
		{
			"text": "netsh: ping",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "h9VnD69c",
			"type": "text",
			"x": 5088.178805445106,
			"y": 2025.0031204860327,
			"width": 84.03193664550781,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 63847,
			"version": 60,
			"versionNonce": 985607290,
			"updated": 1773700344794,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "4nwtUnYr",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "netsh: ping",
			"rawText": "netsh: ping",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 1
			},
			"index": "bDi"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.414999999999964,
					3.2222979083330756
				],
				[
					74.41499999999996,
					10.722297908333076
				],
				[
					109.23499999999876,
					13.98772790731573
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "PEEqgSMd",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "h9VnD69c",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "4nwtUnYr",
			"type": "arrow",
			"x": 4973.763805445106,
			"y": 2020.5308225776996,
			"width": 109.23499999999876,
			"height": 13.98772790731573,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 16011,
			"version": 112,
			"versionNonce": 198145401,
			"updated": 1773700344847,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bDj",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Capturer les données des messages",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "eFKRObyS",
			"type": "text",
			"x": 4766.634982202919,
			"y": 2070.0031204860325,
			"width": 274.54376220703125,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 46107,
			"version": 59,
			"versionNonce": 438805771,
			"updated": 1773700344794,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "xncQu7pY",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Capturer les données des messages",
			"rawText": "Capturer les données des messages",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 0
			},
			"index": "bDk"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.01000000000022,
					-15.927849317260552
				],
				[
					74.01000000000022,
					-53.42784931726055
				],
				[
					108.42499999999927,
					-69.5470962205386
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "eUVI6cSe",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "eFKRObyS",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "xncQu7pY",
			"type": "arrow",
			"x": 4652.6249822029185,
			"y": 2152.180969803293,
			"width": 108.42499999999927,
			"height": 69.5470962205386,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 69041,
			"version": 110,
			"versionNonce": 1360289369,
			"updated": 1773700344847,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bDl",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Save message data",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "Is86kUrl",
			"type": "text",
			"x": 4766.634982202919,
			"y": 2100.0031204860325,
			"width": 149.18385314941406,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 21258,
			"version": 58,
			"versionNonce": 444741734,
			"updated": 1773700344794,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "qI1u99sk",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Save message data",
			"rawText": "Save message data",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 1
			},
			"index": "bDm"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.01000000000022,
					-9.557558962403164
				],
				[
					74.01000000000022,
					-32.057558962403164
				],
				[
					108.42500000000018,
					-41.73144899192948
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "eUVI6cSe",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "Is86kUrl",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "qI1u99sk",
			"type": "arrow",
			"x": 4652.6249822029185,
			"y": 2153.3106794484356,
			"width": 108.42500000000018,
			"height": 41.73144899192948,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 20809,
			"version": 108,
			"versionNonce": 1938369337,
			"updated": 1773700344847,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bDn",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Import message data",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "HxWgEmjp",
			"type": "text",
			"x": 4766.634982202919,
			"y": 2130.0031204860325,
			"width": 166.4638214111328,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 44937,
			"version": 57,
			"versionNonce": 857435539,
			"updated": 1773700344794,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "D4A4rHdS",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Import message data",
			"rawText": "Import message data",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 2
			},
			"index": "bDo"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.01000000000022,
					-3.1872686075462298
				],
				[
					74.01000000000022,
					-10.68726860754623
				],
				[
					108.42500000000018,
					-13.910612682115698
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "eUVI6cSe",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "HxWgEmjp",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "D4A4rHdS",
			"type": "arrow",
			"x": 4652.6249822029185,
			"y": 2154.4403890935787,
			"width": 108.42500000000018,
			"height": 13.910612682115698,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 11115,
			"version": 106,
			"versionNonce": 194075673,
			"updated": 1773700344847,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bDp",
			"moveMidPointsWithElement": false
		},
		{
			"text": "View message data",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "aC00tQxh",
			"type": "text",
			"x": 4766.634982202919,
			"y": 2160.0031204860325,
			"width": 146.07986450195312,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 45295,
			"version": 56,
			"versionNonce": 26152575,
			"updated": 1773700344794,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "Pe69alSG",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "View message data",
			"rawText": "View message data",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 3
			},
			"index": "bDq"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.01000000000022,
					3.1830217473102493
				],
				[
					74.01000000000022,
					10.68302174731025
				],
				[
					108.42500000000018,
					13.909970266804066
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "eUVI6cSe",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "aC00tQxh",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "Pe69alSG",
			"type": "arrow",
			"x": 4652.6249822029185,
			"y": 2155.570098738722,
			"width": 108.42500000000018,
			"height": 13.909970266804066,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 9930,
			"version": 104,
			"versionNonce": 1495298297,
			"updated": 1773700344847,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bDr",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Filter message data",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "oS1pt1F4",
			"type": "text",
			"x": 4766.634982202919,
			"y": 2190.0031204860325,
			"width": 155.13583374023438,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 2538,
			"version": 55,
			"versionNonce": 557155018,
			"updated": 1773700344794,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "xu0SVpeD",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Filter message data",
			"rawText": "Filter message data",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 4
			},
			"index": "bDs"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.01000000000022,
					9.553312102167183
				],
				[
					74.01000000000022,
					32.05331210216718
				],
				[
					108.42499999999927,
					41.73049840625299
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "eUVI6cSe",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "oS1pt1F4",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "xu0SVpeD",
			"type": "arrow",
			"x": 4652.6249822029185,
			"y": 2156.6998083838653,
			"width": 108.42499999999927,
			"height": 41.73049840625299,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 5730,
			"version": 102,
			"versionNonce": 1371138521,
			"updated": 1773700344848,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bDt",
			"moveMidPointsWithElement": false
		},
		{
			"text": "Create charts from captured data",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "wpjR1HKp",
			"type": "text",
			"x": 4766.634982202919,
			"y": 2220.0031204860325,
			"width": 267.88775634765625,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 56786,
			"version": 54,
			"versionNonce": 871498466,
			"updated": 1773700344794,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "JiZAY2FT",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "Create charts from captured data",
			"rawText": "Create charts from captured data",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 5
			},
			"index": "bDu"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.01000000000022,
					15.923602457024117
				],
				[
					74.01000000000022,
					53.42360245702412
				],
				[
					108.42500000000018,
					69.54655660199523
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "eUVI6cSe",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "wpjR1HKp",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "JiZAY2FT",
			"type": "arrow",
			"x": 4652.6249822029185,
			"y": 2157.8295180290083,
			"width": 108.42500000000018,
			"height": 69.54655660199523,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 39577,
			"version": 100,
			"versionNonce": 1852917433,
			"updated": 1773700344848,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bDv",
			"moveMidPointsWithElement": false
		},
		{
			"id": "KBZ3u5LK",
			"type": "image",
			"x": 792.5682811194597,
			"y": -1320.6099060065544,
			"width": 447.35654482236487,
			"height": 234.8507855081732,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 40208,
			"version": 316,
			"versionNonce": 623402155,
			"updated": 1773700344794,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "zTQfwKq6",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"fileId": "8b174d273aaf8e65c8c56952582d92961d5fc40c",
			"scale": [
				1,
				1
			],
			"crop": null,
			"customData": {
				"mindmapOrder": 0
			},
			"index": "bDw",
			"status": "pending"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					-34.00999999999999,
					-0.002123991120924984
				],
				[
					-74.00999999999999,
					-0.002123991120924984
				],
				[
					-108.42499999999995,
					0.018059410395380837
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "dYh5OL5V",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "KBZ3u5LK",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "zTQfwKq6",
			"type": "arrow",
			"x": 1353.9348259418246,
			"y": -1203.1823892613468,
			"width": 108.42499999999995,
			"height": 0.02018340151630582,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 41537,
			"version": 360,
			"versionNonce": 971638681,
			"updated": 1773700344848,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bDx",
			"moveMidPointsWithElement": false
		},
		{
			"id": "FXVSbEkf",
			"type": "image",
			"x": 710.6151742547381,
			"y": -1060.7591204983812,
			"width": 473.0497029566177,
			"height": 272.96685509174796,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 80231,
			"version": 179,
			"versionNonce": 887118954,
			"updated": 1773700344794,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "WXO5JIO3",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"fileId": "e9f9c6d0ce14e1516f56ddc0f711d89fd38f3c12",
			"scale": [
				1,
				1
			],
			"crop": null,
			"customData": {
				"mindmapOrder": 0
			},
			"index": "bDy",
			"status": "pending"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					-34.00999999999976,
					-0.0021236926534129452
				],
				[
					-74.00999999999976,
					-0.0021236926534129452
				],
				[
					-108.42499999999973,
					0.021333951562496623
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "mFVUT82r",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "FXVSbEkf",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "WXO5JIO3",
			"type": "arrow",
			"x": 1297.6748772113556,
			"y": -924.2735692598538,
			"width": 108.42499999999973,
			"height": 0.023457644215909568,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 69404,
			"version": 224,
			"versionNonce": 509062265,
			"updated": 1773700344848,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bDz",
			"moveMidPointsWithElement": false
		},
		{
			"text": "HTTP",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "LhcXwB1s",
			"type": "text",
			"x": 1208.5648711078402,
			"y": -762.7922654066333,
			"width": 47.759979248046875,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.98,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 66973,
			"version": 47,
			"versionNonce": 378608498,
			"updated": 1773700344794,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "7boqreBW",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "HTTP",
			"rawText": "HTTP",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 0
			},
			"index": "bE0"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					-34.00999999999999,
					-19.11882734977678
				],
				[
					-74.00999999999999,
					-64.11882734977678
				],
				[
					-108.02000000000021,
					-83.24546812986011
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "H60SKkzE",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "LhcXwB1s",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "7boqreBW",
			"type": "arrow",
			"x": 1370.334850355887,
			"y": -666.1734380568565,
			"width": 108.02000000000021,
			"height": 83.24546812986011,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 17112,
			"version": 85,
			"versionNonce": 1937618265,
			"updated": 1773700344849,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bE1",
			"moveMidPointsWithElement": false
		},
		{
			"text": "HTTPS",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "IfQNBJA2",
			"type": "text",
			"x": 1198.6128752582308,
			"y": -732.7922654066333,
			"width": 57.71197509765625,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 94332,
			"version": 42,
			"versionNonce": 307033605,
			"updated": 1773700344794,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "kt0o991v",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "HTTPS",
			"rawText": "HTTPS",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 1
			},
			"index": "bE2"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					-34.00999999999999,
					-12.746592925898199
				],
				[
					-74.00999999999999,
					-42.7465929258982
				],
				[
					-108.42500000000018,
					-55.64863566997428
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "H60SKkzE",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "IfQNBJA2",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "kt0o991v",
			"type": "arrow",
			"x": 1370.334850355887,
			"y": -665.0456724807351,
			"width": 108.42500000000018,
			"height": 55.64863566997428,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 71305,
			"version": 77,
			"versionNonce": 1286578745,
			"updated": 1773700344849,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bE3",
			"moveMidPointsWithElement": false
		},
		{
			"text": "FTP",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "MwkbpuGq",
			"type": "text",
			"x": 1220.8688719623324,
			"y": -702.7922654066333,
			"width": 35.45597839355469,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 65975,
			"version": 41,
			"versionNonce": 967834017,
			"updated": 1773700344794,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "jowOARwu",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "FTP",
			"rawText": "FTP",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 2
			},
			"index": "bE4"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					-34.00999999999999,
					-6.374358502019845
				],
				[
					-74.00999999999999,
					-21.374358502019845
				],
				[
					-108.42500000000018,
					-27.824878478277583
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "H60SKkzE",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "MwkbpuGq",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "jowOARwu",
			"type": "arrow",
			"x": 1370.334850355887,
			"y": -663.9179069046135,
			"width": 108.42500000000018,
			"height": 27.824878478277583,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 89577,
			"version": 75,
			"versionNonce": 114357017,
			"updated": 1773700344849,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bE5",
			"moveMidPointsWithElement": false
		},
		{
			"text": "RDP",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "7yjDuo09",
			"type": "text",
			"x": 1220.9008696429964,
			"y": -672.7922654066333,
			"width": 35.423980712890625,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 42167,
			"version": 40,
			"versionNonce": 884527444,
			"updated": 1773700344794,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "RjL1hGDB",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "RDP",
			"rawText": "RDP",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 3
			},
			"index": "bE6"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					-34.00999999999999,
					-0.002124078141264363
				],
				[
					-74.00999999999999,
					-0.002124078141264363
				],
				[
					-108.42500000000018,
					-0.00040348051732053136
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "H60SKkzE",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "7yjDuo09",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "RjL1hGDB",
			"type": "arrow",
			"x": 1370.334850355887,
			"y": -662.790141328492,
			"width": 108.42500000000018,
			"height": 0.002124078141264363,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 40428,
			"version": 73,
			"versionNonce": 374679545,
			"updated": 1773700344849,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bE7",
			"moveMidPointsWithElement": false
		},
		{
			"text": "SMB",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "RtHLw1hd",
			"type": "text",
			"x": 1221.9408629291293,
			"y": -642.7922654066333,
			"width": 34.38398742675781,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 70767,
			"version": 39,
			"versionNonce": 835310131,
			"updated": 1773700344794,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "NMIcloGM",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "SMB",
			"rawText": "SMB",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 4
			},
			"index": "bE8"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					-34.00999999999999,
					6.370110345737089
				],
				[
					-74.00999999999999,
					21.37011034573709
				],
				[
					-108.42499999999995,
					27.8240888119509
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "H60SKkzE",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "RtHLw1hd",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "NMIcloGM",
			"type": "arrow",
			"x": 1370.334850355887,
			"y": -661.6623757523704,
			"width": 108.42499999999995,
			"height": 27.8240888119509,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 24690,
			"version": 71,
			"versionNonce": 356499673,
			"updated": 1773700344849,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bE9",
			"moveMidPointsWithElement": false
		},
		{
			"text": "SMTP",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "mt1chYg7",
			"type": "text",
			"x": 1209.2368681781527,
			"y": -612.7922654066333,
			"width": 47.087982177734375,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 21593,
			"version": 38,
			"versionNonce": 249386990,
			"updated": 1773700344794,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "VustJf7N",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "SMTP",
			"rawText": "SMTP",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 5
			},
			"index": "bEA"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					-34.00999999999999,
					12.742344769615556
				],
				[
					-74.00999999999999,
					42.742344769615556
				],
				[
					-108.42499999999995,
					55.64817124629781
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "H60SKkzE",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "mt1chYg7",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "VustJf7N",
			"type": "arrow",
			"x": 1370.334850355887,
			"y": -660.5346101762489,
			"width": 108.42499999999995,
			"height": 55.64817124629781,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 35498,
			"version": 69,
			"versionNonce": 287587769,
			"updated": 1773700344849,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bEB",
			"moveMidPointsWithElement": false
		},
		{
			"text": "POP3",
			"fontSize": 16,
			"fontFamily": 5,
			"textAlign": "center",
			"verticalAlign": "middle",
			"id": "SaBXGOmg",
			"type": "text",
			"x": 1211.9888670795199,
			"y": -582.7922654066333,
			"width": 44.33598327636719,
			"height": 20,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 91910,
			"version": 37,
			"versionNonce": 214340970,
			"updated": 1773700344794,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "8y28H3mz",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"containerId": null,
			"originalText": "POP3",
			"rawText": "POP3",
			"lineHeight": 1.25,
			"autoResize": true,
			"customData": {
				"mindmapOrder": 6
			},
			"index": "bEC"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					-34.00999999999999,
					19.11457919349391
				],
				[
					-74.00999999999999,
					64.11457919349391
				],
				[
					-108.42500000000018,
					83.47259180218589
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "H60SKkzE",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "SaBXGOmg",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "8y28H3mz",
			"type": "arrow",
			"x": 1370.334850355887,
			"y": -659.4068446001272,
			"width": 108.42500000000018,
			"height": 83.47259180218589,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 40679,
			"version": 67,
			"versionNonce": 421928601,
			"updated": 1773700344849,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bED",
			"moveMidPointsWithElement": false
		},
		{
			"id": "865pAN4t",
			"type": "image",
			"x": 981.473581590901,
			"y": -487.7922654066333,
			"width": 327.4712486233845,
			"height": 367.31565910227533,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 75331,
			"version": 68,
			"versionNonce": 992106430,
			"updated": 1773700344795,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "34RUzl3T",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"fileId": "16a95b448353833c15b28bbd8dc2e76e38218e6a",
			"scale": [
				1,
				1
			],
			"crop": null,
			"customData": {
				"mindmapOrder": 0.5
			},
			"index": "bEE",
			"status": "pending"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					-34.00999999999999,
					5.308769135186935
				],
				[
					-74.00999999999999,
					17.808769135186935
				],
				[
					-108.42499999999995,
					23.213291242200455
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "8kn8OrNt",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "865pAN4t",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "34RUzl3T",
			"type": "arrow",
			"x": 1422.9548302142855,
			"y": -328.1932049906826,
			"width": 108.42499999999995,
			"height": 23.213291242200455,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 10723,
			"version": 97,
			"versionNonce": 200860537,
			"updated": 1773700344849,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bEF",
			"moveMidPointsWithElement": false
		},
		{
			"id": "hJQMuIGf",
			"type": "image",
			"x": -367.6506342626047,
			"y": 458.90480315023916,
			"width": 606.0336487287653,
			"height": 201.66292104250294,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 77292,
			"version": 120,
			"versionNonce": 926495576,
			"updated": 1773700344795,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "FFTbj4YZ",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"fileId": "73b580d870ca59fd3f235a8bc4da16c01b0215fb",
			"scale": [
				1,
				1
			],
			"crop": null,
			"customData": {
				"mindmapOrder": 1
			},
			"index": "bEG",
			"status": "pending"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					-34.81999999999999,
					42.383081690362786
				],
				[
					-74.82,
					139.8746039884035
				],
				[
					-109.63999999999999,
					182.26112468142105
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "XOcZ3OrY",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "hJQMuIGf",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "FFTbj4YZ",
			"type": "arrow",
			"x": 353.2030144661606,
			"y": 371.1158985340668,
			"width": 109.63999999999999,
			"height": 182.26112468142105,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 29015,
			"version": 148,
			"versionNonce": 635440217,
			"updated": 1773700344850,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bEH",
			"moveMidPointsWithElement": false
		},
		{
			"id": "w0sSX2Ej",
			"type": "image",
			"x": -512.9522790496119,
			"y": 68.93871395807628,
			"width": 751.3352935157725,
			"height": 377.96608919216294,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 19276,
			"version": 168,
			"versionNonce": 295604540,
			"updated": 1773700344795,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "sZgbEpDM",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"fileId": "78163474900cb75120466da0ab1e4bb97d9f8041",
			"scale": [
				1,
				1
			],
			"crop": null,
			"customData": {
				"mindmapOrder": 0
			},
			"index": "bEI",
			"status": "pending"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					-34.81999999999999,
					-23.227128754307657
				],
				[
					-74.82,
					-76.64285901493339
				],
				[
					-109.63999999999999,
					-99.81562736602996
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "XOcZ3OrY",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "w0sSX2Ej",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "sZgbEpDM",
			"type": "arrow",
			"x": 353.2030144661606,
			"y": 361.272482699404,
			"width": 109.63999999999999,
			"height": 99.81562736602996,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 86757,
			"version": 194,
			"versionNonce": 1320098105,
			"updated": 1773700344850,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bEJ",
			"moveMidPointsWithElement": false
		},
		{
			"id": "s90w6uYQ",
			"type": "image",
			"x": -766.2564867581964,
			"y": 1210.5677241927422,
			"width": 1222.2193809850992,
			"height": 202.4636567554762,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 26141,
			"version": 193,
			"versionNonce": 501636530,
			"updated": 1773700344795,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "IsbELg8q",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"fileId": "3432892c38112cebb24b0132ae28f9131d237e27",
			"scale": [
				1,
				1
			],
			"crop": null,
			"customData": {
				"mindmapOrder": 2
			},
			"index": "bEK",
			"status": "pending"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					-34.414999999999964,
					23.627152074791184
				],
				[
					-74.41499999999996,
					78.62715207479118
				],
				[
					-109.2349999999999,
					102.5105496575884
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "0CM0qiwB",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "s90w6uYQ",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "IsbELg8q",
			"type": "arrow",
			"x": 570.3778942269028,
			"y": 1205.672400495689,
			"width": 109.2349999999999,
			"height": 102.5105496575884,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 27066,
			"version": 219,
			"versionNonce": 667519513,
			"updated": 1773700344850,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bEL",
			"moveMidPointsWithElement": false
		},
		{
			"id": "rHwo5qJW",
			"type": "image",
			"x": 807.985933867966,
			"y": 1438.0313809482182,
			"width": 443.2371532300305,
			"height": 310.4103841838976,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 0.36,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 56604,
			"version": 87,
			"versionNonce": 725535313,
			"updated": 1773700344795,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "HrYjohD8",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"fileId": "a3c688b47b82e6d9699127e7c8be49454f39d8f8",
			"scale": [
				1,
				1
			],
			"crop": null,
			"customData": {
				"mindmapOrder": 0
			},
			"index": "bEM",
			"status": "pending"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					-34.00999999999976,
					-0.002124107644704054
				],
				[
					-74.00999999999976,
					-0.002124107644704054
				],
				[
					-108.82999999999993,
					0.0248672074139904
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "Q8FPdmzE",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "rHwo5qJW",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "HrYjohD8",
			"type": "arrow",
			"x": 1365.2330870979963,
			"y": 1593.2386971478118,
			"width": 108.82999999999993,
			"height": 0.026991315058694454,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 37991,
			"version": 110,
			"versionNonce": 1512234745,
			"updated": 1773700344850,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bEN",
			"moveMidPointsWithElement": false
		},
		{
			"id": "gCIaYdMb",
			"type": "image",
			"x": 597.6182057505888,
			"y": 1773.441765132116,
			"width": 579.6449204099077,
			"height": 347.61634299784754,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 65839,
			"version": 90,
			"versionNonce": 551014714,
			"updated": 1773700344795,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"id": "5qaaiqv2",
					"type": "arrow"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"fileId": "556c337f860e75c521f53c4efe0459d0aa992799",
			"scale": [
				1,
				1
			],
			"crop": null,
			"customData": {
				"mindmapOrder": 0
			},
			"index": "bEO",
			"status": "pending"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					-34.00999999999976,
					-0.0021237152507183055
				],
				[
					-74.00999999999976,
					-0.0021237152507183055
				],
				[
					-108.42499999999973,
					0.027741048463894913
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "vUNQSJeX",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "gCIaYdMb",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "5qaaiqv2",
			"type": "arrow",
			"x": 1291.2731261604963,
			"y": 1947.2520603462904,
			"width": 108.42499999999973,
			"height": 0.02986476371461322,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 48870,
			"version": 112,
			"versionNonce": 608081881,
			"updated": 1773700344850,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bEP",
			"moveMidPointsWithElement": false
		},
		{
			"id": "3YQnrInf",
			"type": "image",
			"x": 4713.84707087015,
			"y": -1543.4564065214136,
			"width": 447.56240556790954,
			"height": 473.3451733923534,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 51528,
			"version": 181,
			"versionNonce": 897838895,
			"updated": 1773700344795,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"type": "arrow",
					"id": "hTaz2eXD"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"fileId": "3896c95cbb6a99f9cb215e557a1bbaae8276e0be",
			"scale": [
				1,
				1
			],
			"crop": null,
			"customData": {
				"mindmapOrder": 0
			},
			"index": "bEQ",
			"status": "pending"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.01000000000022,
					-0.004246122806762287
				],
				[
					74.01000000000022,
					-0.004246122806762287
				],
				[
					108.42500000000018,
					0.03643379554364401
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "FcyFwE3m",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "3YQnrInf",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "hTaz2eXD",
			"type": "arrow",
			"x": 4599.83707087015,
			"y": -1306.77957370243,
			"width": 108.42500000000018,
			"height": 0.0406799183504063,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 33394,
			"version": 198,
			"versionNonce": 674247865,
			"updated": 1773700344850,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bER",
			"moveMidPointsWithElement": false
		},
		{
			"id": "QsfFIW5a",
			"type": "image",
			"x": 4533.6868535849935,
			"y": -75.11123312906034,
			"width": 180.00000000000003,
			"height": 66.35593220338984,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 98891,
			"version": 20,
			"versionNonce": 631929373,
			"updated": 1773700344795,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"type": "arrow",
					"id": "UA24bXf7"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"fileId": "dd50bdcf5ce9951fecde36ff8b5fa27daea5ac17",
			"scale": [
				1,
				1
			],
			"crop": null,
			"customData": {
				"mindmapOrder": 3
			},
			"index": "bES",
			"status": "pending"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.01000000000022,
					13.803985884785277
				],
				[
					74.01000000000022,
					46.30398588478528
				],
				[
					108.42500000000018,
					60.28449750307406
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "dhYOmVib",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "QsfFIW5a",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "UA24bXf7",
			"type": "arrow",
			"x": 4419.676853584993,
			"y": -104.4872529121507,
			"width": 108.42500000000018,
			"height": 60.28449750307406,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 1085,
			"version": 36,
			"versionNonce": 2040214937,
			"updated": 1773700344850,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bET",
			"moveMidPointsWithElement": false
		},
		{
			"id": "OMq78OHY",
			"type": "image",
			"x": 4682.871871777419,
			"y": 646.9074316639606,
			"width": 458.6711184303381,
			"height": 106.65414825000238,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": null,
			"seed": 8003,
			"version": 141,
			"versionNonce": 897448691,
			"updated": 1774274382043,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [
				{
					"type": "arrow",
					"id": "w0A25ABe"
				}
			],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"fileId": "c4a50414038417863a10e6576feed034a36daf7a",
			"scale": [
				1,
				1
			],
			"crop": null,
			"customData": {
				"mindmapOrder": 0
			},
			"index": "bEU",
			"status": "pending"
		},
		{
			"points": [
				[
					0,
					0
				],
				[
					34.00999999999931,
					-5.311836936561804
				],
				[
					74.00999999999931,
					-17.811836936561804
				],
				[
					110.60750399901735,
					-46.16428691269107
				]
			],
			"elbowed": false,
			"lastCommittedPoint": null,
			"startBinding": {
				"elementId": "9auwvUIG",
				"mode": "orbit",
				"fixedPoint": [
					0.9999,
					0.5001
				]
			},
			"endBinding": {
				"elementId": "OMq78OHY",
				"mode": "orbit",
				"fixedPoint": [
					0.0001,
					0.5001
				]
			},
			"startArrowhead": null,
			"endArrowhead": null,
			"id": "w0A25ABe",
			"type": "arrow",
			"x": 4566.825116480263,
			"y": 750.7717310154592,
			"width": 110.60750399901735,
			"height": 46.16428691269107,
			"angle": 0,
			"strokeColor": "#000000",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1.17,
			"strokeStyle": "solid",
			"roughness": 0,
			"opacity": 100,
			"roundness": {
				"type": 2
			},
			"seed": 35021,
			"version": 157,
			"versionNonce": 1552426131,
			"updated": 1774274382044,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"customData": {
				"isBranch": true
			},
			"index": "bEV",
			"moveMidPointsWithElement": false
		},
		{
			"id": "BCgOs5Vz",
			"type": "image",
			"x": 2466.325538456963,
			"y": 122.90543861519768,
			"width": 738.2897997125135,
			"height": 692.1466872304815,
			"angle": 0,
			"strokeColor": "transparent",
			"backgroundColor": "transparent",
			"fillStyle": "hachure",
			"strokeWidth": 1,
			"strokeStyle": "solid",
			"roughness": 1,
			"opacity": 100,
			"roundness": null,
			"seed": 34342,
			"version": 208,
			"versionNonce": 1253225766,
			"updated": 1779834700995,
			"isDeleted": false,
			"groupIds": [],
			"boundElements": [],
			"link": null,
			"locked": false,
			"frameId": null,
			"hasTextLink": false,
			"fileId": "0e3a9b5d5486fb7b878db7e9250c570c9104c716",
			"scale": [
				1,
				1
			],
			"crop": null,
			"index": "bEW"
		}
	],
	"appState": {
		"theme": "dark",
		"viewBackgroundColor": "transparent",
		"currentItemStrokeColor": "#1e1e1e",
		"currentItemBackgroundColor": "#ced4da",
		"currentItemFillStyle": "solid",
		"currentItemStrokeWidth": 4,
		"currentItemStrokeStyle": "solid",
		"currentItemRoughness": 0,
		"currentItemOpacity": 100,
		"currentItemFontFamily": 5,
		"currentItemFontSize": 28,
		"currentItemTextAlign": "center",
		"currentItemStartArrowhead": null,
		"currentItemEndArrowhead": null,
		"currentItemArrowType": "round",
		"currentItemFrameRole": null,
		"scrollX": 3186.1468422773355,
		"scrollY": 2952.3986641794777,
		"zoom": {
			"value": 0.142036
		},
		"currentItemRoundness": "sharp",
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