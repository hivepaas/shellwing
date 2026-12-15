#!/usr/bin/env bash
# End-to-end tests of sudo's password against the sudo that distributions
# ship, in Docker (crates/core/tests/sudo.rs): sudo, and sudo-rs, which
# Ubuntu ships from 25.10. Each container has two users whose password is
# made for the run. The tests send each one what Run on hosts and the agents'
# `run` send a host (run::invocation), through `docker exec` and `sh -c` as
# the login shell would run it: no SSH, which the OpenSSH e2e tests cover.
#
#   scripts/e2e_sudo.sh                        start, test, remove
#   scripts/e2e_sudo.sh -- <cargo test args>   e.g. -- refused
#   SHELLWING_E2E_KEEP=1 scripts/e2e_sudo.sh   leave the containers running
set -euo pipefail

cd "$(dirname "$0")/.."
[[ "${1:-}" == "--" ]] && shift

# label=image[,sudo-rs][,noexec][,noaskpass]: sudo-rs in place of sudo;
# /tmp mounted noexec, as hardened hosts have it; a sudo that takes no
# askpass, which the tests expect to be said as such, not to run.
targets=(
	ubuntu2604=ubuntu:26.04,sudo-rs   # sudo-rs 0.2.13, Ubuntu's own
	ubuntu2604-noexec=ubuntu:26.04,sudo-rs,noexec
	ubuntu2404=ubuntu:24.04           # sudo 1.9.15
	ubuntu2204=ubuntu:22.04           # 1.9.9
	debian13=debian:13                # 1.9.16
	debian12=debian:12                # 1.9.13
	fedora43=fedora:43                # 1.9.17
	almalinux10=almalinux:10
	rocky9=rockylinux/rockylinux:9
	amazonlinux2023=amazonlinux:2023  # 1.9.15
	arch=archlinux:latest
	arch-sudo-rs=archlinux:latest,sudo-rs  # sudo-rs, newest
	opensuse=opensuse/tumbleweed
	alpine=alpine:3                   # busybox sh and mktemp
	debian13-sudo-rs=debian:13,sudo-rs,noaskpass  # sudo-rs 0.2.5: no -A
)

run="sw-sudo-$$"
cleanup() {
	if [[ -n "${SHELLWING_E2E_KEEP:-}" ]]; then
		echo "kept: containers $run-*; to test them again:"
		printf 'SHELLWING_E2E_SUDO_TARGETS=%q SHELLWING_E2E_SUDO_NO_ASKPASS=%q SHELLWING_E2E_SUDO_PASSWORD=%q cargo test -p shellwing-core --test sudo\n' \
			"${SHELLWING_E2E_SUDO_TARGETS:-}" "${SHELLWING_E2E_SUDO_NO_ASKPASS:-}" "$SHELLWING_E2E_SUDO_PASSWORD"
		return
	fi
	docker rm -f $(docker ps -aq --filter "name=^$run-") >/dev/null 2>&1 || true
}
trap cleanup EXIT

# The password: a space and the characters a shell would make something of.
export SHELLWING_E2E_SUDO_PASSWORD
SHELLWING_E2E_SUDO_PASSWORD="e2e $(od -An -tx1 -N6 /dev/urandom | tr -d ' \n') '\"\$x\`\\"

setup() {
	local label=$1 spec=$2 image want=sudo args=()
	image=${spec%%,*}
	[[ $spec == *,sudo-rs* ]] && want=sudo-rs
	[[ $spec == *,noexec* ]] && args+=(--tmpfs /tmp:rw,noexec,nosuid,mode=1777)
	docker run -d --name "$run-$label" "${args[@]}" "$image" sleep infinity >/dev/null
	docker cp e2e/sudo/setup.sh "$run-$label:/e2e-setup.sh" >/dev/null
	printf '%s\n' "$SHELLWING_E2E_SUDO_PASSWORD" |
		docker exec -i "$run-$label" sh /e2e-setup.sh "$want" >"$log/$label" 2>&1
}

log=$(mktemp -d)
pids=() labels=() no_askpass=()
for t in "${targets[@]}"; do
	label=${t%%=*}
	[[ $t == *,noaskpass* ]] && no_askpass+=("$label")
	setup "$label" "${t#*=}" &
	pids+=($!) labels+=("$label")
done
failed=0
for i in "${!pids[@]}"; do
	if wait "${pids[$i]}"; then
		printf '%-20s %s\n' "${labels[$i]}" "$(tail -n1 "$log/${labels[$i]}")"
	else
		echo "${labels[$i]}: setup failed" >&2
		cat "$log/${labels[$i]}" >&2
		failed=1
	fi
done
rm -rf "$log"
((failed == 0)) || exit 1

SHELLWING_E2E_SUDO_TARGETS=$(for l in "${labels[@]}"; do printf '%s=%s,' "$l" "$run-$l"; done)
SHELLWING_E2E_SUDO_TARGETS=${SHELLWING_E2E_SUDO_TARGETS%,}
export SHELLWING_E2E_SUDO_TARGETS SHELLWING_E2E_SUDO_NO_ASKPASS
SHELLWING_E2E_SUDO_NO_ASKPASS=$(IFS=,; echo "${no_askpass[*]}")
cargo test -p shellwing-core --test sudo -- "$@"
