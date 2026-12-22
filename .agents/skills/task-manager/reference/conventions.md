# Convenções do Gerenciador de Tarefas — SISNAF (Referência)

Convenções detalhadas, casos de borda e exemplos completos no domínio do SISNAF. Carregado apenas quando necessário — o `SKILL.md` cobre o fluxo principal.

---

## Preenchimento do `task.md` a partir da descrição do usuário

Quando o usuário descrever uma tarefa em linguagem natural, extraia e estruture:

* **Título (`title`):** curto e orientado à ação. Ex.: `"Cadastrar NAF manualmente"`, e não `"Coisas de NAF"`.
* **User Story:** papel do servidor/usuário, ação desejada e benefício de negócio.
* **Objetivo:** o *porquê*, em uma ou duas frases. Se o usuário disser apenas *"corrige o bug da NAF"*, pergunte qual é o erro e qual é o comportamento esperado antes de criar a tarefa.
* **Escopo:** o que faz parte da entrega, de forma específica (entidades, casos de uso, rotas `/api/v1/...`, telas Angular). Se estiver vago, liste sua interpretação e peça confirmação.
* **Fora de escopo:** o que foi explicitamente descartado e itens que alguém poderia assumir por engano (ex.: *"emissão automática de NAF"*, fora do escopo atual do SISNAF). Evita aumento silencioso de escopo.
* **Regras de negócio e critérios de aceite:** condições concretas e verificáveis. *"Cadastro funciona"* não é critério; *"Rejeitar cadastro com `(tipo, numeroNaf)` equivalente no mesmo exercício (ex.: `01/2026` e `00001/2026` para `ORDEM_COMPRA`) retornando HTTP 409/422 com mensagem amigável"* é.
* **Especificação técnica (DDD e arquitetura):** mapeamento das camadas (`domain/model/`, `application/usecase/`, `application/dto/`, `api/controller/`, `infrastructure/`, `frontend/src/app/features/`), incluindo regras de proteção de invariantes (sem `setStatus()` ou setters públicos) e requisitos **WCAG 2.1/2.2 Nível AA** quando houver interface.
* **Restrições e notas:** decisões prévias, dependências técnicas, guardrails de segurança (ex.: hash BCrypt para `Usuario.senha`, nunca expor senha em DTOs, não logar CPF completo).

Se o usuário pedir uma tarefa muito curta e pedir criação imediata, adote padrões sensatos alinhados ao `AGENTS.md` e avise exatamente o que foi assumido para que ele possa corrigir.

---

## Preenchimento inicial do `progress.md`

Ao criar uma tarefa, o `progress.md` nasce enxuto:

* **Checklist:** um primeiro rascunho em camadas (Domínio → Testes unitários → UseCase/DTO → Migration/Repositório → API REST → Frontend Angular + WCAG AA → Portões de validação). Remova apenas as linhas que realmente não se aplicam (ex.: tarefa exclusivamente de Backend não precisa de item de Frontend). Melhor começar com 4–7 passos claros do que com 20 especulativos.
* **Último passo:** `Ainda não iniciada.`
* **Bloqueios:** `Nenhum.`
* **Log:** uma única entrada com a data de criação e `- Tarefa criada.` (se algum critério foi inferido de um documento, registre isso aqui).

---

## Atualização do `progress.md` e `HANDOFF.md` durante o trabalho

Três coisas mudam no `progress.md` durante a execução:

1. **Marque os itens concluídos no `Checklist` (`[x]`).** Não apague itens pendentes — eles continuam ali até os critérios de aceite serem atendidos.
2. **Atualize `Último passo`** com 1–2 linhas toda vez que a sessão pausar ou encerrar. Quem retomar (humano ou agente) lê isso primeiro.
3. **Adicione ao `Log`** quando algo relevante acontecer: uma decisão arquitetural, conclusão de etapa, bloqueio encontrado ou resolvido, ou esclarecimento de escopo. Não registre ações triviais (*"abri o arquivo"*); registre resultados (*"adotada normalização numérica `numero/ano` em value object/método de domínio para impedir duplicidade `01/2026` vs `00001/2026`"*).

O log é cronológico, com entradas mais recentes **no final**, agrupadas por cabeçalho de data (`### YYYY-MM-DD`).

Ao encerrar ou pausar uma sessão, atualize também `Tasks/HANDOFF.md` com o estado geral do repositório, a tarefa ativa, próximos passos imediatos, bloqueios e decisões técnicas recentes.

---

## Casos de Borda

### Renomear uma tarefa

Altere o `title` no frontmatter do `task.md`, no cabeçalho do `progress.md` e na linha correspondente do `Tasks/index.md`. **Não renomeie a pasta** — o identificador `<id>-<slug>` é estável e pode estar referenciado em commits ou outras tarefas. Se o slug ficar muito enganoso, renomeie a pasta com `git mv` e atualize todas as referências no `index.md` e em campos `depends_on`.

### Dividir uma tarefa

Se uma tarefa ficar grande demais, crie novas tarefas para o trabalho separado e conecte-as via `depends_on`. No `Log` do `progress.md` da tarefa original, registre a divisão (ex.: *"Desmembradas as tarefas 008-modal-detalhes-naf e 009-filtros-avancados-naf a partir desta tarefa."*). Não apague a original — feche-a (se o restante realmente terminou) ou reduza explicitamente seu escopo mediante confirmação do usuário.

### Mesclar tarefas

Escolha qual tarefa será mantida. Na(s) outra(s), adicione uma entrada final no `Log` apontando para o ID da tarefa mantida, atualize `status: done` e mova para `done/`. Atualize o `Tasks/index.md`. Não exclua tarefas mescladas — o histórico ajuda a rastrear decisões.

### Reordenar prioridades

Altere o campo `priority` (`low | medium | high`) no frontmatter do `task.md` e a célula correspondente no `Tasks/index.md`. Nenhuma movimentação de pasta é necessária — prioridade independe do ciclo de vida.

### Dependências (`depends_on`)

Use a lista `depends_on` no frontmatter (ex.: `depends_on: [001, 002]`). Ao fechar uma tarefa, verifique se alguma outra tarefa em `backlog/` ou `active/` lista o ID encerrado em `depends_on` e avise o usuário que ela pode estar desbloqueada.

### Tarefas que atravessam sessões

O `progress.md` é a memória da tarefa e o `HANDOFF.md` é o resumo da passagem de bastão do projeto. Quem retomar lê primeiro `Tasks/HANDOFF.md`, depois o `Último passo` e o final do `Log` do `progress.md` da tarefa ativa, e por fim o `Checklist`. Mesmo quando parecer óbvio onde parou, atualize esses campos antes de encerrar a sessão.

### Quando o `index.md` e a realidade divergirem

A realidade (pastas e frontmatter de cada `task.md`) sempre vence. Se a pasta e o `status` do frontmatter divergirem, **a pasta vence** — corrija o frontmatter. Depois, regenere `Tasks/index.md` percorrendo `Tasks/active/`, `Tasks/backlog/` e `Tasks/done/`, lendo o frontmatter de cada `task.md` e reconstruindo a tabela ordenada por ID.

---

## Extração em Lote de Documentos

Ao extrair tarefas de um PRD, especificação ou lista de User Stories, a **granularidade** é o ponto mais crítico. Evite três erros:

* **Muito fina:** dividir *"cadastrar NAF manualmente"* em tarefas separadas para formulário, validação, envio HTTP, erro e sucesso cria 5 tarefas travadas entre si que seriam feitas juntas. Regra prática: se duas tarefas seriam sempre executadas na mesma sessão pela mesma pessoa, elas são uma única tarefa.
* **Muito grossa:** colocar *"construir todo o módulo de NAF e licitações"* em uma única tarefa transforma o `progress.md` em um diário enorme sem checkpoint intermediário. Regra prática: se a entrega não couber em 1–3 sessões focadas, divida.
* **Confundir não-tarefas com tarefas:** PRDs costumam trazer métricas de sucesso, contexto institucional, justificativa ou pesquisa de usuários. Isso é contexto, não trabalho. Não crie tarefa para *"reduzir atrasos de entrega em 20%"* — isso mede o sucesso das tarefas reais.

### Detecção de dependências na extração

Sinais comuns de dependência:
* Linguagem explícita de pré-requisito (*"após X existir"*, *"depende de Y"*).
* Fluxo de dados (ex.: `Cadastrar NAF` depende de `ProcessoLicitatorio`, `Fornecedor`, `Setor` e `Item`).
* Hierarquia de interface (ex.: tela de detalhes dentro do shell/listagem principal).
* Autenticação e controle de acesso (recursos protegidos por perfil dependem da base de `Usuario`/JWT).

Quando não houver certeza se a dependência é obrigatória, deixe `depends_on: []` e indique no checkpoint como `(possivelmente depende de 2)` para que o usuário decida.

### Quando o documento original mudar após a extração

Se o usuário alterar o PRD depois que as tarefas já foram criadas, trate as tarefas existentes como fonte da verdade do que foi decidido. Não reextraia tudo silenciosamente — pergunte quais tarefas devem ser ajustadas e atualize apenas essas.

### Quando o documento for apenas uma lista simples de funcionalidades

Se a entrada for uma lista plana sem narrativa (ex.: *"CRUD de Setor, CRUD de Fornecedor, Catálogo de Itens, Cadastro de Processo Licitatório"*), cada item tende a ser uma tarefa. Ainda assim, apresente a lista para confirmação antes de criar as pastas — o usuário pode querer ajustar a ordem ou já iniciar a primeira.

---

## Exemplos Bem Formados (Domínio SISNAF)

### Exemplo de `task.md`

```markdown
---
id: 005
title: Cadastrar NAF manualmente
status: active
priority: high
depends_on: [001, 002, 003, 004]
created: 2026-12-21
---

# TASK-005: Cadastrar NAF manualmente

## User Story
Como **servidor do setor requisitante**, quero **cadastrar manualmente uma NAF emitida externamente** para que **ela fique indexada e rastreável no SISNAF desde a entrada até a entrega e conclusão**.

## Objetivo
Permitir o registro manual de Notas de Autorização de Fornecimento (`ORDEM_COMPRA` e `ORDEM_SERVICO`), garantindo unicidade por tipo e exercício, integridade dos itens vinculados ao processo licitatório e status inicial `EMITIDA`.

## Escopo
- Backend: criação/validação do agregado `Naf` e `ItemNaf`, repositório, `CadastrarNafUseCase`, DTOs (`Java Records`), migration Flyway e endpoint `POST /api/v1/nafs`.
- Frontend: formulário reativo em Angular para cadastro manual com seleção de `TipoNaf`, `ProcessoLicitatorio`, `Fornecedor`, `Setor` e itens (`ItemNaf`), com conformidade WCAG 2.1/2.2 Nível AA.

## Fora de escopo
- Emissão ou geração de PDF de NAF (fora da fase atual do SISNAF).
- Envio automático de e-mail ao fornecedor (tratado em tarefa futura).
- Registro de recebimento parcial ou completo (tratado em tarefa futura).

## Regras de Negócio e Critérios de Aceite
- [ ] Aceitar apenas os tipos `ORDEM_COMPRA` e `ORDEM_SERVICO`, com sequência numérica independente por exercício/ano.
- [ ] Impedir duplicidade de `(tipo, numeroNaf)` no mesmo exercício com normalização consistente (ex.: `01/2026` e `00001/2026` devem ser tratados como equivalentes e rejeitados com `RegraNegocioException`), permitindo coexistência entre `ORDEM_COMPRA` e `ORDEM_SERVICO`.
- [ ] Exigir vínculo obrigatório com `ProcessoLicitatorio`, `Fornecedor` e `Setor` existentes.
- [ ] Exigir no mínimo 1 `ItemNaf` adicionado via método da própria `Naf`, com quantidade maior que zero, valor unitário válido e `Item` pertencente ao `ProcessoLicitatorio` vinculado.
- [ ] Toda NAF cadastrada deve nascer obrigatoriamente no status `StatusNaf.EMITIDA` (sem expor `setStatus()` ou setters públicos).
- [ ] Formulário Angular acessível (WCAG 2.1/2.2 AA): `<label for>` associado em todos os campos, navegação completa por teclado, foco visível, erros ligados via `aria-describedby` / `aria-invalid="true"` e feedback em região `aria-live` / `role="alert"`.
- [ ] Portões de validação verdes: `./mvnw test`, `./mvnw clean compile`, `ng build` e `npm test`.

## Especificação Técnica (DDD e Arquitetura SISNAF)
- **Domínio (`domain/model`):** `Naf`, `ItemNaf`, `TipoNaf`, `StatusNaf` — construtor `protected` para JPA, construtor público validando obrigatórios, método `adicionarItem(ItemNaf)`.
- **Aplicação (`application/usecase` e `application/dto`):** `CadastrarNafUseCase`, `CadastrarNafRequest` e `NafResponse` (Java Records; nunca retornar `@Entity`).
- **API (`api/controller`):** `POST /api/v1/nafs` retornando `201 Created` e erros de negócio via `GlobalExceptionHandler`.
- **Infraestrutura (`infrastructure/persistence`):** migration Flyway com constraint única composta normalizada para `(tipo, numero_normalizado, exercicio)`.
- **Frontend (`frontend/src/app/features/naf`):** componente standalone de cadastro manual e serviço HTTP tipado.

## Restrições e Notas
- Não instalar novas dependências em `pom.xml` ou `package.json` sem aprovação explícita.
- Não registrar dados sensíveis (`senha`, `cpf` completo) em logs.

## Recursos
- `resources/us-01-notas.md` — notas complementares da US-01 e exemplos de numeração.
```

### Exemplo de `progress.md`

```markdown
# Progresso: TASK-005 — Cadastrar NAF manualmente

## Checklist
- [x] Validar/criar regras nas entidades `Naf` e `ItemNaf` protegendo invariantes (`domain/model/`)
- [x] Criar testes unitários de domínio (`src/test/.../domain/model/`)
- [ ] Implementar `CadastrarNafUseCase` e Java Records (`application/usecase/` e `application/dto/`)
- [ ] Criar migration Flyway e adaptar repositório JPA (`infrastructure/persistence/`)
- [ ] Expor endpoint `POST /api/v1/nafs` e validar `GlobalExceptionHandler` (`api/controller/`)
- [ ] Implementar tela de cadastro manual no Angular com WCAG 2.1/2.2 AA (`frontend/src/app/features/naf/`)
- [ ] Executar portões de validação (`./mvnw test`, `./mvnw clean compile`, `ng build`, `npm test`)

## Último passo
Domínio `Naf` e `ItemNaf` implementados com testes unitários passando; próximo passo é criar `CadastrarNafUseCase` e os Java Records de Request/Response.

## Bloqueios
Nenhum.

## Log

### 2026-12-21
- Tarefa criada em `backlog/` e movida para `active/` após aprovação da especificação.
- Adotada normalização numérica `(tipo, numeroNormalizado, exercicio)` para rejeitar equivalentes como `01/2026` e `00001/2026` dentro do mesmo tipo.
- Bloqueada adição de `ItemNaf` cujo `Item` não pertença ao `ProcessoLicitatorio` da `Naf`.
```

### Exemplo de `HANDOFF.md`

```markdown
# Handoff — Passagem de Bastão entre Sessões (SISNAF)

*Última atualização: 2026-12-21*

## Tarefa Ativa
- **ID / Caminho:** `005` — `Tasks/active/005-cadastrar-naf-manual/`
- **Título:** Cadastrar NAF manualmente

## Estado Atual
Entidades `Naf` e `ItemNaf` concluídas com testes unitários de domínio verdes. Falta camada de aplicação, migration Flyway, controller REST e tela Angular.

## Próximos Passos Imediatos
1. Implementar `CadastrarNafRequest`, `NafResponse` e `CadastrarNafUseCase`.
2. Criar migration Flyway com índice único composto `(tipo, numero_normalizado, exercicio)`.

## Bloqueios e Pendências
- Nenhum bloqueio técnico no momento.

## Decisões Técnicas Recentes
- Numeração normalizada no domínio para impedir duplicidade `01/2026` vs `00001/2026` por `TipoNaf` e exercício.
```
