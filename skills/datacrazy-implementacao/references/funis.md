# Funis (pipelines) e etapas

## Criar
- `pipeline_group_list` → escolha grupo existente ou um novo nome.
- `pipeline_create(name, group, description?, stages="Etapa 1,Etapa 2,…")` — etapas na ordem.
- `pipeline_stage_list(pipeline)` → guarde os IDs das etapas no registro.

## Boas práticas
- 4 a 7 etapas por funil. Cada etapa = um marco verificável ("Proposta enviada"), não um sentimento ("Interessado").
- Não crie etapas "Ganho"/"Perdido": use `business_won` / `business_lose` (o status é separado da etapa).
- Processos diferentes (vendas x pós-venda x suporte) = funis diferentes, ligados por automação (`business-won-trigger` → `create-business-action` no funil seguinte).

## Alterar etapas de funil existente — CUIDADO
`pipeline_stages_save(id, stages)` **substitui a lista inteira**. Etapa que não estiver na lista é excluída (só é mantida se tiver negócios). Procedimento obrigatório:
1. `pipeline_stage_list` e mostre a lista atual.
2. Monte a lista nova completa, mantendo exatamente os nomes das etapas que ficam.
3. Mostre antes → depois e o que será apagado. Confirme.
4. Execute e rode `pipeline_stage_list` de novo para conferir. IDs de etapas recriadas mudam — revise automações (`flow_list`/`flow_get`) que usavam o ID antigo.

Renomear funil: `pipeline_update`. Excluir: `pipeline_delete` (confirmação + verificar negócios com `business_list_by_stage`).

## Negócios
- `business_create(leadId, pipelineId | stageId)`; mover `business_move_stage`; responsável `business_update_attendant`; listar `business_list_by_stage` / `business_list_by_attendant`; do lead `lead_list_businesses`.
