# Infrastructure edutech.local

### Projet final Administration des réseaux CÉGEP Valleyfield Automne 2026
Services pré-configurés demandés par edutech.local, avec installation
automatique et backups des logs et des données à chaque jour.

## Installation rapide

> ```
> $ git clone https://github.com/IkeaPanda/administration_reseau.git
> $ sudo ./install.sh
> $ docker compose -f docker/compose.yaml up -d
> ```

## Services inclus

 - DNS
 - DHCP
 - LDAP
 - Pare-feu
 - Authentification SSH, SSSD, PAM
 - Samba
 - CUPS
 - Nginx Reverse Proxy avec SSL
 - Backend PostgreSQL
 - Backend Node.js
 - Frontend Web
 - Surveillage Prometheus et Grafana
 - Fichier Docker Compose
 - Sauvegardes automatiques

## Utilisation

Pour installer les services, exécuter `install.sh` avec permissions root. Le script va
copier les fichiers nécessaires et appliquer les commandes automatiquement pour faire
l'installation. Pour effectuer une sauvegarde manuelle, exécuter `backup.sh` avec
permissions root.
