# Configuration du pare-feu UFW — EduTech Campus



## 1. Objectif



Ce document présente la politique de filtrage réseau de l'infrastructure EduTech Campus. Le pare-feu UFW (Uncomplicated Firewall) est utilisé pour contrôler les communications entrantes, sortantes et transférées.



## 2. Politique générale



La politique par défaut repose sur le principe du moindre privilège :



| Type de trafic | Politique |

|---|---|

| Connexions entrantes | Refusées |

| Connexions sortantes | Autorisées |

| Connexions transférées | Refusées |



Seuls les flux explicitement autorisés peuvent accéder aux services.



## 3. Règles UFW prévues



| Interface | Port | Protocole | Source autorisée | Service |

|---|---:|---|---|---|

| enp0s10 | 22 | TCP | 192.168.56.0/24 | SSH |

| enp0s8 | 53 | TCP/UDP | 192.168.20.0/24 | DNS LAN |

| enp0s9 | 53 | TCP/UDP | 192.168.10.0/24 | DNS DMZ |

| enp0s8 | 67 | UDP | Clients DHCP | DHCP |

| enp0s8 | 636 | TCP | 192.168.20.0/24 | LDAP sécurisé |

| enp0s8 | 445 | TCP | 192.168.20.0/24 | Samba |

| enp0s8 | 631 | TCP | 192.168.20.0/24 | CUPS |

| enp0s9 | 80 | TCP | Internet | HTTP |

| enp0s9 | 443 | TCP | Internet | HTTPS |

| enp0s10 | 3000 | TCP | 192.168.56.0/24 | Grafana |

| enp0s10 | 9090 | TCP | 192.168.56.0/24 | Prometheus |

| À définir | 9100 | TCP | Serveur Prometheus | Node Exporter |


## 4. Justification des règles



- **SSH (22)** : administration depuis le réseau de gestion uniquement.

- **DNS (53)** : résolution des noms sur les réseaux concernés.

- **DHCP (67/UDP)** : attribution dynamique des adresses IP aux clients LAN.

- **LDAP sécurisé (636)** : authentification centralisée des utilisateurs.

- **Samba (445)** : partage sécurisé des fichiers.

- **CUPS (631)** : accès au service d'impression réseau.

- **HTTP/HTTPS (80/443)** : accès public au reverse proxy de la DMZ.

- **Grafana (3000) et Prometheus (9090)** : supervision accessible depuis le réseau de gestion.

- **Node Exporter (9100)** : collecte des métriques système par Prometheus. L'accès est limité au serveur Prometheus.



## 5. État et validation



Les règles présentées décrivent la politique cible du projet. Certaines règles sont déjà configurées dans l'environnement Ubuntu, tandis que d'autres seront ajoutées ou ajustées pendant l'implantation.



Les règles réelles devront être vérifiées avec :



```bash

sudo ufw status verbose

```



## 6. Principes de sécurité



- Refuser les connexions entrantes par défaut.

- Limiter les accès selon l'interface et le sous-réseau source.

- Ne pas exposer directement les services internes à Internet.

- Réserver l'administration au réseau de gestion.

- Vérifier régulièrement les règles et les journaux du pare-feu.

