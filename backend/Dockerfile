FROM rockylinux:9

# nginx.org stable repo — version nginx-2:1.28.1-1.el9.ngx
RUN cat > /etc/yum.repos.d/nginx.repo <<'EOF'
[nginx-stable]
name=nginx stable repo
baseurl=http://nginx.org/packages/rhel/9/$basearch/
gpgcheck=1
enabled=1
gpgkey=https://nginx.org/keys/nginx_signing.key
module_hotfixes=true
EOF

RUN dnf install -y dnf-utils && \
    rpm --import https://nginx.org/keys/nginx_signing.key && \
    dnf install -y \
        "nginx-2:1.28.1-1.el9.ngx" \
        php-fpm \
        php-cli \
        php-opcache && \
    dnf clean all

COPY nginx.conf        /etc/nginx/nginx.conf
COPY php-fpm.conf      /etc/php-fpm.d/www.conf
COPY www/              /var/www/html/
COPY start.sh          /start.sh
RUN chmod +x /start.sh && \
    chown -R nginx:nginx /var/www/html

EXPOSE 80

CMD ["/start.sh"]
