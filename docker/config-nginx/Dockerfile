FROM nginx:1.28-alpine3.21
WORKDIR /var/www/html
RUN addgroup -g 33 -S www-data || true && \
    adduser -u 33 -D -S -G www-data www-data || true
RUN chown -R www-data:www-data /var/cache/nginx /var/run /var/log/nginx /run /var/www/html
RUN find /var/www/html -type d -exec chmod 755 {} \;
RUN find /var/www/html -type f -exec chmod 644 {} \;
RUN rm -f /docker-entrypoint.d/10-listen-on-ipv6-by-default.sh

EXPOSE 80
USER www-data
CMD ["nginx", "-g", "daemon off;"]
