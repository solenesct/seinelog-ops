#!/usr/bin/env bash

if (( $# != 3 )); then
    echo "Usage : $0 A B C"
    exit 2
fi

MAX="$1"

for n in "$2" "$3"; do
    if (( n > MAX )); then
        MAX="$n"
    fi
done

echo "Le plus grand est $MAX"