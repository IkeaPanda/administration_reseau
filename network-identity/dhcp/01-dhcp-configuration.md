\# Configuration DHCP — EduTech Campus



\## 1. Objectif



Ce document présente la configuration prévue du service DHCP pour attribuer automatiquement des adresses IP aux appareils du réseau interne.



\## 2. Paramètres réseau



| Paramètre | Valeur |

|---|---|

| Logiciel prévu | ISC DHCP Server |

| Interface | enp0s8 |

| Adresse du serveur | 192.168.20.1 |

| Sous-réseau | 192.168.20.0/24 |

| Passerelle | 192.168.20.1 |

| DNS | 192.168.20.1 |

| Domaine | edutech.local |



\## 3. Plage d'adresses



La plage DHCP sera réservée aux appareils clients du LAN.



| Paramètre | Valeur |

|---|---|

| Début de plage | À déterminer |

| Fin de plage | À déterminer |

| Masque | 255.255.255.0 |

| Durée du bail | À déterminer |



Les adresses des serveurs et équipements réseau seront exclues de la plage dynamique afin d'éviter les conflits IP.



\## 4. Réservations DHCP



Des réservations seront configurées pour les équipements qui doivent conserver une adresse IP précise.



Chaque réservation associera une adresse MAC à une adresse IPv4.



| Équipement | Adresse IP prévue | Adresse MAC |

|---|---|---|

| Serveur DNS | 192.168.20.1 | Non applicable (adresse statique) |

| Serveur LDAP | À déterminer | À déterminer |

| Serveur de fichiers | À déterminer | À déterminer |



Les réservations seront complétées lorsque les équipements seront identifiés.



\## 5. Sécurité et accès



\- Limiter le service DHCP au réseau LAN.

\- Écouter uniquement sur l'interface enp0s8.

\- Éviter les conflits entre les adresses statiques et dynamiques.

\- Ne pas distribuer de baux aux réseaux DMZ et Gestion sans besoin particulier.



\## 6. Vérification



Après l'installation et la configuration, les commandes suivantes permettront de vérifier le service :



```bash

sudo dhcpd -t

sudo systemctl status isc-dhcp-server

sudo journalctl -u isc-dhcp-server

sudo cat /var/lib/dhcp/dhcpd.leases
```



## 7. État de l'implantation

Le service DHCP n'est pas encore installé ni configuré.

Les éléments suivants restent à réaliser :

- Installer et configurer ISC DHCP Server.
- Définir la plage d'adresses dynamiques.
- Configurer les réservations nécessaires.
- Limiter le service à l'interface enp0s8.
- Vérifier l'attribution des baux aux clients du LAN.