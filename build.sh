#!/bin/bash
# Hyphanet Debian package build script
# Copyright (C) 2025 blubskye
#
# This program is free software: you can redistribute it and/or modify
# it under the terms of the GNU Affero General Public License as published by
# the Free Software Foundation, either version 3 of the License, or
# (at your option) any later version.
#
# This program is distributed in the hope that it will be useful,
# but WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# GNU Affero General Public License for more details.
#
# You should have received a copy of the GNU Affero General Public License
# along with this program.  If not, see <https://www.gnu.org/licenses/>.
#
# Source: https://github.com/blubskye/hyphanet_deb

set -e

VERSION="0.7.5+build1503"
PKGNAME="hyphanet"
PKGDIR="${PKGNAME}_${VERSION}-1_all"

echo "Building Hyphanet ${VERSION} .deb package~ 💕"

# Check for required files
if [ ! -f "freenet.jar" ] || [ ! -f "freenet-ext.jar" ]; then
    echo "Downloading JAR files..."
    wget -q https://github.com/hyphanet/fred/releases/download/build01503/freenet-build01503.jar -O freenet.jar
    wget -q https://github.com/hyphanet/fred/releases/download/build01503/freenet-ext.jar -O freenet-ext.jar
fi

# Clean previous build
rm -rf "${PKGDIR}" "${PKGNAME}_${VERSION}-1_all.deb"

# Create directory structure
mkdir -p "${PKGDIR}/DEBIAN"
mkdir -p "${PKGDIR}/opt/hyphanet/lib"
mkdir -p "${PKGDIR}/var/lib/hyphanet"
mkdir -p "${PKGDIR}/etc/default"
mkdir -p "${PKGDIR}/usr/bin"
mkdir -p "${PKGDIR}/lib/systemd/system"

# Copy files
cp freenet.jar "${PKGDIR}/opt/hyphanet/"
cp freenet-ext.jar "${PKGDIR}/opt/hyphanet/lib/"
cp wrapper.conf "${PKGDIR}/opt/hyphanet/"
cp run.sh "${PKGDIR}/opt/hyphanet/"
chmod +x "${PKGDIR}/opt/hyphanet/run.sh"

cp debian/hyphanet.default "${PKGDIR}/etc/default/hyphanet"
cp debian/hyphanet.service "${PKGDIR}/lib/systemd/system/"

# Create symlink
ln -s /opt/hyphanet/run.sh "${PKGDIR}/usr/bin/hyphanet"

# Create control file
cat > "${PKGDIR}/DEBIAN/control" << EOF
Package: hyphanet
Version: ${VERSION}-1
Section: net
Priority: optional
Architecture: all
Depends: default-jre-headless (>= 2:1.11) | java11-runtime-headless, adduser
Maintainer: blubskye <blubskye@users.noreply.github.com>
Homepage: https://www.hyphanet.org/
Description: Anonymous peer-to-peer distributed data store
 Hyphanet (formerly Freenet) is free software which lets you anonymously
 share files, browse and publish "freesites" (websites accessible only
 through Hyphanet) and chat on forums, all without fear of censorship.
 .
 Hyphanet is decentralized to make it less vulnerable to attack, and if
 used in "darknet" mode, where users only connect to their friends, is
 very difficult to detect.
EOF

# Copy maintainer scripts
cp debian/postinst "${PKGDIR}/DEBIAN/"
cp debian/postrm "${PKGDIR}/DEBIAN/"
chmod 755 "${PKGDIR}/DEBIAN/postinst"
chmod 755 "${PKGDIR}/DEBIAN/postrm"

# Set permissions
chmod 755 "${PKGDIR}/opt/hyphanet"
chmod 755 "${PKGDIR}/opt/hyphanet/lib"
chmod 750 "${PKGDIR}/var/lib/hyphanet"
chmod 644 "${PKGDIR}/opt/hyphanet/freenet.jar"
chmod 644 "${PKGDIR}/opt/hyphanet/lib/freenet-ext.jar"
chmod 644 "${PKGDIR}/opt/hyphanet/wrapper.conf"
chmod 644 "${PKGDIR}/etc/default/hyphanet"
chmod 644 "${PKGDIR}/lib/systemd/system/hyphanet.service"

# Build package
dpkg-deb --build "${PKGDIR}"

echo ""
echo "Build complete~ 💕"
echo "Package: ${PKGNAME}_${VERSION}-1_all.deb"
