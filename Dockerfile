# A freshly installed Debian server with systemd as PID 1: the starting point of the
# RivoCP autoinstaller (https://get.rivocp.com). Nothing of RivoCP is in this image.
#   docker build --build-arg BASE_IMAGE=debian:12 -t rivocp-debian12:min .
#   docker build --build-arg BASE_IMAGE=debian:13 -t rivocp-debian13:min .
# trivy:ignore:AVD-DS-0002 (systemd PID 1 container requires root to boot system units)
ARG BASE_IMAGE=debian:12@sha256:1d04200c2ece1d4d75a2a6f8e11ebce7d86a2ae28b34bb2c9cbb3ee9f4953e75
FROM ${BASE_IMAGE}

ENV container=docker \
    DEBIAN_FRONTEND=noninteractive \
    LANG=C.UTF-8

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

# systemd and the standard tools of a hoster's Debian cloud image; everything else is
# installed by the autoinstaller
RUN apt-get update \
 && apt-get install -y --no-install-recommends \
      systemd systemd-sysv dbus ca-certificates curl wget procps psmisc iproute2 iputils-ping \
      hostname less nano logrotate bzip2 xz-utils file lsof e2fsprogs acl attr rsync patch git \
 && rm -rf /var/lib/apt/lists/*

# Units that can not work in a container: consoles, kernel modules, remounts, time sync
# (needs CAP_SYS_TIME), quota (overlayfs and volumes have no quota) and ClamAV (about 1 GB
# of RAM for its signatures; the autoinstaller installs it, Rspamd then runs without it).
# Masking units that are installed later works as well.
RUN systemctl mask \
      getty@tty1.service console-getty.service serial-getty@.service getty.target \
      systemd-modules-load.service systemd-remount-fs.service systemd-timesyncd.service \
      systemd-udevd.service systemd-udev-trigger.service sys-kernel-config.mount sys-kernel-debug.mount \
      quotaon.service quota.service clamav-daemon.service clamav-freshclam.service \
 && systemctl set-default multi-user.target \
 && mkdir -p /etc/systemd/system/redis-server.service.d \
 && printf '%s\n' '[Service]' 'PrivateUsers=false' > /etc/systemd/system/redis-server.service.d/container.conf

# The Debian image blocks service starts in package scripts (policy-rc.d exits 101), a server
# does not. Docker bind mounts /etc/resolv.conf, so resolvconf must not replace it.
RUN rm -f /usr/sbin/policy-rc.d \
 && echo 'resolvconf resolvconf/linkify-resolvconf boolean false' | debconf-set-selections

COPY container-init /usr/local/sbin/container-init
RUN chmod 0755 /usr/local/sbin/container-init

HEALTHCHECK --interval=30s --timeout=5s --start-period=15s --retries=3 CMD systemctl is-system-running --quiet || [ "$(systemctl is-system-running 2>/dev/null)" = "degraded" ]

STOPSIGNAL SIGRTMIN+3
ENTRYPOINT ["/usr/local/sbin/container-init"]
