#!/bin/sh
# Sets up a fresh container for the sudo end-to-end tests
# (scripts/e2e_sudo.sh): its distribution's sudo, or sudo-rs when $1 is
# sudo-rs, and the user tester, whose password is on the input. Run as root.
set -eu
want=${1:-sudo}
IFS= read -r password

if command -v apt-get >/dev/null; then
	export DEBIAN_FRONTEND=noninteractive
	apt-get update -qq >/dev/null
	apt-get install -y -qq sudo passwd >/dev/null
	if [ "$want" = sudo-rs ]; then apt-get install -y -qq sudo-rs >/dev/null; fi
elif command -v dnf >/dev/null; then
	dnf install -y -q sudo passwd shadow-utils >/dev/null
elif command -v pacman >/dev/null; then
	pacman -Sy --noconfirm --needed sudo >/dev/null
	if [ "$want" = sudo-rs ]; then pacman -S --noconfirm --needed sudo-rs >/dev/null; fi
elif command -v zypper >/dev/null; then
	zypper -nq in sudo shadow >/dev/null
elif command -v apk >/dev/null; then
	apk add -q sudo shadow
else
	echo "setup: no package manager known" >&2
	exit 1
fi

# sudo-rs where it does not come as sudo itself (Debian, Arch): first in PATH.
if [ "$want" = sudo-rs ] && ! sudo --version 2>/dev/null | grep -q sudo-rs; then
	rs=$(command -v sudo-rs || echo /usr/lib/cargo/bin/sudo)
	[ -x "$rs" ] || { echo "setup: no sudo-rs" >&2; exit 1; }
	ln -sf "$rs" /usr/local/bin/sudo
	hash -r # this shell found sudo above: find it again
fi

# tester, and refused for the wrong passwords: pam_faillock (Fedora, RHEL,
# Arch) locks a user out after three, which would fail tester's other tests.
mkdir -p /etc/sudoers.d
for user in tester refused; do
	id "$user" >/dev/null 2>&1 || useradd -m -s /bin/sh "$user" 2>/dev/null || adduser -D -s /bin/sh "$user"
	printf '%s:%s\n' "$user" "$password" | chpasswd
	# openSUSE asks for root's password (Defaults targetpw): the user's own
	# here, as on most distributions.
	printf 'Defaults:%s !targetpw\n%s ALL=(ALL) ALL\n' "$user" "$user" >"/etc/sudoers.d/$user"
	chmod 440 "/etc/sudoers.d/$user"
done
sudo --version | head -n1
