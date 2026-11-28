# Armadilhas da API (a validar pelo MCP)

> **Status: a validar.** O time da Datacrazy verificou estes comportamentos na **API REST** em 23/11/2026, no plugin `crm-datacrazy-io/datacrazy-agent-plugin`. O conector MCP provavelmente usa a mesma API por baixo, mas **nenhum item foi testado pelas ferramentas do MCP**. Os nomes de parâmetro podem ser outros: confira no schema da ferramenta.
>
> Trate cada item como hipótese: aja com cautela, **confira o resultado** e, quando confirmar (ou derrubar) um item numa implementação, mude o status dele aqui.

| # | Armadilha | Ferramentas do MCP afetadas | Como se proteger | Status |
|---|---|---|---|---|
| 1 | **Uma página não é o total.** A listagem devolve uma página só. Na API, o total só vem quando pedido (`skipTotals=false` → `count`). | `lead_list`, `business_list_by_stage`, `business_list_by_attendant`, `conversation_list`, `activity_list` | Nunca informe o tamanho da página como total. Use o campo de total, se a ferramenta devolver um. Sem ele, diga que o número é "pelo menos N". | a validar |
| 2 | **Teto de 10.000 no `skip`.** Acima disso, volta página vazia (`skip-limit-exceeded`). Página vazia depois de página cheia é teto, não fim. | listagens paginadas | Em bases grandes, pagine por data (ordem `createdAt` desc + filtro "criado até" a data do último registro lido). Para o mais antigo ou o mais novo, ordene e peça 1 registro. | a validar |
| 3 | **Filtro com nome errado é ignorado em silêncio** e a API devolve tudo. | listagens com filtro e métricas | Use só filtros que constam no schema. Se o número bater com o total da conta, o filtro não pegou: diga isso em vez de informar o número. | a validar |
| 4 | **Conversa vem pela metade.** Sem `take`, vêm só as 20 mensagens mais recentes. | `conversation_messages_list` | Para ler ou resumir a conversa toda, pagine (ex.: 100 por página) até vir uma página com menos itens que o tamanho pedido. | a validar |
| 5 | **Atualizar tags/listas do lead substitui o conjunto inteiro.** O que não for enviado é removido. | `lead_update_info` e qualquer atualização que aceite `tags`/`lists` | Para acrescentar, use `lead_add_tag` / `lead_add_list`. Se precisar mandar o conjunto, leia o atual antes e envie tudo. | a validar |
| 6 | **Limite de requisições por minuto, que depende do plano.** Pela página de planos (28/11/2026), o **MCP** aceita **15/min no Essential** e **30/min no Pro e no Business**. A API REST aceita 30 ou 60/min. O plugin do time cita 60/min por rota na REST. | criação em lote (Fase 5), importação, leituras longas | Antes de começar, estime o tempo pelo limite do plano (`planos.md`) e avise. Trabalhe em lotes. Se vier erro 429, pause cerca de 1 minuto e continue. Ainda falta confirmar se o limite vale por rota ou para o total. | limite pela página de planos; comportamento a validar |
| 7 | **Conexões trazem credenciais.** Na API, a resposta de instâncias inclui as credenciais do provedor em `config`. | `instance_list`, `instance_get` | Nunca repita, resuma ou registre tokens, chaves ou URLs de webhook que vierem nessas respostas. No Registro, anote só nome, canal e ID. | a validar |

## Credencial colada no chat (regra, não hipótese)
Se a pessoa colar uma chave, token ou senha na conversa (comum no Guia 9, e-commerce):
- não use, não repita e não confirme nenhum trecho dela;
- avise que ela ficou exposta na conversa e recomende revogar e gerar outra na plataforma de origem;
- conduza a pessoa a colar a credencial direto na tela de integrações do Datacrazy.
