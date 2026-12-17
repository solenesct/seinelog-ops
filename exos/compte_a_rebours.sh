#!/usr/bin/env bash

N="${1:-5}"

while (( N > 0 )); do
    echo "${N}..."
    sleep 1
    N=$(( N - 1 ))
done

echo "Décollage !"