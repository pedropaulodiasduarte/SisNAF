# Handoff — Passagem de Bastão entre Sessões (SISNAF)

*Última atualização: 2026-12-23*

## Tarefa Ativa
- **ID / Caminho:** Nenhuma tarefa ativa no momento.
- **Título:** —

## Estado Atual
Tarefa `002` encerrada em `Tasks/done/002-adotar-monolito-modular-backend/` com todos os critérios de aceite atendidos e portões de validação verdes:
- **Documentação:** `AGENTS.md` (Seções 1, 2, 4 e 5) atualizado com Monólito Modular + Clean Architecture, Regra 8 (Fronteiras Modulares), Regras de Ouro de Fronteira e regras do `shared/`.
- **Backend:** pacotes legados removidos e substituídos por `shared/`, `naf/`, `licitacao/`, `catalogo/` e `identidade/` com `package-info.java` (`@ApplicationModule(type = OPEN)` em `shared` e `@NamedInterface` em `domain`/`application` dos módulos de negócio) e espelho em `src/test/java/br/com/sisnaf/`.
- **Spring Modulith:** `spring-modulith-bom` `1.4.1` (`spring-modulith-starter-core` e `spring-modulith-starter-test`) adicionado ao `backend/pom.xml`, com `ModularidadeArquiteturaTest` validando fronteiras Spring Modulith + regras ArchUnit (`shared/` isolado, `*Controller` e `Jpa*Repository` `package-private`).
- **Validação:** `.\mvnw.cmd clean compile test -B` → `BUILD SUCCESS` (5 testes, 0 falhas, 0 erros).
- **Frontend:** sem alterações nesta tarefa (mantido estado da Tarefa `001`: Angular `22.3.2`, shell WCAG 2.1/2.2 AA).

## Próximos Passos Imediatos
1. Criar e priorizar a próxima tarefa em `Tasks/backlog/` (ex.: entidades base de domínio por módulo ou primeira User Story de `docs.md` / `AGENTS.md`).
2. Mover a tarefa aprovada para `Tasks/active/` e iniciar a implementação seguindo `AGENTS.md`.

## Bloqueios e Pendências
- Nenhum.

## Decisões Técnicas Recentes
- Tarefa `002` encerrada e movida para `Tasks/done/002-adotar-monolito-modular-backend/` com migração do backend para Monólito Modular (`shared`, `naf`, `licitacao`, `catalogo`, `identidade`).
- Adicionado `spring-modulith-bom` `1.4.1` (compatível com Spring Boot `3.5.3`) com aprovação explícita do desenvolvedor, mais `ModularidadeArquiteturaTest` (Spring Modulith + ArchUnit).
- Tarefa `001` encerrada e movida para `Tasks/done/001-estruturar-monorepo-sisnaf/`.
- Adotado Spring Boot `3.5.3` (versão 3.x mais recente no Maven Central, respeitando o `AGENTS.md`).
- Adotado Angular `22.3.2` por compatibilidade nativa com Node.js `v26.15.1` (runner de testes Vitest + jsdom).
- Adotados Angular Material `22.3.4` e Tailwind CSS `4.3.5` (`@tailwindcss/postcss`).
- Mantido `h2` apenas em escopo `test` (`application-test.yml`) para execução do teste smoke sem PostgreSQL provisionado.
- Nota menor: `src/styles.scss` exibe aviso de depreciação do Dart Sass sobre `@import 'tailwindcss'` (sem impacto no build; pode ser movido para arquivo `.css` separado em tarefa futura).
