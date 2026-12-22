#!/usr/bin/env bash
# Inicializa (ou completa) a estrutura /Tasks/ na raiz do projeto SISNAF.
# Idempotente e seguro: nunca sobrescreve arquivos ou pastas já existentes.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILL_DIR="$(dirname "$SCRIPT_DIR")"
TEMPLATES_DIR="$SKILL_DIR/templates"

TASKS_DIR="./Tasks"
CRIADOS=()
MANTIDOS=()

garantir_diretorio() {
    local dir="$1"
    if [[ -d "$dir" ]]; then
        MANTIDOS+=("$dir/")
    else
        mkdir -p "$dir"
        CRIADOS+=("$dir/")
    fi
}

copiar_template_se_ausente() {
    local origem="$1"
    local destino="$2"
    if [[ -f "$destino" ]]; then
        MANTIDOS+=("$destino")
        return
    fi
    if [[ -f "$origem" ]]; then
        cp "$origem" "$destino"
        CRIADOS+=("$destino")
    else
        echo "Aviso: template não encontrado em $origem" >&2
    fi
}

garantir_diretorio "$TASKS_DIR"
garantir_diretorio "$TASKS_DIR/active"
garantir_diretorio "$TASKS_DIR/backlog"
garantir_diretorio "$TASKS_DIR/done"

copiar_template_se_ausente "$TEMPLATES_DIR/README.md" "$TASKS_DIR/README.md"
copiar_template_se_ausente "$TEMPLATES_DIR/HANDOFF.md" "$TASKS_DIR/HANDOFF.md"

if [[ -f "$TASKS_DIR/index.md" ]]; then
    MANTIDOS+=("$TASKS_DIR/index.md")
else
    cat > "$TASKS_DIR/index.md" <<'EOF'
# Índice de Tarefas — SISNAF

Registro mantido automaticamente a partir do frontmatter YAML de cada `task.md`.

| ID | Título | Status | Prioridade | Depende de | Caminho |
| :--- | :--- | :--- | :--- | :--- | :--- |

*Nenhuma tarefa registrada ainda. Crie uma usando a skill `task-manager` (`/nova-task`).*
EOF
    CRIADOS+=("$TASKS_DIR/index.md")
fi

if [[ ${#CRIADOS[@]} -eq 0 ]]; then
    echo "A estrutura Tasks/ já está completa. Nenhuma alteração foi realizada."
else
    echo "Itens criados:"
    for item in "${CRIADOS[@]}"; do
        echo "  + $item"
    done
fi

if [[ ${#MANTIDOS[@]} -gt 0 ]]; then
    echo "Itens já existentes mantidos sem alteração:"
    for item in "${MANTIDOS[@]}"; do
        echo "  = $item"
    done
fi

echo ""
echo "Consulte Tasks/README.md para as convenções do projeto."
