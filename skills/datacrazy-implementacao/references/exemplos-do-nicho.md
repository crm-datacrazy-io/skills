# Exemplos criados automaticamente pelo nicho

Ao criar a conta, o Datacrazy pode montar uma estrutura de exemplo de acordo com o nicho escolhido: funis com etapas, tags, campos, produtos, automações e até leads ou negócios fictícios. Antes de implementar, decida com a pessoa o que fazer com isso.

## 1. Detectar (na Fase 0)
Sinais de que algo é exemplo e não dado real:
- Foi criado na mesma data da conta, minutos depois da criação (compare as datas de criação; para leads use `lead_list` com `createdAtLessOrEqual`).
- Nomes genéricos do nicho ("Funil de Vendas", "Lead Exemplo", "Produto 1", "Cliente Teste").
- Leads com telefone ou e-mail fictício, sem conversa (`conversation_get_by_lead` vazio).
- Automações que a pessoa não reconhece (`flow_list`: nome, grupo, ativa ou não).
- Nenhum atendente criou nem moveu nada.

Monte um inventário separado por tipo:

```
ENCONTREI ESTA ESTRUTURA DE EXEMPLO (criada com a conta, nicho <X>)
Funis:       Funil de Vendas (5 etapas: …) — 3 negócios fictícios
Tags:        … (n)
Campos:      lead: … | negócio: …
Produtos:    …
Automações:  … (ativa? sim/não)
Leads:       n leads de exemplo
```

**Separe por lote de criação.** Os exemplos nascem juntos, em poucos minutos (ex.: tudo em 19/11 entre 17:00 e 17:02). Itens criados em outra data ou horário **não são exemplo**: alguém os criou, seja a própria pessoa, um consultor ou outra conversa com o Claude. Liste esses itens à parte, como "criados depois", e nunca os inclua na limpeza sem perguntar.

**Nicho divergente.** Se o exemplo é de outro nicho (ex.: e-commerce numa clínica), diga isso claramente. Normalmente quase nada se aproveita além de alguns tipos de atividade, motivos de perda genéricos e campos de data.

**Nunca presuma.** Se houver dúvida sobre um item (pode ser algo que a pessoa já criou), pergunte item por item.

## 2. Perguntar
Mostre o inventário **depois da descoberta**: só então dá para comparar o exemplo com a operação real. Ofereça três caminhos:

1. **Aproveitar e adaptar.** Mantém o que encaixa no plano, renomeia e ajusta o resto. É o melhor caminho quando o exemplo está perto da operação real.
2. **Apagar tudo e reconstruir do zero.** Conta limpa, só com o que foi desenhado na descoberta.
3. **Misto.** A pessoa escolhe item por item o que fica (mostre uma tabela com a coluna "Manter / Adaptar / Apagar" e a sua recomendação).

Dê a sua recomendação com o motivo. Por exemplo: "o funil de exemplo tem 4 das 6 etapas que você descreveu; recomendo adaptar. As tags de exemplo não batem com seus canais; recomendo apagar".

## 3. Limpar (se a pessoa escolher apagar)
Confirme a lista final do que será apagado e avise que não dá para desfazer. Apague nesta ordem, para evitar erro de dependência:

1. **Automações de exemplo.** O MCP não exclui automações. Se alguma estiver ativa, conduza a pessoa a **desativar** e depois excluir no editor de fluxos (veja `acoes-manuais.md`). Faça isso primeiro, para que nenhuma automação dispare enquanto você limpa.
2. **Negócios fictícios**: `business_list_by_stage` em cada etapa → `business_delete`.
3. **Leads fictícios**: `lead_delete` (só os identificados como exemplo).
4. **Atividades de exemplo**: `activity_list` → `activity_delete`.
5. **Funis**: `pipeline_delete` (falha se ainda houver negócio em alguma etapa; volte ao passo 2).
6. **Produtos**: `product_delete`.
7. **Campos adicionais**: `additional_field_delete`.
8. **Tags e listas**: `tag_delete`, `list_delete`.
9. **Tipos de atividade e motivos de perda**: `activity_type_delete`, `loss_reason_delete`. Se o plano usa um item com o mesmo nome, prefira manter e reaproveitar.
10. **Departamentos**: `department_delete`. Mantenha sempre pelo menos um departamento principal.

Ao final, rode o diagnóstico de novo e mostre "antes → depois". Registre no Registro de Implementação o que foi apagado.

## 4. Adaptar (se a pessoa escolher aproveitar)
- Renomear: `pipeline_update`, `tag_update`, `product_update`, `additional_field_update`, `department_update`, `activity_type_update`, `loss_reason_update`.
- Etapas: siga o procedimento seguro de `funis.md` (`pipeline_stages_save` substitui a lista inteira de etapas).
- Automações de exemplo: `flow_get` → explique em português o que a automação faz → ajuste com `flow_update`. Se ela estiver ativa, a mudança vale na hora; confirme antes de salvar.
- Os dados fictícios (leads e negócios) devem ser apagados mesmo assim, para não poluir os relatórios. Pergunte antes.
