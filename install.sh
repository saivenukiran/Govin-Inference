#!/bin/sh
# Govin Inference: download, check and install (Linux x86-64, glibc 2.39 or newer, NVIDIA RTX 50 series).
#
#   sh install.sh                          # download, check, extract, then run the installer inside (use sudo for /opt/govin and the service)
#   sh install.sh --no-service --prefix "$HOME/govin"   # anything after the options below is passed to the installer inside the download
#   GOVIN_DOWNLOAD_ONLY=1 sh install.sh    # download and check only
#
# It downloads SHA256SUMS, the tarball and its .sig from this repository's release page, checks the hash, checks the
# signature with the published public key (the key's fingerprint is pinned below, see CERTIFICATE.md), extracts, and
# runs the install.sh that is inside the tarball. It stops if any check fails. Read it before you run it.
# Needs: curl, sha256sum, openssl, tar.
set -eu
VERSION="${GOVIN_VERSION:-0.4.1-rc.1}"
BASE="${GOVIN_BASE_URL:-https://github.com/saivenukiran/Govin-Inference/releases/download/v$VERSION}"
KEYURL="${GOVIN_KEY_URL:-https://raw.githubusercontent.com/saivenukiran/Govin-Inference/main/govin-codesign.pub.pem}"
WORK="${GOVIN_WORKDIR:-${TMPDIR:-/tmp}/govin-inference-download}"
# SHA-256 of the public key (DER form): printed by  openssl pkey -pubin -in govin-codesign.pub.pem -outform DER | sha256sum
KEY_SHA256="3accd5f9e8dbdaf7761691a3433251ff85067b360b7cb59532871962d75465db"
NAME="govin-inference-$VERSION-rtx50-linux-x64.tar.gz"

for t in curl sha256sum openssl tar; do command -v "$t" >/dev/null 2>&1 || { echo "install.sh: '$t' is required" >&2; exit 1; }; done
glibc="$(ldd --version 2>/dev/null | head -n 1 | grep -o '[0-9]*\.[0-9]*$' || true)"
case "$glibc" in
  "") echo "install.sh: could not read the glibc version; this build needs glibc 2.39 or newer" >&2 ;;
  *) if [ "$(printf '%s\n2.39\n' "$glibc" | sort -V | head -n 1)" != "2.39" ]; then
       echo "install.sh: this system has glibc $glibc; this build needs 2.39 or newer (Ubuntu 24.04+, Debian 13, Fedora 40+)" >&2; exit 1; fi ;;
esac

mkdir -p "$WORK"
cd "$WORK"
echo "Downloading to $WORK"
curl -fsSL -o SHA256SUMS "$BASE/SHA256SUMS"
curl -fsSL -o "$NAME" "$BASE/$NAME"
curl -fsSL -o "$NAME.sig" "$BASE/$NAME.sig"
curl -fsSL -o govin-codesign.pub.pem "$KEYURL"

# 1. hash
grep "  $NAME\$" SHA256SUMS > one.sum || { echo "install.sh: SHA256SUMS has no line for $NAME" >&2; exit 1; }
sha256sum -c one.sum >/dev/null || { echo "install.sh: hash mismatch for $NAME. Not installing." >&2; exit 1; }
echo "Hash OK"

# 2. signature with the pinned public key
got="$(openssl pkey -pubin -in govin-codesign.pub.pem -outform DER | sha256sum | cut -d' ' -f1)"
[ "$got" = "$KEY_SHA256" ] || { echo "install.sh: the public key is not the published one. Not installing." >&2; exit 1; }
openssl dgst -sha256 -verify govin-codesign.pub.pem -signature "$NAME.sig" "$NAME" >/dev/null \
  || { echo "install.sh: signature check failed. Not installing." >&2; exit 1; }
echo "Signature OK (key $KEY_SHA256)"

[ "${GOVIN_DOWNLOAD_ONLY:-0}" = "1" ] && { echo "Checked file: $WORK/$NAME"; exit 0; }

# 3. extract and run the installer inside
tar xzf "$NAME"
cd "govin-inference-$VERSION-rtx50-linux-x64"
exec sh ./install.sh "$@"
