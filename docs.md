# Documentação
---
## User Stories

### US-01
Como servidor do setor requisitante quero cadastrar uma nova NAF no sistema informando seus dados para que a autorização fique indexada e rastreável desde a emissão até a entrega.  
#### Regras e Critérios de Aceite:
1. O número da NAF deve ser único por exercício/ano (ex: `2026/00142`).
2. O sistema deve exigir vínculo obrigatório com um Fornecedor cadastrado e com o Setor Solicitante.
3. A NAF deve conter pelo menos 1 item discriminado (Descrição do item, quantidade maior que zero, valor unitário e valor total).
4. Ao salvar, a NAF deve nascer no status inicial `EMITIDA`.
---
```mermaid
classDiagram
    class Processo {
-Long id
        -String numeroNaf

    }

    class StatusEntrega {
        <<enumeration>>
        EMITIDA
        ENVIADA_FORNECEDOR
        AGUARDANDO_ENTREGA
        RECEBIDA
        ENTREGA_PARCIAL
        ENTREGA_COMPLETA
        ENTREGA_EM-ANALISE
        CONCLUIDA
        CANCELADA
    }

    class Naf {
        -Long id
        -String numeroNaf
        -String numeroProcesso
        -String numeroEmpenho
        -LocalDate dataEmissao
        -LocalDate dataLimiteEntrega
        -StatusEntrega status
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
        -Integer numeroLote
        -Integer numeroItem
        -String descricao
        -String unidadeMedida
        -BigDecimal quantidadeSolicitada
        -BigDecimal valorUnitario
        -StatusEntrega status
        +BigDecimal calcularValorTotal()
    }

    Naf "1" *-- "1..*" ItemNaf : contem
    Naf --> StatusNaf : possui
```
---

    Ela possui métodos de domínio (processarRecebimento(), cancelar(), isTotalmenteEntregue()). Isso segue os princípios de Domain-Driven Design (DDD) e orientação a objetos: a própria entidade protege suas regras de integridade, impedindo que o sistema caia em estados inválidos (como alguém simplesmente fazer naf.setStatus(CONCLUIDA) sem ter entregue as mercadorias)
    ---
    

