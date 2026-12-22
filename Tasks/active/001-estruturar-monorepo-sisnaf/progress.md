# Progresso: TASK-001 — Estruturar monorepo base do SISNAF

## Checklist
- [x] Criar `.gitignore`, `.env.example` e pasta `.agents/agents/`
- [x] Criar estrutura de pastas DDD/Clean Architecture do `backend/` e `backend/src/main/resources/application.yml`
- [x] Criar estrutura de pastas do `frontend/` (`core/`, `shared/`, `features/*`)
- [ ] Obter aprovação explícita do desenvolvedor para dependências de `backend/pom.xml` e `frontend/package.json`
- [ ] Inicializar projeto Spring Boot 3.x + Java 21 (`pom.xml`, `mvnw`, `SisnafApplication.java`, teste smoke)
- [ ] Inicializar projeto Angular standalone + UI escolhida + shell semântico WCAG 2.1/2.2 AA e teste smoke
- [ ] Executar portões de validação (`./mvnw clean compile`, `./mvnw test`, `ng build`, `npm test`)

## Último passo
Estrutura de pastas do monorepo (`backend/`, `frontend/`, `.agents/agents/`), `.gitignore`, `.env.example` e `application.yml` criados. Aguardando aprovação explícita das dependências de `pom.xml` e `package.json` (guardrail do `AGENTS.md`) e confirmação sobre instalação de Node.js/npm para o frontend.

## Bloqueios
- Aguardando aprovação explícita do desenvolvedor para declarar/instalar dependências em `backend/pom.xml` e `frontend/package.json` (Seção 6 do `AGENTS.md`).
- `node`, `npm` e `ng` não encontrados no `PATH` do ambiente atual (necessários para `npm install`, `ng build` e `npm test`). `mvn` também não está no `PATH` (será usado `./mvnw`).

## Log

### 2026-12-22
- Tarefa criada diretamente em `active/` a pedido do usuário (`/task-manager quero que execute a tarefa 1`) com escopo de bootstrap do monorepo.
- Adotadas como padrões iniciais (pendentes de confirmação na etapa de dependências): Angular Material + Tailwind CSS no frontend.
- Criados `.gitignore`, `.env.example`, `backend/src/main/resources/application.yml` e todas as pastas das camadas de `backend/` e `frontend/` conforme `AGENTS.md`.
- Execução pausada antes da adição/instalação de dependências externas (`pom.xml` e `package.json`) em cumprimento ao guardrail de segurança do `AGENTS.md`.
