#!/bin/sh

# Set safe permissions
mkdir -p /run/mysqld
chown mysql:mysql /run/mysqld
chown -R mysql:mysql /var/lib/mysql

mysql -u root -p
CREATE DATABASE wordpress;
CREATE USER 'asma'@'localhost' IDENTIFIED BY 'asma';
GRANT ALL PRIVILEGES ON wordpress.* TO 'asma'@'localhost';
FLUSH PRIVILEGES;
EXIT
# Start MariaDB
exec mysqld --user=mysql --console