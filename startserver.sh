#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

if ! command -v java >/dev/null 2>&1; then
    echo "ERROR: Java not found in PATH. Install 64-bit Java 8 for Minecraft 1.16.5."
    exit 1
fi

JAR_NAME="serverstarter-2.4.1.jar"
JAR_URL="https://github.com/TeamAOF/ServerStarter/releases/download/v2.4.1/${JAR_NAME}"

if [ ! -f "$JAR_NAME" ]; then
    echo "INFO: Downloading ${JAR_NAME}..."
    if command -v curl >/dev/null 2>&1; then
        curl -fSL "$JAR_URL" -o "$JAR_NAME"
    elif command -v wget >/dev/null 2>&1; then
        wget -O "$JAR_NAME" "$JAR_URL"
    else
        echo "ERROR: Neither curl nor wget was found."
        exit 1
    fi
fi

# Опциональный tmpfs/ramDisk только если явно включён и есть права на sudo -n
DO_RAMDISK=0
SAVE_DIR=""
if grep -Eq '^[[:space:]]*ramDisk:[[:space:]]*(yes|true)[[:space:]]*$' server-setup-config.yaml 2>/dev/null; then
    if [ -f server.properties ]; then
        SAVE_DIR="$(grep -E '^level-name=' server.properties | head -n1 | cut -d'=' -f2- | tr -d '\r')"
    fi
    SAVE_DIR="${SAVE_DIR:-world}"
    if sudo -n true 2>/dev/null; then
        mv "$SAVE_DIR" "${SAVE_DIR}_backup"
        mkdir -p "$SAVE_DIR"
        sudo mount -t tmpfs -o size=2G tmpfs "$SAVE_DIR"
        DO_RAMDISK=1
    else
        echo "WARN: ramDisk requested, but passwordless sudo is unavailable; skipping tmpfs."
    fi
fi

cleanup() {
    if [ "$DO_RAMDISK" -eq 1 ]; then
        sudo umount "$SAVE_DIR" || true
        rm -rf "$SAVE_DIR"
        mv "${SAVE_DIR}_backup" "$SAVE_DIR"
    fi
}
trap cleanup EXIT

java -jar "$JAR_NAME"