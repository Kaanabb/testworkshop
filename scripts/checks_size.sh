#!/bin/bash

if [[ ! -f result.txt ]]; then
  echo "result.txt bulunamadı."
  exit 1
fi

RESULT=$(cat result.txt)

if (( RESULT > 1000 )); then
  echo "Sonuç 1000’den büyük"
else
  echo "Sonuç 1000’den küçük"
fi
