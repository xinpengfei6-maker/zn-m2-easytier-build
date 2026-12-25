#!/bin/bash
set -euo pipefail

# Install the known-good OpenWrt build environment, but avoid unbounded network probes
# and the unnecessary full system upgrade from the upstream helper script.
sudo timeout 300 apt-get update
curl -fsSL --retry 3 --connect-timeout 15 --max-time 60 \
  https://raw.githubusercontent.com/immortalwrt/build-scripts/master/init_build_environment.sh \
  -o /tmp/init_build_environment.sh
sed -i -E \
  -e '/^[[:space:]]*check_network[[:space:]]*$/s/.*/true/' \
  -e '/^[[:space:]]*apt full-upgrade /s/.*/true/' \
  /tmp/init_build_environment.sh
sudo DEBIAN_FRONTEND=noninteractive timeout 1200 bash /tmp/init_build_environment.sh

sudo apt-get install -y rename pigz libfuse-dev subversion lua5.1 liblua5.1-0-dev unzip
sudo apt-get autoremove -y --purge
sudo apt-get clean
sudo timedatectl set-timezone "$TZ"
git config --global user.email "${GITHUB_ACTOR}@users.noreply.github.com"
git config --global user.name "$GITHUB_ACTOR"
git config --global init.defaultBranch master
sudo mkdir -p /workdir
sudo chown "$USER:$(id -gn)" /workdir
