#!/bin/bash

show_help() {
    echo "Użycie: $0 [opcja]"
    echo
    echo "Dostępne opcje:"
    echo "  --help           Wyświetla pomoc"
    echo "  --logs N         Tworzy N plików log (log1.txt ... logN.txt)"
    echo
    echo "Przykłady:"
    echo "  $0 --help"
    echo "  $0 --logs 30"
}

if [ "$1" == "--help" ]; then
    show_help

elif [ "$1" == "--logs" ]; then
    if [ -z "$2" ]; then
        echo "Błąd: podaj liczbę plików"
        echo "Przykład: $0 --logs 10"
        exit 1
    fi

    COUNT=$2
    SCRIPT_NAME=$(basename "$0")

    for ((i=1; i<=COUNT; i++))
    do
        FILE="log${i}.txt"
        echo "Plik: $FILE" > "$FILE"
        echo "Utworzony przez: $SCRIPT_NAME" >> "$FILE"
        echo "Data: $(date +"%Y-%m-%d %H:%M:%S")" >> "$FILE"
    done

    echo "Utworzono $COUNT plików log."

else
    echo "Nieznana opcja: $1"
    echo "Użyj --help, aby zobaczyć dostępne opcje"
fi
