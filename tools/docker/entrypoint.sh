#!/bin/sh
set -e

# Ensure the destination directory exists
mkdir -p /app/apps
mkdir -p /app/bin
mkdir -p /app/kits
mkdir -p /app/manifests
mkdir -p /app/platforms
mkdir -p /app/lib
mkdir -p /app/scode

# Copy contents of /opt/sedona64/bin to /app/bin without overwriting existing files (-n)
cp -rn /opt/sedona64/bin/. /app/bin/
cp -rn /opt/sedona64/kits/. /app/kits/
cp -rn /opt/sedona64/manifests/. /app/manifests/
cp -rn /opt/sedona64/platforms/. /app/platforms/
cp -rn /opt/sedona64/lib/. /app/lib/
cp -rn /opt/sedona64/scode/platUnix64.xml /app/scode/
bin/sedonac.sh /opt/sedona64/apps/platUnix.sax
cp -rn /opt/sedona64/apps/platUnix.sab /app/apps/

# Compile kits and sax
bin/sedonac.sh scode/platUnix64.xml

# Execute svm (use 'exec' so svm becomes PID 1 and receives OS signals like SIGTERM)
exec bin/svm scode/platUnix64.scode apps/platUnix.sab "$@"