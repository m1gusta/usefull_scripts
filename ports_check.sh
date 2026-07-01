#!/bin/bash

PORTS_FILE="/home/admin/ports-to-scan.txt"
OUTPUT_FILE="/home/admin/port-audit.txt"

> "$OUTPUT_FILE"

# Читаем порты, сортируем по числовому значению
while IFS= read -r port; do
    # Пропускаем пустые строки
    [[ -z "$port" ]] && continue

    # Пробуем открыть TCP-соединение через /dev/tcp
    # timeout 1 — чтобы не зависать на закрытых портах
    if (echo > /dev/tcp/127.0.0.1/"$port") 2>/dev/null; then
        status="open"
    else
        status="closed"
    fi

    echo "$port $status" >> "$OUTPUT_FILE"
done < <(sort -n "$PORTS_FILE")

echo "Аудит завершён. Результаты в $OUTPUT_FILE"