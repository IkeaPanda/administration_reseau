# Configuration Samba — EduTech Campus



## 1. Objectif



Ce document présente la configuration prévue du serveur Samba afin de fournir des partages de fichiers sécurisés aux utilisateurs du réseau interne.



## 2. Paramètres réseau



| Paramètre | Valeur |

|---|---|

| Service | Samba |

| Adresse IP | 192.168.20.1 |

| Interface | enp0s8 |

| Port principal | 445/TCP |

| Domaine | edutech.local |



## 3. Organisation des partages



Les partages seront organisés selon les catégories d'utilisateurs de l'établissement.

Les partages Personnel, Enseignants et Étudiants seront accessibles uniquement aux groupes correspondants.



| Partage | Utilisateurs autorisés | Description |

|---|---|---|

| Personnel | Personnel | Documents administratifs |

| Enseignants | Enseignants | Documents pédagogiques |

| Etudiants | Étudiants | Documents accessibles aux étudiants |

| Commun | Utilisateurs autorisés | Ressources communes |



## 4. Gestion des permissions



Les accès aux partages seront contrôlés selon les groupes d'utilisateurs.



- Utiliser les groupes LDAP pour organiser les droits.

- Appliquer les permissions POSIX sur les répertoires.

- Limiter l'accès aux utilisateurs autorisés.

- Éviter les permissions générales trop permissives.

- Masquer les dossiers auxquels un utilisateur n'a pas accès lorsque nécessaire.



## 5. Intégration avec OpenLDAP



Samba devra utiliser l'annuaire OpenLDAP pour centraliser la gestion des identités et des groupes.



L'intégration devra permettre de contrôler les accès aux partages selon les groupes de l'établissement.



## 6. Sécurité



- Limiter l'accès au service au réseau LAN.

- Utiliser des comptes utilisateurs authentifiés.

- Ne pas autoriser l'accès anonyme aux partages privés.

- Appliquer le principe du moindre privilège.

- Prévoir des quotas pour contrôler l'espace disque utilisé.



## 7. Vérification



Après le déploiement, les commandes suivantes permettront de vérifier le service :



```bash

sudo testparm

sudo systemctl status smbd

smbclient -L localhost -U utilisateur
```




## 8. État de l'implantation

Le fichier `smb.conf` contient la configuration prévue des quatre partages :
- Personnel
- Enseignants
- Etudiants
- Commun

La configuration utilise les groupes Unix résolus par NSS/SSSD pour contrôler les accès. La base `tdbsam` de Samba gère séparément les mots de passe Samba. Les comptes devront donc être préparés dans Samba.

Les éléments suivants restent à réaliser sur le serveur :

- Installer et configurer Samba.
- Créer les répertoires de partage.
- Configurer les permissions POSIX.
- Préparer les comptes Samba et les groupes nécessaires.
- Configurer les quotas de stockage.
- Vérifier les accès avec différents comptes utilisateurs.

