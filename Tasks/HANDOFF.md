# Handoff — Passagem de Bastão entre Sessões (SISNAF)

*Última atualização: 2026-12-22*

## Tarefa Ativa
- **ID / Caminho:** `001` — `Tasks/active/001-estruturar-monorepo-sisnaf/`
- **Título:** Estruturar monorepo base do SISNAF

## Estado Atual
Árvore de pastas do monorepo (`backend/`, `frontend/`, `.agents/agents/`), `.gitignore`, `.env.example` e `backend/src/main/resources/application.yml` criados. Execução pausada antes da criação/instalação de dependências em `backend/pom.xml` e `frontend/package.json` aguardando aprovação explícita do desenvolvedor (guardrail do `AGENTS.md`).

## Próximos Passos Imediatos
1. Obter aprovação explícita do desenvolvedor para as dependências de `backend/pom.xml` (Spring Boot 3.x / Java 21) e `frontend/package.json` (Angular standalone + UI escolhida).
2. Confirmar instalação/caminho de Node.js/npm para inicializar e validar o `frontend/`.
3. Gerar projetos base (`pom.xml`, `mvnw`, `SisnafApplication.java`, projeto Angular standalone) e rodar os portões de validação (`./mvnw clean compile`, `./mvnw test`, `ng build`, `npm test`).

## Bloqueios e Pendências
- Aprovação explícita pendente para dependências externas (`backend/pom.xml` e `frontend/package.json`).
- `node`, `npm` e `ng` não encontrados no `PATH` atual; `mvn` também não está no `PATH` (será utilizado `./mvnw`). Java 21 está instalado em `C:\Program Files\Java\jdk-21.0.12\bin` e PostgreSQL 18 em `C:\Program Files\PostgreSQL\18\bin`.

## Decisões Técnicas Recentes
- Tarefa `001` criada diretamente em `Tasks/active/` cobrindo o bootstrap completo do monorepo (backend e frontend).
- Proposta inicial de UI no frontend: Angular Material + Tailwind CSS (a confirmar na aprovação do `package.json`).
