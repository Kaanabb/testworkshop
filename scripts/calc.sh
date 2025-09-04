#!/bin/bash
X=$1
Y=$2

if [[ -z "$X" || -z "$Y" ]]; then
  echo "Lütfen X ve Y değerini girin"
  exit 1
fi

RESULT=$((X ** Y))
echo "Hesaplama: $X ^ $Y = $RESULT"
echo $RESULT > result.txt
