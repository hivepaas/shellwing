#!/bin/sh
set -eu
if command -v useradd >/dev/null; then useradd -m -s /bin/bash deploy; else adduser -D -s /bin/bash deploy; fi
# A usable password too (the account is locked otherwise on Alpine); keys only over SSH.
echo "deploy:$(head -c 24 /dev/urandom | od -An -tx1 | tr -d ' \n')" | chpasswd
mkdir -p /home/deploy/.ssh /run/sshd
ssh-keygen -A >/dev/null
cat >/etc/ssh/sshd_config <<'CFG'
Port 22
PasswordAuthentication no
KbdInteractiveAuthentication no
PubkeyAuthentication yes
PermitRootLogin no
AuthorizedKeysFile .ssh/authorized_keys
Subsystem sftp internal-sftp
PrintMotd yes
CFG
# Content worth showing.
H=/home/deploy
mkdir -p $H/apps/api/releases/2026-12-10 $H/apps/api/shared/config $H/apps/web/dist $H/backups /var/log/nginx
printf 'DATABASE_URL=postgres://api@db-01:5432/api\nREDIS_URL=redis://cache-01:6379/0\nWORKERS=8\n' >$H/apps/api/shared/config/app.env
printf '# api\n\nDeployed with `./deploy.sh`.\n' >$H/apps/api/README.md
printf '#!/bin/sh\nset -e\ncd ~/apps/api\ngit pull --ff-only\nsystemctl --user restart api\n' >$H/apps/api/deploy.sh
chmod +x $H/apps/api/deploy.sh
ln -s releases/2026-12-10 $H/apps/api/current
for f in index.html app.3f9c1e.js app.3f9c1e.css logo.svg; do echo "<!-- $f -->" >$H/apps/web/dist/$f; done
for d in 08 09 10; do echo "backup $d" | gzip >$H/backups/api-2026-12-$d.sql.gz; done
i=0; while [ $i -lt 60 ]; do
  s=$(( (i * 7) % 60 )); code=200; [ $((i % 13)) -eq 0 ] && code=404; [ $((i % 29)) -eq 0 ] && code=502
  printf '10.0.2.%d - - [11/Dec/2026:09:%02d:%02d +0000] "GET /api/v1/orders?page=%d HTTP/1.1" %d %d "-" "Mozilla/5.0"\n' $((i % 40 + 10)) $((i / 4)) $s $((i % 9 + 1)) $code $((512 + i * 37)) >>/var/log/nginx/access.log
  i=$((i + 1))
done
chmod 644 /var/log/nginx/access.log
cat >$H/.bashrc <<'RC'
export PS1='\[\e[32m\]\u@\h\[\e[0m\]:\[\e[34m\]\w\[\e[0m\]\$ '
alias ll='ls -la --color=auto'
alias ls='ls --color=auto'
RC
printf '[ -f ~/.bashrc ] && . ~/.bashrc\n' >$H/.bash_profile
printf '\n  Welcome to %s\n  demo host for shellwing\n\n' "DEMO" >/etc/motd
chown -R deploy $H
