# Intégration PAM et SSSD avec OpenLDAP

## 1. Objectif

Centraliser l'authentification des utilisateurs du réseau EduTech Campus à l'aide d'OpenLDAP, de SSSD et de PAM.

Cette intégration permet aux utilisateurs LDAP de s'authentifier sur le serveur Ubuntu avec leurs identifiants centralisés.

## 2. Composantes utilisées

- **OpenLDAP** : annuaire central des utilisateurs et des groupes.
- **SSSD** : récupère les identités LDAP et communique avec l'annuaire.
- **NSS** : permet au système Linux de résoudre les utilisateurs et les groupes LDAP.
- **PAM** : gère l'authentification et les sessions utilisateurs.
- **LDAPS** : sécurise les communications avec l'annuaire grâce à TLS.

## 3. Paramètres LDAP

| Paramètre | Valeur |
|---|---|
| Serveur LDAP | ldap.edutech.local |
| Adresse IP | 192.168.20.1 |
| Base DN | dc=edutech,dc=local |
| Protocole | LDAPS |
| Port | 636 |

Le certificat de l'autorité de certification est situé dans `/etc/ldap/tls/ca.crt`.

## 4. Configuration SSSD

Fichier : `/etc/sssd/sssd.conf`

```ini
[sssd]
config_file_version = 2
services = nss, pam
domains = edutech.local

[domain/edutech.local]
id_provider = ldap
auth_provider = ldap
chpass_provider = ldap

ldap_uri = ldaps://ldap.edutech.local
ldap_search_base = dc=edutech,dc=local

ldap_id_use_start_tls = false
ldap_tls_cacert = /etc/ldap/tls/ca.crt
ldap_tls_reqcert = demand

cache_credentials = true
enumerate = false
```

Permissions requises :

```bash
sudo chown root:root /etc/sssd/sssd.conf
sudo chmod 600 /etc/sssd/sssd.conf
```

## 5. Intégration NSS et PAM

NSS utilise SSSD pour rechercher les utilisateurs et les groupes LDAP.

Les fichiers PAM suivants intègrent le module `pam_sss.so` :

- `/etc/pam.d/common-auth`
- `/etc/pam.d/common-account`
- `/etc/pam.d/common-session`
- `/etc/pam.d/common-password`

Le module `pam_mkhomedir.so` est également présent dans `common-session` afin de gérer les répertoires personnels des utilisateurs.

## 6. Sécurité

- Communication LDAP chiffrée avec LDAPS.
- Vérification obligatoire du certificat TLS.
- Permissions restrictives sur `sssd.conf` (600).
- Clé privée du certificat protégée par des permissions adaptées.
- Conservation d'un compte administrateur local pour maintenir l'accès au serveur en cas de problème LDAP.

## 7. Vérifications effectuées

Les vérifications suivantes ont été réalisées sur Ubuntu Server :

**Validation de la configuration :**

```bash
sudo sssctl config-check
```

Résultat : aucune erreur détectée.

**État du service :**

```bash
systemctl status sssd
```

Résultat : service actif (`active (running)`).

**Récupération de l'utilisateur LDAP :**

```bash
getent passwd admin.test
```

Résultat : utilisateur trouvé avec UID 6000 et GID 5000.

**Récupération des groupes LDAP :**

```bash
getent group g_personnel
getent group g_enseignants
getent group g_etudiants
```

Résultat : les trois groupes sont accessibles avec leurs GID respectifs (5000, 5001 et 5002).

**Authentification :**

Une connexion avec `su - admin.test` a été effectuée avec succès.

**Vérification de l'identité et de la session :**

```bash
whoami
id
pwd
```

Résultats :
- Utilisateur : `admin.test`
- UID : 6000
- Groupe principal : `g_personnel` (GID 5000)
- Répertoire personnel : `/home/admin.test`

Le répertoire personnel a également été vérifié. Il appartient à `admin.test:g_personnel` et possède les permissions 750.

## 8. État de l'implantation

L'intégration OpenLDAP, LDAPS, SSSD, NSS et PAM est fonctionnelle pour le compte de test `admin.test`.

Les tests confirment la récupération des identités, la résolution des groupes et l'authentification LDAP.

Les autres comptes utilisateurs et leurs appartenances aux groupes secondaires restent à valider.