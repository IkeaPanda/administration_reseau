\# Configuration DNS BIND9 — EduTech Campus



\## 1. Objectif



Ce document présente la configuration prévue du service DNS BIND9 pour l'infrastructure EduTech Campus.



Le serveur DNS assure la résolution des noms internes du domaine `edutech.local`.



\## 2. Paramètres réseau



| Paramètre | Valeur |

|---|---|

| Logiciel | BIND9 |

| Domaine | edutech.local |

| Adresse du serveur DNS | 192.168.20.1 |

| Interface principale | enp0s8 |

| Port | 53 TCP/UDP |



\## 3. Rôle du serveur DNS



Le serveur DNS doit :



\- Héberger la zone DNS interne `edutech.local`.

\- Effectuer la résolution des noms des serveurs et services internes.

\- Répondre aux requêtes provenant des réseaux autorisés.

\- Permettre la résolution directe des noms vers les adresses IPv4.

\- Permettre la résolution inverse des adresses IPv4 vers les noms.



\## 4. Enregistrements DNS prévus



| Nom | Type | Valeur |

|---|---|---|

| dns.edutech.local | A | 192.168.20.1 |

| ldap.edutech.local | A | 192.168.20.1 |

| fichiers.edutech.local | A | 192.168.20.1 |

| impression.edutech.local | A | 192.168.20.1 |

| proxy.edutech.local | A | 192.168.10.1 |



Ces enregistrements représentent une première proposition. Ils pourront être adaptés lorsque les services seront déployés sur leurs adresses définitives.



\## 5. Sécurité et accès



\- Autoriser les requêtes DNS uniquement depuis les réseaux nécessaires.

\- Limiter les transferts de zone aux serveurs autorisés.

\- Autoriser les requêtes DNS TCP et UDP sur le port 53.

\- Ne pas exposer inutilement les informations de la zone interne à Internet.



\## 6. Vérification



Les commandes suivantes permettront de vérifier le service après son installation :



```bash

sudo named-checkconf

sudo systemctl status bind9

dig @192.168.20.1 edutech.local

dig @192.168.20.1 dns.edutech.local

