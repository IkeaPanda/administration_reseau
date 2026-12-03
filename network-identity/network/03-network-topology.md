\# Topologie réseau — EduTech Campus



\## 1. Objectif



Ce document décrit l'organisation logique du réseau EduTech Campus. L'infrastructure est divisée en trois zones distinctes afin d'isoler les services selon leur fonction et leur niveau d'exposition.



\## 2. Vue d'ensemble



L'infrastructure comprend les zones suivantes :



\- \*\*DMZ (192.168.10.0/24)\*\* : héberge les services destinés à être accessibles depuis l'extérieur, notamment le reverse proxy.

\- \*\*LAN (192.168.20.0/24)\*\* : regroupe les ressources internes et les services destinés aux utilisateurs.

\- \*\*Réseau de gestion (192.168.56.0/24)\*\* : réservé à l'administration de l'infrastructure.



La machine Ubuntu assure le rôle de point central de cette architecture avec ses différentes interfaces réseau.



\## 3. Interfaces réseau



| Interface | Zone | Adresse IP |

|---|---|---|

| enp0s3 | NAT | DHCP |

| enp0s8 | LAN | 192.168.20.1/24 |

| enp0s9 | DMZ | 192.168.10.1/24 |

| enp0s10 | Gestion | 192.168.56.10/24 |



\## 4. Organisation des services



| Zone | Services prévus |

|---|---|

| DMZ | Reverse proxy Nginx et services Web publics |

| LAN | DNS, DHCP, LDAP, Samba et CUPS |

| Gestion | Accès SSH d'administration, Prometheus et Grafana |



Les services pourront communiquer uniquement lorsque les règles du pare-feu autorisent les flux nécessaires.



\## 5. Communications entre les zones



Les communications sont contrôlées selon le principe du moindre privilège.



\- \*\*Internet vers DMZ :\*\* accès aux services Web publics sur les ports HTTP (80) et HTTPS (443).

\- \*\*Réseau de gestion vers le serveur :\*\* accès SSH autorisé pour l'administration.

\- \*\*LAN vers les services internes :\*\* accès aux services DNS, DHCP, LDAP, Samba et CUPS selon les ports autorisés.

\- \*\*DMZ vers LAN :\*\* communications limitées aux besoins précis des applications.

\- \*\*LAN vers Gestion :\*\* aucun accès général n'est autorisé par défaut.



\## 6. Principes de sécurité



\- Séparation logique des zones réseau.

\- Refus des connexions entrantes par défaut.

\- Autorisation explicite des communications nécessaires.

\- Administration à partir du réseau de gestion.

\- Limitation des communications entre les services publics et les ressources internes.

\- Journalisation et surveillance des événements réseau.



\## 7. État de l'architecture



Cette topologie représente l'architecture cible du projet EduTech Campus. Les communications et les règles de filtrage seront validées progressivement pendant l'implantation des services.

