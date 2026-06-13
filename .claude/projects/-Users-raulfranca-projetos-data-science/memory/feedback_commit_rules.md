---
name: Regras de Commit
description: Convenção de commits para este projeto — idioma, formato e tipos permitidos
type: feedback
---

Todos os commits devem ser escritos em **português do Brasil** com corpo obrigatório.

Formato:
```
<tipo>: <resumo em pt-br>

- O que mudou e onde
- Por que a mudança foi necessária
- Impacto ou comportamento anterior vs novo
```

Tipos permitidos: `feat`, `fix`, `refactor`, `docs`, `chore`, `test`

Nunca usar mensagens genéricas como "ajustes", "correções", "update" sem contexto.

**Why:** Padrão definido explicitamente no CLAUDE.md do projeto.
**How to apply:** Sempre que criar um commit neste repositório.