#!/usr/bin/env bash

N="$1"

for i in $(seq 1 10); do
    echo "$N x $i = $(( N * i ))"
done