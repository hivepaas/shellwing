# A demo server for shellwing's App Store screenshots: sshd, a deploy user
# with the demo key, and things worth showing (htop, logs, an app folder).
ARG BASE=ubuntu:24.04
FROM ${BASE}
RUN if command -v apk >/dev/null; then \
      apk add --no-cache openssh bash htop git curl tree ncurses; \
    else \
      export DEBIAN_FRONTEND=noninteractive && apt-get update && \
      apt-get install -y --no-install-recommends openssh-server bash htop git curl tree less procps ca-certificates && \
      rm -rf /var/lib/apt/lists/*; \
    fi
COPY setup.sh /demo/setup.sh
RUN sh /demo/setup.sh
COPY authorized_keys /home/deploy/.ssh/authorized_keys
RUN chown -R deploy /home/deploy/.ssh && chmod 700 /home/deploy/.ssh && chmod 600 /home/deploy/.ssh/authorized_keys
EXPOSE 22
CMD ["/usr/sbin/sshd", "-D", "-e"]
