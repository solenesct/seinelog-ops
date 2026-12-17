#!/usr/bin/env bash

MDP="$1"
SCORE=0

if (( ${#MDP} >= 12 )); then
    echo "[OK] 12 caractères minimum"
    SCORE=$(( SCORE + 1 ))
else
    echo "[KO] 12 caractères minimum"
fi

if [[ "$MDP" =~ [[:digit:]] ]]; then
    echo "[OK] au moins un chiffre"
    SCORE=$(( SCORE + 1 ))
else
    echo "[KO] au moins un chiffre"
fi

if [[ "$MDP" =~ [[:upper:]] ]]; then
    echo "[OK] au moins une majuscule"
    SCORE=$(( SCORE + 1 ))
else
    echo "[KO] au moins une majuscule"
fi

if [[ "$MDP" =~ [[:lower:]] ]]; then
    echo "[OK] au moins une minuscule"
    SCORE=$(( SCORE + 1 ))
else
    echo "[KO] au moins une minuscule"
fi

if [[ "$MDP" =~ [^[:alnum:]] ]]; then
    echo "[OK] au moins un caractère spécial"
    SCORE=$(( SCORE + 1 ))
else
    echo "[KO] au moins un caractère spécial"
fi

if (( SCORE == 5 )); then
    echo "Verdict : mot de passe conforme"
    exit 0
else
    echo "Verdict : mot de passe refusé ($SCORE/5 règles respectées)"
    exit 1
fi