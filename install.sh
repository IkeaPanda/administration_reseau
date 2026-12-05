#!/bin/bash

# Script d'installation pour les services edutech.local
# Jasmin Lauzon

if [ "$(whoami)" == "root" ] || [ "$1" == "-i" ]; then
	:
else
	echo "Ce script nécessite d'être executé par root ($(basename $0) -i pour ignorer)."
	exit 1
fi

safecp() {
	mkdir -p "$2"
	cp -r "$1" "$2"
	if [ "$?" -ne 0 ]; then
		echo "Erreur d'installation." >&2
		exit 1
	fi
}

checkfor() {
	command -v "$1" >/dev/null
	if [ "$?" -ne 0 ]; then
		WARNINGS+=("Avertissement: Paquet contenant $2 n\'est pas installé")
	fi
}

if [ "$#" -ne 0 ]; then
	echo "Utilisation: $(basename $0)" >&2
	exit 1
fi

read -r -p "Installer les services edutech.local? [Y/N] " REPONSE
case "$REPONSE" in
	[yY][eE][sS]|[yY])
		echo "Installation..."
	;;
	*)
		echo "Arrêt de l'installation..."
		exit 0
		;;
esac

WARNINGS=()

# Copie des fichiers

checkfor "docker" "Docker"

# Authentification
checkfor "sssd" "SSSD"
safecp "./network-identity/authentication/sssd.conf" "/etc/sssd/sssd.conf"
safecp "./network-identity/authentication/common-session" "/etc/pam.d/common-session"
safecp "./network-identity/authentication/nsswitch.conf" "/etc/nsswitch.conf"
safecp "./network-identity/authentication/sssd-pam" "/usr/share/pam-configs/sssd"
safecp "./network-identity/authentication/common-session" "/etc/pam.d/common-session"

# CUPS
checkfor "cupsd" "CUPDS"
safecp "./network-identity/cups/cupsd.conf" "/etc/cups/cupsd.conf"

# DHCP
checkfor "dhcpd" "DHCPD"
safecp "./network-identity/dhcp/dhcpd.conf" "/etc/dhcp/dhcpd.conf"
safecp "./network-identity/dhcp/isc-dhcp-server" "/etc/dhcp/isc-dhcp-server"

# DNS
checkfor "named" "Bind9"
safecp "./network-identity/dns/named.conf.local" "/etc/bind/named.conf.local"
safecp "./network-identity/dns/db.edutech.local" "/etc/bind/db.edutech.local"
safecp "./network-identity/dns/db.192.168.20" "/etc/bind/db.192.168.20"

# Firewall
checkfor "ufw" "UFW"

# LDAP
checkfor "slapd" "LDAP"
safecp "./network-identity/ldap/openssl-ldap.cnf" "/etc/ldap/tls/openssl-ldap.cnf"

# Network
safecp "./network-identity/network/01-netcfg.yaml" "/etc/netplan/01-netcfg.yaml"

# Samba
checkfor "testparm" "Samba"
safecp "./network-identity/samba/smb.conf" "/etc/samba/smb.conf"

# Scripts
safecp "./scripts/network/check-network.sh" "/usr/local/sbin/check-network.sh"
safecp "./scripts/identity/check-identity.sh" "/usr/local/sbin/check-identity.sh"

# Configuration OpenLDAP
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
bash "$SCRIPT_DIR/network-identity/ldap/install-ldap.sh"

# Automatisation
CRON_JOB="0 2 * * * $(pwd)/backup.sh >> /etc/edutech/backup.log"
# Ne pas ajouter un cronjob dupliqué
(crontab -l 2>/dev/null | grep -Fq "$CRON_JOB") || (crontab -l 2>/dev/null; echo "$CRON_JOB") | crontab -

# Ajout des répertoires
mkdir -p /etc/edutech
mkdir -p /var/edutech

# Impression des avertissements
printf '%s\n' "${$WARNINGS[@]}"
