# Script de backups automatiques pour les services edutech.local

safecp() {
	mkdir -p "$2"
	cp -r "$1" "$2"
	if [ "$?" -ne 0 ]; then
		mkdir -p /etc/edutech
		touch /etc/edutech/backup.log
		echo "[$(date +%Y%m%d_%H%M%S)] Erreur de backup" >> /etc/edutech/backup.log
	fi
}

# Volumes Docker
safecp "/var/lib/docker/volumes/docker_prom_data/" "/tmp/edutech/docker_volumes/docker_prom_data/"
safecp "/var/lib/docker/volumes/docker_pgdata/" "/tmp/edutech/docker_volumes/docker_pgdata/"

FILENAME="edutech_$(date +%Y%m%d).tar.xz"
# Compressage et archivage final
tar -cJf "$FILENAME" /tmp/edutech/

# Ramassage
mv "$FILENAME" "/var/edutech/$FILENAME"
rm -rf /tmp/edutech/*
