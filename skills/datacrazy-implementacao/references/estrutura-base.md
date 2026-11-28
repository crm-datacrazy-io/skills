# Estrutura base — detalhes por recurso

Padrão para todo recurso: `*_list` (com `search` quando houver) → se não existir, `*_create` → anotar o ID no registro.

## Departamentos
- `department_create(name, main?, workingHoursId?)` — cor automática.
- Exatamente um departamento `main: true`.
- Horários: só dá para listar (`working_hour_list`). Se não houver, deixe a pendência manual e volte com `department_update` para vincular depois.

## Tags
- `tag_create(name, description?)`. Use prefixos para agrupar visualmente: `origem: …`, `interesse: …`, `status: …`.
- Nomes curtos, minúsculos, sem duplicar sentido com etapas do funil (etapa é "onde o negócio está", tag é "característica do lead").
- Automações com `add-tag-action` exigem que a tag já exista.

## Listas
- `list_create(name, description?)`. Use para segmentos de disparo/campanha e bases importadas; tags para características.
- Associar: `lead_add_list` / `lead_remove_list`. Não acrescente tag ou lista por atualização do lead, que pode substituir o conjunto inteiro (`armadilhas-api.md`, item 5, a validar).

## Campos adicionais
- `additional_field_create(name, type, entity, options?, group?, description?, alwaysVisible?, isPublic?, additionalConfigs?)`
- `entity`: `lead` | `business` | `company`. `type`: `string` | `number` | `currency` | `date` | `options`.
- `options`: rótulos separados por vírgula ("Pix,Cartão,Boleto").
- `alwaysVisible: true` para os 3–5 campos que o vendedor precisa ver sempre.
- Antes de criar, confira as três listas (`additional_field_lead_list`, `_business_list`, `_company_list`) — campo nativo (nome, telefone, e-mail, CPF/CNPJ, endereço, notas) não deve virar campo adicional. Endereço: `lead_update_address`; contatos: `lead_update_contacts`; dados básicos: `lead_update_info`.
- Preencher: `lead_set_additional_field` / `business_set_additional_field`.
- Em automações, referencie como `{additional-field[<nome>]}`.

## Tipos de atividade
- `activity_type_create(name, disabled?)`. Poucos e claros (4–7).
- Uso: `activity_create`, `activity_complete`, `activity_list` (atrasadas/abertas).

## Motivos de perda
- `loss_reason_create(name, requiredJustification?)`. 5–8 motivos; "Outro" com justificativa obrigatória.
- Uso: `business_lose` pede o motivo.

## Produtos
- `product_create(name, price, id_sku?)`. Se vier planilha, mostre a tabela antes e crie em lote.
- No negócio: `business_add_product` / `business_remove_product`; valor: `business_update_total`.

## Comportamentos verificados na prática (teste de 27/11/2026)
- **`isPublic` vem `true` por padrão**, apesar de a descrição da ferramenta dizer o contrário. Para campos sensíveis (saúde, documentos), passe `isPublic: false` explicitamente.
- **Campo `date` guarda só a data**, no formato DD/MM/YYYY, e é salvo como 12:00 UTC; não tem hora. Ao preencher com `lead_set_additional_field` / `business_set_additional_field`, use `"15/03/1990"`: o formato ISO (`1990-03-15`) dá "Invalid date format". Para guardar o **horário** de um agendamento, use uma **atividade** (`activity_create` tem data e hora de início e fim) ou um campo `string` "Horário".
- **Negócio ganho ou perdido continua na etapa em que estava**, só muda o `status`. Relatórios de funil precisam filtrar por status.
- **Atividades têm campos de sincronização com o Google Agenda** (`googleEventId`, `googleCalendarSyncStatus`). A plataforma parece sincronizar atividades com o Google Agenda. Para empresas que vivem na agenda, registre avaliações e reuniões como atividades e conduza a pessoa a ligar a sincronização na plataforma (confirmar o caminho com ela).
- **Departamento + horário:** se o horário existente estiver errado (ex.: veio com os exemplos), corrija o horário **antes** de vincular os departamentos.

### Verificados no teste B2B (27/11/2026)
- **Campos de empresa (`entity: company`) não podem ser preenchidos pelo MCP:** não há ferramenta de empresa. O lead só tem `company` (texto) e `taxId` (`lead_update_info`). Em B2B, se a operação via Claude precisar desses dados (segmento, faturamento), crie-os como campos de **negócio** ou de **lead**. Campos de empresa só valem se o time preencher na plataforma.
- **Múltipla escolha:** dá para criar com `additionalConfigs: {"mode": "multiple"}`, mas `*_set_additional_field` recusa mais de um valor ("Multiple options are not allowed"; testado com vírgula e com lista JSON). Pelo MCP só se grava **uma** opção; várias, só na plataforma.
- **Qual ID usar para o atendente** (o `attendant_list` devolve `userId` e `id`):
  | Onde | Use |
  |---|---|
  | `business_update_attendant`, `send-notification-action` (`attendantsIds`), `change-attendant-action` (`userId`) | `userId` |
  | `activity_create` (`attendantId`), `add-attendant-on-business-action`, `change-attendant-action` (`attendantId`) | `id` |
- **`pipeline_stage_list` com `pipelineName` busca por trecho do nome:** "Vendas" também traz "Vendas E-commerce". Use sempre `pipelineId`.
- **Motivo com `requiredJustification: true`** é cobrado: `business_lose` sem justificativa dá "required justification".

### Verificados na implementação de advocacia (27/11/2026)
- `lead_add_tag` recebe **`tagIds`** (separados por vírgula), não `tagId`. O parâmetro errado dá "Internal server error".
- **Concluir uma atividade com responsável** (`activity_complete`) torna esse atendente o responsável do **negócio** (`transferAttendant`). Considere isso ao distribuir.
- Exclusões podem ser **bloqueadas pelo controle de permissões da sessão**, mesmo com autorização genérica. Não insista nem contorne: registre como pendência e siga com o resto.

## Erros comuns
- Criar tag/campo duplicado com grafia diferente ("Cliente" vs "cliente") — compare sem acento/caixa.
- Campo `options` criado como `string` (perde o filtro) — confirme o tipo no plano.
- Esquecer de anotar IDs: as automações dependem deles.
