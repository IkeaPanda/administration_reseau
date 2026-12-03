\# Plan d'adressage IP — EduTech Campus



\## 1. Objectif



Ce document présente le plan d'adressage IP de l'infrastructure EduTech Campus. Le réseau est divisé en trois zones afin de séparer les services publics, les ressources internes et l'administration.



\## 2. Interfaces réseau



| Interface | Réseau | Adresse IP | Mode |

|---|---|---|---|

| enp0s3 | NAT | Attribution DHCP | Dynamique |

| enp0s8 | LAN | 192.168.20.1/24 | Statique |

| enp0s9 | DMZ | 192.168.10.1/24 | Statique |

| enp0s10 | Gestion | 192.168.56.10/24 | Statique |



\## 3. Sous-réseaux



| Zone | Adresse réseau | Passerelle | Utilisation |

|---|---|---|---|

| LAN | 192.168.20.0/24 | 192.168.20.1 | Ressources et utilisateurs internes |

| DMZ | 192.168.10.0/24 | 192.168.10.1 | Services accessibles depuis l'extérieur |

| Gestion | 192.168.56.0/24 | 192.168.56.10 | Administration de l'infrastructure |



\## 4. Accès Internet



L'interface `enp0s3` utilise le réseau NAT de VirtualBox pour permettre à la machine Ubuntu d'accéder à Internet.



La passerelle par défaut fournie par le réseau NAT est `10.0.2.2`.



\## 5. Principes de segmentation



\- \*\*LAN :\*\* héberge les ressources internes et les services destinés aux utilisateurs.

\- \*\*DMZ :\*\* accueille les services exposés publiquement, notamment le reverse proxy.

\- \*\*Gestion :\*\* permet l'administration sécurisée des serveurs et équipements.



La communication entre les zones doit être contrôlée par le pare-feu selon le principe du moindre privilège.



\## 6. Remarques



Les plages d'adresses réservées aux clients DHCP et aux serveurs seront précisées lors de la configuration des services réseau.



Les adresses présentées correspondent au plan prévu pour l'environnement VirtualBox du projet.

