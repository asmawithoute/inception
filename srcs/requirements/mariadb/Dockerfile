FROM alpine:3.19.9

RUN apk update

RUN apk add zsh

RUN apk add bash

RUN apk add mariadb mariadb-client

RUN mkdir -p /run/mariadb

RUN chown mysql:mysql /run/mariadb

RUN mkdir -p /var/lib/mysql

EXPOSE 3306

COPY tools/setup.sh /setup.sh

COPY conf/my.conf /etc/my.cnf

RUN chmod 777 /setup.sh

RUN chown mysql:mysql /setup.sh

COPY tools/file.sql /file.sql
# RUN mariadb-install-db --user=mysql --datadir=/var/lib/mariadb

ENTRYPOINT ["./setup.sh"]