#!/bin/bash

if [[ ! -f result.txt ]]; then
  echo "result.txt bulunamadı."
  exit 1
fi

RESULT=$(cat result.txt)
echo "Sonuç: $RESULT"

if (( RESULT >= 0 )); then
  echo -e "Sonuç Pozitif (\033[0;32m$RESULT\033[0m)"
else
  echo -e "Sonuç Negatif (\033[0;31m$RESULT\033[0m)"
fi
