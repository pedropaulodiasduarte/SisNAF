# Inicializa (ou completa) a estrutura /Tasks/ na raiz do projeto SISNAF.
# Idempotente e seguro: nunca sobrescreve arquivos ou pastas já existentes.

[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'

$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$SkillDir = Split-Path -Parent $ScriptDir
$TemplatesDir = Join-Path $SkillDir 'templates'
$TasksDir = Join-Path (Get-Location).Path 'Tasks'

$Criados = New-Object System.Collections.Generic.List[string]
$Mantidos = New-Object System.Collections.Generic.List[string]
$Utf8SemBom = New-Object System.Text.UTF8Encoding($false)

function Garantir-Diretorio {
    param([string]$Caminho, [string]$Rotulo)
    if (Test-Path -LiteralPath $Caminho -PathType Container) {
        $Mantidos.Add("$Rotulo/")
    }
    else {
        New-Item -ItemType Directory -Path $Caminho -Force | Out-Null
        $Criados.Add("$Rotulo/")
    }
}

function Copiar-TemplateSeAusente {
    param([string]$Origem, [string]$Destino, [string]$Rotulo)
    if (Test-Path -LiteralPath $Destino -PathType Leaf) {
        $Mantidos.Add($Rotulo)
        return
    }
    if (Test-Path -LiteralPath $Origem -PathType Leaf) {
        $Conteudo = [System.IO.File]::ReadAllText($Origem, [System.Text.Encoding]::UTF8)
        [System.IO.File]::WriteAllText($Destino, $Conteudo, $Utf8SemBom)
        $Criados.Add($Rotulo)
    }
    else {
        Write-Warning "Template não encontrado em $Origem"
    }
}

Garantir-Diretorio -Caminho $TasksDir -Rotulo 'Tasks'
Garantir-Diretorio -Caminho (Join-Path $TasksDir 'active') -Rotulo 'Tasks/active'
Garantir-Diretorio -Caminho (Join-Path $TasksDir 'backlog') -Rotulo 'Tasks/backlog'
Garantir-Diretorio -Caminho (Join-Path $TasksDir 'done') -Rotulo 'Tasks/done'

Copiar-TemplateSeAusente -Origem (Join-Path $TemplatesDir 'README.md') -Destino (Join-Path $TasksDir 'README.md') -Rotulo 'Tasks/README.md'
Copiar-TemplateSeAusente -Origem (Join-Path $TemplatesDir 'HANDOFF.md') -Destino (Join-Path $TasksDir 'HANDOFF.md') -Rotulo 'Tasks/HANDOFF.md'

$IndexPath = Join-Path $TasksDir 'index.md'
if (Test-Path -LiteralPath $IndexPath -PathType Leaf) {
    $Mantidos.Add('Tasks/index.md')
}
else {
    $IndexConteudo = @"
# Índice de Tarefas — SISNAF

Registro mantido automaticamente a partir do frontmatter YAML de cada ``task.md``.

| ID | Título | Status | Prioridade | Depende de | Caminho |
| :--- | :--- | :--- | :--- | :--- | :--- |

*Nenhuma tarefa registrada ainda. Crie uma usando a skill ``task-manager`` (``/nova-task``).*
"@
    $IndexConteudo = $IndexConteudo -replace "`r`n", "`n"
    [System.IO.File]::WriteAllText($IndexPath, $IndexConteudo + "`n", $Utf8SemBom)
    $Criados.Add('Tasks/index.md')
}

if ($Criados.Count -eq 0) {
    Write-Host 'A estrutura Tasks/ já está completa. Nenhuma alteração foi realizada.'
}
else {
    Write-Host 'Itens criados:'
    foreach ($item in $Criados) {
        Write-Host "  + $item"
    }
}

if ($Mantidos.Count -gt 0) {
    Write-Host 'Itens já existentes mantidos sem alteração:'
    foreach ($item in $Mantidos) {
        Write-Host "  = $item"
    }
}

Write-Host ''
Write-Host 'Consulte Tasks/README.md para as convenções do projeto.'
