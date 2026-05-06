#!/bin/bash

# Sprawdzenie argumentu
if [ "$1" == "--logs" ]; then
    SCRIPT_NAME=$(basename "$0")
    DATE=$(date +"%Y-%m-%d %H:%M:%S")

    for i in {1..100}
    do
        FILE="log${i}.txt"
        echo "Plik: $FILE" > "$FILE"
        echo "Utworzony przez: $SCRIPT_NAME" >> "$FILE"
        echo "Data: $DATE" >> "$FILE"
    done

    echo "Utworzono 100 plików log."
else
    echo "Użycie: $0 --logs"
fi
