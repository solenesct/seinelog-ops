#!/usr/bin/env bash

N="$1"


if [[ ! "$N" =~ ^[0-9]+$ ]]; then
    echo "Usage : $0 NOMBRE (entier positif)"
    exit 2
fi


if (( N % 2 == 0 )); then
    echo "$N est pair"
else
    echo "$N est impair"
fi