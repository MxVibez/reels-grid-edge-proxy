FROM jpillora/chisel:1.10.1 AS chisel
FROM nginx:1.27-alpine
COPY --from=chisel /app/chisel /usr/local/bin/chisel
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh
EXPOSE 80 8080
ENTRYPOINT ["/entrypoint.sh"]
