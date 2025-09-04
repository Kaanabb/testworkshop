#!/bin/bash
RESULT=$(cat result.txt)

check_size() {
  if [[ "$RESULT" -gt 1000 ]]; then
    echo "Sonuç 1000’den büyük"
  else
    echo "Sonuç 1000’den küçük"
  fi
}

check_sign() {
  if [[ "$RESULT" -ge 0 ]]; then
    echo -e "\e[32mSonuç Pozitif ($RESULT)\e[0m"
  else
    echo -e "\e[31mSonuç Negatif ($RESULT)\e[0m"
  fi
}

check_size
check_sign