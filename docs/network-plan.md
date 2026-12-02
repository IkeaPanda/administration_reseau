# \# EduTech Campus — Plan réseau

# 

# \## 1. Architecture réseau

# 

# L'infrastructure repose sur une machine virtuelle Ubuntu Server hébergeant les services de l'entreprise.

# 

# La machine virtuelle utilise quatre interfaces réseau virtuelles : une interface NAT pour l'accès Internet et trois interfaces dédiées aux différentes zones de l'infrastructure.

# 

# \## 2. Segmentation réseau

# 

# L'infrastructure est divisée en trois zones réseau distinctes :

# 

# | Zone | Interface | Réseau |

# |---|---|---|

# | DMZ | enp0s9 | 192.168.10.0/24 |

# | LAN interne | enp0s8 | 192.168.20.0/24 |

# | Réseau de gestion | enp0s10 | 192.168.56.0/24 |

# 

# Une interface supplémentaire, `enp0s3`, utilise le mode NAT de VirtualBox pour permettre à Ubuntu Server d'accéder à Internet.

# 

# \## 3. Infrastructure virtuelle

# 

# \- Hyperviseur : Oracle VirtualBox

# \- Système : Ubuntu Server 24.04

# \- Nombre de machines virtuelles principales : 1

# \- Nombre d'interfaces réseau : 4

# \- Pare-feu : UFW

# \- Routage : assuré par Ubuntu Server

# 

# \## 4. Plan d'adressage IP

# 

# \### 4.1 Adresses des interfaces

# 

# | Interface | Adresse IP | Fonction |

# |---|---|---|

# | enp0s3 | 10.0.2.15/24 | Accès Internet via NAT |

# | enp0s8 | 192.168.20.1/24 | Passerelle LAN |

# | enp0s9 | 192.168.10.1/24 | Passerelle DMZ |

# | enp0s10 | 192.168.56.10/24 | Administration |

# 

# \### 4.2 Passerelle Internet

# 

# La route par défaut utilise actuellement l'adresse `10.0.2.2` via l'interface `enp0s3`.

# 

# \### 4.3 Attribution des adresses

# 

# Les plages DHCP, les réservations statiques et les adresses des éventuels clients seront définies avant le déploiement du serveur DHCP.

# 

# Le réseau de gestion conservera une configuration adaptée à l'administration de l'infrastructure.

# 

# \## 5. Politique de sécurité

# 

# Les mesures suivantes seront appliquées pour protéger les différentes zones :

# 

# \- Refus des connexions entrantes par défaut.

# \- Autorisation uniquement des flux nécessaires.

# \- Séparation des zones réseau.

# \- Administration distante sécurisée par SSH.

# \- Utilisation de clés Ed25519.

# \- Journalisation et surveillance des connexions.

# 

# \## 6. Répartition des services

# 

# | Zone | Services prévus |

# |---|---|

# | DMZ | Nginx, reverse proxy HTTPS |

# | LAN | DNS, DHCP, LDAP, Samba, CUPS, application et base de données |

# | Réseau de gestion | SSH et administration des serveurs |

# | Monitoring | Prometheus et Grafana, accessibles uniquement depuis les accès autorisés |

