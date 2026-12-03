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



## 5. Résolution DNS inverse

La résolution inverse permet de retrouver le nom associé à une adresse IPv4.

Pour le réseau LAN `192.168.20.0/24`, la zone inverse prévue est :

`20.168.192.in-addr.arpa`

Les enregistrements PTR seront définis lors de la configuration de BIND9.



## 6. Sécurité et accès

- Autoriser les requêtes DNS uniquement depuis les réseaux nécessaires :
  - LAN : 192.168.20.0/24
  - DMZ : 192.168.10.0/24
- Limiter les transferts de zone aux serveurs autorisés.
- Autoriser les requêtes DNS TCP et UDP sur le port 53.
- Ne pas exposer inutilement les informations de la zone interne à Internet.



\## 7. Vérification



Les commandes suivantes permettront de vérifier le service après son installation :



```bash

sudo named-checkconf

sudo systemctl status bind9

dig @192.168.20.1 edutech.local

dig @192.168.20.1 dns.edutech.local
```



## 8. État de l'implantation

Le service BIND9 reste à installer et à configurer.

La zone directe, la zone inverse et les enregistrements DNS devront être créés et validés pendant l'implantation.

Les tests seront effectués depuis les réseaux autorisés afin de confirmer la résolution directe et inverse.