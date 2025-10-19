FROM alpine

RUN apk update

RUN apk add nginx
RUN apk add zsh
RUN apk add bash
COPY conf/nginx.conf /etc/nginx/nginx.conf


COPY tools/www /var/www

# ENTRYPOINT [ "rc-service", "nginx" ]

# CMD ["start"]
# CMD  zsh

# EXPOSE 433

ENTRYPOINT ["nginx", "-g", "daemon off;"]  