# Notes d'implémentation – EduTech Campus

## 1. Environnement

- Système : Ubuntu Server 24.04
- Hyperviseur : Oracle VirtualBox
- Machine virtuelle existante réutilisée pour le projet
- Configuration réseau : 4 interfaces virtuelles

## 2. Configuration réseau actuelle

| Interface | Réseau | Adresse IP |
|---|---|---|
| enp0s3 | NAT | 10.0.2.15/24 |
| enp0s8 | LAN | 192.168.20.1/24 |
| enp0s9 | DMZ | 192.168.10.1/24 |
| enp0s10 | Management | 192.168.56.10/24 |

Passerelle par défaut : `10.0.2.2`

Adaptateur Host-Only de l'hôte : `192.168.56.1/24`

## 3. État initial de la machine

- Les quatre interfaces réseau sont actives.
- Les adresses IP correspondent au plan réseau retenu.
- Le routage IPv4 est activé (`net.ipv4.ip_forward = 1`).
- UFW est actuellement inactif.
- Une capture instantanée VirtualBox a été créée avant les modifications du projet.

## 4. Services à déployer

| Service | Rôle | Zone prévue |
|---|---|---|
| BIND9 | DNS interne | LAN |
| DHCP | Attribution des adresses IP | LAN |
| OpenLDAP | Annuaire centralisé | LAN |
| Samba | Partage de fichiers | LAN |
| CUPS | Gestion de l'impression | LAN |
| Nginx | Reverse proxy HTTPS | DMZ |
| Docker | Hébergement de l'application | LAN |
| Prometheus | Collecte des métriques | Management |
| Grafana | Visualisation et alertes | Management |

## 5. Sécurité prévue

- Politique de pare-feu restrictive.
- Accès SSH par clé Ed25519 uniquement.
- Connexion directe de root interdite.
- Authentification par mot de passe SSH désactivée.
- Fail2ban pour protéger le service SSH.
- Accès aux services limité selon les zones réseau.
- Réseaux Docker isolés lorsque nécessaire.

## 6. Points à vérifier pendant l'implémentation

- Vérifier la configuration SSH réellement active.
- Vérifier et configurer UFW avant d'exposer les services.
- Configurer DHCP uniquement sur l'interface LAN.
- Restreindre l'accès aux interfaces d'administration.
- Vérifier les règles de communication entre les zones.
- Tester chaque service après son installation.
- Documenter les procédures de sauvegarde et de restauration.

## 7. Limites de l'environnement

Le projet utilise actuellement une seule machine virtuelle avec plusieurs interfaces réseau. Cette architecture permet de simuler les différentes zones, mais ne constitue pas une infrastructure réellement redondante à haute disponibilité.

L'accès externe à la DMZ dépendra également de la configuration réseau de VirtualBox.