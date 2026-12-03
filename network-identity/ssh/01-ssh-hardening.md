\# Durcissement SSH — EduTech Campus



\## 1. Objectif



Ce document présente les mesures de sécurisation du service SSH afin de limiter les accès non autorisés au serveur Ubuntu.



\## 2. Accès réseau



L'administration SSH est réservée au réseau de gestion.



| Paramètre | Valeur |

|---|---|

| Interface | enp0s10 |

| Adresse IP | 192.168.56.10 |

| Port | 22/TCP |

| Réseau autorisé | 192.168.56.0/24 |



\## 3. Authentification par clé



L'authentification par clé publique Ed25519 est privilégiée afin d'éviter l'utilisation de mots de passe pour les connexions SSH.



Les clés privées doivent rester sur les postes des administrateurs et ne doivent jamais être ajoutées au dépôt Git.



\## 4. Paramètres de sécurité



Les paramètres suivants doivent être configurés dans SSH :



| Paramètre | Valeur | Rôle |

|---|---|---|

| PermitRootLogin | no | Interdire la connexion directe de root |

| PubkeyAuthentication | yes | Autoriser l'authentification par clé |

| PasswordAuthentication | no | Désactiver l'authentification par mot de passe |

| KbdInteractiveAuthentication | no | Désactiver l'authentification interactive |



\## 5. Protection contre les tentatives répétées



Fail2ban est utilisé pour surveiller les tentatives de connexion SSH et bloquer temporairement les adresses IP associées à des comportements suspects.



La prison `sshd` doit être activée.



\## 6. Vérification



Les commandes suivantes permettent de vérifier la configuration :



```bash

sudo sshd -t

sudo sshd -T | grep -E 'permitrootlogin|pubkeyauthentication|passwordauthentication|kbdinteractiveauthentication'

sudo systemctl status ssh

sudo fail2ban-client status sshd
```


\## 7. État de l'implantation


Le service SSH est configuré avec une authentification par clé publique.
L'accès root direct et l'authentification par mot de passe sont désactivés.

Fail2ban est actif avec la prison `sshd` pour surveiller les tentatives
de connexion.

L'accès SSH est réservé au réseau de gestion.

