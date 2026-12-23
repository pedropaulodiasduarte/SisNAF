# Progresso: TASK-002 — Adotar Monólito Modular na arquitetura do backend

## Checklist
- [x] Atualizar Seções 1, 2, 4 e 5 do `AGENTS.md` com a arquitetura de Monólito Modular, Regra 8 (Fronteiras Modulares) e regras do `shared/`
- [x] Configurar `spring-modulith` (`1.4.1`) em `backend/pom.xml` (aprovado pelo desenvolvedor)
- [x] Remover pastas legadas de primeiro nível por camada técnica em `backend/src/main` e `backend/src/test`
- [x] Criar nova árvore modular (`shared`, `naf`, `licitacao`, `catalogo`, `identidade`) com descritores `package-info.java` e arquivos `.gitkeep`
- [x] Espelhar a estrutura modular em `backend/src/test/java/br/com/sisnaf/` com arquivos `.gitkeep`
- [x] Criar `ModularidadeArquiteturaTest` (Spring Modulith + ArchUnit)
- [x] Executar portões de validação do backend (`.\mvnw.cmd clean compile test -B`)

## Último passo
Tarefa concluída e encerrada em 2026-12-23 (`Tasks/done/002-adotar-monolito-modular-backend/`).

## Bloqueios
Nenhum.

## Log

### 2026-12-23
- Tarefa criada em `Tasks/backlog/`.
- Movida para `Tasks/active/` após aprovação do desenvolvedor, com adição explícita de `spring-modulith` ao escopo.
- `AGENTS.md` atualizado (Seções 1, 2, 4 e 5) para Monólito Modular com Clean Architecture, Regra 8 (Fronteiras Modulares), Regras de Ouro de Fronteira (`package-private` em `*Controller` e `Jpa*Repository`, entidades de domínio `public` de forma pragmática, verificação automatizada com Spring Modulith) e regras do `shared/`.
- Adicionado `spring-modulith-bom` `1.4.1` (`spring-modulith-starter-core` e `spring-modulith-starter-test`) ao `backend/pom.xml` (compatível com Spring Boot `3.5.3`).
- Estrutura de pacotes do backend migrada para `shared/`, `naf/`, `licitacao/`, `catalogo/` e `identidade/` (com `package-info.java` anotados com `@ApplicationModule(type = Type.OPEN)` em `shared` e `@NamedInterface` em `domain`/`application` de cada módulo) e espelhada em `src/test/java/br/com/sisnaf/`.
- Criado `ModularidadeArquiteturaTest` validando `ApplicationModules.of(SisnafApplication.class).verify()`, isolamento do `shared/` e visibilidade `package-private` de `*Controller` e `Jpa*Repository` via ArchUnit.
- Portão de validação do backend verde: `.\mvnw.cmd clean compile test -B` → `BUILD SUCCESS` (5 testes, 0 falhas, 0 erros).
- Tarefa concluída e encerrada em 2026-12-23 após confirmação do desenvolvedor; movida para `Tasks/done/002-adotar-monolito-modular-backend/`.
