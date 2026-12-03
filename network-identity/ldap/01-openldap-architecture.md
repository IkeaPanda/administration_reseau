\# Architecture OpenLDAP — EduTech Campus



\## 1. Objectif



Ce document présente l'architecture prévue de l'annuaire OpenLDAP pour centraliser la gestion des utilisateurs et des groupes de l'infrastructure EduTech Campus.



\## 2. Paramètres de l'annuaire



| Paramètre | Valeur |

|---|---|

| Service | OpenLDAP |

| Nom DNS | ldap.edutech.local |

| Adresse IP | 192.168.20.1 |

| Port LDAP | 389 |

| Port LDAPS | 636 |

| Domaine | edutech.local |

| Base DN | dc=edutech,dc=local |



\## 3. Organisation de l'annuaire



L'annuaire sera organisé selon une structure hiérarchique (DIT) afin de séparer les différents types d'utilisateurs.



| Unité organisationnelle | Utilisation |

|---|---|

| ou=Personnel | Personnel administratif et technique |

| ou=Enseignants | Comptes des enseignants |

| ou=Etudiants | Comptes des étudiants |

| ou=Groupes | Groupes d'utilisateurs |



Structure prévue :



dc=edutech,dc=local

├── ou=Personnel

├── ou=Enseignants

├── ou=Etudiants

└── ou=Groupes



\## 4. Gestion des utilisateurs et des groupes



Chaque utilisateur possédera une entrée dans l'annuaire avec un identifiant unique.



Les groupes permettront de gérer les droits d'accès aux ressources partagées et aux services internes.



Les comptes et groupes seront organisés selon les besoins de l'établissement.



\## 5. Sécurité



\- Privilégier les connexions chiffrées avec LDAPS ou StartTLS.

\- Limiter les accès à l'annuaire aux réseaux autorisés.

\- Protéger le compte administrateur LDAP.

\- Appliquer des permissions adaptées aux utilisateurs et aux groupes.

\- Ne jamais enregistrer de mots de passe réels dans le dépôt Git.



\## 6. Intégration avec les services



OpenLDAP servira de source centralisée d'identités pour les services suivants :



\- PAM et SSSD pour l'authentification des utilisateurs Linux.

\- Samba pour la gestion des accès aux partages réseau.

\- Les autres services internes nécessitant une gestion centralisée des comptes.



\## 7. Vérification



Après le déploiement, les commandes suivantes permettront de vérifier le service :



```bash

sudo systemctl status slapd

ldapsearch -x -H ldap://192.168.20.1 -b "dc=edutech,dc=local"

ldapsearch -x -H ldaps://ldap.edutech.local -b "dc=edutech,dc=local"
```



## 8. État de l'implantation

Le service OpenLDAP n'est pas encore installé ni configuré.

Les éléments suivants restent à réaliser :

- Installer et configurer OpenLDAP.
- Créer la base DN `dc=edutech,dc=local`.
- Créer les unités organisationnelles prévues.
- Configurer les utilisateurs et les groupes.
- Sécuriser les connexions avec TLS.
- Vérifier l'accès à l'annuaire.