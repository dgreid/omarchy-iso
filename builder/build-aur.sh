#!/bin/bash

# Build AUR packages and copy them to the offline mirror directory.
# Usage: build-aur.sh <package-list-file> <offline-mirror-dir>

set -e

pkg_file="$1"
mirror_dir="$2"

if [[ ! -f "$pkg_file" ]]; then
  echo "ERROR: Package file not found: $pkg_file"
  exit 1
fi

# makepkg refuses to run as root, so create a build user
useradd -m builduser
echo "builduser ALL=(ALL) NOPASSWD: ALL" >> /etc/sudoers

mapfile -t packages < <(grep -v '^#' "$pkg_file" | grep -v '^$')

if [[ ${#packages[@]} -eq 0 ]]; then
  echo "No AUR packages to build."
  exit 0
fi

build_dir="/tmp/aur-build"
mkdir -p "$build_dir"
chown builduser "$build_dir"

for pkg in "${packages[@]}"; do
  echo "==> Building AUR package: $pkg"
  cd "$build_dir"
  sudo -u builduser git clone "https://aur.archlinux.org/${pkg}.git"
  cd "$pkg"
  sudo -u builduser makepkg -s --noconfirm
  cp *.pkg.tar.zst "$mirror_dir/"
  echo "==> Successfully built: $pkg"
done

echo "==> All AUR packages built successfully."
