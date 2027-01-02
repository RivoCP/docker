# A freshly installed Debian 13 (Trixie) server with systemd as PID 1: the starting point of the
# RivoCP AutoInstaller (https://get.rivocp.com). Nothing of RivoCP is pre-baked in this base image.
#   docker build --build-arg BASE_IMAGE=debian:13 -t rivocp-debian13:min .
#   docker build --build-arg BASE_IMAGE=debian:12 -t rivocp-debian12:min .
# trivy:ignore:AVD-DS-0002 (systemd PID 1 container requires root to boot system units)
ARG BASE_IMAGE=debian:13
FROM ${BASE_IMAGE}

ENV container=docker \
    DEBIAN_FRONTEND=noninteractive \
    LANG=C.UTF-8

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

# systemd and the standard tools of a hoster's Debian 13 cloud image (incl. gnupg/jq/sudo for
# Sury PHP 8.6, CrowdSec, Caddy, and rivocp-update); everything else is installed by the autoinstaller.
RUN apt-get update \
 && apt-get upgrade -y --no-install-recommends \
 && apt-get install -y --no-install-recommends \
      systemd systemd-sysv dbus ca-certificates curl wget gnupg lsb-release apt-transport-https \
      procps psmisc iproute2 iputils-ping hostname less nano logrotate bzip2 xz-utils file lsof \
      e2fsprogs acl attr rsync patch git jq sudo \
 && rm -rf /var/lib/apt/lists/*

# Units that cannot work in a container: consoles, kernel modules, remounts, time sync
# (needs CAP_SYS_TIME), quota (overlayfs and volumes have no quota) and ClamAV (about 1 GB
# of RAM for its signatures; Rspamd runs cleanly without it).
RUN systemctl mask \
      getty@tty1.service console-getty.service serial-getty@.service getty.target \
      systemd-modules-load.service systemd-remount-fs.service systemd-timesyncd.service \
      systemd-udevd.service systemd-udev-trigger.service sys-kernel-config.mount sys-kernel-debug.mount \
      quotaon.service quota.service clamav-daemon.service clamav-freshclam.service \
 && systemctl set-default multi-user.target \
 && mkdir -p /etc/systemd/system/redis-server.service.d /etc/systemd/system/crowdsec.service.d /var/log/rivocp \
 && printf '%s\n' '[Service]' 'PrivateUsers=false' > /etc/systemd/system/redis-server.service.d/container.conf \
 && printf '%s\n' '[Service]' 'PrivateUsers=false' > /etc/systemd/system/crowdsec.service.d/container.conf

# The Debian image blocks service starts in package scripts (policy-rc.d exits 101), a server
# does not. Docker bind mounts /etc/resolv.conf, so resolvconf must not replace it.
RUN rm -f /usr/sbin/policy-rc.d \
 && echo 'resolvconf resolvconf/linkify-resolvconf boolean false' | debconf-set-selections

COPY container-init /usr/local/sbin/container-init
RUN chmod 0755 /usr/local/sbin/container-init

HEALTHCHECK --interval=30s --timeout=5s --start-period=15s --retries=3 CMD systemctl is-system-running --quiet || [ "$(systemctl is-system-running 2>/dev/null)" = "degraded" ]

STOPSIGNAL SIGRTMIN+3
ENTRYPOINT ["/usr/local/sbin/container-init"]
