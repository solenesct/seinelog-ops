#!/usr/bin/env bash

SECRET=$(( RANDOM % 100 + 1 ))
ESSAIS=0
PROPOSITION=0

while (( PROPOSITION != SECRET )); do
    read -r -p "Votre proposition : " PROPOSITION
    ESSAIS=$(( ESSAIS + 1 ))

    if (( PROPOSITION < SECRET )); then
        echo "C'est plus !"
    elif (( PROPOSITION > SECRET )); then
        echo "C'est moins !"
    else
        echo "Bravo, trouvé en $ESSAIS essais !"
    fi
done