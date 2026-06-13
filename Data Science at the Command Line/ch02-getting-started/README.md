# Capítulo 2 — Getting Started

## Objetivo

Validar o ambiente Docker e dominar os primeiros comandos do livro:
manipulação básica de texto, pipes, redirecionamento e as ferramentas
`echo`, `cat`, `head`, `tail`, `wc`, `sort`, `uniq`, `cut`, `grep`.

## Dataset

Arquivo de texto simples gerado localmente — sem download necessário.

## Tarefas

### Tarefa 1 — Verificar ambiente

```bash
# Quais ferramentas estão disponíveis?
type jq csvkit xsv parallel bat

# Versão do bash
bash --version

# Ver variáveis de ambiente do livro
env | grep -i dst
```

### Tarefa 2 — Primeiro pipeline

```bash
# Gerar um dataset fake de temperaturas
bash scripts/generate_temperatures.sh > data/raw/temperatures.csv

# Ver as primeiras linhas
head data/raw/temperatures.csv

# Quantas linhas?
wc -l data/raw/temperatures.csv

# Top 5 cidades mais quentes (ordenar por temperatura, decrescente)
tail -n +2 data/raw/temperatures.csv \
  | sort -t',' -k3 -rn \
  | head -5
```

### Tarefa 3 — Exploração com cut, grep, uniq

```bash
# Extrair só a coluna de cidade
cut -d',' -f2 data/raw/temperatures.csv | tail -n +2 | sort | uniq -c | sort -rn

# Filtrar apenas cidades com temperatura acima de 30°C
awk -F',' 'NR>1 && $3>30 {print $2, $3}' data/raw/temperatures.csv
```

### Tarefa 4 — Salvar resultado processado

```bash
make process
```

## Critérios de sucesso

- [ ] Docker subiu e todos os comandos rodam sem erro
- [ ] Pipeline gera `data/processed/hot_cities.csv`
- [ ] `make` reproduz o resultado do zero

## Desafio extra

Calcule a **média de temperatura por cidade** usando apenas `awk`,
sem Python ou R.

```bash
# Dica: acumule a soma e o count por cidade em arrays awk
awk -F',' 'NR>1 { sum[$2]+=$3; count[$2]++ }
           END   { for (c in sum) printf "%s,%.1f\n", c, sum[c]/count[c] }' \
  data/raw/temperatures.csv | sort -t',' -k2 -rn
```
