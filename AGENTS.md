# AGENTS.md — Guia de Arquitetura e Regras do Sistema SISNAF

## 1. Sobre o Projeto e Stack Tecnológica
O **SISNAF** é um sistema web voltado ao **acompanhamento** do ciclo de vida de Notas de Autorização de Fornecimento (NAF — Ordens de Compra e Ordens de Serviço) em setores públicos, desde o registro inicial até a entrega e conclusão.

* **Escopo Atual (Sem Emissão):** O sistema **não realiza emissão de NAF** nesta fase. As NAFs são emitidas externamente e **cadastradas manualmente** no SISNAF exclusivamente para rastreamento e acompanhamento (nascendo no status `EMITIDA`).
* **Backend:** Java 21 + Spring Boot 3.x (Spring Web, Spring Data JPA, Spring Security, Bean Validation, Spring Modulith).
* **Banco de Dados:** PostgreSQL (com versionamento de schema via Flyway).
* **Frontend:** Angular (TypeScript, Standalone Components, Angular Signals, RxJS e Tailwind CSS / Angular Material).
* **Arquitetura:** **Monólito Modular com Clean Architecture** unindo **DDD (Domain-Driven Design)** no núcleo de domínio. O primeiro nível de pacotes do backend é dividido por **Módulo de Negócio** (`naf`, `licitacao`, `catalogo`, `identidade`) mais o kernel compartilhado (`shared`), mantendo as 4 camadas (`domain`, `application`, `api`, `infrastructure`) dentro de cada módulo.

---

## 2. Estrutura de Pastas do Monorepo

```text
sisnaf/
├── AGENTS.md                                      # Este arquivo (regras globais para agentes)
├── DESIGN.md                                      # Guia visual, tokens Tailwind e padrões WCAG AA
├── Tasks/                                         # Especificações das User Stories (Spec-Driven)
│   └── US-01-cadastrar-naf.md
├── .agents/                                       # Agentes especializados e Skills
│   ├── agents/
│   └── skills/
│
├── backend/                                       # API e Regras de Negócio (Monólito Modular + Clean Arch)
│   ├── pom.xml
│   └── src/
│       ├── main/
│       │   ├── java/br/com/sisnaf/
│       │   │   ├── SisnafApplication.java
│       │   │   ├── shared/                        # Kernel Compartilhado (@ApplicationModule OPEN)
│       │   │   │   ├── domain/                    # RegraNegocioException, utilitários genéricos
│       │   │   │   ├── api/                       # GlobalExceptionHandler (@RestControllerAdvice)
│       │   │   │   └── infrastructure/security/   # Filtros JWT, Spring Security (RBAC) e CORS
│       │   │   ├── naf/                           # MÓDULO: Ciclo de vida da NAF
│       │   │   │   ├── domain/                    # Naf, ItemNaf, TipoNaf, StatusNaf, NafRepository
│       │   │   │   ├── application/               # UseCases (CadastrarNafUseCase) e DTOs (Records)
│       │   │   │   ├── api/                       # NafController (/api/v1/nafs) [package-private]
│       │   │   │   └── infrastructure/            # JpaNafRepository [package-private]
│       │   │   ├── licitacao/                     # MÓDULO: Processos Licitatórios
│       │   │   │   ├── domain/                    # ProcessoLicitatorio, ModalidadeLicitacao, Repository
│       │   │   │   ├── application/
│       │   │   │   ├── api/
│       │   │   │   └── infrastructure/
│       │   │   ├── catalogo/                      # MÓDULO: Itens e Fornecedores
│       │   │   │   ├── domain/                    # Item, Fornecedor e Repositories
│       │   │   │   ├── application/
│       │   │   │   ├── api/
│       │   │   │   └── infrastructure/
│       │   │   └── identidade/                    # MÓDULO: Usuários e Setores
│       │   │       ├── domain/                    # Usuario, Setor e Repositories
│       │   │       ├── application/
│       │   │       ├── api/
│       │   │       └── infrastructure/
│       │   └── resources/
│       │       ├── application.yml
│       │       └── db/migration/                  # Migrations SQL (Flyway)
│       └── test/
│           └── java/br/com/sisnaf/                # Espelha a estrutura modular + ModularidadeArquiteturaTest
│
└── frontend/                                      # Interface Web (Angular)
    ├── angular.json
    ├── package.json
    └── src/
        └── app/
            ├── core/                              # Guards, Interceptors (JWT), Models e Services globais
            ├── shared/                            # Componentes reutilizáveis (botões, tabelas, badges de status)
            └── features/                          # Módulos funcionais (List-First)
                ├── dashboard/                     # Painel inicial e NAFs com prazo próximo
                ├── naf/                           # Listagem, cadastro manual e acompanhamento do ciclo de vida
                ├── processos-licitatorios/        # Cadastro e gestão de processos licitatórios e seus itens
                ├── itens/                         # Catálogo reutilizável de itens
                ├── fornecedores/                  # Cadastro e gestão de fornecedores
                └── configuracoes/                 # Abas por perfil (RBAC): Meu Perfil, Preferências, Usuários e Setores
                    ├── perfil/                    # Dados pessoais e alteração de senha
                    ├── preferencias/              # Tema visual e densidade de tabelas
                    ├── usuarios/                  # Gestão de usuários, credenciais e perfis (Admin)
                    └── setores/                   # Gestão de setores e vínculos de usuários (Admin)
```

---

## 3. Comandos Úteis (Portões de Validação)

### Backend (`cd backend`)
* **Rodar aplicação:** `./mvnw spring-boot:run`
* **Rodar testes (obrigatório antes de concluir tarefas):** `./mvnw test`
* **Compilar e verificar erros:** `./mvnw clean compile`

### Frontend (`cd frontend`)
* **Instalar dependências:** `npm install`
* **Rodar servidor de desenvolvimento:** `ng serve`
* **Rodar testes unitários:** `npm test`
* **Build de produção (validar tipagem):** `ng build`

---

## 4. Arquitetura e Regras de Domínio (DDD)

### Regras Inegociáveis do Negócio
1. **Proteção de Invariantes:** Entidades `@Entity` em `<modulo>/domain/` **NUNCA** devem expor `setStatus()` ou setters genéricos que burlem regras de negócio. Toda transição de estado ocorre via métodos de domínio (`registrarEnvioFornecedor()`, `processarRecebimento()`, `cancelar()`).
2. **Construtores Seguros:** Toda entidade JPA deve ter um construtor `protected` exclusivo para o Hibernate (ex: `protected Naf() {}`), e construtores públicos que exijam todos os campos obrigatórios para a entidade nascer válida.
3. **Cadastro Manual e Status Inicial:** O sistema atua no acompanhamento e **não emite NAFs por enquanto**. Toda NAF cadastrada manualmente nasce obrigatoriamente no status `StatusNaf.EMITIDA` (refletindo que já foi emitida externamente e ingressa no sistema para acompanhamento).
4. **Tipos de NAF e Unicidade por Tipo e Exercício:** A NAF possui 2 tipos definidos em `TipoNaf`: **`ORDEM_COMPRA`** e **`ORDEM_SERVICO`**. Cada tipo mantém uma **sequência numérica independente por exercício/ano**. A unicidade é composta por `(tipo, numeroNaf)` no exercício (com normalização consistente para evitar duplicidades equivalentes como `01/2026` e `00001/2026`): é permitido coexistir `01/2026` de `ORDEM_COMPRA` e `01/2026` de `ORDEM_SERVICO` no mesmo ano, mas **nunca** pode haver numeração repetida dentro do mesmo tipo no mesmo exercício.
5. **Agregado NAF:** `Naf` é a raiz do agregado e deve estar vinculada obrigatoriamente a um `ProcessoLicitatorio`, um `Fornecedor` e um `Setor`. `ItemNaf` só pode ser adicionado ou removido através de métodos da própria `Naf`, que deve possuir no mínimo 1 item válido; todo `Item` referenciado em um `ItemNaf` deve pertencer ao `ProcessoLicitatorio` vinculado à `Naf`.
6. **Processo Licitatório e Catálogo de Itens:** `ProcessoLicitatorio` possui `numeroPL` (único), `modalidade` (`ModalidadeLicitacao`) e o campo booleano `registroPrecos` (Sim/Não). Um `ProcessoLicitatorio` **deve possuir no mínimo 1 `Item`** (não pode nascer sem itens nem ficar com zero itens após remoções), e um mesmo `Item` do catálogo pode pertencer a mais de um processo licitatório (relação **N:N**).
7. **Usuário:** A entidade `Usuario` representa os usuários do sistema com `nome`, `cpf` (único e validado), `email` (único e validado) e `senha` (armazenada exclusivamente como hash seguro, ex.: BCrypt, nunca em texto puro). Um `Usuario` pertence a um ou mais setores (`Setor`, relação **N:N** entre `Usuario` e `Setor`, permitindo gerenciar quais usuários pertencem a cada setor).
8. **Fronteiras Modulares:** O backend é dividido em módulos funcionais (`naf`, `licitacao`, `catalogo`, `identidade`). Um módulo nunca deve acessar diretamente classes de `infrastructure/` ou `api/` de outro módulo. Toda comunicação entre módulos deve ocorrer exclusivamente através de entidades/interfaces expostas em `domain/` ou casos de uso de `application/`.

### Regras de Ouro de Fronteira (Monólito Modular + Spring Modulith)
1. **Nada de invasão de banco:** O módulo `naf` nunca injeta um `JpaProcessoLicitatorioRepository` diretamente. Se precisa validar se um item pertence ao `ProcessoLicitatorio`, chama a interface pública (`ProcessoLicitatorioRepository`) em `licitacao/domain/` ou um `UseCase` exposto em `licitacao/application/`.
2. **Modificadores de acesso do Java (`package-private`):** Classes `*Controller` (em `<modulo>/api/`) e `Jpa*Repository` (em `<modulo>/infrastructure/`) devem ser declaradas **sem** o modificador `public` (visíveis apenas dentro do próprio pacote/módulo), impedindo fisicamente o acesso acidental por outros módulos. Somente contratos expostos (`domain/` e `application/`, anotados com `@NamedInterface`) ficam públicos.
3. **Abordagem Pragmática para Entidades:** Entidades de domínio (`ProcessoLicitatorio`, `Fornecedor`, `Setor`, `Item`, etc.) ficam `public` dentro do pacote `<modulo>/domain/` de seus respectivos módulos, permitindo que `Naf` mantenha seus relacionamentos `@ManyToOne` normalmente, enquanto apenas os repositórios e use cases do próprio módulo manipulam sua persistência.
4. **Verificação Automatizada:** Spring Modulith + ArchUnit (`ModularidadeArquiteturaTest`) validam automaticamente os limites dos módulos, `@NamedInterface`, ausência de ciclos, isolamento do `shared/` e visibilidade `package-private` em `./mvnw test`.

### Regras do Kernel Compartilhado (`shared/`)
1. **O `shared/` não conhece nenhum módulo:** Classes dentro de `shared/` nunca importam `Naf`, `Item`, `ProcessoLicitatorio`, `Fornecedor`, `Setor` ou `Usuario`. A seta de dependência é sempre de mão única: os módulos importam o `shared/`, nunca o contrário.
2. **Sem regras de negócio do SISNAF:** Se uma classe ou validação fala sobre NAF, licitação, item ou fornecedor, ela **não** vai no `shared/`. Só entra no `shared/` o que poderia ser reaproveitado em outro sistema (ex.: `RegraNegocioException`, validação de CPF/CNPJ, classes base de auditoria `dataCriacao`/`dataAtualizacao`, `GlobalExceptionHandler`, configuração de segurança/JWT e CORS).

### Diagrama de Domínio Base
```mermaid
classDiagram
    class TipoNaf {
        <<enumeration>>
        ORDEM_COMPRA
        ORDEM_SERVICO
    }

    class StatusNaf {
        <<enumeration>>
        EMITIDA
        ENVIADA_FORNECEDOR
        AGUARDANDO_ENTREGA
        RECEBIDA
        ENTREGA_PARCIAL
        ENTREGA_COMPLETA
        ENTREGA_EM_ANALISE
        CONCLUIDA
        CANCELADA
    }

    class ModalidadeLicitacao {
        <<enumeration>>
        PREGAO
        CONCORRENCIA
        CONCURSO
        LEILAO
        DIALOGO_COMPETITIVO
        DISPENSA
        INEXIGIBILIDADE
        CREDENCIAMENTO
    }

    class ProcessoLicitatorio {
        -Long id
        -String numeroPL
        -ModalidadeLicitacao modalidade
        -boolean registroPrecos
        -Set~Item~ itens
        +void adicionarItem(Item item)
        +void removerItem(Item item)
    }

    class Item {
        -Long id
        -String descricao
        -String unidadeMedida
    }

    class Naf {
        -Long id
        -TipoNaf tipo
        -String numeroNaf
        -String numeroEmpenho
        -LocalDate dataEmissao
        -LocalDate dataLimiteEntrega
        -StatusNaf status
        -ProcessoLicitatorio processoLicitatorio
        -Setor setorRequisitante
        -Fornecedor fornecedor
        -List~ItemNaf~ itens
        +void adicionarItem(ItemNaf item)
        +void registrarEnvioFornecedor()
        +void processarRecebimento(Recebimento recebimento)
        +boolean isTotalmenteEntregue()
        +void cancelar(String motivo)
    }

    class ItemNaf {
        -Long id
        -Item item
        -Integer numeroLote
        -Integer numeroItem
        -BigDecimal quantidadeSolicitada
        -BigDecimal valorUnitario
        -StatusNaf status
        +BigDecimal calcularValorTotal()
    }

    class Usuario {
        -Long id
        -String nome
        -String cpf
        -String email
        -String senha
        +void alterarSenha(String novaSenhaHash)
    }

    ProcessoLicitatorio "0..*" -- "1..*" Item : contem
    ProcessoLicitatorio --> ModalidadeLicitacao : possui
    Naf --> TipoNaf : tipo
    Naf --> StatusNaf : possui
    Naf --> ProcessoLicitatorio : vinculada a
    Naf "1" *-- "1..*" ItemNaf : contem
    ItemNaf --> Item : referencia
```

---

## 5. Convenções, Padrões de Código e Design

* **Idioma:** Todo o código de domínio, nomes de classes, métodos, variáveis, mensagens de erro e commits devem ser escritos em **português** (Linguagem Ubíqua), exceto sufixos arquiteturais padrão (`Controller`, `UseCase`, `Repository`, `Request`, `Response`, `Service`, `Component`).
* **DTOs:** Utilize `Java Records` imutáveis em `<modulo>/application/` para entrada e saída da API. Nunca exponha entidades `@Entity` diretamente nos `Controllers`.
* **Fluxo por User Story:** Ao implementar uma nova tarefa da pasta `Tasks/`, siga sempre a ordem:
  1. Atualizar/validar regras na entidade em `<modulo>/domain/`.
  2. Criar testes unitários da entidade em `src/test/java/br/com/sisnaf/<modulo>/domain/`.
  3. Criar o `UseCase` e os DTOs correspondentes em `<modulo>/application/`.
  4. Criar/ajustar migration Flyway em `src/main/resources/db/migration/` e repositório JPA (`package-private`) em `<modulo>/infrastructure/`.
  5. Expor o endpoint REST (`package-private`) em `<modulo>/api/`.
  6. Criar/atualizar a tela e o serviço no `frontend/` (Angular, WCAG 2.1/2.2 Nível AA).
  7. Executar `./mvnw test` (incluindo `ModularidadeArquiteturaTest` do Spring Modulith) e demais portões de validação.
* **Design de Interface (UI/UX):**
  * Interface limpa, responsiva e focada em produtividade administrativa.
  * Badges visuais com cores distintas para cada `StatusNaf` (ex: azul para `EMITIDA`, amarelo para `AGUARDANDO_ENTREGA` / `ENTREGA_PARCIAL`, verde para `CONCLUIDA`, vermelho para `CANCELADA`), sempre acompanhados de texto claro (e ícone quando aplicável) para não depender apenas de cor.
  * Feedback claro ao usuário em todas as ações (toasts de sucesso e exibição amigável das mensagens de `RegraNegocioException`).
  * Na criação de interface, para tokens de cores, tipografia, anatomia de telas (List-First), badges de status e layout shell, consulte obrigatoriamente o arquivo `DESIGN.md` na raiz do projeto.
* **Acessibilidade (WCAG 2.1 / 2.2 Nível AA — Obrigatório):**
  * **Conformidade WCAG:** Toda tela, fluxo e componente do frontend deve seguir as diretrizes WCAG (mínimo Nível AA), garantindo uso pleno por pessoas com deficiência e compatibilidade com tecnologias assistivas.
  * **Elementos Nativos da Linguagem (HTML Semântico):** Priorizar sempre elementos nativos do HTML (`<button>`, `<a href>`, `<input>`, `<select>`, `<textarea>`, `<label>`, `<table>`/`<thead>`/`<th scope>`, `<nav>`, `<main>`, `<header>`, `<section>`, `<dialog>`) e componentes acessíveis nativos do ecossistema Angular / Angular Material. **Evitar** `<div>` ou `<span>` clicáveis, pois elementos nativos já garantem semântica, foco e operação compatíveis com leitores de tela (NVDA, JAWS, VoiceOver, TalkBack).
  * **Componentes Rotulados:** Todo campo de formulário deve possuir `<label for="...">` explicitamente associado (nunca usar `placeholder` como substituto de rótulo). Botões com ícones e controles sem texto visível devem definir rótulo acessível (`aria-label` ou texto `sr-only`). Mensagens de erro e ajuda devem ser associadas via `aria-describedby` e `aria-invalid="true"`.
  * **Navegação por Teclado e Foco Visível:** 100% das interações devem ser operáveis exclusivamente por teclado (`Tab`, `Shift+Tab`, `Enter`, `Space`, `Esc`), mantendo ordem lógica de tabulação, indicador de foco visível (`focus-visible`) e retenção de foco (*focus trap*) em modais e diálogos.
  * **Feedback Acessível a Leitores de Tela:** Toasts, alertas e mensagens de `RegraNegocioException` devem ser anunciados por regiões `aria-live` (`aria-live="polite"` para confirmações e `role="alert"` / `aria-live="assertive"` para erros críticos).
  * **Contraste e Hierarquia:** Respeitar contraste mínimo WCAG AA (4.5:1 para texto normal; 3:1 para texto grande e componentes de UI), usar landmarks semânticas (`<header>`, `<nav>`, `<main>`), link "Pular para o conteúdo principal" (*skip link*) e hierarquia sequencial de cabeçalhos (`<h1>` a `<h6>` sem pular níveis).

---

## 6. Restrições de Segurança (Guardrails)

* **NUNCA** crie, leia, modifique ou faça commit de arquivos `.env`, `application-prod.yml` com senhas reais ou chaves de API. Use sempre variáveis de ambiente com valores padrão de desenvolvimento em `application.yml` e mantenha um `.env.example` limpo.
* **NUNCA** instale dependências externas (`pom.xml` ou `package.json`) sem aprovação explícita do desenvolvedor antes.
* **NUNCA** execute comandos destrutivos no banco de dados (como `DROP TABLE` ou reset de migrations) sem confirmação manual.
* **NUNCA** armazene senhas de `Usuario` em texto puro (utilize sempre hash criptográfico forte, ex.: BCrypt), **NUNCA** exponha o campo `senha` em DTOs de resposta e **NUNCA** registre dados sensíveis (`senha`, `cpf` completo) em logs.
* **NUNCA** dê `git push` automaticamente sem revisão prévia.
