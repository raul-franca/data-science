.PHONY: all generate process clean

all: process

# Gera o dataset bruto
data/raw/temperatures.csv:
	bash scripts/generate_temperatures.sh > data/raw/temperatures.csv

generate: data/raw/temperatures.csv

# Filtra cidades com temp > 30°C e salva processado
data/processed/hot_cities.csv: data/raw/temperatures.csv
	@mkdir -p data/processed
	@echo "date,city,temp_c,humidity" > data/processed/hot_cities.csv
	@tail -n +2 data/raw/temperatures.csv \
		| awk -F',' '$$3 > 30 {print}' \
		| sort -t',' -k3 -rn \
		>> data/processed/hot_cities.csv
	@echo "Cidades quentes (>30°C): $$(tail -n +2 data/processed/hot_cities.csv | wc -l)"

process: data/processed/hot_cities.csv

# Média por cidade (desafio extra)
results/avg_temp_by_city.txt: data/raw/temperatures.csv
	@mkdir -p results
	@awk -F',' 'NR>1 { sum[$$2]+=$$3; count[$$2]++ } \
	            END   { for (c in sum) printf "%s,%.1f\n", c, sum[c]/count[c] }' \
	  data/raw/temperatures.csv \
	| sort -t',' -k2 -rn > results/avg_temp_by_city.txt
	@echo "Resultado salvo em results/avg_temp_by_city.txt"

challenge: results/avg_temp_by_city.txt

clean:
	rm -f data/raw/temperatures.csv data/processed/hot_cities.csv results/avg_temp_by_city.txt
