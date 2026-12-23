# DESIGN.md — Guia de Design Visual e UI/UX do Sistema SISNAF

Este documento define a identidade visual, os tokens de design, a estrutura de layout e os padrões de componentes do **SISNAF**. Todo código de interface no `frontend/` (Angular + Tailwind CSS / Angular Material) deve seguir estritamente estas diretrizes em conjunto com as regras de acessibilidade **WCAG 2.1 / 2.2 Nível AA** definidas no `AGENTS.md`.

---

## 1. Princípios de Design (Setor Público e Produtividade)

1. **Clareza Administrativa:** Interface sóbria, limpa e de alta legibilidade, projetada para servidores públicos que operam tabelas densas e formulários extensos diariamente.
2. **Navegação List-First (Orientada à Listagem):** Cada item do menu lateral leva diretamente à tela de listagem/consulta do módulo, evitando menus acordeão profundos. A ação de criação (`+ Cadastrar`) fica sempre ancorada no canto superior direito da própria tela de listagem.
3. **Acessibilidade Nativa (WCAG AA):** Nenhuma informação depende exclusivamente de cor. Todo indicador visual possui rótulo textual explícito, contraste validado e foco visível para navegação por teclado.

---

## 2. Tokens de Cores (Paleta Institucional e Contraste WCAG AA)

Utilize as classes padrão do **Tailwind CSS** abaixo para garantir contraste mínimo de **4.5:1** para textos normais e **3:1** para elementos gráficos e bordas.

### Superfícies e Estrutura

| Papel Visual | Classe Tailwind | Hex Referência | Uso Recomendado |
| :--- | :--- | :--- | :--- |
| **Fundo da Aplicação** | `bg-slate-50` | `#F8FAFC` | Fundo geral da área de trabalho (`<main>`). |
| **Superfície de Cards / Tabelas** | `bg-white` | `#FFFFFF` | Containers de formulários, tabelas, modais, cabeçalho e rodapé. |
| **Sidebar / Navegação Lateral** | `bg-slate-900` | `#0F172A` | Menu lateral institucional de alto contraste. |
| **Bordas e Divisores** | `border-slate-200` / `border-slate-300` | `#E2E8F0` / `#CBD5E1` | Separação de linhas de tabela, bordas de cards e inputs. |

### Tipografia

| Papel Visual | Classe Tailwind | Hex Referência | Uso Recomendado |
| :--- | :--- | :--- | :--- |
| **Texto Principal / Títulos** | `text-slate-900` | `#0F172A` | Cabeçalhos (`<h1>`–`<h3>`), valores principais e labels. |
| **Texto Secundário** | `text-slate-700` | `#334155` | Textos de corpo, células de tabela e descrições. |
| **Texto Auxiliar / Metadados** | `text-slate-600` | `#475569` | Textos de ajuda (`aria-describedby`), legendas e datas secundárias *(nunca usar `slate-400` para texto legível)*. |

### Cores Semânticas e Ações

| Papel Visual | Fundo / Borda | Texto | Uso Recomendado |
| :--- | :--- | :--- | :--- |
| **Ação Primária** | `bg-blue-700 hover:bg-blue-800` | `text-white` | Botão principal da tela (ex.: *"+ Cadastrar NAF"*, *"Salvar"*). |
| **Ação Secundária** | `bg-white border-slate-300 hover:bg-slate-50` | `text-slate-700` | Botões de cancelar, voltar, limpar filtros ou exportar. |
| **Ação Destrutiva / Cancelamento** | `bg-red-700 hover:bg-red-800` | `text-white` | Confirmação de cancelamento de NAF ou exclusão de item. |
| **Anel de Foco (Teclado)** | `focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-blue-600 focus-visible:ring-offset-2` | — | Obrigatório em **100%** dos elementos interativos. |

---

## 3. Mapeamento Visual de `StatusNaf` (Badges Obrigatórios)

Todo status da NAF deve ser renderizado como um componente compartilhado (`<app-status-naf-badge>` em `shared/`), exibindo sempre **fundo suave + borda sutil + texto em negrito (`font-medium text-xs px-2.5 py-0.5 rounded-full border`)**, nunca dependendo apenas da cor.

| `StatusNaf` (Enum) | Rótulo Exibido na UI | Classes Tailwind (Fundo + Texto + Borda) | Significado Visual |
| :--- | :--- | :--- | :--- |
| **`EMITIDA`** | `Emitida` | `bg-blue-50 text-blue-800 border-blue-200` | Registro inicial no sistema (neutro informativo). |
| **`ENVIADA_FORNECEDOR`** | `Enviada ao Fornecedor` | `bg-indigo-50 text-indigo-800 border-indigo-200` | Aguardando confirmação/despacho externo. |
| **`AGUARDANDO_ENTREGA`** | `Aguardando Entrega` | `bg-amber-50 text-amber-800 border-amber-200` | Prazo em curso; atenção operacional. |
| **`RECEBIDA`** | `Recebida` | `bg-cyan-50 text-cyan-800 border-cyan-200` | Mercadoria/serviço chegou ao setor. |
| **`ENTREGA_PARCIAL`** | `Entrega Parcial` | `bg-orange-50 text-orange-800 border-orange-200` | Pendência de saldo restante a entregar. |
| **`ENTREGA_COMPLETA`** | `Entrega Completa` | `bg-teal-50 text-teal-800 border-teal-200` | Totalidade física entregue; aguardando conferência final. |
| **`ENTREGA_EM_ANALISE`** | `Em Análise` | `bg-purple-50 text-purple-800 border-purple-200` | Conferência técnica/fiscal em andamento. |
| **`CONCLUIDA`** | `Concluída` | `bg-emerald-50 text-emerald-800 border-emerald-200` | Ciclo finalizado com sucesso. |
| **`CANCELADA`** | `Cancelada` | `bg-red-50 text-red-800 border-red-200` | NAF invalidada/cancelada (estado terminal). |

### Badges de `TipoNaf`

* **`ORDEM_COMPRA`:** `Ordem de Compra` — `bg-slate-100 text-slate-800 border-slate-300`
* **`ORDEM_SERVICO`:** `Ordem de Serviço` — `bg-sky-50 text-sky-800 border-sky-200`

---

## 4. Tipografia e Formatação de Dados

* **Fonte Principal:** `Inter` ou pilha nativa do sistema (`system-ui, -apple-system, sans-serif`).
* **Números e Códigos (`tabular-nums`):** Números de NAF (`001/2026`), números de Processo Licitatório, quantidades, valores monetários (`R$ 1.250,00`) e datas (`23/12/2026`) devem usar `tabular-nums` para alinhamento perfeito em colunas de tabelas.
* **Escala Tipográfica:**
  * Título da Página (`<h1>`): `text-2xl font-bold text-slate-900 tracking-tight`
  * Título de Seção / Card (`<h2>`): `text-lg font-semibold text-slate-900`
  * Subtítulo / Grupo (`<h3>`): `text-base font-medium text-slate-800`
  * Corpo e Células de Tabela: `text-sm text-slate-700`
  * Labels de Formulário: `text-sm font-medium text-slate-800`

---

## 5. Anatomia Padrão das Telas (Layout Shell)

### Estrutura Global (Shell da Aplicação)

O layout base do sistema utiliza flexbox vertical (`min-h-screen flex flex-col bg-slate-50`) para garantir que o rodapé fique sempre ancorado na base da tela, mesmo em páginas com pouco conteúdo.

1. **Skip Link (Primeiro elemento focável da página):**
   * `<a href="#conteudo-principal" class="sr-only focus:not-sr-only focus:fixed focus:top-4 focus:left-4 focus:z-50 focus:bg-blue-700 focus:text-white focus:px-4 focus:py-2 focus:rounded-md">Pular para o conteúdo principal</a>`
2. **Cabeçalho Global (`<header class="bg-white border-b border-slate-200 h-16 flex items-center justify-between px-4 lg:px-8">`):**
   * **Esquerda:** Botão de menu mobile (`aria-expanded`, visível apenas em `< lg`) + Identidade do sistema (**SISNAF** — *Sistema de Acompanhamento de NAFs*).
   * **Centro / Contexto:** Indicador discreto do exercício financeiro vigente (ex.: `Exercício 2026`).
   * **Direita:** Nome e setor do `Usuario` autenticado + botão acessível para encerrar sessão (`<button type="button" aria-label="Sair do sistema">Sair</button>`).
3. **Corpo Central (`flex-1 flex`):**
   * **Navegação Lateral Plana — List-First (`<nav aria-label="Menu principal">`):**
     * Largura fixa `w-64 bg-slate-900 text-slate-100 flex flex-col justify-between p-4` no desktop; recolhível em gaveta (*drawer*) acessível com fechamento via `Esc` em telas menores.
     * Contém apenas links diretos (`<a routerLink="...">`, sem acordeões), destacando a rota ativa com `bg-blue-700 text-white` e `aria-current="page"`:
       * **Links Principais (Topo da sidebar):**
         * **Painel / Início** (`/dashboard` — visão geral e NAFs com prazo próximo)
         * **NAFs** (`/nafs` — listagem, cadastro manual e acompanhamento)
         * **Processos Licitatórios** (`/processos-licitatorios` — gestão de licitações e seus itens)
         * **Catálogo de Itens** (`/itens` — cadastro base de itens)
         * **Fornecedores** (`/fornecedores`)
       * **Rodapé da Sidebar (Ancorado na base via `mt-auto pt-4 border-t border-slate-800`, sem título de seção):**
         * **Configurações** (`/configuracoes`)
   * **Área Principal (`<main id="conteudo-principal" class="flex-1 p-6 lg:p-8">`):**
     * Container interno com `max-w-7xl mx-auto`.
4. **Rodapé Global (`<footer class="bg-white border-t border-slate-200 py-4 px-6 text-xs text-slate-600 flex flex-col sm:flex-row items-center justify-between gap-2">`):**
   * **Esquerda:** `SISNAF — Controle e Acompanhamento de Notas de Autorização de Fornecimento`.
   * **Direita:** Versão da aplicação (ex.: `v1.0.0`) e informações institucionais/acessibilidade.

### Padrão 1: Telas de Listagem (Padrão List-First)

1. **Cabeçalho da Página (Topo do `<main>`):**
   * Esquerda: `<h1>` com título da funcionalidade + subtítulo curto descritivo.
   * Direita: Botão primário (`<a routerLink="novo">` ou `<a routerLink="nova">`) para criação (ex.: `+ Cadastrar NAF`).
2. **Barra de Filtros (`<section aria-label="Filtros de busca">`):**
   * Card branco (`bg-white p-4 rounded-lg border border-slate-200 mb-6`) com campos rotulados (`<label for>`), busca por número/descrição, filtro por `TipoNaf` e `StatusNaf`.
3. **Tabela de Dados (`<table>`):**
   * Container com `overflow-x-auto bg-white rounded-lg border border-slate-200`.
   * Cabeçalho `<thead>` com `bg-slate-50 text-left text-xs font-semibold uppercase tracking-wider text-slate-600` e `<th scope="col">`.
   * Linhas `<tr>` com `hover:bg-slate-50 transition-colors`.
   * Coluna de ações à direita com botões/links rotulados (`aria-label="Visualizar NAF 001/2026"`).
4. **Estados Vazios e Carregamento:**
   * **Carregando:** Skeleton loaders ou indicador textual com `aria-busy="true"`.
   * **Vazio:** Mensagem clara explicando que não há registros + botão para limpar filtros ou cadastrar o primeiro item.

### Padrão 2: Telas de Formulário (ex.: Cadastrar NAF Manualmente)

Use o código com cuidado.
1. Agrupamento Lógico: Dividir formulários extensos em blocos <fieldset> com <legend> semântico (ex.: 1. Identificação da NAF, 2. Vínculos Licitatórios, 3. Itens da NAF).
2. Grid Responsivo: grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-5 dentro de cards brancos (p-6 rounded-lg border border-slate-200).
3. Anatomia de Campo Obrigatória:
   ```html
Número da NAF *
<input
id="numeroNaf"
type="text"
required
aria-required="true"
aria-describedby="numeroNaf-ajuda numeroNaf-erro"
[attr.aria-invalid]="campoInvalido"
class="w-full rounded-md border border-slate-300 px-3 py-2 text-sm text-slate-900 focus-visible:ring-2 focus-visible:ring-blue-600"
/>Formato: número/exercício (ex.: 015/2026).
@if (campoInvalido) {Informe o número da NAF.
}

   ```
4. Barra de Ações do Formulário: Alinhada à direita no rodapé do card (flex justify-end gap-3 pt-4 border-t border-slate-200), com botão secundário (Cancelar) à esquerda do botão primário (Salvar NAF).

Padrão 3: Tela de Configurações (/configuracoes)

A rota /configuracoes centraliza ajustes pessoais e administrativos em uma navegação secundária interna por abas (role="tablist"), exibindo apenas as seções permitidas para o perfil do usuário autenticado:
• Abas disponíveis para todos os usuários:
	• Meu Perfil (/configuracoes/perfil): Edição de dados pessoais básicos (nome, e-mail) e alteração da própria senha.
	• Preferências e Aparência (/configuracoes/preferencias): Seleção de tema visual (Claro, Escuro ou Sistema) e densidade de visualização de tabelas.
• Abas visíveis exclusivamente para perfil Administrador (RBAC):
	• Usuários (/configuracoes/usuarios): Listagem, cadastro, ativação/inativação de contas e gestão de perfis de acesso.
	• Setores e Vínculos (/configuracoes/setores): Cadastro de setores do órgão e associação de quais usuários pertencem a cada setor.
• Acessibilidade das Abas (WCAG AA): Utilizar role="tablist", role="tab", aria-selected="true|false", aria-controls e role="tabpanel" com navegação por setas do teclado (ArrowLeft / ArrowRight).

6. Feedback e Tratamento de Erros (RegraNegocioException)

• Erros de Domínio / API: Toda mensagem vinda do GlobalExceptionHandler do backend deve ser exibida em um banner de alerta no topo do formulário ou via Toast com role="alert" e aria-live="assertive" (bg-red-50 border-l-4 border-red-700 text-red-900 p-4).
• Confirmações de Sucesso: Toasts discretos no canto superior direito com aria-live="polite" (bg-emerald-50 border-l-4 border-emerald-700 text-emerald-900 p-4) que não bloqueiam o teclado do usuário.
• Diálogos de Confirmação: Usar sempre a tag nativa <dialog> ou MatDialog com retenção de foco (focus trap), fechamento via Esc e retorno do foco ao botão que abriu o modal após o fechamento.
