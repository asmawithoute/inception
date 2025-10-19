FROM alpine

RUN apk update

RUN apk add zsh
RUN apk add bash

RUN apk add mariadb mariadb-client

RUN mkdir -p /run/mysqld
RUN chown mysql:mysql /run/mysqld
RUN chown mysql:mysql /var/lib/mysql

RUN mariadb-install-db --user=mysql --datadir=/var/lib/mysql

EXPOSE 3306

COPY conf/setup.sh /setup.sh

RUN chmod 777 /setup.sh
RUN chown mysql:mysql /setup.sh


ENTRYPOINT ["/setup.sh"]
