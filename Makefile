all: 
	docker compose -f ./srcs/docker-compose.yml up

up:
	mkdir /home/asma/data/DB /home/asma/data/wordpress
	docker compose -f ./srcs/docker-compose.yml up

down:
	docker compose -f ./srcs/docker-compose.yml down

rm: down
	./srcs/requirements/tools/docker_script.sh
	sudo rm -rf ~/data/wordpress/ ~/data/DB/

re: rm up


