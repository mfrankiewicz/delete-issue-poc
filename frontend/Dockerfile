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
        "haproxy-2.8.14-1.el9_7.1" && \
    dnf clean all

# Directories required by nginx config (client_body_temp_path, proxy_temp_path)
RUN mkdir -p /var/nginx/client_body_temp /var/nginx/proxy_temp && \
    chown -R nginx:nginx /var/nginx

RUN mkdir -p /etc/nginx/conf.d /etc/nginx/sites-enabled

COPY nginx.conf              /etc/nginx/nginx.conf
COPY mime.types              /etc/nginx/mime.types
COPY conf.d/                 /etc/nginx/conf.d/
COPY sites-enabled/          /etc/nginx/sites-enabled/
COPY haproxy.cfg             /etc/haproxy/haproxy.cfg
COPY start.sh                /start.sh
RUN chmod +x /start.sh

EXPOSE 80 443

CMD ["/start.sh"]
