#!/usr/bin/env bash
# Gera um CSV fake de temperaturas para praticar os comandos do cap. 2
# Uso: bash scripts/generate_temperatures.sh > data/raw/temperatures.csv

CITIES=("São Paulo" "Rio de Janeiro" "Recife" "Manaus" "Porto Alegre"
        "Salvador" "Fortaleza" "Curitiba" "Belém" "Brasília")

echo "date,city,temp_c,humidity"

for i in $(seq 1 100); do
  city="${CITIES[$((RANDOM % ${#CITIES[@]}))]}"
  temp=$(awk "BEGIN { printf \"%.1f\", 15 + $RANDOM/32767 * 25 }")
  humidity=$(awk "BEGIN { printf \"%d\", 40 + $RANDOM % 60 }")
  day=$(printf "2024-%02d-%02d" $((RANDOM % 12 + 1)) $((RANDOM % 28 + 1)))
  echo "$day,$city,$temp,$humidity"
done
