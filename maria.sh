#!/bin/sh

docker stop $(docker ps -aq)
docker rm $(docker ps -aq)
docker build --tag=maria requirements/mariadb/
docker run maria:latest