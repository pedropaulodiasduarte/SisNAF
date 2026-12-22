# Tarefas (Tasks) — SISNAF

Rastreamento de tarefas do projeto **SISNAF**. Cada tarefa possui uma pasta própria com definição imutável, diário de progresso e arquivos de apoio.

As regras globais de arquitetura (DDD, Clean Architecture), domínio, acessibilidade (WCAG 2.1/2.2 AA) e segurança estão em [`../AGENTS.md`](../AGENTS.md).

## Estrutura

```text
Tasks/
├── README.md       ← este arquivo (manual de convenções)
├── index.md        ← tabela resumo de todas as tarefas
├── HANDOFF.md      ← passagem de bastão entre sessões
├── active/         ← tarefas em andamento no momento
├── backlog/        ← tarefas definidas, ainda não iniciadas
└── done/           ← tarefas concluídas e validadas (histórico)
```

Cada pasta de tarefa segue o padrão `<id>-<slug>/`:

```text
001-cadastrar-naf-manual/
├── task.md         ← objetivo, User Story, regras DDD e critérios (raramente editado após criado)
├── progress.md     ← checklist, último passo, bloqueios e log (atualizado durante o trabalho)
└── resources/      ← arquivos de entrada: especificações, protótipos, diagramas, prints
```

## Convenções

* **IDs são globais e estáveis.** Uma tarefa mantém seu ID para sempre (`001`, `002`, ...), mesmo quando muda de pasta.
* **`task.md` é praticamente imutável.** Edite apenas se o objetivo ou o escopo mudarem explicitamente. Nunca edite o `task.md` para registrar progresso.
* **`progress.md` é append-mostly.** Marque checkboxes no checklist, atualize `Último passo` e adicione novas entradas ao final do `Log`. Não reescreva o histórico.
* **O status segue a pasta.** Uma tarefa em `active/` tem `status: active` no frontmatter. Se divergirem, a pasta vence.
* **Recursos são apenas entradas.** Especificações, mockups, prints e documentos de apoio ficam em `resources/`. Código e testes vão sempre para `backend/` e `frontend/`, nunca para dentro de `Tasks/`.
* **Portões de validação.** Antes de mover uma tarefa para `done/`, execute `./mvnw test` (e `./mvnw clean compile`) no backend e, quando houver frontend, `ng build`, `npm test` e a checagem WCAG 2.1/2.2 Nível AA.

## Como trabalhar com tarefas

Quando a skill `task-manager` estiver disponível para o agente de IA, ela gerencia criação, extração, execução, consulta e fechamento automaticamente. Basta descrever o que você precisa:

* *"Inicializar o controle de tarefas"*
* *"/nova-task Cadastrar NAF manualmente"*
* *"Extrair tarefas deste PRD/documento"*
* *"Trabalhar na tarefa 003"*
* *"O que está aberto agora?"*
* *"Marcar a tarefa 001 como concluída"*

Caso esteja gerenciando manualmente, siga as convenções acima e mantenha o `index.md` e o `HANDOFF.md` atualizados.

## `index.md` e `HANDOFF.md`

* **`index.md`:** tabela Markdown espelhando o frontmatter YAML de cada `task.md`. É a visão panorâmica — para detalhes, abra a pasta da tarefa.
* **`HANDOFF.md`:** resumo curto do estado atual para retomar o trabalho rapidamente na próxima sessão sem precisar reler todas as tarefas.
