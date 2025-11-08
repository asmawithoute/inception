#!/bin/sh

docker stop $(docker ps -aq)
docker rm $(docker ps -aq)
docker rmi $(docker images -q)
docker builder prune
# sudo rm -rf ~/data/DB/* ~/data/wordpress/*