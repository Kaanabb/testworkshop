#!/bin/bash
Z=$1
RESULT=$(cat result.txt)

if [[ -z "$Z" || "$Z" -eq 0 ]]; then
  echo "Z boş veya sıfır girildi!"
  exit 1
fi

FINAL=$((RESULT / Z))
echo "Develop Hesaplama: $RESULT / $Z = $FINAL"
echo $FINAL > result.txt