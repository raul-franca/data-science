# Data Science at the Command Line — Projetos Práticos

Baseado no livro [Data Science at the Command Line, 2ª ed.](https://jeroenjanssens.com/dsatcl/) de Jeroen Janssens.

---

## Ambiente

### Opção 1 — Docker (recomendado, idêntico ao livro)

```bash
# Baixar a imagem oficial
docker pull datasciencetoolbox/dsatcl2e

# Entrar no container com a pasta do projeto montada
docker run -it --rm \
  -v "$(pwd)":/home/dst/book \
  -w /home/dst/book \
  datasciencetoolbox/dsatcl2e

# Ou via docker-compose (mais cômodo)
docker-compose run --rm dsatcl
```

> Dentro do container você tem: bash, Python, R, jq, csvkit, xsv, parallel, curl, wget, awk, sed, make e muito mais.

### Opção 2 — macOS local

Instale as ferramentas com Homebrew:

```bash
brew install jq csvkit xsv parallel ripgrep miller bat fd
```

---

## Estrutura

```
.
├── ch02-getting-started/        ← Capítulo 2: primeiros passos
├── ch03-obtaining-data/         ← Capítulo 3: obtendo dados (curl, APIs, scraping)
├── ch04-reusable-tools/         ← Capítulo 4: scripts reutilizáveis
├── ch05-scrubbing-data/         ← Capítulo 5: limpeza de dados
├── ch06-project-management-make/← Capítulo 6: Makefiles
├── ch07-exploring-data/         ← Capítulo 7: exploração (csvkit, jq, R)
├── ch08-parallel-pipelines/     ← Capítulo 8: GNU parallel
├── ch09-modeling-data/          ← Capítulo 9: modelagem na linha de comando
├── ch10-polyglot-data-science/  ← Capítulo 10: Python/R integrados
└── docker-compose.yml
```

Cada capítulo segue o padrão:

```
chXX-nome/
├── data/
│   ├── raw/          ← dados originais (nunca modifique)
│   └── processed/    ← dados após transformações
├── scripts/          ← scripts bash/awk/python
├── results/          ← outputs finais (gráficos, tabelas, relatórios)
├── Makefile          ← pipeline reproduzível
└── README.md         ← objetivo, comandos e desafios do capítulo
```

---

## Progresso

| Capítulo | Tema | Status |
|---|---|---|
| 2 | Getting Started | 🔄 Em andamento |
| 3 | Obtaining Data | ⏳ Pendente |
| 4 | Reusable Tools | ⏳ Pendente |
| 5 | Scrubbing Data | ⏳ Pendente |
| 6 | Project Management with Make | ⏳ Pendente |
| 7 | Exploring Data | ⏳ Pendente |
| 8 | Parallel Pipelines | ⏳ Pendente |
| 9 | Modeling Data | ⏳ Pendente |
| 10 | Polyglot Data Science | ⏳ Pendente |

---

## Como trabalhar em cada capítulo

1. Leia o capítulo no livro (online gratuito em [jeroenjanssens.com/dsatcl](https://jeroenjanssens.com/dsatcl/))
2. Entre no container Docker: `docker-compose run --rm dsatcl`
3. Vá para a pasta do capítulo: `cd chXX-nome`
4. Execute os exercícios e registre os comandos em `scripts/`
5. Documente aprendizados no `README.md` do capítulo
6. Rode `make` para reproduzir o pipeline completo
