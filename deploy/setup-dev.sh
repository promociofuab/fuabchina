#!/usr/bin/env bash
# Prepara l'entorn de proves a Hetzner (china.fuab.cc): Caddy darrere de Nginx.
# S'executa un sol cop al servidor, des de la carpeta deploy/ del repositori:
#
#   sudo bash setup-dev.sh "ssh-ed25519 AAAA... github-deploy-dev"
#
# L'argument és la clau PÚBLICA que farà servir GitHub Actions (secret DEV_SSH_KEY).
set -euo pipefail

DOMAIN=china.fuab.cc
WEBROOT=/srv/fuab-china-dev
DEPLOY_USER=fuabdeploy
PUBKEY="${1:?Cal passar la clau pública de desplegament com a argument}"
HERE="$(cd "$(dirname "$0")" && pwd)"

[ "$(id -u)" -eq 0 ] || { echo "Executa-ho amb sudo"; exit 1; }

if ss -tlnH 'sport = :8091' | grep -q . && ! systemctl is-active -q caddy; then
    echo "El port 8091 ja està ocupat per un altre servei:"; ss -tlnp 'sport = :8091'; exit 1
fi

echo "==> Caddy"
if ! command -v caddy >/dev/null; then
    apt-get update
    apt-get install -y debian-keyring debian-archive-keyring apt-transport-https curl gpg
    curl -1sLf 'https://dl.cloudsmith.io/public/caddy/stable/gpg.key' \
        | gpg --dearmor -o /usr/share/keyrings/caddy-stable-archive-keyring.gpg
    curl -1sLf 'https://dl.cloudsmith.io/public/caddy/stable/debian.deb.txt' \
        > /etc/apt/sources.list.d/caddy-stable.list
    apt-get update
    apt-get install -y caddy
fi
install -m 644 "$HERE/caddy/fuab-rules.caddy" /etc/caddy/fuab-rules.caddy
install -m 644 "$HERE/caddy/Caddyfile.dev"    /etc/caddy/Caddyfile
caddy validate --config /etc/caddy/Caddyfile
systemctl enable caddy
systemctl restart caddy

echo "==> Usuari de desplegament i carpeta web"
id "$DEPLOY_USER" >/dev/null 2>&1 || useradd --system --create-home --shell /bin/bash "$DEPLOY_USER"
install -d -o "$DEPLOY_USER" -g "$DEPLOY_USER" -m 755 "$WEBROOT"
install -d -o "$DEPLOY_USER" -g "$DEPLOY_USER" -m 700 "/home/$DEPLOY_USER/.ssh"
RRSYNC="$(command -v rrsync || echo /usr/share/doc/rsync/scripts/rrsync)"
[ -x "$RRSYNC" ] || { echo "No trobo rrsync (paquet rsync)"; exit 1; }
echo "command=\"$RRSYNC $WEBROOT/\",restrict $PUBKEY" > "/home/$DEPLOY_USER/.ssh/authorized_keys"
chown "$DEPLOY_USER:$DEPLOY_USER" "/home/$DEPLOY_USER/.ssh/authorized_keys"
chmod 600 "/home/$DEPLOY_USER/.ssh/authorized_keys"

echo "==> Nginx"
install -m 644 "$HERE/nginx/$DOMAIN.conf" "/etc/nginx/sites-available/$DOMAIN"
ln -sf "/etc/nginx/sites-available/$DOMAIN" "/etc/nginx/sites-enabled/$DOMAIN"
nginx -t
systemctl reload nginx

echo "==> Certificat TLS"
command -v certbot >/dev/null || apt-get install -y certbot python3-certbot-nginx
certbot --nginx -d "$DOMAIN" --redirect --non-interactive --agree-tos --register-unsafely-without-email

echo
echo "Fet. Empremta del servidor per al workflow (DEV_HOST_KEY):"
ssh-keyscan -t ed25519 localhost 2>/dev/null | sed "s/^localhost/$DOMAIN/"
