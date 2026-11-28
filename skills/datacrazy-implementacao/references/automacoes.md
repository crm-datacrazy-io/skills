# Automações (fluxos) via MCP

## Regras da plataforma (resumo do `flow_block_catalog`)
- Automação = grafo de blocos `{ id, type, options }`, ids locais curtos (t1, a1, c1…).
- Exatamente **um** bloco `trigger`, com `options.triggers: [{ name, options }]` e `nextBlockId`.
- Blocos `action`, `condition`, `chat`, `ai`, `api`, `field-operation` são containers: listas `actions`, `conditions`, `messages`, `ais`, `apis`, `fieldOperations` de plugins `{ name, options }`.
- `delay` tem um único plugin em `options.delay`.
- Ligações só por campos `*NextBlockId` (`nextBlockId`, `trueNextBlockId`, `falseNextBlockId`, `errorNextBlockId`, botões, `timeoutNextBlockId`). Vazio = fim.
- Textos aceitam `{leadFirstName}` e `{additional-field[<nome>]}`.
- Sempre salva **inativa**.

## Processo
1. `flow_list` (veja grupos e se já existe algo parecido).
2. `flow_block_catalog` sem filtro (uma vez por conversa).
3. `flow_block_details` para **cada** plugin usado — nunca chute o formato das `options`.
4. Pegue IDs reais: `pipeline_stage_list`, `tag_list`, `list_list`, `instance_list`, `attendant_list`, `department_list`, `additional_field_*_list`.
5. Descreva o fluxo em português para a pessoa (gatilho → passos) e confirme.
6. `flow_create(name, group, description, blocks)`. `created: false` → corrija todos os `errors` e reenvie.
7. `flow_get` para conferir; peça para revisar e ativar no editor.

## Notas de manutenção (obrigatório em toda automação)
Quem abrir o fluxo daqui a 6 meses (o próprio cliente, outro implantador ou o Claude) precisa entender o que cada parte faz e o que pode ser mexido sem quebrar. Isso fica nas **notas do editor de automações**.

**Limite do MCP (verificado):** não existe bloco de nota e o validador recusa campos extras nos blocos ("is not used… and would be lost"). Então:
1. **Pelo MCP:** escreva uma `description` completa no `flow_create` (o `flow_update` **não** altera a descrição; depois de criada, ela só muda no editor, com o texto novo entregue por você). Inclua: objetivo, gatilho, regra de negócio, dependências principais e responsável. É a única documentação que o MCP grava.
2. **Notas no editor:** gere o texto de cada nota e conduza a pessoa a colá-lo no editor, ao lado do bloco correspondente. Faça isso no Guia 5, junto com a revisão e a ativação.
3. **Registro de Implementação:** guarde as mesmas notas na seção "Automações", para que ninguém dependa só do editor.

**Quais notas escrever (mínimo):**
| Onde | Conteúdo |
|---|---|
| Início do fluxo (junto ao gatilho) | **O que faz e por quê** (a dor que resolve, em 1–2 linhas), quem é o dono do processo, data e quem implementou |
| Cada condição | A regra de negócio em português ("Indicação vai sempre para o Ricardo, sem rodízio") e o que acontece em cada saída |
| Cada espera | Por que esse tempo ("48h = prazo combinado de proposta") e onde mudar |
| Blocos com IDs ou pessoas | Do que dependem ("usa a etapa *Proposta enviada* e a tag *não perturbe*: se renomear ou apagar, este fluxo quebra"; "rodízio: Ricardo e Fernanda; tire quem estiver de férias") |
| Mensagens automáticas | Quem aprovou o texto e quando; regras (ex.: "parcelamento só no 2º contato") |
| Pontos frágeis | Variáveis a validar, limitações conhecidas, como testar ("mova um negócio de teste para a etapa X e veja se a tarefa aparece") |

**Modelo de nota de abertura:**
```
📌 [Nome da automação]
Objetivo: … (dor: …)
Dispara quando: …
Faz: 1) … 2) … 3) …
NÃO faz: … (ex.: nunca marca perda sozinha)
Depende de: etapas …, tags …, campos …, atendentes …
Para mudar: tempo → bloco "Espera 48h"; pessoas → bloco "Rodízio"
Como testar: …
Dono: … | Implantado por: Claude + … em DD/MM/AAAA
```

Veja um exemplo completo em `exemplo-notas.md`. Escreva as notas como para alguém que não participou da implementação. Ao alterar uma automação com `flow_update`, entregue também as notas atualizadas.

## Receitas recomendadas (pacote inicial)

| # | Nome | Gatilho | Passos |
|---|------|---------|--------|
| 1 | Boas-vindas + horário | `message-received-trigger` (instância principal, primeiro contato) | `current-time-interval-condition` → dentro: `send-text-message` de boas-vindas (com botões de interesse, se fizer sentido) → `create-business-action` no funil principal; fora: mensagem de fora do horário + `add-tag-action` |
| 2 | Distribuição de leads | `business-created-trigger` (1ª etapa) | `business-attendant-empty-condition` → `change-attendant-action` (rodízio; sozinha no bloco) → `send-notification-action` ao vendedor |
| 3 | Qualificação por perguntas | após boas-vindas | `text-input-message` (pergunta → parâmetro) → `set-field-operation` / campo adicional → `move-business-action` |
| 4 | Follow-up sem resposta | `business-entered-trigger` (ex.: "Proposta enviada") | `hours-delay`/`days-delay` → `business-is-on-stage-condition` (ainda lá?) → `conversation-window-is-open-condition` → verdadeiro: `send-text-message`; falso: `whatsapp-send-template-message` (Cloud API) ou `create-activity-action` para o vendedor |
| 5 | Pós-venda | `business-won-trigger` | `add-tag-action` "cliente" → `create-business-action` no funil de pós-venda → mensagem de agradecimento |
| 6 | Perdido → reativação | `business-lost-trigger` | `add-list-action` "Reativação" → `days-delay` (ex.: 60) → `create-activity-action` ou mensagem |
| 7 | Aniversário | `lead-birthday-trigger` | `lead-has-tag-condition` ("não perturbe" → fim) → mensagem |
| 8 | Lead de formulário Meta | `meta-form-trigger` | criar/atualizar lead → `create-business-action` → mensagem imediata |
| 9 | Conexão caiu | `instance-disconnected-trigger` | `send-notification-action` ao gestor |
| 10 | Integração externa | `json-http-request-trigger` (webhook) | `parse-phone-field-operation` → `lead-with-phone-exists-condition` → criar lead/negócio |

| 11 | Atribuição de anúncio | `message-received-trigger` / `lead-created-trigger` | `lead-with-ctwa-id-exists-condition` (veio de anúncio clique-para-WhatsApp?) → `add-tag-action` "origem: anúncio" + campo "Campanha/anúncio" preenchido; senão, a tag da origem respectiva. No relatório: negócios ganhos (valor) por tag/campo de origem |
| 12 | Comentário no Instagram | `instagram-comment-received-trigger` (palavras: preço, valor, quanto) | `send-comment-instagram` ("te chamei no direct 💬") → mensagem no direct → cria negócio com a tag "origem: instagram" |
| 13 | Confirmação de agendamento | `business-entered-trigger` ("Avaliação agendada") | `until-date-delay` (campo de data/hora do agendamento, 1 dia antes, **timezone America/Sao_Paulo**) → `send-text-message` com botões Confirmar/Remarcar → Remarcar: `send-notification-action` para a recepção + `change-conversation-attendant-action` |

Comece pelas 1, 2, 4, 5 e 9 e ofereça as demais conforme o Mapa da Operação. Os textos das mensagens vêm do tema 7 da descoberta. Não invente texto final: se faltar algum, proponha um e peça aprovação.

## Teste de cada receita (logo depois de a pessoa ativar)
| # | Como testar | Verificar com |
|---|-------------|---------------|
| 1 | Mandar "oi" de um número novo, dentro e fora do horário | `conversation_messages_list`, `lead_list_businesses` |
| 2 | Criar um negócio de teste na 1ª etapa (repetir 2 ou 3 vezes) | `business_list_by_attendant`: confirmar que o rodízio alternou |
| 3 | Responder às perguntas pelo celular de teste | `lead_get`: campos preenchidos |
| 4 | Mover o negócio de teste para a etapa e, para o teste, usar uma espera curta (ex.: 2 min); voltar ao tempo real depois | mensagem ou atividade criada |
| 5 | Marcar o negócio de teste como ganho | tag `cliente` + negócio no funil de pós-venda |
| 6 | Marcar o negócio de teste como perdido | lead na lista "Reativação" |
| 7 | Lead de teste com aniversário hoje | mensagem enviada |
| 8 | Enviar um formulário de teste da Meta | `lead_list` (recentes) |
| 9 | Desconectar e reconectar o aparelho de teste | notificação recebida |
| 10 | Fazer um POST de teste na URL do webhook | `lead_list` |

## Comportamentos verificados na prática (teste de 27/11/2026)
- **`until-date-delay` exige `startTime` e `endTime` válidos** (data/hora ISO, ex.: `"2026-01-01T08:00:00.000-03:00"`; só a hora importa, é a janela de envio). Objetos vazios `{}` derrubam o `flow_create` com erro interno ("Invalid Date").
- `until-date-delay` espera **até** a data e não sabe subtrair dias. Para "1 dia antes", guarde num campo a data do lembrete, ou envie na manhã do próprio dia (janela 8h–9h30).
- A saída `invalidDateNextBlock` funciona (confira com `flow_get`), mas o validador avisa "unreachable-block": é **falso alarme**, porque o nome não termina em `NextBlockId`.
- `send-notification-action` aceitou o **`userId`** do atendente em `attendantsIds` (não o `id`).
- `send-text-message` sem `instanceId` usa a última conexão do lead, então funciona sem fixar a instância. Já os gatilhos de canal (`message-received-trigger`, comentários do Instagram) exigem uma instância conectada: **crie essas automações só depois da Fase 4.**
- Avisos "ignored-option" (ex.: `datasourceName` sem `receiveJson`) são inofensivos; omita essas opções.
- **O MCP não exclui automações.** Ao testar, use o prefixo "[TESTE]" e um grupo próprio. Se apagar etapas, tags ou listas usadas por uma automação, ela fica quebrada: revise com `flow_get` e corrija com `flow_update`, ou peça para excluí-la no editor.

### Verificados no teste B2B (27/11/2026)
- **O validador confere nomes de blocos, opções e IDs, mas não confere variáveis `{...}`.** Uma automação com `{businessLossReason}` (nome deduzido) ou `{site.nome}` (campo do webhook) é salva sem aviso e pode falhar quando rodar. Regra: toda automação que usa variável que não veio de `flow_block_details` (`outputParameters`) ou de exemplo oficial é marcada **"validar com a automação ligada"** e testada logo depois da ativação, com dado de teste.
- **`activity-executed-trigger` não tem filtro** (dispara para qualquer atividade concluída) e só devolve `leadId`. Não use para tarefas recorrentes. Para uma série (ex.: reunião mensal), crie todas de uma vez num bloco de ação, cada `create-activity-action` com seu `daysAfter` (30, 60, 90…).
- **Não existe gatilho de evento do Google Agenda.** Para "reunião agendada move a etapa", o time agenda pela atividade do CRM (que sincroniza com o Google Agenda) e move a etapa, ou a automação reage ao negócio entrar na etapa. Se o convite sai com link do Meet na agenda do responsável certo é **item a validar na plataforma**.
- **Rodízio (`change-attendant-action`) não pula férias.** As opções são `onlyOnline: true` (só quem está online) ou pedir ao Claude para tirar a pessoa do rodízio com `flow_update` e devolver na volta. Combine isso com o gestor.
- Cada `create-business-action` grava um novo `businessId` na sessão; as ações seguintes passam a agir sobre o negócio novo. Ordene de acordo.
- Integrações sem bloco nativo (ex.: assinatura eletrônica, ERP) via webhook exigem casar o registro (e-mail/telefone ↔ lead). Proponha como fase 2.

### Verificados na implementação da corretora de seguros (27/11/2026)
- **Pergunta que grava direto no campo do lead:** em `text-input-message`, use `"parameter": "additional-field[Nome exato do campo]"`. O servidor valida o nome (campo inexistente ou nome livre como `"placa"` dá "Parameter service for parameter … was not implemented"). Assim o robô preenche o CRM sozinho; crie antes um campo por pergunta.
- **Modelo da Meta (`whatsapp-send-template-message`) pode ser criado vazio** (`"template": {}`). A pessoa escolhe o modelo aprovado no editor. Padrão: `conversation-window-is-open-condition` (24h) → verdadeiro: `send-text-message`; falso: bloco de modelo.
- **`lead-birthday-trigger` exige "horário de execução"**, opção que não aparece no `flow_block_details`. As tentativas `executionTime`, `time`, `hour`, `startTime` e `executionHour` falharam. **Crie essa automação no editor** e entregue o texto pronto. O aniversário usa a **data de nascimento nativa** do contato, não um campo adicional.
- **Mover a etapa quando o vendedor responde:** `message-sended-trigger` (na conexão) → `lead-has-business-on-stage-condition` (Novo contato) → `move-business-action` (Em atendimento). Mensagens do robô também disparam o gatilho: envie as mensagens automáticas **antes** de criar o negócio. Junto com "sem resposta em X min → próximo da roleta", resolve SLA e "time não preenche".
- **Valor do negócio para relatório:** `business_add_product` com `price` (sobrescreve o preço 0 do produto). Útil quando o preço muda a cada venda (ex.: prêmio de seguro).
- Respostas de botão (`buttons[].nextBlockId`) levam a ramos diferentes; dá para montar entrada por tipo de produto → tag → perguntas → negócio → roleta do setor numa automação só.

### Agente de IA (verificado em 27/11/2026)
- **O agente é criado na plataforma**, no módulo de Agentes de IA, e consome créditos da **Crazy AI**. O MCP não cria agentes. Se o `flow_block_catalog` não lista blocos `ai`, provavelmente a Crazy AI não está ativa: confirme com a pessoa.
- **O que o MCP faz:** as **ferramentas** do agente, que são automações com `mcp-server-tool-trigger`. Opções: `name` (snake_case), `description` (quando usar: é o que o agente lê), `parameters` como **lista de objetos** `{name, type, description, required}` (formato aceito e salvo), `includeLeadId`/`includeConversationId`, `datasourceName`. Leitura dos parâmetros: `{rótulo|[datasourceName]parametro}`; em condições, `"parameter": "[datasourceName]parametro"` (a validar em execução). Terminar com `set-tool-result-action` (`body` = o que o agente deve saber/fazer depois).
- **A fala de passagem sai da ferramenta** (bloco de Mensagem antes da transferência), porque a resposta do agente depois de uma ferramenta que o tira da conversa é descartada. O `body` do resultado diz "não envie outra mensagem".
- **Kit mínimo para primeiro atendimento:** encaminhar_cotacao (cria negócio + tag + roleta), encaminhar_sinistro (urgente), encaminhar_posvenda, falar_com_humano, registrar_nao_perturbe. Mais: instruções (persona, objetivo, roteiro de perguntas uma por vez, "nunca faça"), base de conhecimento, **follow-up do agente desligado** e roteiro de teste. Exemplo completo no kit da corretora (modelo "Corretora de seguros").
- Depois que o agente existir (ele aparece como atendente), a automação de entrada passa a usar Ações → Transferir atendente da conversa (agente) → Invocar Agente → Mensagem `[fonte]text`, ou só a transferência, se o agente deve responder a partir da próxima mensagem. Detalhes na skill `datacrazy-automacoes` (KB-18).

### Receitas B2B (testadas na validação)
| Nome | Gatilho | Passos |
|---|---|---|
| SLA de 1º contato | `business-created-trigger` (1ª etapa) | `current-time-interval-condition` → `hours-delay` 1 → ainda na etapa? → notifica SDR → +1h → notifica gestor |
| Indicação x rodízio | `business-entered-trigger` (Reunião agendada) | `field-is-equal-condition` (origem = Indicação) → `add-attendant-on-business-action` (dono) / senão `change-attendant-action` (closers) |
| Proposta parada | `business-entered-trigger` (Diagnóstico feito) | `hours-delay` 48 → ainda na etapa? → notificação |
| Follow-up humano | `business-entered-trigger` (Proposta enviada) | 3 × `create-activity-action` (`daysAfter` 2/5/10) com texto sugerido na descrição. **Nunca** marca perda sozinha |
| Ganho → CS | `business-won-trigger` (funil) | se "Quem indicou" tem valor → tarefa de agradecimento; tarefas de pedido de indicação (90 d) e renovação (150/330 d) → `create-business-action` em Onboarding |
| Kickoff atrasado | `business-created-trigger` (Kickoff) | tarefa → `days-delay` 7 → ainda em Kickoff? → alerta |
| Renovação | `business-entered-trigger` (Em operação) | série de reuniões mensais → negócio em Contas ativas → `days-delay` 150 → move para Renovação → 30 d → ainda lá? → alerta |
| Upsell | `manually-business-trigger` | `create-business-action` no funil comercial |
| Prospecção → Vendas | `business-entered-trigger` (Qualificado) | `create-business-action` em Vendas |

## Cuidados
- **Fuso horário:** blocos de tempo (`until-date-delay`, `time-interval-delay`, `current-time-interval-condition`) usam **UTC** por padrão. Defina sempre `timezone: "America/Sao_Paulo"` (ou o fuso da empresa).
- **Fora do horário:** use dois textos, um para a noite ("amanhã cedo") e outro para o fim de semana ("na segunda pela manhã"), separados por `current-time-interval-condition`.
- **`send-notification-action` só notifica atendentes dentro do CRM** (`attendantsIds`). Para alertar o dono fora do CRM, ele precisa ser atendente e ter as notificações ligadas, ou use um bloco API/webhook para outra ferramenta. Confirme com `flow_block_details`.
- Toda automação de marketing (follow-up, recompra, aniversário, reativação) precisa checar as tags de bloqueio (ex.: "não perturbe", "em tratativa" para quem tem reclamação aberta).
- WhatsApp Cloud: fora da janela de 24h só template aprovado (escolhido no editor).
- Toda mensagem automática de reengajamento deve checar a tag "não perturbe".
- Evite loops: um fluxo que move negócio para a etapa que dispara a si mesmo.
- Mudanças em automação existente: `flow_get` → mostrar o que muda → `flow_update`.
- Para fluxos complexos (IA, JavaScript, API, randomizador), use também a skill `datacrazy-automacoes` se disponível.
