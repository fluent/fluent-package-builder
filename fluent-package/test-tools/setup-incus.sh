#!/bin/bash

DOWNLOAD_TIMEOUT=180

switch_apt_mirror() {
  echo "::warning::Download from the Azure Ubuntu mirror took too long. Switch to the official mirror."
  # GitHub runners list the Azure mirror in apt-mirrors.txt or in sources,
  # so rewrite every file under /etc/apt which has it.
  sudo grep -rlE 'azure\.(archive|ports)\.ubuntu\.com' /etc/apt | \
    xargs -r sudo sed -i -E 's/azure\.(archive|ports)\.ubuntu\.com/\1.ubuntu.com/g'
}

# apt's own Acquire::*::Timeout only works when no data comes at all,
# so a very slow mirror is not detected. Limit only the download part,
# because install part can take long for other reasons.
apt_update() {
  sudo timeout ${DOWNLOAD_TIMEOUT} apt-get update
  if [ $? -eq 124 ]; then
    switch_apt_mirror
    sudo apt-get update
  fi
}

apt_download() {
  sudo timeout ${DOWNLOAD_TIMEOUT} apt-get install -y --download-only "$@"
  if [ $? -eq 124 ]; then
    switch_apt_mirror
    sudo apt-get update
    sudo apt-get install -y --download-only "$@"
  fi
}

apt_update
if apt-cache show incus-base > /dev/null 2>&1; then
  incus_package=incus-base
else
  incus_package=incus
fi
apt_download ${incus_package}
sudo apt install -y -V ${incus_package}

# Allow egress network traffic flows for Incus
# https://linuxcontainers.org/incus/docs/main/howto/network_bridge_firewalld/#prevent-connectivity-issues-with-incus-and-docker
sudo iptables -I DOCKER-USER -i incusbr0 -j ACCEPT
sudo iptables -I DOCKER-USER -o incusbr0 -m conntrack --ctstate RELATED,ESTABLISHED -j ACCEPT
sudo incus admin init --auto
sudo incus profile set default raw.apparmor="signal peer=@{profile_name}//&unconfined,
ptrace peer=@{profile_name}//&unconfined,"
if [ -f /etc/apparmor.d/usr.sbin.rsyslogd ]; then
  sudo apparmor_parser -R /etc/apparmor.d/usr.sbin.rsyslogd
else
  echo "::warning::/etc/apparmor.d/usr.sbin.rsyslogd is not found. Skip unloading the host rsyslogd AppArmor profile."
fi
# enable incus legacy/snapshot images
sudo incus remote add fluent https://fluentd.cdn.cncf.io/test/incus-images --accept-certificate --protocol=simplestreams
