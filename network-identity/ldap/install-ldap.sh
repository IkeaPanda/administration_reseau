#!/bin/bash
set -Eeuo pipefail

# --------------------------------------------------
# Variables
# --------------------------------------------------

LDAP_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
TLS_DIR="/etc/ldap/tls"

LDAP_ADMIN_DN="cn=admin,dc=edutech,dc=local"

# Vérifier que le script est exécuté en root
if [ "$EUID" -ne 0 ]; then
    echo "Erreur : exécutez ce script avec sudo."
    exit 1
fi

# Vérifier les fichiers nécessaires
for file in 01-base.ldif 02-groups.ldif 03-users.ldif 04-tls.ldif openssl-ldap.cnf; do
    if [ ! -f "$LDAP_DIR/$file" ]; then
        echo "Erreur : fichier introuvable : $LDAP_DIR/$file"
        exit 1
    fi
done

# Vérifier les commandes nécessaires
for cmd in openssl ldapadd ldapmodify ldapwhoami; do
    if ! command -v "$cmd" >/dev/null 2>&1; then
        echo "Erreur : commande manquante : $cmd"
        exit 1
    fi
done

# --------------------------------------------------
# Mot de passe administrateur LDAP
# --------------------------------------------------

echo "Configuration OpenLDAP"

read -rsp "Mot de passe administrateur LDAP : " LDAP_ADMIN_PASSWORD
echo

if [ -z "$LDAP_ADMIN_PASSWORD" ]; then
    echo "Erreur : le mot de passe ne peut pas être vide."
    exit 1
fi

umask 077
LDAP_PASSWORD_FILE="$(mktemp)"
printf '%s' "$LDAP_ADMIN_PASSWORD" > "$LDAP_PASSWORD_FILE"
unset LDAP_ADMIN_PASSWORD

trap 'rm -f "$LDAP_PASSWORD_FILE"' EXIT

# --------------------------------------------------
# Génération des certificats TLS
# --------------------------------------------------

echo "Génération des certificats TLS..."

install -d -o root -g openldap -m 750 "$TLS_DIR"

# Autorité de certification
openssl req -x509 -newkey rsa:3072 -nodes \
    -keyout "$TLS_DIR/ca.key" \
    -out "$TLS_DIR/ca.crt" \
    -days 3650 \
    -sha256 \
    -subj "/C=CA/ST=Quebec/O=EduTech Campus/OU=Infrastructure/CN=EduTech Campus LDAP CA" \
    -addext "basicConstraints=critical,CA:TRUE" \
    -addext "keyUsage=critical,keyCertSign,cRLSign"

# Clé privée et demande de certificat du serveur LDAP
openssl req -new -newkey rsa:3072 -nodes \
    -keyout "$TLS_DIR/ldap-server.key" \
    -out "$TLS_DIR/ldap-server.csr" \
    -config "$LDAP_DIR/openssl-ldap.cnf"

# Signature du certificat serveur par notre autorité
openssl x509 -req \
    -in "$TLS_DIR/ldap-server.csr" \
    -CA "$TLS_DIR/ca.crt" \
    -CAkey "$TLS_DIR/ca.key" \
    -CAcreateserial \
    -out "$TLS_DIR/ldap-server.crt" \
    -days 825 \
    -sha256 \
    -extfile "$LDAP_DIR/openssl-ldap.cnf" \
    -extensions server_ext

# Permissions des certificats et des clés
chown root:openldap "$TLS_DIR/ca.crt"
chown root:openldap "$TLS_DIR/ldap-server.crt"
chown root:openldap "$TLS_DIR/ldap-server.key"

chmod 644 "$TLS_DIR/ca.crt" "$TLS_DIR/ldap-server.crt"
chmod 640 "$TLS_DIR/ldap-server.key"
chmod 600 "$TLS_DIR/ca.key"

# --------------------------------------------------
# Configuration TLS dans OpenLDAP
# --------------------------------------------------

echo "Application de la configuration TLS..."

ldapmodify -Y EXTERNAL -H ldapi:/// \
    -f "$LDAP_DIR/04-tls.ldif"

systemctl restart slapd

if ! systemctl is-active --quiet slapd; then
    echo "Erreur : le service slapd n'a pas démarré correctement."
    exit 1
fi

# --------------------------------------------------
# Vérification du mot de passe administrateur
# --------------------------------------------------

echo "Vérification de l'accès administrateur LDAP..."

ldapwhoami -x \
    -H ldap://127.0.0.1 \
    -D "$LDAP_ADMIN_DN" \
    -y "$LDAP_PASSWORD_FILE"

# --------------------------------------------------
# Importation de la structure LDAP
# --------------------------------------------------

echo "Importation de la structure LDAP..."

ldapadd -x -H ldap://127.0.0.1 \
    -D "$LDAP_ADMIN_DN" \
    -y "$LDAP_PASSWORD_FILE" \
    -f "$LDAP_DIR/01-base.ldif"

# --------------------------------------------------
# Importation des groupes
# --------------------------------------------------

echo "Importation des groupes..."

ldapadd -x -H ldap://127.0.0.1 \
    -D "$LDAP_ADMIN_DN" \
    -y "$LDAP_PASSWORD_FILE" \
    -f "$LDAP_DIR/02-groups.ldif"

# --------------------------------------------------
# Importation des utilisateurs
# --------------------------------------------------

echo "Importation des utilisateurs..."

ldapadd -x -H ldap://127.0.0.1 \
    -D "$LDAP_ADMIN_DN" \
    -y "$LDAP_PASSWORD_FILE" \
    -f "$LDAP_DIR/03-users.ldif"

echo "Configuration OpenLDAP terminée avec succès."