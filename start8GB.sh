#!/usr/bin/env bash
set -euo pipefail

RAM="${1:-8G}"
FORGE_JAR="forge-1.16.5-36.2.34.jar"
JAVA_BIN="${JAVA_BIN:-java}"

exec "$JAVA_BIN" "-Xms${RAM}" "-Xmx${RAM}" \
  -Dfile.encoding=UTF-8 \
  -Dfml.readTimeout=180 \
  -Dfml.loginTimeout=180 \
  -XX:+UseG1GC \
  -XX:+ParallelRefProcEnabled \
  -XX:MaxGCPauseMillis=200 \
  -XX:+UnlockExperimentalVMOptions \
  -XX:+DisableExplicitGC \
  -XX:+AlwaysPreTouch \
  -XX:G1NewSizePercent=30 \
  -XX:G1MaxNewSizePercent=40 \
  -XX:G1HeapRegionSize=8M \
  -XX:G1ReservePercent=20 \
  -XX:G1HeapWastePercent=5 \
  -XX:G1MixedGCCountTarget=4 \
  -XX:InitiatingHeapOccupancyPercent=15 \
  -XX:G1MixedGCLiveThresholdPercent=90 \
  -XX:G1RSetUpdatingPauseTimePercent=5 \
  -XX:SurvivorRatio=32 \
  -XX:+PerfDisableSharedMem \
  -XX:MaxTenuringThreshold=1 \
  -jar "$FORGE_JAR" nogui