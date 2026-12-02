# EduTech Campus — Architecture de l'infrastructure

## 1. Présentation du projet

EduTech Campus Inc. est une jeune entreprise québécoise proposant une plateforme SaaS d'apprentissage interactif destinée au réseau collégial.

Ce projet consiste à concevoir, déployer, sécuriser et superviser une infrastructure d'hébergement basée sur Linux, en appliquant les principes DevSecOps, Infrastructure as Code (IaC) et Zero Trust.

L'infrastructure doit assurer la disponibilité, la sécurité et la gestion centralisée des services informatiques de l'entreprise.

## 2. Objectifs de l'infrastructure

Les principaux objectifs sont :

- Concevoir une architecture réseau segmentée et sécurisée.
- Centraliser la gestion des utilisateurs et des accès.
- Déployer une plateforme applicative conteneurisée.
- Assurer un accès Web sécurisé par HTTPS.
- Automatiser les tâches de maintenance et les sauvegardes.
- Mettre en place une supervision continue de l'infrastructure.
- Documenter et versionner les configurations avec Git.

## 3. Architecture générale

L'infrastructure sera organisée autour de trois zones réseau distinctes :

- **DMZ publique :** hébergement des services nécessitant une exposition contrôlée.
- **LAN interne :** hébergement des services internes et des ressources de l'entreprise.
- **Réseau de gestion :** administration sécurisée des serveurs et des équipements.

La segmentation, le routage et les règles de filtrage seront définis dans le plan réseau.

## 4. Piliers techniques

### 4.1 Socle réseau et sécurité périmétrique

- Segmentation réseau et routage entre les différentes zones.
- Adressage IP statique.
- Pare-feu UFW ou nftables appliquant le principe du moindre privilège.
- Bastion SSH utilisant exclusivement des clés Ed25519.
- Désactivation de l'authentification par mot de passe et de l'accès root direct.
- Protection contre les intrusions avec Fail2ban.
- Serveur DNS interne BIND9 faisant autorité pour `edutech.local`.
- Serveur DHCP avec réservations statiques pour les serveurs.

### 4.2 Gestion des identités et stockage réseau

- Déploiement d'un annuaire OpenLDAP.
- Organisation hiérarchique des utilisateurs : personnel technique, enseignants et étudiants.
- Intégration des systèmes avec PAM et SSSD.
- Partages réseau Samba avec contrôle d'accès par groupes LDAP.
- Gestion des permissions POSIX et des quotas.
- Serveur d'impression CUPS utilisant le protocole IPP.

### 4.3 Conteneurisation et reverse proxy

- Déploiement d'un reverse proxy Nginx.
- Configuration HTTPS avec certificats SSL/TLS.
- Utilisation de HTTP/2, du rate limiting et des en-têtes de sécurité HTTP.
- Orchestration des services avec Docker Compose.
- Déploiement d'une application multi-tiers comprenant :
  - Portail Web éducatif.
  - API Backend.
  - Base de données relationnelle persistante.
- Isolation des services avec des réseaux Docker Bridge.

### 4.4 Automatisation et sauvegardes

- Gestion des configurations avec Git et GitHub.
- Utilisation de branches de fonctionnalités et de commits explicites.
- Scripts Bash pour l'installation et la maintenance.
- Rotation des journaux.
- Sauvegardes automatisées et chiffrées.
- Sauvegarde des volumes Docker, de la base de données et de l'annuaire LDAP.
- Planification avec Cron.
- Journalisation des opérations.

### 4.5 Observabilité et supervision

- Déploiement de Prometheus.
- Collecte des métriques avec Node Exporter.
- Supervision du processeur, de la mémoire, du stockage et du réseau.
- Visualisation avec Grafana.
- Création de tableaux de bord.
- Configuration d'alertes sur les seuils critiques.

## 5. Sécurité de l'infrastructure

La sécurité sera intégrée à chaque composant de l'infrastructure.

Les principes appliqués seront :

- Moindre privilège.
- Segmentation réseau.
- Authentification par clés cryptographiques.
- Centralisation et contrôle des identités.
- Isolation des services.
- Chiffrement des communications.
- Sauvegardes sécurisées.
- Surveillance continue.

## 6. Répartition des responsabilités

Le projet est réalisé en binôme avec deux spécialisations complémentaires.

**Administrateur Réseau & Identité**
- Réseau et adressage IP.
- Pare-feu.
- DNS et DHCP.
- OpenLDAP.
- PAM et SSSD.
- Samba et CUPS.

**Ingénieur DevSecOps & Cloud**
- Docker et Docker Compose.
- Nginx et SSL/TLS.
- Automatisation Bash.
- Sauvegardes.
- Prometheus et Grafana.

Les deux membres participent à la conception globale et à la documentation de l'infrastructure.

## 7. Documentation et livrables

Le projet doit produire trois livrables principaux :

1. **Dépôt GitHub professionnel :** configurations, scripts, Dockerfiles, Docker Compose et documentation.
2. **Guide d'exploitation et cahier technique :** document de 8 à 12 pages comprenant l'architecture, la matrice des flux, les procédures d'installation, de sauvegarde et de restauration.
3. **Démonstration pratique :** présentation de 15 minutes couvrant les fonctionnalités principales, la sécurité, l'authentification LDAP, Samba, la simulation d'une panne et Grafana.
