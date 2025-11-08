FROM alpine:3.19.9

RUN apk update

RUN apk add nginx
RUN apk add zsh
RUN apk add bash
RUN apk add openssl


# COPY tools/www /var/www

RUN mkdir -p /etc/nginx/ssl

# installing openssl
RUN openssl req -x509 -nodes -days 365 -newkey rsa:2048 \
-keyout /etc/nginx/ssl/nginx.key \
-out /etc/nginx/ssl/nginx.crt \
-subj "/C=US/ST=State/L=City/O=Organization/CN=akoraich.42.fr" \
-addext "subjectAltName=DNS:akoraich.42.fr,DNS:localhost,IP:127.0.0.1"

# make sure the certfs are readable
RUN chmod 600 /etc/nginx/ssl/nginx.key

RUN chmod 644 /etc/nginx/ssl/nginx.crt

COPY conf/nginx.conf /etc/nginx/nginx.conf
# ENTRYPOINT [ "rc-service", "nginx" ]

# CMD ["start"]
# CMD  zsh

EXPOSE 443

ENTRYPOINT ["nginx", "-g", "daemon off;"]  