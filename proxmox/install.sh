#!/usr/bin/env bash
# Carcassonne Scorer: one-line installer for Proxmox VE.
# Creates a small unprivileged Alpine container that serves the app with nginx.
# It only creates a new container. It never changes or removes existing ones.
#
#   bash -c "$(wget -qO- https://raw.githubusercontent.com/cooper645/carcassonne-scorer/main/proxmox/install.sh)"
#
# Optional settings, placed before "bash":
#   CTID=150  STORAGE=local-lvm  TEMPLATE_STORAGE=local  BRIDGE=vmbr0  VLAN=20
#   IP=192.168.1.50/24  GATEWAY=192.168.1.1  CT_NAME=carcassonne-scorer  AUTO_UPDATE=yes  YES=1
set -Eeuo pipefail

SCRIPTS="${SCRIPTS:-https://raw.githubusercontent.com/cooper645/carcassonne-scorer/main/proxmox}"
CREATED=""

say() { printf '\n\033[1;32m%s\033[0m\n' "$*"; }
die() { printf '\n\033[1;31mError: %s\033[0m\n' "$*" >&2; exit 1; }

on_error() {
  printf '\n\033[1;31mSomething went wrong, so the install stopped.\033[0m\n' >&2
  if [ -n "$CREATED" ]; then
    printf 'Container %s was created but is not finished. To remove it:\n  pct stop %s; pct destroy %s\n' "$CREATED" "$CREATED" "$CREATED" >&2
  fi
}

ask() { # question, default (y or n)
  local reply
  if [ -n "${YES:-}" ]; then [ "$2" = y ]; return; fi
  read -r -p "$1 " reply </dev/tty || die "there is no terminal to answer questions. Add YES=1 to accept the defaults."
  reply="${reply:-$2}"
  [[ "$reply" =~ ^[Yy] ]]
}

nginx_conf() {
  cat <<'NGINX'
server {
    listen 80 default_server;
    listen [::]:80 default_server;
    root /var/www/carcassonne-scorer;
    index index.html;
    add_header Cache-Control "no-cache";
    location ~ /\. { deny all; }
    location = /manifest.webmanifest { default_type application/manifest+json; }
}
NGINX
}

first_storage() { # prefer the storage a standard install uses, otherwise the first active one
  pvesm status -content "$1" 2>/dev/null | awk '
    NR > 1 && $3 == "active" { if (first == "") first = $1; if ($1 == "local-lvm" || $1 == "local-zfs" || ($1 == "local" && best == "")) best = $1 }
    END { print (best != "" ? best : first) }'
}

main() {
  trap on_error ERR

  [ "$(id -u)" -eq 0 ] || die "run this as root in the Proxmox host's shell."
  for c in pct pveam pvesm pvesh; do
    command -v "$c" >/dev/null || die "this only works on a Proxmox VE host ('$c' was not found)."
  done

  local ctid storage tstorage bridge name ip net auto arch template addr tmp
  ctid="${CTID:-$(pvesh get /cluster/nextid)}"
  storage="${STORAGE:-$(first_storage rootdir)}"
  tstorage="${TEMPLATE_STORAGE:-$(first_storage vztmpl)}"
  bridge="${BRIDGE:-vmbr0}"
  name="${CT_NAME:-carcassonne-scorer}"
  ip="${IP:-dhcp}"

  [[ "$ctid" =~ ^[0-9]+$ ]] || die "'$ctid' is not a valid container ID."
  if pct status "$ctid" >/dev/null 2>&1 || qm status "$ctid" >/dev/null 2>&1; then die "ID $ctid is already in use."; fi
  [ -n "$storage" ] || die "no storage for containers was found. Set STORAGE=name."
  [ -n "$tstorage" ] || die "no storage for templates was found. Set TEMPLATE_STORAGE=name."

  net="name=eth0,bridge=$bridge,ip=$ip"
  if [ -n "${GATEWAY:-}" ]; then net="$net,gw=$GATEWAY"; fi
  if [ -n "${VLAN:-}" ]; then net="$net,tag=$VLAN"; fi

  say "Carcassonne Scorer for Proxmox VE"
  cat <<INFO
This will create a new container:
  ID        $ctid
  Name      $name
  Storage   $storage (1 GB)
  Memory    128 MB, 1 core
  Network   $bridge, $ip
INFO
  ask "Go ahead? [Y/n]" y || { echo "Cancelled. Nothing was changed."; exit 0; }
  auto="${AUTO_UPDATE:-}"
  if [ -z "$auto" ]; then
    if ask "Update the app automatically every week? [y/N]" n; then auto=yes; else auto=no; fi
  fi

  say "Getting the Alpine template"
  pveam update >/dev/null || true
  arch="$(dpkg --print-architecture)" # Proxmox lists templates for amd64 and arm64
  template="$(pveam available --section system | awk -v a="_$arch.tar" '$2 ~ /^alpine-/ && index($2, a) { print $2 }' | sort -V | tail -n 1)"
  [ -n "$template" ] || die "no Alpine template is available for this processor type ($arch)."
  if ! grep -qF "$template" <<<"$(pveam list "$tstorage")"; then pveam download "$tstorage" "$template"; fi

  say "Creating container $ctid"
  pct create "$ctid" "$tstorage:vztmpl/$template" --hostname "$name" --ostype alpine --unprivileged 1 \
    --cores 1 --memory 128 --swap 128 --rootfs "$storage:1" --net0 "$net" --onboot 1 \
    --description "Carcassonne Scorer: https://github.com/cooper645/carcassonne-scorer"
  CREATED="$ctid"
  pct start "$ctid"

  say "Waiting for the network"
  local tries=0
  until pct exec "$ctid" -- wget -q -T 5 -O /dev/null https://api.github.com 2>/dev/null; do
    tries=$((tries + 1))
    if [ "$tries" -ge 20 ]; then
      echo "The container can't reach the internet. Check the bridge, IP and DNS settings." >&2
      false
    fi
    sleep 3
  done

  say "Installing the app"
  pct exec "$ctid" -- apk add --no-cache -q nginx
  tmp="$(mktemp -d)"
  wget -qO "$tmp/update-scorer" "$SCRIPTS/update-scorer"
  # It goes in /usr/bin because "pct exec" does not search /usr/local/bin.
  nginx_conf > "$tmp/default.conf"
  pct push "$ctid" "$tmp/update-scorer" /usr/bin/update-scorer --perms 755
  pct push "$ctid" "$tmp/default.conf" /etc/nginx/http.d/default.conf --perms 644
  rm -rf "$tmp"
  pct exec "$ctid" -- /usr/bin/update-scorer
  pct exec "$ctid" -- nginx -t -q
  pct exec "$ctid" -- rc-update -q add nginx default
  pct exec "$ctid" -- rc-service nginx start
  if [ "$auto" = yes ]; then
    pct exec "$ctid" -- ln -sf /usr/bin/update-scorer /etc/periodic/weekly/update-scorer
    pct exec "$ctid" -- rc-update -q add crond default
    pct exec "$ctid" -- rc-service -q crond start || true
  fi
  pct exec "$ctid" -- wget -q -O /dev/null http://127.0.0.1/

  addr="$(pct exec "$ctid" -- ip -4 -o addr show eth0 | awk '{ sub(/\/.*/, "", $4); print $4 }' | tail -n 1)"
  say "Done. Open http://$addr"
  cat <<INFO
To update later, run this in the Proxmox shell:
  pct exec $ctid -- update-scorer
INFO
  if [ "$auto" = yes ]; then echo "It will also update itself every week."; fi
}

main "$@"
