#!/bin/bash
X=$1
Y=$2

if [[ -z "$X" || -z "$Y" ]]; then
  echo "Lütfen X ve Y değerini girin."
  exit 1
fi

RESULT=$((X ** Y))
echo "$RESULT" > result.txt
echo "Hesaplanan sonuç (X^Y): $RESULT"
