\# Matrice des flux réseau — EduTech Campus



\## 1. Objectif



Cette matrice définit les communications autorisées entre les différentes zones de l'infrastructure EduTech Campus. Elle sert de référence pour la configuration du pare-feu et l'application du principe du moindre privilège.



\## 2. Zones réseau



| Zone | Sous-réseau | Rôle |

|---|---|---|

| DMZ | 192.168.10.0/24 | Services Web publics |

| LAN | 192.168.20.0/24 | Services et ressources internes |

| Gestion | 192.168.56.0/24 | Administration et supervision |



\## 3. Matrice des flux autorisés



| Source | Destination | Port | Protocole | Description |

|---|---|---:|---|---|

| Internet | Reverse proxy DMZ | 80 | TCP | Accès HTTP |

| Internet | Reverse proxy DMZ | 443 | TCP | Accès HTTPS |

| Gestion | Serveur Ubuntu | 22 | TCP | Administration SSH |

| LAN | Serveur DNS | 53 | TCP/UDP | Résolution DNS |

| DMZ | Serveur DNS | 53 | TCP/UDP | Résolution DNS |

| Clients LAN | Serveur DHCP | 67 | UDP | Attribution des adresses IP |

| LAN | Serveur LDAP | 636 | TCP | Authentification sécurisée |

| LAN | Serveur Samba | 445 | TCP | Partage de fichiers |

| LAN | Serveur CUPS | 631 | TCP | Impression réseau |

| Gestion | Grafana | 3000 | TCP | Consultation des tableaux de bord |

| Gestion | Prometheus | 9090 | TCP | Accès à la supervision |

| Prometheus | Node Exporter | 9100 | TCP | Collecte des métriques |



\## 4. Communications internes



Les communications entre les services doivent être limitées aux besoins de fonctionnement de l'infrastructure.



\- Le reverse proxy doit communiquer avec les applications Web hébergées en interne.

\- Les applications peuvent communiquer avec leur base de données selon les besoins.

\- Les communications entre conteneurs doivent utiliser des réseaux Docker isolés.

\- La base de données ne doit pas être directement accessible depuis Internet.

\- Prometheus doit pouvoir collecter les métriques des machines supervisées.



Les ports internes des applications et de la base de données seront précisés dans la configuration Docker Compose.



\## 5. Flux interdits par défaut



Les communications suivantes sont refusées, sauf autorisation explicite justifiée :



\- Internet vers le LAN.

\- Internet vers le réseau de gestion.

\- Internet vers les services LDAP, Samba et CUPS.

\- DMZ vers les ressources internes sans besoin fonctionnel.

\- LAN vers le réseau de gestion sans autorisation.

\- Accès SSH provenant de réseaux autres que le réseau de gestion.



\## 6. Politique générale du pare-feu



La politique repose sur les règles suivantes :



\- Refuser les connexions entrantes par défaut.

\- Autoriser les connexions sortantes nécessaires.

\- Refuser les communications transférées par défaut.

\- Autoriser uniquement les flux documentés dans cette matrice.

\- Limiter les accès selon l'adresse source, la destination, le port et le protocole.



\## 7. Remarques et validation



Cette matrice représente la politique cible de l'infrastructure.



Les règles devront être adaptées aux contraintes réelles des services, notamment pour DHCP, DNS et les communications entre conteneurs.



Les communications autorisées devront être testées après leur implantation afin de vérifier leur fonctionnement et leur conformité à la politique de sécurité.

