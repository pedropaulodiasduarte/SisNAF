# Progresso: TASK-001 — Estruturar monorepo base do SISNAF

## Checklist
- [x] Criar `.gitignore`, `.env.example` e pasta `.agents/agents/`
- [x] Criar estrutura de pastas DDD/Clean Architecture do `backend/` e `backend/src/main/resources/application.yml`
- [x] Criar estrutura de pastas do `frontend/` (`core/`, `shared/`, `features/*`)
- [x] Obter aprovação explícita do desenvolvedor para dependências de `backend/pom.xml` e `frontend/package.json`
- [x] Inicializar projeto Spring Boot 3.x + Java 21 (`pom.xml`, `mvnw`, `SisnafApplication.java`, teste smoke)
- [x] Inicializar projeto Angular standalone + UI escolhida + shell semântico WCAG 2.1/2.2 AA e teste smoke
- [x] Executar portões de validação (`./mvnw clean compile`, `./mvnw test`, `ng build`, `npm test`)

## Último passo
Tarefa concluída e movida para `Tasks/done/001-estruturar-monorepo-sisnaf/` após aprovação do usuário, com todos os portões de validação verdes.

## Bloqueios
Nenhum.

## Log

### 2026-12-22
- Tarefa criada diretamente em `active/` a pedido do usuário (`/task-manager quero que execute a tarefa 1`) com escopo de bootstrap do monorepo.
- Adotadas como padrões iniciais: Angular Material + Tailwind CSS no frontend.
- Criados `.gitignore`, `.env.example`, `backend/src/main/resources/application.yml` e todas as pastas das camadas de `backend/` e `frontend/` conforme `AGENTS.md`.
- Dependências de `pom.xml` e `package.json` aprovadas explicitamente pelo desenvolvedor; Node.js `v26.15.1` e npm `11.21.3` instalados localmente.
- Backend inicializado com **Spring Boot 3.5.3** (última 3.x no Maven Central; Spring Initializr passou a oferecer apenas 4.x), **Java 21**, Maven Wrapper (`mvnw` / `mvnw.cmd`) e `h2` em escopo `test` (`application-test.yml`). Portão `.\mvnw.cmd clean compile test -B`: `BUILD SUCCESS`, `Tests run: 1, Failures: 0, Errors: 0, Skipped: 0`.
- Frontend inicializado com **Angular 22.3.2** (compatível com Node 26, usando Vitest + jsdom nativo), **@angular/material 22.3.4**, **@angular/cdk 22.3.4**, **tailwindcss 4.3.5**, **@tailwindcss/postcss 4.3.5** e **postcss 8.5.35** (0 vulnerabilidades).
- Criado shell semântico WCAG 2.1/2.2 AA em `frontend/src/app/app.{ts,html}`, `src/index.html` (`lang="pt-BR"`) e `src/styles.scss` (`.skip-link`, `.sr-only`, `:focus-visible`, `aria-live="polite"`, landmarks `<header>`, `<nav>`, `<main>`).
- Portões frontend: `npx ng build` concluído (`Initial total: 242.76 kB`, apenas aviso de depreciação do Sass para `@import 'tailwindcss'`) e `npx ng test --watch=false` concluído (`Test Files: 1 passed (1)`, `Tests: 2 passed (2)`).
- Tarefa encerrada e movida de `active/` para `done/` após confirmação do usuário. Monorepo base (`backend/` Spring Boot 3.5.3 + Java 21 e `frontend/` Angular 22.3.2 + Material + Tailwind CSS) validado com `mvnw.cmd clean compile test`, `ng build` e `ng test --watch=false` verdes.
