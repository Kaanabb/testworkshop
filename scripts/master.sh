#!/bin/bash
Z=$1
RESULT=$(cat result.txt)

if [[ -z "$Z" ]]; then
  echo "Z boş girildi!"
  exit 1
fi

FINAL=$((RESULT * Z))
echo "Master Hesaplama: $RESULT * $Z = $FINAL"
echo $FINAL > result.txt
