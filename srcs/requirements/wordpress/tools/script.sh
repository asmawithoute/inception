#!/bin/sh
# cd /home/asma/data/wordpress/wordpress

# wp core download
# wp config create --dbname="wordpress" --dbuser="asma" --dbpass="asma" --dbhost="$DOMAIN_NAME" --dbprefix="wp_"
sleep 20

wp core install --path="/home/asma/data/wordpress/wordpress" --allow-root --url="https://$DOMAIN_NAME" --title="wordpress" --admin_user="asma" --admin_password="asma" --admin_email="asmakoraichi99@gmail.com" --skip-email --allow-root

wp user create "salah" "salahgouzi11@gmail.com" --user_pass="salah" --path="/home/asma/data/wordpress/wordpress" --allow-root

# wp user create asma --role=editor


exec /usr/sbin/php-fpm83 -F