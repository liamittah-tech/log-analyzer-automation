#!/bin/bash

LOG_FILE="$1"

if [ -z "$LOG_FILE" ]; then
    echo "Error: Missing log file path."
    echo "Usage: $0 <path_to_log_file>"
    exit 1
fi

if [ ! -f "$LOG_FILE" ]; then
    echo "Error: File '$LOG_FILE' does not exist."
    exit 1
fi

echo "=== Top IP Addresses ==="
awk '{print $1}' "$LOG_FILE" | sort | uniq -c | sort -nr

echo ""

echo "=== Top Requested Pages ==="
awk '{print $5}' "$LOG_FILE" | sort | uniq -c | sort -nr
echo ""

echo "=== Top HTTP Status Codes ==="
awk '{print $7}' "$LOG_FILE" | sort | uniq -c | sort -nr
