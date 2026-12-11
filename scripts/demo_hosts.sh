#!/usr/bin/env bash
# The demo hosts for the App Store's screenshots (docs/releasing.md,
# Screenshots): five OpenSSH servers in OrbStack, each under a name of its own
# (web-01.acme.local, db-01, cache-01, bastion, staging), user deploy, signing
# in with a key made for them. Writes, in <out> (target/demo by default), the
# key and what a debug build puts in its config directory: hosts.toml, and
# demo.toml (e2e/demo/demo.toml with the key), which crates/core/src/demo.rs
# puts in the vault.
#
#   scripts/demo_hosts.sh [up] [out]   build and start them
#   scripts/demo_hosts.sh down         stop (and so remove) them
#
# OrbStack gives each container its own address and the name in its
# dev.orbstack.domains label, which this Mac and its Simulators resolve, so
# the host list shows names, not 127.0.0.1 and ports.
set -euo pipefail
cd "$(dirname "$0")/.."
export DOCKER_CONTEXT="${DOCKER_CONTEXT:-orbstack}"

hosts=(
	web-01:ubuntu:24.04:"Ubuntu 24.04 LTS · Managed by the platform team. Deploys go through ~/apps/*/deploy.sh"
	db-01:debian:12:"Debian 12 · PostgreSQL primary. Backups in ~/backups, nightly."
	cache-01:alpine:3.22:"Alpine Linux 3.22 · Redis 7, port 6379."
	bastion:alpine:3.22:"Alpine Linux 3.22 · Jump host for the private network."
	staging:alpine:3.22:"Alpine Linux 3.22 · Staging: safe to break."
)

if [ "${1:-up}" = down ]; then
	for h in "${hosts[@]}"; do docker stop "sw-demo-${h%%:*}" >/dev/null 2>&1 || true; done
	echo "stopped"
	exit 0
fi
[ "${1:-}" = up ] && shift
OUT="${1:-target/demo}"
mkdir -p "$OUT"
[ -f "$OUT/demo_ed25519" ] || ssh-keygen -q -t ed25519 -N "" -C "shellwing-demo" -f "$OUT/demo_ed25519"

build="$(mktemp -d)"
trap 'rm -rf "$build"' EXIT
cp e2e/demo/Dockerfile e2e/demo/setup.sh "$build/"
cp "$OUT/demo_ed25519.pub" "$build/authorized_keys"
for base in ubuntu:24.04 debian:12 alpine:3.22; do
	docker build -q --build-arg BASE="$base" -t "shellwing-demo-${base%%:*}" "$build" >/dev/null
done

# Started afresh each time (removed when stopped), from images with this key.
for h in "${hosts[@]}"; do docker stop "sw-demo-${h%%:*}" >/dev/null 2>&1 || true; done
for h in "${hosts[@]}"; do
	IFS=: read -r name image version banner <<<"$h"
	docker run -d --rm --name "sw-demo-$name" --hostname "$name" \
		--label "dev.orbstack.domains=$name.acme.local" "shellwing-demo-$image" >/dev/null
	printf '\n  %s · %s\n\n' "$name" "$banner" | docker exec -i "sw-demo-$name" tee /etc/motd >/dev/null
done

cp e2e/demo/hosts.toml "$OUT/hosts.toml"
{
	printf '[[key]]\nname = "deploy@acme"\npublic = "%s"\n' "$(cat "$OUT/demo_ed25519.pub")"
	printf "private = '''%s'''\n\n" "$(cat "$OUT/demo_ed25519")"
	cat e2e/demo/demo.toml
} >"$OUT/demo.toml"
chmod 600 "$OUT/demo.toml"

for h in "${hosts[@]}"; do
	name="${h%%:*}"
	ssh -q -i "$OUT/demo_ed25519" -o IdentitiesOnly=yes -o StrictHostKeyChecking=no \
		-o UserKnownHostsFile=/dev/null "deploy@$name.acme.local" true &&
		echo "$name.acme.local: up" || echo "$name.acme.local: not reached" >&2
done
echo "copy $OUT/hosts.toml and $OUT/demo.toml into a debug build's config directory"
