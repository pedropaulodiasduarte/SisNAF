# Handoff — Passagem de Bastão entre Sessões (SISNAF)

*Última atualização: 2026-12-22*

## Tarefa Ativa
- **ID / Caminho:** Nenhuma tarefa ativa no momento.
- **Título:** —

## Estado Atual
Tarefa `001` encerrada em `Tasks/done/001-estruturar-monorepo-sisnaf/` com todos os critérios de aceite atendidos e portões de validação verdes:
- **Backend:** Spring Boot `3.5.3` + Java 21 + Maven Wrapper (`mvnw` / `mvnw.cmd`) + `h2` em escopo `test` (`.\mvnw.cmd clean compile test -B` → `BUILD SUCCESS`, 1 teste passando).
- **Frontend:** Angular `22.3.2` standalone (Vitest + jsdom) + `@angular/material 22.3.4` + `@angular/cdk 22.3.4` + `tailwindcss 4.3.5` + shell semântico WCAG 2.1/2.2 AA (`npx ng build` e `npx ng test --watch=false` → 2 testes passando).
- Estrutura completa de pastas DDD/Clean Architecture (`backend/`), `core/shared/features/*` (`frontend/`), `.agents/agents/`, `.gitignore`, `.env.example` e `application.yml` criados.

## Próximos Passos Imediatos
1. Criar e priorizar a próxima tarefa em `Tasks/backlog/` (ex.: entidades base de domínio ou primeira User Story de `docs.md` / `AGENTS.md`).
2. Mover a tarefa aprovada para `Tasks/active/` e iniciar a implementação seguindo `AGENTS.md`.

## Bloqueios e Pendências
- Nenhum.

## Decisões Técnicas Recentes
- Tarefa `001` encerrada e movida para `Tasks/done/001-estruturar-monorepo-sisnaf/`.
- Adotado Spring Boot `3.5.3` (versão 3.x mais recente no Maven Central, respeitando o `AGENTS.md`).
- Adotado Angular `22.3.2` por compatibilidade nativa com Node.js `v26.15.1` (runner de testes Vitest + jsdom).
- Adotados Angular Material `22.3.4` e Tailwind CSS `4.3.5` (`@tailwindcss/postcss`).
- Mantido `h2` apenas em escopo `test` (`application-test.yml`) para execução do teste smoke sem PostgreSQL provisionado.
- Nota menor: `src/styles.scss` exibe aviso de depreciação do Dart Sass sobre `@import 'tailwindcss'` (sem impacto no build; pode ser movido para arquivo `.css` separado em tarefa futura).
