#!/usr/bin/env bash
set -e

LOG_FILE="${STARSHIP_LOG_FILE:-/logs/starship.log}"
mkdir -p "$(dirname "$LOG_FILE")"

echo "[entrypoint] $(date -Iseconds) container started" | tee -a "$LOG_FILE"
echo "[entrypoint] starship binary: $(which starship)" | tee -a "$LOG_FILE"
echo "[entrypoint] starship version: $(starship --version)" | tee -a "$LOG_FILE"
echo "[entrypoint] STARSHIP_CONFIG: ${STARSHIP_CONFIG}" | tee -a "$LOG_FILE"
echo "[entrypoint] RUST_LOG: ${RUST_LOG}" | tee -a "$LOG_FILE"
echo "[entrypoint] STARSHIP_LOG: ${STARSHIP_LOG}" | tee -a "$LOG_FILE"
echo "" | tee -a "$LOG_FILE"

# Redirect starship's stderr (debug traces) to the log file while keeping
# it visible in the terminal too.
exec > >(tee -a "$LOG_FILE") 2>&1

exec "$@"
