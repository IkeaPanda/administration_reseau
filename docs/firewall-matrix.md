# \# EduTech Campus — Matrice des flux réseau

# 

# \## 1. Objectif

# 

# Cette matrice définit les communications autorisées entre les différentes zones réseau et les services de l'infrastructure EduTech Campus.

# 

# Elle sert de référence pour la configuration du pare-feu UFW et applique le principe du moindre privilège.

# 

# Les flux non explicitement autorisés doivent être refusés.

# 

# \## 2. Politique générale

# 

# \- Refuser les connexions entrantes par défaut.

# \- Autoriser les connexions sortantes nécessaires.

# \- Refuser le routage entre les zones par défaut.

# \- Autoriser uniquement les communications nécessaires aux services.

# \- Réserver l'administration SSH au réseau de gestion.

# \- Ne pas exposer directement les bases de données et les services internes à Internet.

# \- Exposer uniquement le reverse proxy Nginx sur les ports HTTP et HTTPS.

# 

# \## 3. Matrice des flux autorisés

# 

# | Source | Destination | Service | Port | Protocole | Action |

# |---|---|---|---|---|---|

# | Réseau de gestion (192.168.56.0/24) | Ubuntu Server | SSH | 22 | TCP | Autoriser |

# | LAN (192.168.20.0/24) | DNS interne | BIND9 | 53 | TCP/UDP | Autoriser |

# | DMZ (192.168.10.0/24) | DNS interne | BIND9 | 53 | TCP/UDP | Autoriser |

# | Clients LAN | Serveur DHCP | DHCP | 67 | UDP | Autoriser |

# | Internet | Reverse Proxy (DMZ) | HTTP | 80 | TCP | Autoriser |

# | Internet | Reverse Proxy (DMZ) | HTTPS | 443 | TCP | Autoriser |

# | LAN (192.168.20.0/24) | OpenLDAP | LDAPS | 636 | TCP | Autoriser |

# | LAN (192.168.20.0/24) | Samba | SMB | 445 | TCP | Autoriser |

# | LAN (192.168.20.0/24) | CUPS | IPP | 631 | TCP | Autoriser |

# | Réseau de gestion (192.168.56.0/24) | Grafana | Interface Web | 3000 | TCP | Autoriser |

# | Réseau de gestion (192.168.56.0/24) | Prometheus | Interface Web | 9090 | TCP | Autoriser |

# | Prometheus | Node Exporter | Métriques | 9100 | TCP | Autoriser |

# 

# \*\*Précisions :\*\*

# \- Le serveur DHCP reçoit les requêtes des clients sur UDP 67. Les clients utilisent UDP 68. Les requêtes initiales peuvent être diffusées en broadcast avant l'attribution d'une adresse IP.

# \- Les ports 80 et 443 sont les seuls ports destinés à être accessibles depuis Internet.

# \- Les règles de supervision doivent être limitées aux sources autorisées.

# \- Le port 9100 devra être autorisé uniquement depuis l'adresse ou le réseau du serveur Prometheus.

# 

# \## 4. Communications internes Docker

# 

# Les communications entre le portail Web, l'API et la base de données seront effectuées à travers des réseaux Docker isolés.

# 

# \- Le portail Web communique avec l'API.

# \- L'API communique avec la base de données.

# \- La base de données n'est pas directement accessible depuis les réseaux externes.

# \- Les ports internes des conteneurs ne doivent pas être publiés inutilement sur les interfaces de l'hôte.

# \- Seul le reverse proxy doit exposer les services Web nécessaires vers l'extérieur.

# 

# \## 5. Flux sortants

# 

# Les connexions sortantes nécessaires seront autorisées pour :

# 

# \- Les mises à jour des paquets Ubuntu.

# \- Le téléchargement des images Docker.

# \- L'installation des dépendances.

# \- La synchronisation des dépôts Git.

# \- Les opérations nécessaires aux sauvegardes.

# 

# La politique UFW actuelle autorise les connexions sortantes par défaut. Un filtrage plus restrictif pourra être ajouté si nécessaire.

# 

# \## 6. Restrictions de sécurité

# 

# Les règles suivantes seront appliquées :

# 

# \- Aucun accès SSH depuis la DMZ ou le LAN.

# \- Aucun accès direct à la base de données depuis Internet.

# \- Aucun accès direct à OpenLDAP depuis la DMZ.

# \- Aucun accès aux interfaces d'administration Grafana et Prometheus depuis les réseaux non autorisés.

# \- Aucun transfert entre zones sans règle explicite.

# \- Aucun accès Internet direct aux services internes autres que le reverse proxy.

# 

# \## 7. Mise en œuvre

# 

# Le pare-feu sera configuré avec UFW.

# 

# La politique initiale prévue est :

# 

# \- Connexions entrantes : DENY.

# \- Connexions sortantes : ALLOW.

# \- Connexions routées : DENY par défaut.

# 

# Des règles spécifiques seront ajoutées pour les services autorisés.

# 

# Les règles devront être testées afin de vérifier la connectivité, le filtrage et la sécurité des différentes zones.

# 

# \*\*État de la configuration :\*\*

# 

# Les règles SSH, DNS, DHCP, LDAPS, SMB, CUPS, Grafana et Prometheus sont déjà présentes dans UFW. Les règles HTTP et HTTPS sont actuellement limitées au sous-réseau DMZ et devront être adaptées pour l'exposition publique prévue. La règle Node Exporter (9100/TCP) reste à ajouter.

