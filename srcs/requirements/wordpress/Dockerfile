FROM alpine:3.19.9

RUN apk update

RUN apk add wget

RUN apk add curl

RUN apk add zsh
RUN apk add bash

RUN apk add openrc

RUN apk add --no-cache php83-fpm
RUN apk add mariadb-client
# RUN mysql_install_db --user=mysql --datadir=/var/lib/mysql
# RUN rc-service php-fpm start
# RUN rc-update add php-fpm
RUN apk add php83-fpm php83-common php83-cli php83-opcache php83-gd php83-curl php83-mbstring php83-xml php83-mysqli php83-pdo php83-pdo_mysql php83-json php83-phar
RUN ln -s /usr/bin/php83 /usr/bin/php

COPY conf/php.conf /etc/php83/php-fpm.conf

# RUN rc-service php-fpm restart
# RUN mkdir /var/run/php
# # RUN mkdir ./tools/wordpress

EXPOSE 9000

WORKDIR /home/asma/data/wordpress

RUN wget https://wordpress.org/latest.zip 

RUN unzip  latest.zip

RUN curl -OsSL https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar

RUN chmod +x wp-cli.phar
RUN mv wp-cli.phar /usr/local/bin/wp

COPY conf/wp-config-docker.php /home/asma/data/wordpress/wordpress/wp-config.php

WORKDIR /

COPY tools/script.sh ./script.sh

RUN chmod 777 script.sh

ENTRYPOINT ["./script.sh"]