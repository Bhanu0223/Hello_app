    #!/bin/bash
set -e

APP_NAME="HelloApp"
VERSION="1.0"
PKG_NAME="${APP_NAME}-${VERSION}.pkg"

# Prepare directories
mkdir -p root/usr/local/bin
cp hello.sh root/usr/local/bin/helloapp
chmod +x root/usr/local/bin/helloapp

# Build pkg
pkgbuild --root root \
  --identifier com.demo.helloapp \
  --version $VERSION \
  $PKG_NAME
