# EduTech Campus — Notes d'implémentation

## 1. Environnement

- Système : Ubuntu Server 24.04
- Hyperviseur : Oracle VirtualBox
- Architecture : une VM principale avec quatre interfaces réseau
- Pare-feu : UFW
- Routage : assuré par Ubuntu Server

## 2. Configuration réseau actuelle

| Interface | Adresse IP | Rôle |
|---|---|---|
| enp0s3 | 10.0.2.15/24 | NAT / accès Internet |
| enp0s8 | 192.168.20.1/24 | LAN |
| enp0s9 | 192.168.10.1/24 | DMZ |
| enp0s10 | 192.168.56.10/24 | Management |

Passerelle par défaut : `10.0.2.2` via `enp0s3`.

Les quatre interfaces sont actuellement actives.

Le réseau de gestion utilise un adaptateur Host-Only VirtualBox. L'adresse de l'adaptateur hôte est `192.168.56.1/24`.

Le routage IPv4 a été activé sur le serveur.

## 3. Pare-feu UFW

UFW est actif avec les politiques par défaut suivantes :

- Entrées : deny
- Sorties : allow
- Trafic routé : deny
- Journalisation : activée (low)

Règles actuellement configurées :

| Service | Interface | Source autorisée |
|---|---|---|
| SSH (22/tcp) | enp0s10 | 192.168.56.0/24 |
| DNS (53) | enp0s8 | 192.168.20.0/24 |
| DNS (53) | enp0s9 | 192.168.10.0/24 |
| DHCP (67/udp) | enp0s8 | Anywhere |
| LDAP (636/tcp) | enp0s8 | 192.168.20.0/24 |
| Samba (445/tcp) | enp0s8 | 192.168.20.0/24 |
| CUPS (631/tcp) | enp0s8 | 192.168.20.0/24 |
| Grafana (3000/tcp) | enp0s10 | 192.168.56.0/24 |
| Prometheus (9090/tcp) | enp0s10 | 192.168.56.0/24 |
| HTTP (80/tcp) | enp0s9 | 192.168.10.0/24 |
| HTTPS (443/tcp) | enp0s9 | 192.168.10.0/24 |

La règle DHCP autorise actuellement toutes les sources sur l'interface LAN. Elle devra être réévaluée lors de la configuration du service.

L'accès HTTP/HTTPS est actuellement limité à la zone DMZ. L'exposition publique du serveur n'est pas encore configurée.

La règle permettant à Prometheus de communiquer avec Node Exporter (9100/tcp) reste à ajouter lorsque le service sera déployé.

## 4. Sécurité et accès distant

Les mesures suivantes ont été configurées :

- Connexion SSH par clé publique.
- Connexion directe de l'utilisateur root désactivée.
- Authentification SSH par mot de passe désactivée.
- Authentification par clé publique activée.
- Fail2ban installé et actif, avec une jail SSH.

L'accès SSH est limité au réseau de gestion `192.168.56.0/24`.

## 5. Services prévus

| Zone | Services |
|---|---|
| DMZ | Nginx, reverse proxy HTTPS |
| LAN | BIND9, DHCP, OpenLDAP, Samba, CUPS, application et base de données |
| Management | SSH, Grafana, Prometheus |

Ces services ne sont pas tous installés ou configurés. Leur déploiement sera documenté au fur et à mesure de l'avancement du projet.

## 6. Points à réaliser

- Installer et configurer BIND9.
- Installer et configurer le serveur DHCP.
- Déployer OpenLDAP et définir le DIT.
- Configurer PAM et SSSD.
- Configurer les partages Samba et les permissions.
- Déployer CUPS.
- Vérifier et compléter les règles UFW selon les services réellement déployés.
- Installer Node Exporter et autoriser les communications nécessaires.
- Tester les communications entre les différentes zones réseau.

## 7. Limites de l'environnement

L'infrastructure repose actuellement sur une seule machine virtuelle. Elle ne constitue donc pas une architecture hautement disponible.

L'exposition de services vers Internet dépend également de la configuration NAT et des redirections de ports dans VirtualBox.