---
id: 000
title: <Título curto e orientado à ação>
status: backlog       # backlog | active | done
priority: medium      # low | medium | high
depends_on: []
created: YYYY-MM-DD
---

# TASK-000: <Título da Tarefa>

## User Story
Como **[papel do usuário]**, quero **[ação desejada]** para que **[benefício de negócio]**.

## Objetivo
*Uma ou duas frases. Qual é o estado final desejado e por que ele importa?*

## Escopo
*O que faz parte da entrega. Seja específico — liste entidades, casos de uso, rotas ou telas cobertas.*

## Fora de escopo
*O que foi deliberadamente deixado de fora para evitar aumento indevido de escopo.*

## Regras de Negócio e Critérios de Aceite
*Condições concretas e verificáveis. A tarefa só está concluída quando todas forem verdadeiras.*

- [ ] Critério 1 (ex.: regra de domínio, invariante DDD ou transição de `StatusNaf`)
- [ ] Critério 2 (ex.: cenário de erro esperado e exceção `RegraNegocioException`)
- [ ] Critério 3 (ex.: acessibilidade WCAG 2.1/2.2 AA e portões de validação verdes)

## Especificação Técnica (DDD e Arquitetura SISNAF)
* **Domínio (`domain/model/`):** [Entidades e métodos de domínio — sem setters públicos que burlem regras; construtor `protected` para JPA]
* **Aplicação (`application/usecase/` e `application/dto/`):** [Nome do `UseCase` e Java Records imutáveis de Request/Response]
* **API (`api/controller/`):** [Método HTTP, rota `/api/v1/...`, códigos de resposta e tratamento de `RegraNegocioException`]
* **Infraestrutura (`infrastructure/`):** [Migration Flyway, repositório JPA ou segurança/RBAC, se aplicável]
* **Frontend (`frontend/src/app/features/`):** [Componentes standalone, serviços Angular e requisitos WCAG 2.1/2.2 Nível AA, se aplicável]

## Restrições e Notas
*Restrições técnicas, decisões prévias, guardrails de segurança (ex.: não expor/logar `senha` ou `cpf` completo; não instalar dependências sem aprovação) e contexto relacionado. Opcional.*

## Recursos
*Arquivos na pasta `resources/` e para que servem. Atualize conforme adicionar novos materiais.*

- `resources/<nome-do-arquivo>` — descrição e como usar
