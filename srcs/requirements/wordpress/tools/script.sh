#!/bin/sh
# cd /home/asma/data/wordpress/wordpress

# wp core download
# wp config create --dbname="wordpress" --dbuser="asma" --dbpass="asma" --dbhost="$DOMAIN_NAME" --dbprefix="wp_"
sleep 10

WORDPRESS_DB_ROOT=$(cat /run/secrets/db_root)
WORDPRESS_DB_ROOT_PASSWORD=$(cat /run/secrets/db_root_password)
WORDPRESS_DB_USER=$(cat /run/secrets/db_user)
WORDPRESS_DB_PASSWORD=$(cat /run/secrets/db_password)
wp core install --path="/home/asma/data/wordpress/wordpress" --allow-root --url="https://$DOMAIN_NAME" --title="wordpress" --admin_user="$WORDPRESS_DB_ROOT" --admin_password="$WORDPRESS_DB_ROOT_PASSWORD" --admin_email="asmakoraichi99@gmail.com" --skip-email --allow-root

wp user create "$WORDPRESS_DB_USER" "salahgouzi11@gmail.com" --user_pass="$WORDPRESS_DB_PASSWORD" --path="/home/asma/data/wordpress/wordpress" --allow-root

# wp user create asma --role=editor


exec /usr/sbin/php-fpm83 -F