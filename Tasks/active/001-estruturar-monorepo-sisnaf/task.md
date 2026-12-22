---
id: 001
title: Estruturar monorepo base do SISNAF
status: active
priority: high
depends_on: []
created: 2026-12-22
---

# TASK-001: Estruturar monorepo base do SISNAF

## User Story
Como **desenvolvedor do SISNAF**, quero **estruturar o monorepo base (`backend/` e `frontend/`) conforme o `AGENTS.md`** para que **as próximas User Stories possam ser implementadas de forma padronizada sobre DDD, Clean Architecture, Flyway e Angular acessível (WCAG 2.1/2.2 AA)**.

## Objetivo
Criar toda a estrutura de pastas e arquivos base do monorepo SISNAF (Spring Boot 3.x + Java 21 no `backend/` e Angular no `frontend/`), incluindo configurações seguras de ambiente (`.env.example`, `.gitignore`, `application.yml`) e projetos executáveis com builds e testes smoke passando.

## Escopo
- **Raiz do monorepo:** `.gitignore`, `.env.example` (sem credenciais reais) e pasta `.agents/agents/`.
- **Backend (`backend/`):** estrutura de pacotes `br.com.sisnaf` (`domain/model`, `domain/repository`, `domain/exception`, `application/dto`, `application/usecase`, `api/controller`, `api/exception`, `infrastructure/persistence`, `infrastructure/security`), `src/main/resources/application.yml`, `src/main/resources/db/migration/`, `src/test/java/br/com/sisnaf/`, além de `pom.xml`, Maven Wrapper (`mvnw`/`mvnw.cmd`), `SisnafApplication.java` e teste smoke (após aprovação explícita das dependências).
- **Frontend (`frontend/`):** estrutura de pastas `src/app/core/`, `src/app/shared/` e `src/app/features/` (`naf`, `processos-licitatorios`, `itens`, `fornecedores`, `setores`, `usuarios`), além de projeto base Angular standalone (`angular.json`, `package.json`, shell inicial semântico com skip-link/landmarks WCAG 2.1/2.2 AA e teste smoke — após aprovação explícita das dependências e disponibilidade de Node.js).

## Fora de escopo
- Implementação de entidades de domínio (`Naf`, `ItemNaf`, `ProcessoLicitatorio`, `Item`, `Fornecedor`, `Setor`, `Usuario`), enums, casos de uso, migrations de tabelas de negócio, autenticação JWT completa ou telas funcionais de CRUD (serão tratados em tarefas dedicadas).
- Emissão automática de NAF.
- Criação de arquivos `.env` ou `application-prod.yml` com segredos reais.

## Regras de Negócio e Critérios de Aceite
- [ ] Toda a árvore de pastas de `backend/`, `frontend/` e `.agents/agents/` corresponde à Seção 2 do `AGENTS.md`.
- [ ] `.gitignore` ignora `.env`, artefatos de build (`backend/target/`, `frontend/dist/`, `frontend/.angular/`, `frontend/node_modules/`) e arquivos locais de IDE/SO.
- [ ] `.env.example` e `backend/src/main/resources/application.yml` usam variáveis de ambiente com valores padrão de desenvolvimento (sem senhas reais ou chaves hardcoded).
- [ ] Dependências de `backend/pom.xml` e `frontend/package.json` são instaladas somente após aprovação explícita do desenvolvedor (guardrail do `AGENTS.md`).
- [ ] Backend compila e passa no teste smoke com `./mvnw clean compile` e `./mvnw test`.
- [ ] Frontend Angular standalone compila e passa no teste smoke com `ng build` e `npm test`, já trazendo estrutura HTML semântica inicial (`<header>`, `<nav>`, `<main>` e skip-link) preparada para WCAG 2.1/2.2 Nível AA.

## Especificação Técnica (DDD e Arquitetura SISNAF)
- **Domínio (`backend/src/main/java/br/com/sisnaf/domain/`):** subpacotes `model/`, `repository/` e `exception/` preparados para entidades ricas (sem setters públicos que burlem invariantes e com construtor `protected` para JPA).
- **Aplicação (`backend/src/main/java/br/com/sisnaf/application/`):** subpacotes `dto/` (Java Records imutáveis) e `usecase/`.
- **API (`backend/src/main/java/br/com/sisnaf/api/`):** subpacotes `controller/` (`/api/v1/*`) e `exception/` (`GlobalExceptionHandler`).
- **Infraestrutura (`backend/src/main/java/br/com/sisnaf/infrastructure/`):** subpacotes `persistence/` (Spring Data JPA) e `security/` (JWT e RBAC), além de `src/main/resources/db/migration/` (Flyway) e `src/main/resources/application.yml` com variáveis de ambiente.
- **Frontend (`frontend/src/app/`):** pastas `core/`, `shared/` e `features/` (`naf`, `processos-licitatorios`, `itens`, `fornecedores`, `setores`, `usuarios`); shell inicial standalone com landmarks semânticas (`<header>`, `<nav>`, `<main>`), link "Pular para o conteúdo principal" (*skip link*), contraste AA e navegação por teclado.

## Restrições e Notas
- **Segurança (Guardrails `AGENTS.md` Seção 6):** não criar, ler ou commitar `.env` ou `application-prod.yml` com segredos reais; não instalar dependências em `pom.xml` ou `package.json` sem aprovação explícita do desenvolvedor; não executar comandos destrutivos no banco; não executar `git push` automaticamente.
- **Suposições adotadas:** tarefa única criada diretamente em `Tasks/active/`; proposta inicial de UI no frontend combinando **Angular Material + Tailwind CSS** (pendente de confirmação na aprovação do `package.json`).

## Recursos
- `resources/` — nenhum arquivo adicional no momento.
