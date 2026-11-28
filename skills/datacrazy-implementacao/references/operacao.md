# Rotinas de operação (depois do go-live)

Rotinas que a pessoa pode pedir ao Claude. Todas são leitura, a não ser que ela peça uma ação.

**Antes de informar números**, veja `armadilhas-api.md` (a validar): uma página não é o total (item 1), há um teto de 10.000 no `skip` (item 2), filtro com nome errado devolve tudo (item 3) e a conversa vem sem as mensagens antigas (item 4).

| Pedido | Como fazer |
|---|---|
| "Como está meu funil?" | `pipeline_stage_list` + `business_list_by_stage` por etapa → quantidade e valor por etapa |
| "Negócios parados" | `business_list_by_stage` → filtrar sem movimentação/atividade há X dias → listar com responsável |
| "Atividades atrasadas" | `activity_list` (abertas, vencidas) agrupadas por atendente |
| "Carteira do vendedor X" | `attendant_list` → `business_list_by_attendant` |
| "Por que estamos perdendo?" | negócios perdidos no período agrupados por motivo (`loss_reason_list`) |
| "Quem ficou sem resposta?" | `conversation_list` + `conversation_messages_list` → conversas cuja última mensagem é do cliente |
| "Responder/cobrar lead" | `conversation_get_by_lead` → redigir mensagem → **mostrar e confirmar** → `conversation_send_message` |
| "Organizar leads" | `lead_add_tag`, `lead_add_list`, `lead_update_attendant`, `lead_update_notes` em lote, com confirmação |
| "Ajustar automação" | `flow_get` → explicar → `flow_update` |
| "Nova etapa/campo/produto" | mesmo padrão: listar → propor → confirmar → criar → registrar |

## Relatório recorrente (ex.: "toda segunda às 8h no meu e-mail")
- Use uma **tarefa agendada do Claude** (se o ambiente oferecer) com o roteiro do relatório: conversão por etapa, por pessoa, por origem e por segmento; perdas por motivo; ganhos (recorrente x projeto); renovações nos próximos 60 dias. Envie pelo conector de e-mail, se houver um, e só para os destinatários combinados. Se cada pessoa deve ver só uma parte (ex.: comercial sem pós-venda), monte versões separadas.
- Métricas que dependem de conversas (tempo de 1ª resposta) exigem leitura de mensagens (`conversation_messages_list`), que é cara em volume. Marque como "a validar" e use a skill `datacrazy-api` para o custo de requisições.
- No-show: uma tag ("no-show") aplicada pelo responsável é o jeito mais simples de medir.

Para painéis/relatórios recorrentes fora do chat, use a skill `datacrazy-dashboards` se disponível; para código que consome a API, a `datacrazy-api`.

Sugira uma revisão mensal: motivos de perda, etapas com gargalo, automações com pouco efeito, tags sem uso.
