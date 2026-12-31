#!/usr/bin/env bash
# Downloads rdf-toolkit.jar to tools/serializer/ (or a path passed as $1).
# The jar is the Enterprise Data Management Council's RDF Toolkit
# (https://github.com/edmcouncil/rdf-toolkit), used here as a serializer to
# reserialize RDF files into a canonical, deterministic format (see serializer/pre-commit).
# Pin VERSION here to ensure all contributors serialize with the same tool.
# When changing VERSION, also update EXPECTED_SHA256.

set -euo pipefail

VERSION="2.0"
EXPECTED_SHA256="d9998747e44c018245c8d769abb62e1b3d6b84405d2c456396e18f2e5088b8f1"
JAR_URL="https://github.com/edmcouncil/rdf-toolkit/releases/download/v${VERSION}/rdf-toolkit.jar"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
DEST="${1:-${SCRIPT_DIR}/serializer/rdf-toolkit.jar}"

# sha256sum is not available on all versions of macOS; fall back to shasum.
checksum() {
    if command -v sha256sum >/dev/null 2>&1; then
        sha256sum < "$1" | cut -d' ' -f1
    else
        shasum -a 256 < "$1" | cut -d' ' -f1
    fi
}

if [ -f "${DEST}" ]; then
    if [ "$(checksum "${DEST}")" = "${EXPECTED_SHA256}" ]; then
        echo "rdf-toolkit.jar v${VERSION} already present at ${DEST}"
        exit 0
    fi
    # Keep the mismatched file rather than deleting it, in case it is a
    # different version the user wants to keep.
    BACKUP="${DEST}.bak"
    mv -f "${DEST}" "${BACKUP}"
    echo "WARNING: ${DEST} is not rdf-toolkit v${VERSION} (checksum mismatch);" >&2
    echo "         moved it to ${BACKUP} and downloading v${VERSION}" >&2
fi

echo "Downloading rdf-toolkit v${VERSION}..."
mkdir -p "$(dirname "${DEST}")"
curl -fsSL --retry 3 --output "${DEST}" "${JAR_URL}"

ACTUAL_SHA256="$(checksum "${DEST}")"
if [ "${ACTUAL_SHA256}" != "${EXPECTED_SHA256}" ]; then
    echo "ERROR: SHA-256 mismatch - expected ${EXPECTED_SHA256}, got ${ACTUAL_SHA256}" >&2
    rm -f "${DEST}"
    exit 1
fi

echo "Downloaded and verified ${DEST}"
