---
name: task-manager
description: Sistema de gerenciamento de tarefas baseado em arquivos na pasta /Tasks na raiz do projeto SISNAF, seguindo Spec-Driven Development (SDD), DDD e Clean Architecture. Use sempre que o usuário pedir para configurar ou inicializar tarefas, criar uma nova tarefa (/nova-task), quebrar um PRD/especificação/documento em tarefas, extrair tarefas, trabalhar ou retomar uma tarefa existente, consultar o que está aberto ou o progresso, mover tarefas entre backlog/active/done, encerrar/concluir uma tarefa ou gerenciar trabalho estruturado no repositório. Também ative quando o usuário colar uma descrição de funcionalidade, lista de User Stories ou notas de reunião e pedir para planejar, rastrear ou dividir em tarefas, ou sempre que referenciar a pasta /Tasks.
---

# Gerenciador de Tarefas (Task Manager) — SISNAF

Sistema de rastreamento e especificação de tarefas baseado no sistema de arquivos. As tarefas ficam na pasta `/Tasks/` na raiz do projeto e são organizadas por ciclo de vida (`backlog/`, `active/`, `done/`). Cada tarefa possui sua própria pasta contendo a definição imutável, o diário de progresso e os recursos de apoio.

## Os 6 Fluxos de Trabalho

Escolha o fluxo correspondente à intenção do usuário:

1. **Setup** — Inicialização da estrutura `/Tasks/` pela primeira vez (ou preenchimento de arquivos ausentes) no projeto.
2. **Create (`/nova-task`)** — Criar uma única tarefa nova (em `backlog/` ou `active/`), com entrevista consultiva se a entrada for superficial.
3. **Extract** — Quebrar um PRD, especificação, lista de User Stories ou documento em múltiplas tarefas.
4. **Work** — Iniciar, executar ou retomar o trabalho em uma tarefa existente.
5. **Query** — Responder dúvidas sobre status das tarefas, o que vem a seguir ou bloqueios.
6. **Close** — Validar critérios de aceite e portões de qualidade, concluir a tarefa e movê-la para `done/`.

Se houver dúvida sobre qual fluxo se aplica, pergunte brevemente ao usuário. Não adivinhe — o fluxo errado pode corromper a estrutura de tarefas.

**Diferença entre Create e Extract:** se o pedido descreve uma única entrega coesa, use **Create**. Se o documento cobre várias funcionalidades, seções ou entregas independentes, use **Extract**. Na dúvida, pergunte: *"Isso é uma única tarefa ou prefere dividir em várias?"*

---

## Estrutura de Pastas em `/Tasks`

```text
/Tasks
├── README.md              ← Manual de convenções para humanos e agentes (copiado do template)
├── index.md               ← Registro tabular de todas as tarefas (atualizado automaticamente)
├── HANDOFF.md             ← Passagem de bastão entre sessões (estado atual e próximos passos)
├── /active                ← Tarefas em andamento no momento
│   └── /001-slug-da-task
│       ├── task.md        ← Definição IMUTÁVEL (objetivo, User Story, regras DDD, critérios)
│       ├── progress.md    ← Checklist + último passo + bloqueios + log de decisões
│       └── /resources     ← Arquivos de entrada: protótipos, especificações, diagramas, prints
├── /backlog               ← Tarefas definidas, ainda não iniciadas
└── /done                  ← Tarefas concluídas e validadas (mantidas para histórico)
```

**Por que essa estrutura:** `task.md` e `progress.md` são separados para que a intenção original e as regras de negócio não sejam alteradas enquanto o código evolui. As pastas de ciclo de vida tornam as mudanças de estado visíveis no histórico do `git mv`. Os prefixos numéricos (`001-`, `002-`) fornecem IDs globais estáveis para referência cruzada em commits e entre tarefas. O `HANDOFF.md` acelera a retomada entre sessões de trabalho.

---

## Fluxo 1: Setup (Inicialização)

Quando o usuário pedir para inicializar o gerenciamento de tarefas no projeto, execute o script idempotente a partir da raiz do repositório:

* **Windows (PowerShell):**
  ```powershell
  powershell -ExecutionPolicy Bypass -File .agents/skills/task-manager/scripts/setup.ps1
  ```
* **Linux / macOS / Bash:**
  ```bash
  bash .agents/skills/task-manager/scripts/setup.sh
  ```

Os scripts são **idempotentes e seguros**: criam apenas diretórios (`active/`, `backlog/`, `done/`) e arquivos ausentes (`README.md`, `index.md`, `HANDOFF.md`) usando os modelos em `templates/`, sem jamais sobrescrever conteúdo existente. Se a estrutura `/Tasks/` já estiver completa, o script apenas informa que nenhuma alteração foi necessária.

Após a execução, confirme brevemente ao usuário o que foi criado ou mantido e indique `Tasks/README.md` para consulta das convenções. Não despeje o conteúdo inteiro das convenções na resposta — elas já estão no arquivo.

---

## Fluxo 2: Create — Criar uma Única Tarefa (`/nova-task`)

Quando o usuário pedir para criar uma tarefa, siga esta ordem:

### Pré-requisito: Consulta ao `AGENTS.md` e `DESIGN.md`

Leia `AGENTS.md` e `DESIGN.md` na raiz do projeto antes de estruturar a tarefa, garantindo alinhamento com a arquitetura, regras de domínio (DDD), padrões de interface, acessibilidade (WCAG 2.1/2.2 Nível AA) e guardrails do SISNAF.

### Passo A: Inspeção e avaliação da entrada

Leia `AGENTS.md` na raiz do projeto para manter alinhamento integral com a stack (Java 21 + Spring Boot 3.x + PostgreSQL/Flyway e Angular), as regras de domínio (DDD), a acessibilidade (WCAG 2.1/2.2 Nível AA) e os guardrails de segurança do SISNAF.

A entrada do usuário é considerada **superficial ("magra")** se faltar ou estiver pouco claro qualquer um dos pontos:
* Um objetivo claro (o *porquê*, em forma de User Story ou problema resolvido — não apenas o *o quê*).
* Limites de escopo e regras de negócio (o que entra, o que fica fora, impacto no `StatusNaf`, validações e invariantes DDD).
* Pelo menos um critério de aceite concreto e verificável.

A entrada é **suficiente** quando o usuário fornece uma descrição detalhada, uma especificação ou critérios de aceite explícitos. Nesse caso, pule o Passo B e vá direto para o Passo C.

### Passo A.5: Avaliar decomposição de interface (apenas tarefas de UI)

Se a tarefa envolver telas, mockups ou protótipos, conte os quadros (*frames*) ou estados distintos nos recursos fornecidos (imagens, prints, especificações visuais):

* **1–2 telas/estados** (ex.: desktop apenas, ou desktop + mobile) → mantenha em uma única tarefa.
* **3 ou mais telas ou estados complexos** (ex.: listagem + modal de detalhes + estado expandido + responsivo mobile + estados de erro/vazio) → **proponha divisão antes de continuar**:
  * **Tarefa principal:** fluxo padrão desktop ponta a ponta, criando os componentes em seu estado padrão.
  * **Tarefas subsequentes (uma por tela/estado adicional):** reutilizam os componentes da tarefa principal e adicionam variantes, responsividade ou lógica de estado.

**Por que dividir:** agrupar muitos estados em uma única tarefa dificulta revisão, aumenta o risco de regressões e mascara lacunas de acessibilidade (WCAG AA). Uma tela/fluxo principal por tarefa mantém o ciclo de entrega curto e verificável.

Aguarde a decisão do usuário antes de prosseguir.

### Passo B: Entrevista consultiva (somente se a entrada for superficial)

Faça o **mínimo necessário** de perguntas — entre **1 e 4 perguntas diretas e numeradas**, agrupadas em uma única mensagem, já trazendo sugestões alinhadas ao domínio SISNAF:

| Informação ausente | Exemplo de pergunta |
| :--- | :--- |
| Objetivo / User Story | "Qual perfil de usuário realiza esta ação e qual problema de negócio ela resolve?" |
| Escopo e regras DDD | "Quais validações são obrigatórias? A ação exige ou altera algum `StatusNaf`? O que fica fora do escopo?" |
| Cenários de erro | "O que deve impedir a operação (ex.: número `(tipo, numeroNaf)` duplicado no exercício, item fora do `ProcessoLicitatorio`, NAF já concluída ou cancelada)?" |
| Escopo técnico / Critérios | "A tarefa cobre Backend, Frontend (Angular + WCAG AA) ou ambos? Como confirmaremos que está concluída?" |

Se a entrada já cobrir tudo, **não faça perguntas desnecessárias**.

Após a resposta do usuário, **redija e crie a tarefa** — não faça múltiplas rodadas de perguntas. Se algum detalhe secundário continuar em aberto, adote um padrão sensato alinhado ao `AGENTS.md` e informe explicitamente o que foi assumido.

### Passo C: Criar a pasta e os arquivos da tarefa

1. **Calcular o próximo ID global:** inspecione as pastas existentes em `Tasks/active/`, `Tasks/backlog/` e `Tasks/done/`. Os IDs são globais (não por pasta). Pegue o maior número existente, some `1` e preencha com zeros à esquerda até 3 dígitos (`001`, `007`, `042`).
2. **Gerar o slug:** em português, letras minúsculas, palavras separadas por hífen, sem acentos e com 3 a 5 palavras (ex.: "Cadastrar NAF manualmente" → `cadastrar-naf-manual`).
3. **Definir o local:** `active/` se o usuário quiser iniciar agora ou o trabalho já estiver em andamento; `backlog/` caso contrário. Se estiver ambíguo, pergunte.
4. **Criar a estrutura:** `Tasks/<local>/<id>-<slug>/` com a subpasta `resources/`.
5. **Copiar e preencher os templates:** use `templates/task.md` e `templates/progress.md`, preenchendo frontmatter e seções com base no que foi definido (incluindo regras DDD, contrato de API, Frontend/WCAG AA e guardrails aplicáveis).
6. **Atualizar `Tasks/index.md`:** inclua a nova tarefa mantendo ordenação numérica por ID (veja "Atualização do índice" abaixo).
7. **Encerramento:** apresente um resumo curto com o ID, o local em que a tarefa foi criada e eventuais suposições adotadas. **Não comece a codificar automaticamente.** Pergunte: *"A especificação está aprovada? Deseja mover para `active/` e iniciar a implementação agora?"*

Para orientações detalhadas de preenchimento, consulte `reference/conventions.md`.

---

## Fluxo 3: Extract — Extrair Tarefas de um Documento

Quando o usuário colar ou apontar um PRD, especificação, lista de User Stories, notas de reunião ou documento com múltiplas entregas, **não crie pastas imediatamente**. Siga o fluxo **propor → confirmar → criar**:

### Pré-requisito: Consulta ao `AGENTS.md` e `DESIGN.md`

Leia `AGENTS.md` e `DESIGN.md` na raiz do projeto antes de analisar o documento e propor a divisão, garantindo alinhamento com a arquitetura, regras de domínio (DDD), padrões de interface, acessibilidade (WCAG 2.1/2.2 Nível AA) e guardrails do SISNAF.

### Passo A: Ler e identificar tarefas candidatas

Leia o documento inteiro. Identifique entregas discretas e acionáveis de forma independente. Ignore contexto, justificativas de negócio, métricas de sucesso e outros trechos que não representem trabalho executável.

Busque tarefas de tamanho equilibrado — se uma seção descreve uma funcionalidade em detalhes e outra a resume em uma linha, ambas podem ser uma única tarefa. Não fragmente demais: "implementar formulário de cadastro de NAF" é uma tarefa, não cinco (HTML, validação, chamada HTTP, erro e sucesso).

### Passo B: Propor a divisão (checkpoint obrigatório)

Antes de criar qualquer arquivo, apresente uma lista numerada ao usuário:

```text
Identifiquei N tarefas candidatas neste documento:

1. <Título> — <resumo em uma linha>
2. <Título> — <resumo em uma linha> (depende de 1)
3. <Título> — <resumo em uma linha>
...

Deseja criar todas essas tarefas ou fazer algum ajuste? Você pode:
- Pular alguma (ex.: "pule a 3")
- Juntar itens (ex.: "combine 2 e 4")
- Adicionar alguma que faltou
- Renomear títulos
```

Sinalize dependências detectadas na própria linha (`depende de 1`). Não faça perguntas detalhadas para cada item nessa etapa — o checkpoint de confirmação é o único ponto de parada.

### Passo C: Criar após confirmação

Com a lista aprovada (ou ajustada), crie todas as tarefas em sequência:

1. Atribua o próximo ID global sequencial.
2. Coloque em `backlog/` por padrão (tarefas extraídas raramente iniciam ativas). Se o usuário disser *"e vamos começar pela tarefa 1"*, coloque apenas essa em `active/`.
3. Preencha `task.md` com objetivo, User Story, escopo, regras de negócio e critérios extraídos do documento. Se algum critério for inferido (não explícito no texto original), redija-o de forma verificável e registre no `Log` do `progress.md` que foi inferido.
4. Preencha `depends_on` com base nas dependências confirmadas.
5. Atualize `Tasks/index.md` **uma única vez ao final**, após criar todas as tarefas.

### Passo D: Resumir

Entregue um resumo curto: *"Criadas as tarefas 003–008 em `backlog/`. A tarefa 003 também foi colocada em `active/` conforme solicitado."* Não recapitule cada tarefa inteira.

---

## Fluxo 4: Work — Executar ou Retomar uma Tarefa

Quando o usuário pedir para trabalhar, continuar ou retomar uma tarefa:

### Pré-requisito: Consulta ao `AGENTS.md` e `DESIGN.md`

Leia `AGENTS.md` e `DESIGN.md` na raiz do projeto antes de iniciar ou retomar a execução, garantindo alinhamento com a arquitetura modular, regras de domínio (DDD), padrões de interface, acessibilidade (WCAG 2.1/2.2 Nível AA) e guardrails de segurança do SISNAF.

### Passos de execução

1. **Localize a pasta:** o usuário pode referenciar por ID (`tarefa 007`), slug (`cadastro-naf`) ou título. Procure primeiro em `active/`, depois em `backlog/`. Se estiver em `backlog/`, pergunte se deve movê-la para `active/` antes de iniciar (ao mover, use `git mv` se versionada no Git, atualize `status: active` no frontmatter e atualize `Tasks/index.md`).
2. **Leia `task.md` por completo:** trate o objetivo, escopo, regras DDD e critérios de aceite como contrato autoritativo.
3. **Leia `progress.md`:** confira `Último passo`, `Bloqueios`, itens marcados no `Checklist` e as entradas mais recentes do `Log`.
4. **Liste o conteúdo de `resources/`:** informe ao usuário quais arquivos de apoio estão disponíveis.
5. **Leia a documentação de referência do projeto antes de explorar código bruto:** consulte `AGENTS.md` e `Tasks/HANDOFF.md` na raiz/Tasks para respeitar regras de domínio, padrões arquiteturais, acessibilidade e guardrails de segurança antes de sair buscando arquivos aleatórios.
6. **Execute camada por camada (ordem obrigatória do `AGENTS.md`):**
   1. Atualizar/validar regras na entidade em `domain/model/` (protegendo invariantes, sem setters públicos que burlem regras, construtor `protected` para JPA).
   2. Criar testes unitários de domínio em `backend/src/test/.../domain/model/`.
   3. Implementar `UseCase` em `application/usecase/` e DTOs imutáveis (`Java Records`) em `application/dto/` (nunca expor `@Entity` nem campo `senha`).
   4. Criar/ajustar migration Flyway em `backend/src/main/resources/db/migration/` e repositório JPA em `infrastructure/persistence/`, quando aplicável.
   5. Expor endpoint REST em `api/controller/` com tratamento de `RegraNegocioException` no `GlobalExceptionHandler`.
   6. Criar/atualizar a interface Angular em `frontend/src/app/` seguindo o DESIGN.md (Layout Shell, List-First, tokens Tailwind) e cumprindo obrigatoriamente **WCAG 2.1/2.2 Nível AA** (HTML semântico, `<label for>`, foco visível e navegação por teclado, `aria-live`/`role="alert"`, contraste 4.5:1/3:1, badges de `StatusNaf` com cor + texto).
   7. Executar os portões de validação aplicáveis (`./mvnw test`, `./mvnw clean compile`, `ng build`, `npm test`) e revisar guardrails de segurança (sem `.env`, sem dependências novas sem aprovação, sem log de senha/CPF completo).
7. **Mantenha a memória atualizada:** a cada marco relevante (item concluído, decisão técnica, bloqueio), atualize `progress.md` (checklist, `Último passo` e `Log`). Ao pausar ou encerrar a sessão, atualize também `Tasks/HANDOFF.md`. **Nunca edite `task.md`**, salvo se o usuário alterar explicitamente o objetivo ou o escopo.

Não despeje o conteúdo inteiro da tarefa na resposta — resuma onde o trabalho parou e proponha o próximo passo.

---

## Fluxo 5: Query — Consultar Status

Quando o usuário perguntar o que está aberto, qual o próximo passo ou o que está bloqueado:

* **Visão geral:** leia `Tasks/index.md` e apresente um resumo conciso.
* **Detalhes de uma tarefa específica:** leia o `progress.md` dela (e não o `task.md` — é o progresso que muda).
* **Dependências:** verifique o campo `depends_on` no frontmatter das tarefas em `active/` e `backlog/`.

Mantenha as respostas curtas e diretas. O usuário quer a resposta, não a explicação da estrutura.

---

## Fluxo 6: Close — Encerrar uma Tarefa

Quando o usuário disser que uma tarefa foi concluída:

1. Confirme com o usuário que **todos os critérios de aceite** do `task.md` foram atendidos e que os **portões de validação obrigatórios** passaram (`./mvnw test`, `./mvnw clean compile`, e quando houver frontend: `ng build`, `npm test` e revisão WCAG 2.1/2.2 AA). Se algo estiver pendente, pergunte se deseja concluir o que falta ou encerrar mesmo assim.
2. Adicione uma entrada final ao `Log` do `progress.md` com a data de conclusão e um resumo de 1–2 frases do resultado; atualize `Último passo` indicando a conclusão.
3. Atualize `Tasks/HANDOFF.md` removendo-a do foco ativo (ou apontando a próxima tarefa sugerida).
4. Mova a pasta de `active/` para `done/` usando `git mv` se o repositório usar Git e a pasta estiver versionada, ou movimentação comum caso contrário.
5. Atualize `status: done` no frontmatter do `task.md` e atualize a linha correspondente no `Tasks/index.md` (status e novo caminho).
6. Verifique se alguma outra tarefa em `backlog/` ou `active/` listava este ID em `depends_on` e avise o usuário que ela pode estar desbloqueada.

---

## Atualização do Índice (`Tasks/index.md`)

`Tasks/index.md` é uma tabela Markdown que espelha o frontmatter YAML de cada `task.md`. Mantenha-a atualizada em toda criação, movimentação, mudança de prioridade ou fechamento.

```markdown
| ID | Título | Status | Prioridade | Depende de | Caminho |
| :--- | :--- | :--- | :--- | :--- | :--- |
```

Mantenha ordenação numérica por ID. Se a tabela ficar fora de sincronia, regenere-a lendo o frontmatter de cada `task.md` dentro de `Tasks/active/`, `Tasks/backlog/` e `Tasks/done/`.

## Formato do Frontmatter YAML

Todo `task.md` começa com um bloco YAML que atua como fonte da verdade para o `index.md` e para futuras automações:

```yaml
---
id: 001
title: Cadastrar NAF manualmente
status: active        # backlog | active | done
priority: high        # low | medium | high
depends_on: []        # lista de IDs, ex.: [001, 002]
created: 2026-12-21
---
```

* As **chaves YAML** e os **valores de `status`** permanecem em inglês técnico (`backlog | active | done`) para corresponder exatamente aos nomes das pastas de ciclo de vida, e `priority` usa `low | medium | high`.
* Em caso de divergência entre o `status` do frontmatter e a pasta onde a tarefa está, **a pasta vence** — corrija o frontmatter para refletir a pasta.

---

## Arquivos de Apoio da Skill

Leia ou utilize estes arquivos conforme necessário:

* `reference/conventions.md` — convenções completas, significado de cada campo, casos de borda (renomear, dividir, mesclar, prioridades, dependências), regras de extração em lote e exemplos completos do domínio SISNAF.
* `templates/README.md` — manual de convenções copiado para `Tasks/README.md`.
* `templates/task.md` — modelo de contrato imutável de tarefa.
* `templates/progress.md` — modelo de diário de progresso.
* `templates/HANDOFF.md` — modelo de passagem de bastão entre sessões.
* `scripts/setup.ps1` — script idempotente de inicialização para Windows PowerShell.
* `scripts/setup.sh` — script idempotente de inicialização para Bash (Linux/macOS).

## Notas e Guardrails

* Arquivos em `resources/` são apenas **entradas** da tarefa (especificações, protótipos, capturas, documentos de apoio). Os artefatos de código vão para `backend/` e `frontend/`, nunca para dentro de `Tasks/`.
* `progress.md` e `HANDOFF.md` são versionados no Git. Agrupe atualizações em commits coesos em vez de fazer um commit a cada marcação de checkbox.
* **Nunca** execute `git push` automaticamente sem revisão prévia do desenvolvedor.
* **Nunca** instale dependências em `pom.xml` ou `package.json`, leia/crie `.env` com segredos reais, execute comandos destrutivos no banco de dados ou registre `senha`/`cpf` completo em logs ou arquivos de tarefa.
* Se o projeto não utilizar Git, o fluxo é idêntico — apenas substitua `git mv` por movimentação comum de pastas.
