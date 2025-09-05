#!/bin/bash
Z=$1

# Önceki sonucun okunması
if [[ ! -f result.txt ]]; then
  echo "result.txt bulunamadı."
  exit 1
fi
RESULT=$(cat result.txt)

if [[ -z "$Z" ]]; then
  echo "Z değeri girilmedi, uyarı veriliyor..."
  exit 1   # hata ama pipeline devam edecek
fi

FINAL=$((RESULT * Z))
echo "$FINAL" > result.txt
echo "Master branch sonucu (X^Y * Z): $FINAL"