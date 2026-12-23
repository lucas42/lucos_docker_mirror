FROM nginx:1.31.11-alpine
ARG VERSION
ENV VERSION=$VERSION
RUN apk add --no-cache apache2-utils gettext
COPY nginx.conf.template /etc/nginx/nginx.conf.template
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh
ENTRYPOINT ["/entrypoint.sh"]
