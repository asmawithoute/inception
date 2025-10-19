FROM public.ecr.aws/docker/library/alpine:3.14
RUN apk add --no-cache mysql-client
ENTRYPOINT ["mysql"]
