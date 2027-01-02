#!/bin/bash
# post-install.sh: run inside the container after the autoinstaller:
#   docker exec -i -e PW=<MariaDB root password> -e APW=<RivoCP admin password> -e MODE=rivocp|system <container> bash -s < post-install.sh
# MODE=system: the autoinstaller ran without RivoCP (ai-system-only.php)
set -e
# --no-quota also skips the quota packages (the fstab change and remount do not work here)
apt-get install -y -qq quota quotatool >/dev/null
# rar (Debian non-free) for the tests of the rar backup formats
if [ -f /etc/apt/sources.list.d/debian.sources ] && ! grep -q non-free /etc/apt/sources.list.d/debian.sources; then
	sed -i 's/^Components: main$/Components: main contrib non-free/' /etc/apt/sources.list.d/debian.sources
	apt-get update -qq
fi
apt-get install -y -qq rar >/dev/null || true
# Postgrey listens on "localhost", which includes ::1; containers have no IPv6, so it fails
if [ -f /etc/default/postgrey ]; then
	sed -i 's/--inet=10023\b/--inet=127.0.0.1:10023/' /etc/default/postgrey
	systemctl reset-failed postgrey || true
	systemctl restart postgrey
fi
# known MariaDB root password (root keeps its socket login)
mysql -e "ALTER USER 'root'@'localhost' IDENTIFIED VIA unix_socket OR mysql_native_password USING PASSWORD('$PW'); FLUSH PRIVILEGES;"
sed -i "s/^password[[:space:]]*=.*/password = $PW/" /etc/mysql/debian.cnf
if [ "$MODE" = rivocp ]; then
	# RivoCP keeps the MariaDB root password for the client databases
	sed -i "s/^\(\$clientdb_password[[:space:]]*=[[:space:]]*\).*/\1'$PW';/" /usr/local/rivocp/server/lib/mysql_clientdb.conf
	hash="$(php -r 'echo crypt($argv[1], "\$6\$rounds=5000\$" . bin2hex(random_bytes(8)) . "\$");' "$APW")"
	mysql dbrivocp -e "UPDATE sys_user SET passwort = '$hash' WHERE username = 'admin'"
	# the tests use the remote API (off by default on new installations)
	sed -i 's/^remote_api_allowed=.*/remote_api_allowed=yes/' /usr/local/rivocp/security/security_settings.ini
	# Ensure RivoCP Auth-Security Log & Filament assets are ready
	mkdir -p /var/log/rivocp
	touch /var/log/rivocp/auth.log
	chown rivocp:adm /var/log/rivocp /var/log/rivocp/auth.log 2>/dev/null || true
	chmod 0750 /var/log/rivocp
	chmod 0640 /var/log/rivocp/auth.log
	if [ -f /usr/local/rivocp/panel/artisan ]; then
		(cd /usr/local/rivocp/panel && php artisan filament:assets --no-interaction >/dev/null 2>&1 || true)
	fi
fi
