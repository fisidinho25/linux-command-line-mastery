#!/usr/bin/env bash
set -euo pipefail

TARGET_BASE="${1:-artifacts/logs}"
TMP_FILE="$(mktemp)"

cleanup() {
    local exit_code=$?
    rm -f "${TMP_FILE}"
    if [ "${exit_code}" -ne 0 ]; then
        echo "Interrupted or failed (exit ${exit_code}). Cleaned up temporary files." >&2
    fi
}
trap cleanup EXIT INT TERM

if [ -z "${TARGET_BASE}" ]; then
    echo "Error: target directory path cannot be empty." >&2
    exit 1
fi

if [ -e "${TARGET_BASE}" ] && [ ! -d "${TARGET_BASE}" ]; then
    echo "Error: '${TARGET_BASE}' exists and is not a directory." >&2
    exit 1
fi

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
LOG_FILE="${TARGET_BASE}/system_audit_${TIMESTAMP}.log"

if [ ! -d "${TARGET_BASE}" ]; then
    echo "Creating log directory at ${TARGET_BASE}..."
    mkdir -p "${TARGET_BASE}"
fi

echo "=== System Audit Started at ${TIMESTAMP} ===" > "${TMP_FILE}"

for cmd in "uptime" "free -m" "df -h"; do
    echo -e "\n--- Running Command: ${cmd} ---" >> "${TMP_FILE}"
    ${cmd} >> "${TMP_FILE}" 2>&1
done

echo -e "\n=== Audit Completed Successfully ===" >> "${TMP_FILE}"
cp "${TMP_FILE}" "${LOG_FILE}"
echo "Log saved to: ${LOG_FILE}"
