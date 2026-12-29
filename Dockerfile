FROM nginx:1.27-alpine
RUN apk add --no-cache openssh-client ca-certificates
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh
EXPOSE 80 8080
ENTRYPOINT ["/entrypoint.sh"]
