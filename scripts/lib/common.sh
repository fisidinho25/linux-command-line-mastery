#!/usr/bin/env bash

print_section() {
    local title="$1"
    echo ""
    echo "=== ${title} ==="
}

check_threshold() {
    local label="$1"
    local current="$2"
    local limit="$3"

    if [ "$current" -ge "$limit" ]; then
        echo "ALERT: ${label} at ${current}% (>= ${limit}%)"
        return 1
    fi

    echo "OK: ${label} at ${current}% (< ${limit}%)"
    return 0
}
