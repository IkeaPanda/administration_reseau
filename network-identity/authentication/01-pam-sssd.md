\# Authentification PAM et SSSD — EduTech Campus



\## 1. Objectif



Ce document présente l'intégration prévue de PAM et SSSD avec OpenLDAP afin de centraliser l'authentification des utilisateurs Linux.



\## 2. Rôle des composants



| Composant | Rôle |

|---|---|

| OpenLDAP | Stockage centralisé des utilisateurs et groupes |

| SSSD | Communication avec l'annuaire et gestion des identités |

| PAM | Gestion du processus d'authentification |

| NSS | Résolution des utilisateurs et groupes système |



\## 3. Paramètres de connexion



| Paramètre | Valeur |

|---|---|

| Serveur LDAP | ldap.edutech.local |

| Adresse IP | 192.168.20.1 |

| Domaine LDAP | edutech.local |

| Base DN | dc=edutech,dc=local |

| Protocole sécurisé | LDAPS ou StartTLS |

| Port LDAPS | 636 |



\## 4. Fonctionnement



Lorsqu'un utilisateur tente de se connecter à un serveur Linux :



1\. PAM reçoit la demande d'authentification.

2\. SSSD traite la demande et communique avec OpenLDAP.

3\. OpenLDAP vérifie les informations du compte.

4\. SSSD transmet le résultat à PAM.

5\. L'accès est accordé ou refusé selon le résultat de l'authentification et les règles locales.



\## 5. Configuration prévue



Les composants nécessaires seront installés sur les machines Linux concernées :



\- SSSD pour l'intégration LDAP.

\- Les outils LDAP pour tester les communications.

\- Les modules PAM nécessaires à l'authentification.

\- Les composants NSS pour la résolution des utilisateurs et groupes.



La configuration devra préciser le serveur LDAP, la base DN, les mécanismes d'authentification et les certificats utilisés pour sécuriser les communications.



\## 6. Sécurité



\- Utiliser LDAPS ou StartTLS pour chiffrer les communications.

\- Ne pas enregistrer de mot de passe réel dans les fichiers du dépôt Git.

\- Limiter les accès à l'annuaire aux machines autorisées.

\- Appliquer le principe du moindre privilège.

\- Conserver une méthode d'administration locale de secours afin d'éviter de perdre l'accès au serveur en cas d'indisponibilité LDAP.



\## 7. Vérification



Après le déploiement, les commandes suivantes permettront de vérifier les composants :



```bash

sudo systemctl status sssd

sudo sssctl config-check

getent passwd identifiant_ldap

getent group nom_du_groupe
```
Ces commandes permettront de vérifier les utilisateurs et les groupes connus du système. Des tests ciblés seront effectués lorsque les comptes LDAP auront été créés.



## 8. État de l'implantation

L'intégration PAM/SSSD avec OpenLDAP n'est pas encore configurée.

Les éléments suivants restent à réaliser :

- Installer SSSD et les composants nécessaires.
- Configurer la connexion à OpenLDAP.
- Configurer PAM et NSS.
- Mettre en place les certificats TLS nécessaires.
- Vérifier l'authentification avec un compte LDAP.
- Tester la méthode d'administration locale de secours.