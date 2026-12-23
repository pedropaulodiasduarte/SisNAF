---
id: 002
title: Adotar Monólito Modular na arquitetura do backend
status: done
priority: high
depends_on: [001]
created: 2026-12-23
---

# TASK-002: Adotar Monólito Modular na arquitetura do backend

## User Story
Como **desenvolvedor do SISNAF**, quero **atualizar a documentação arquitetural (`AGENTS.md`) e a estrutura de pacotes do `backend/` para um Monólito Modular com Clean Architecture** para que **os módulos de negócio (`naf`, `licitacao`, `catalogo`, `identidade`) e o kernel compartilhado (`shared`) tenham fronteiras rígidas e baixo acoplamento, preservando integralmente as regras de DDD**.

## Objetivo
Reorganizar o primeiro nível de pacotes do backend de divisão por camada técnica (`domain`, `application`, `api`, `infrastructure`) para divisão por módulo de negócio (`naf`, `licitacao`, `catalogo`, `identidade`) mais `shared/`, mantendo as 4 camadas dentro de cada módulo, e documentar formalmente as regras de fronteira modular e do `shared/` no `AGENTS.md`.

## Escopo
- **Atualização do `AGENTS.md`:**
  - **Seção 1:** atualizar a descrição da arquitetura para **Monólito Modular com Clean Architecture** combinado com **DDD**.
  - **Seção 2:** substituir a árvore de pastas de `backend/` pela nova árvore modular (`shared/`, `naf/`, `licitacao/`, `catalogo/`, `identidade/` e `src/test/java/br/com/sisnaf/` espelhando a mesma estrutura modular).
  - **Seção 4:** adicionar a **Regra 8 — Fronteiras Modulares** nas Regras Inegociáveis do Negócio (incluindo as 3 regras de ouro de fronteira: proibição de invasão de banco/repositório JPA de outro módulo, uso de classes `package-private` em `Jpa*Repository` e `*Controller`, e abordagem pragmática com entidades de domínio `public` em `<modulo>/domain/` para preservar associações `@ManyToOne` enquanto apenas repositórios e casos de uso do próprio módulo manipulam sua persistência) e adicionar as regras do **`shared/` (Kernel Compartilhado)** (`shared/` não conhece nenhum módulo — seta de dependência unidirecional módulos → `shared/`; nenhuma regra de negócio do SISNAF entra no `shared/`, apenas utilitários e infraestrutura transversais como `RegraNegocioException`, validação de CPF/CNPJ, classes base de auditoria `dataCriacao`/`dataAtualizacao`, `GlobalExceptionHandler`, segurança JWT e CORS).
  - **Seção 5:** alinhar os caminhos de pacotes nas convenções e no "Fluxo por User Story" à nova organização `<modulo>/domain/`, `<modulo>/application/`, `<modulo>/api/`, `<modulo>/infrastructure/` e testes em `src/test/java/br/com/sisnaf/<modulo>/`.
- **Atualização da árvore física em `backend/`:**
  - Remover as pastas vazias legadas de primeiro nível em `backend/src/main/java/br/com/sisnaf/` (`api/`, `application/`, `domain/`, `infrastructure/`) e em `backend/src/test/java/br/com/sisnaf/` (`application/`, `domain/`).
  - Criar em `backend/src/main/java/br/com/sisnaf/` (mantendo `SisnafApplication.java` na raiz) os diretórios com `.gitkeep`:
    - `shared/domain/`, `shared/api/`, `shared/infrastructure/security/`
    - `naf/domain/`, `naf/application/`, `naf/api/`, `naf/infrastructure/`
    - `licitacao/domain/`, `licitacao/application/`, `licitacao/api/`, `licitacao/infrastructure/`
    - `catalogo/domain/`, `catalogo/application/`, `catalogo/api/`, `catalogo/infrastructure/`
    - `identidade/domain/`, `identidade/application/`, `identidade/api/`, `identidade/infrastructure/`
  - Criar em `backend/src/test/java/br/com/sisnaf/` (mantendo `SisnafApplicationTests.java` na raiz) o espelho modular com `.gitkeep`:
    - `shared/domain/`
    - `naf/domain/`, `naf/application/`
    - `licitacao/domain/`, `licitacao/application/`
    - `catalogo/domain/`, `catalogo/application/`
    - `identidade/domain/`, `identidade/application/`

- **Spring Modulith e Teste de Arquitetura (aprovado pelo desenvolvedor):**
  - Adicionar `spring-modulith-bom` (`1.4.1`), `spring-modulith-starter-core` e `spring-modulith-starter-test` em `backend/pom.xml`.
  - Criar descritores `package-info.java`: `@ApplicationModule(type = ApplicationModule.Type.OPEN)` em `shared` e `@NamedInterface("domain")` / `@NamedInterface("application")` em `naf`, `licitacao`, `catalogo` e `identidade`.
  - Criar `ModularidadeArquiteturaTest` (`backend/src/test/java/br/com/sisnaf/`) validando `ApplicationModules.of(SisnafApplication.class).verify()` e regras ArchUnit para isolamento de `shared/` e visibilidade `package-private` de `*Controller` e `Jpa*Repository`.

## Fora de escopo
- Implementação de entidades de domínio, repositórios JPA, casos de uso, controllers, filtros JWT ou migrations Flyway de negócio.
- Alterações no `frontend/` (já organizado em `core/`, `shared/` e `features/`).
- Atualização dos templates internos da skill `.agents/skills/task-manager/` (opcional, fora do escopo salvo solicitação).

## Regras de Negócio e Critérios de Aceite
- [ ] `AGENTS.md` (Seções 1, 2, 4 e 5) atualizado refletindo o Monólito Modular com Clean Architecture, a nova árvore de `backend/`, a Regra 8 (Fronteiras Modulares), as regras de ouro de fronteira (incluindo `package-private` em `*Controller` e `Jpa*Repository`, entidades de domínio `public` de forma pragmática e verificação automatizada com Spring Modulith) e as 2 regras do `shared/`.
- [ ] Todas as regras rígidas de DDD (regras 1 a 7 do `AGENTS.md`: proteção de invariantes sem setters públicos, construtores `protected`, status inicial `EMITIDA`, unicidade por `(tipo, numeroNaf)` no exercício, agregado `Naf`, `ProcessoLicitatorio` com ≥ 1 `Item`, `Usuario` com senha hash) permanecem intactas no `AGENTS.md`.
- [ ] Pacotes antigos de primeiro nível (`domain/`, `application/`, `api/`, `infrastructure/`) removidos de `backend/src/main/java/br/com/sisnaf/` e `backend/src/test/java/br/com/sisnaf/`.
- [ ] Nova árvore modular (`shared/`, `naf/`, `licitacao/`, `catalogo/`, `identidade/` e seus subpacotes) criada em `backend/src/main/java/br/com/sisnaf/` e espelhada em `backend/src/test/java/br/com/sisnaf/`, preservando `SisnafApplication.java`, `SisnafApplicationTests.java`, `application.yml`, `application-test.yml` e `db/migration/`.
- [ ] Spring Modulith (`spring-modulith-bom` `1.4.1`, `spring-modulith-starter-core`, `spring-modulith-starter-test`) adicionado em `backend/pom.xml` com aprovação explícita do desenvolvedor, descritores `package-info.java` criados e `ModularidadeArquiteturaTest` implementado.
- [ ] Portões de validação do backend verdes: `.\mvnw.cmd clean compile test -B` passando com `BUILD SUCCESS` (incluindo `SisnafApplicationTests` e `ModularidadeArquiteturaTest`).

## Especificação Técnica (DDD e Arquitetura SISNAF)
- **Kernel Compartilhado (`shared/`):**
  - `shared/domain/` — `RegraNegocioException` e utilitários/classes base sem regras de negócio específicas do SISNAF (ex.: validação de CPF/CNPJ, auditoria `dataCriacao`/`dataAtualizacao`).
  - `shared/api/` — `GlobalExceptionHandler` (`@RestControllerAdvice`).
  - `shared/infrastructure/security/` — filtros JWT, Spring Security (RBAC) e configuração de CORS.
  - **Regra de dependência:** seta unidirecional (módulos → `shared/`). Classes em `shared/` nunca importam `Naf`, `Item`, `ProcessoLicitatorio`, `Usuario` ou qualquer classe dos módulos de negócio.
- **Módulos de Negócio (`<modulo>/`):**
  - `naf/` (Ciclo de vida da NAF): `domain/` (`Naf`, `ItemNaf`, `TipoNaf`, `StatusNaf`, `NafRepository`), `application/` (`UseCases` como `CadastrarNafUseCase` e DTOs em `Java Records`), `api/` (`NafController` — `/api/v1/nafs`), `infrastructure/` (`JpaNafRepository`).
  - `licitacao/` (Processos Licitatórios): `domain/` (`ProcessoLicitatorio`, `ModalidadeLicitacao`, `ProcessoLicitatorioRepository`), `application/`, `api/`, `infrastructure/`.
  - `catalogo/` (Itens e Fornecedores): `domain/` (`Item`, `Fornecedor` e respectivos repositórios), `application/`, `api/`, `infrastructure/`.
  - `identidade/` (Usuários e Setores): `domain/` (`Usuario`, `Setor` e respectivos repositórios), `application/`, `api/`, `infrastructure/`.
- **Fronteiras de Acesso (Java):**
  - **Proibição de invasão de banco:** um módulo nunca injeta um `Jpa*Repository` de outro módulo; integrações entre módulos usam apenas a interface pública de repositório em `domain/` ou um `UseCase` exposto em `application/`.
  - **Modificadores `package-private`:** `*Controller` e `Jpa*Repository` ficam sem o modificador `public` (visíveis apenas dentro do próprio pacote/módulo), impedindo fisicamente acesso direto indevido a `infrastructure/` ou `api/` de outro módulo.
  - **Abordagem pragmática para entidades:** entidades de domínio (`ProcessoLicitatorio`, `Fornecedor`, `Setor`, etc.) permanecem `public` dentro de `<modulo>/domain/` para manter associações `@ManyToOne` normalmente, enquanto apenas os repositórios e use cases do próprio módulo manipulam sua persistência.
- **Spring Modulith e Verificação Automatizada:**
  - `spring-modulith-bom` `1.4.1` (compatível com Spring Boot `3.5.3`) gerenciando `spring-modulith-starter-core` e `spring-modulith-starter-test`.
  - `shared/package-info.java` com `@ApplicationModule(type = ApplicationModule.Type.OPEN)`.
  - `<modulo>/domain/package-info.java` com `@NamedInterface("domain")` e `<modulo>/application/package-info.java` com `@NamedInterface("application")`.
  - `ModularidadeArquiteturaTest` validando `ApplicationModules.of(SisnafApplication.class).verify()`, isolamento do `shared/` e visibilidade `package-private` de `*Controller` e `Jpa*Repository` via ArchUnit.
- **Testes (`backend/src/test/java/br/com/sisnaf/`):** espelham a estrutura modular (`shared/domain/`, `naf/domain/`, `naf/application/`, `licitacao/domain/`, `licitacao/application/`, `catalogo/domain/`, `catalogo/application/`, `identidade/domain/`, `identidade/application/`).
- **Frontend (`frontend/src/app/`):** sem alterações nesta tarefa (acessibilidade WCAG 2.1/2.2 Nível AA não impactada).

## Restrições e Notas
- **Segurança (Guardrails `AGENTS.md` Seção 6):** adição de `spring-modulith` (`1.4.1`) aprovada explicitamente pelo desenvolvedor; não adicionar outras dependências sem aprovação; não criar/ler/commitar `.env` com segredos reais; não executar comandos destrutivos no banco; não executar `git push` automaticamente.
- **Decisões adotadas:**
  - Tarefa movida para `Tasks/active/` e execução autorizada pelo desenvolvedor com inclusão de `spring-modulith`.
  - Atualização dos templates em `.agents/skills/task-manager/` mantida fora de escopo salvo solicitação explícita.

## Recursos
- `resources/` — nenhum arquivo adicional no momento.
