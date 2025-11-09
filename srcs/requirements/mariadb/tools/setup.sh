#!/bin/bash

set -e

# Initialize database if it doesn't exist
if [ ! -d "/var/lib/mysql/mysql" ]; then
    echo "Initializing MariaDB database..."
    mariadb-install-db --user=mysql --datadir=/var/lib/mysql
    chown -R mysql:mysql /var/lib/mysql
fi

# Start MariaDB temporarily to run setup commands
mysqld_safe --user=mysql &

# Wait for MariaDB to start
for i in {1..30}; do
    if mysql -e 'SELECT 1' 2>/dev/null; then
        break
    fi
    echo "Waiting for MariaDB to start..."
    sleep 2
done

MYSQL_ROOT=$(cat /run/secrets/db_root)
MYSQL_ROOT_PASSWORD=$(cat /run/secrets/db_root_password)

mysql -u root -e "CREATE DATABASE IF NOT EXISTS wordpress;"
mysql -u root -e "CREATE USER IF NOT EXISTS '${MYSQL_ROOT}'@'%' IDENTIFIED BY '${MYSQL_ROOT_PASSWORD}';"
mysql -u root -e "GRANT ALL PRIVILEGES ON wordpress.* TO '${MYSQL_ROOT}'@'%';"
mysql -u root -e "FLUSH PRIVILEGES;"

# Stop the temporary instance
mysqladmin -u root shutdown

# Start MariaDB in foreground (this keeps the container running)
echo "Starting MariaDB in foreground..."
exec mysqld --user=mysql