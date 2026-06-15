# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Regras de Commit

Todos os commits devem ser escritos em **português do Brasil** e conter detalhes suficientes para entender a mudança sem precisar ler o diff:

- **Título:** resumo claro e direto do que foi feito (ex: `feat: adiciona validação de env vars obrigatórias`)
- **Corpo obrigatório:** explicar o quê, por quê e o impacto da mudança
- **Formato:**
  ```
  <tipo>: <resumo em pt-br>

  - O que mudou e onde
  - Por que a mudança foi necessária
  - Impacto ou comportamento anterior vs novo
  ```
- **Tipos permitidos:** `feat`, `fix`, `refactor`, `docs`, `chore`, `test`
- Nunca usar mensagens genéricas como "ajustes", "correções", "update" sem contexto

## Projeto

Exercícios práticos baseados em [Data Science at the Command Line, 2ª ed.](https://jeroenjanssens.com/dsatcl/) de Jeroen Janssens. O conteúdo fica em `Data Science at the Command Line/`.

## Ambiente

**Recomendado:** Docker com a imagem oficial, que inclui Python 3.9, R, jq, csvkit (`csvcut`, `csvstat`…), xsv, parallel, curl, awk e muito mais. O shell padrão do container é `zsh`.

```bash
cd "Data Science at the Command Line"
docker compose run --rm dsatcl
```

> **Atenção:** usar `docker compose` (com espaço), não `docker-compose`. O `docker-compose` instalado via Homebrew (v5.x) exige API Docker 1.53+, incompatível com o Docker Desktop 4.22 que suporta até 1.43.

**macOS local (ferramentas parciais):**
```bash
brew install jq csvkit xsv parallel ripgrep miller bat fd
```

## Comandos Comuns

Cada capítulo tem seu próprio `Makefile`. Rode de dentro da pasta do capítulo (ou dentro do container Docker):

```bash
make              # pipeline completo (alias de process)
make generate     # gera os dados brutos
make process      # executa transformações → data/processed/
make challenge    # executa o desafio extra
make clean        # remove todos os arquivos gerados
```

## Estrutura dos Capítulos

Todos os capítulos seguem o mesmo padrão:

```
chXX-nome/
├── data/
│   ├── raw/          ← dados originais — nunca editar manualmente
│   └── processed/    ← saída dos scripts de transformação
├── scripts/          ← scripts bash / awk / python
├── results/          ← outputs finais (gráficos, tabelas, relatórios)
├── Makefile          ← pipeline reproduzível
└── README.md         ← objetivo, comandos e desafios do capítulo
```

O Makefile usa file targets para que `make` reexecute apenas as etapas cujos inputs mudaram.

## Arquitetura

- **Reprodutibilidade** é garantida pelos Makefiles: cada artefato de dados é um file target com dependências explícitas.
- **`data/raw/` é imutável:** os arquivos são baixados ou gerados por scripts — nunca editados diretamente.
- **Progresso atual:** o capítulo 2 (`ch02-getting-started`) é o único com conteúdo. Os capítulos 3–10 têm apenas o esqueleto de diretórios.
- Scripts em `scripts/` são executáveis standalone (shebang + `chmod +x`), projetados para compor pipelines, não para serem sourced.