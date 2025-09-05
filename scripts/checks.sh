#!/bin/bash

if [[ ! -f result.txt ]]; then
  echo "result.txt bulunamadı."
  exit 1
fi

RESULT=$(cat result.txt)

# Fonksiyon: Büyük/küçük kontrol
check_size() {
  if (( RESULT > 1000 )); then
    echo "Sonuç 1000’den büyük"
  else
    echo "Sonuç 1000’den küçük"
  fi
}

# Fonksiyon: Pozitif/Negatif kontrol
check_sign() {
  if (( RESULT >= 0 )); then
    echo -e "Sonuç Pozitif (\033[0;32m$RESULT\033[0m)"
  else
    echo -e "Sonuç Negatif (\033[0;31m$RESULT\033[0m)"
  fi
}

check_size
check_sign