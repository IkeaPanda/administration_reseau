# EduTech Campus — Matrice des flux réseau

## 1. Objectif

Cette matrice définit les communications autorisées entre les différentes zones réseau et les services de l'infrastructure EduTech Campus.

Elle sert de référence pour la configuration du pare-feu UFW et applique le principe du moindre privilège.

Les flux non explicitement autorisés doivent être refusés.

## 2. Politique générale

- Refuser les connexions entrantes par défaut.
- Autoriser les connexions sortantes nécessaires.
- Refuser le routage entre les zones par défaut.
- Autoriser uniquement les communications nécessaires aux services.
- Réserver l'administration SSH au réseau de gestion.
- Ne pas exposer directement les bases de données et les services internes à Internet.

## 3. Matrice des flux autorisés

| Source | Destination | Service | Port | Protocole | Action |
|---|---|---|---|---|---|
| Réseau de gestion | Ubuntu Server | SSH | 22 | TCP | Autoriser |
| LAN | DNS interne | BIND9 | 53 | TCP/UDP | Autoriser |
| DMZ | DNS interne | BIND9 | 53 | TCP/UDP | Autoriser |
| LAN | DHCP | DHCP Server | 67/68 | UDP | Autoriser |
| Réseau externe | Reverse Proxy | HTTP | 80 | TCP | Selon exposition |
| Réseau externe | Reverse Proxy | HTTPS | 443 | TCP | Selon exposition |
| LAN | OpenLDAP | LDAPS | 636 | TCP | Autoriser |
| LAN | Samba | SMB | 445 | TCP | Autoriser |
| LAN | CUPS | IPP | 631 | TCP | Autoriser |
| Réseau de gestion | Grafana | Interface Web | 3000 | TCP | Autoriser |
| Réseau de gestion | Prometheus | Interface Web | 9090 | TCP | Autoriser |
| Prometheus | Node Exporter | Métriques | 9100 | TCP | Autoriser |

## 4. Communications internes Docker

Les communications entre le portail Web, l'API et la base de données seront effectuées à travers des réseaux Docker isolés.

- Le portail Web communique avec l'API.
- L'API communique avec la base de données.
- La base de données n'est pas directement accessible depuis les réseaux externes.
- Les ports internes des conteneurs ne doivent pas être publiés inutilement sur les interfaces de l'hôte.

## 5. Flux sortants

Les connexions sortantes nécessaires seront autorisées pour :

- Les mises à jour des paquets Ubuntu.
- Le téléchargement des images Docker.
- L'installation des dépendances.
- La synchronisation des dépôts Git.
- Les opérations nécessaires aux sauvegardes.

Les communications seront limitées aux besoins réels de l'infrastructure.

## 6. Restrictions de sécurité

Les règles suivantes seront appliquées :

- Aucun accès SSH depuis la DMZ ou le LAN.
- Aucun accès direct à la base de données depuis Internet.
- Aucun accès direct à OpenLDAP depuis la DMZ.
- Aucun accès aux interfaces d'administration Grafana et Prometheus depuis les réseaux non autorisés.
- Aucun transfert entre zones sans règle explicite.

## 7. Mise en œuvre

Le pare-feu sera configuré avec UFW.

La politique initiale prévue sera :

- Connexions entrantes : DENY.
- Connexions sortantes : ALLOW.
- Connexions routées : DENY par défaut.

Des règles spécifiques seront ajoutées pour les services autorisés.

La configuration sera testée afin de vérifier la connectivité, le filtrage et la sécurité des différentes zones.

