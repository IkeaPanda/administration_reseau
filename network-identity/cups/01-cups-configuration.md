\# Configuration CUPS — EduTech Campus



\## 1. Objectif



Ce document présente la configuration prévue du serveur CUPS afin de fournir un service d'impression réseau aux utilisateurs autorisés du LAN.



\## 2. Paramètres réseau



| Paramètre | Valeur |

|---|---|

| Service | CUPS |

| Adresse IP prévue | 192.168.20.1 |

| Interface | enp0s8 |

| Port IPP | 631/TCP |

| Protocole | IPP |

| Réseau autorisé | 192.168.20.0/24 |



\## 3. Rôle du serveur



CUPS gère les imprimantes et les files d'attente d'impression. Il permet aux utilisateurs autorisés d'envoyer des travaux d'impression sur le réseau interne.



\## 4. Organisation et accès



Les imprimantes seront partagées selon les besoins des utilisateurs et les groupes autorisés.



| Ressource | Utilisateurs autorisés | Description |

|---|---|---|

| Imprimante du personnel | Personnel | Impression des documents administratifs |

| Imprimante des enseignants | Enseignants | Impression des documents pédagogiques |

| Imprimante commune | Groupes autorisés | Impression générale |



\## 5. Sécurité



\- Limiter l'accès à CUPS au réseau LAN.

\- Autoriser l'administration uniquement aux comptes autorisés.

\- Ne pas exposer l'interface d'administration à Internet.

\- Restreindre les imprimantes et files d'attente selon les groupes et les besoins.

\- Utiliser IPP et sécuriser les communications lorsque possible.



\## 6. Intégration avec Samba et LDAP



CUPS sera utilisé comme service d'impression réseau. Les identités et groupes centralisés dans OpenLDAP pourront servir à gérer les autorisations d'accès, selon l'intégration retenue.



Samba peut également faciliter le partage ou la découverte des imprimantes si cette fonctionnalité est configurée.



\## 7. Vérification



Après le déploiement, les commandes suivantes permettront de vérifier le service :



```bash

sudo systemctl status cups

lpstat -t

lpinfo -v

lpstat -h 192.168.20.1 -t
```



## 8. État de l'implantation

Le service CUPS n'est pas encore installé ni configuré.

Les éléments suivants restent à réaliser :

- Installer et configurer CUPS.
- Configurer les imprimantes et les files d'attente.
- Définir les permissions d'accès.
- Configurer l'accès réseau sur le port 631.
- Tester l'impression depuis un poste client du LAN.



\## 9. Bonnes pratiques



\- Limiter les accès aux utilisateurs autorisés.

\- Vérifier l'état des files d'attente.

\- Surveiller les journaux du service.

\- Documenter les imprimantes et leurs groupes d'accès.

\- Tester l'impression depuis un poste client du LAN.

