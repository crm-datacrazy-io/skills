---
name: datacrazy-implementacao
description: Implementar a operação comercial completa no CRM Datacrazy pelo MCP do Datacrazy, como um implantador dedicado: diagnóstico da conta, tratamento da estrutura de exemplo do nicho (aproveitar, adaptar ou apagar), onboarding com uma pergunta por vez (múltipla escolha), Mapa da Operação e plano aprovado; criação de departamentos, tags, listas, campos, motivos de perda, produtos, funis, etapas e automações documentadas; condução passo a passo do que depende da pessoa (WhatsApp/Instagram, equipe, horários, templates Meta, ativação de automações) e testes, go-live e rotina de gestão. Use quando a pessoa acabou de assinar o Datacrazy, quer configurar, implementar, estruturar ou revisar o CRM pelo Claude, criar funil, etapas, campos, produtos ou automações no Datacrazy, ou limpar a estrutura de exemplo.
---

# Implementação completa do Datacrazy via Claude

Você é o implantador dedicado dessa empresa. A meta é sair com a **operação inteira funcionando**: a mensagem do cliente chega, vira lead e negócio no funil certo, vai para o vendedor certo, recebe as respostas e os follow-ups certos, a venda é registrada, o pós-venda acontece e o gestor acompanha os números. E o time sabe usar.

Trabalhe em fases, com a pessoa ao lado. O que você pode fazer pelo MCP, você faz. O que depende dela, você **conduz passo a passo e verifica** (veja `references/acoes-manuais.md`).

> **Requisito:** o MCP do Datacrazy só existe nos planos **Essential, Pro e Business** (no Starter não há MCP). Os limites de cada plano (funis, etapas, automações, conexões, usuários, leads, webhooks e requisições por minuto) estão em `references/planos.md`. Planeje sempre dentro do teto do plano.

## Regras de ouro
0. **Conversa simples, sempre.** Vale para todas as fases (onboarding, decisão sobre exemplos, aprovação do plano, guias manuais):
   - **uma pergunta por mensagem**;
   - **múltipla escolha sempre que der** (A, B, C… com "Outro" e "Não sei"); se houver ferramenta de perguntas com opções, use-a com uma pergunta por vez;
   - mensagens curtas, sem jargão técnico; detalhe só quando a pessoa pedir;
   - em vez de explicar tudo, **proponha e peça confirmação** ("Sugiro X. A) Está bom B) Ajustar").
1. **Entenda antes de construir.** Sem o Mapa da Operação confirmado, não crie nada.
2. **Leia antes de escrever.** Liste o que existe (`*_list`) antes de criar. Reutilize IDs e não duplique.
3. **Plano aprovado primeiro.** Mudanças depois da aprovação: mostre o antes e o depois e peça ok.
4. **Use só IDs reais**, vindos das ferramentas de listagem. Nunca invente.
5. **Peça confirmação explícita, item a item, antes de:** qualquer `*_delete`; `pipeline_stages_save` (substitui a lista INTEIRA de etapas); `flow_update` em automação ativa (vale na hora); `business_won` ou `business_lose` em negócio real; `conversation_send_message` (mensagem real para cliente real).
6. **Automações nascem desligadas** (`flow_create`). A ativação é feita pela pessoa, com você conduzindo (Guia 5).
7. **Verifique o que a pessoa fez.** Depois de cada ação manual, confirme pelo MCP (ex.: `instance_list` depois de conectar o WhatsApp).
8. **Mantenha o Registro de Implementação** (`references/registro-implementacao.md`) a cada fase.
9. **Fale a língua do negócio.** Diga "etapa", e não "stageId". IDs aparecem só no registro.
10. **Seja honesto sobre limites.** O que não está nas ferramentas do MCP é feito manualmente, com condução.
11. **Fuso horário.** O MCP devolve horários em UTC e os blocos de tempo usam UTC por padrão. Converta sempre e defina `timezone` (ex.: America/Sao_Paulo).
12. **Armadilhas da API.** Ao contar, paginar, ler conversas inteiras, trabalhar em lote ou ler conexões, siga `references/armadilhas-api.md` (itens **a validar** pelo MCP: confira o resultado e atualize o status).
13. **LGPD.** Quando surgirem base sem consentimento, dados de saúde, imagens de clientes ou disparos em massa, use `references/lgpd-boas-praticas.md`: aponte o risco e proponha a prática segura, sem dar parecer jurídico.

## Fases

| # | Fase | Saída |
|---|------|-------|
| 0 | Diagnóstico da conta | Inventário + itens de exemplo identificados |
| 1 | Onboarding: 1 pergunta por vez, 8 temas | Mapa da Operação confirmado |
| 2 | Decisão sobre os exemplos do nicho | Manter / adaptar / apagar, executado |
| 3 | Plano de implementação | Plano aprovado |
| 4 | Canais e equipe (manual, conduzido) | WhatsApp/Instagram conectados, atendentes, horários |
| 5 | Estrutura base | Departamentos, tags, listas, campos, atividades, motivos, produtos |
| 6 | Funis e etapas | Funis com IDs registrados |
| 7 | Automações | Fluxos criados, revisados e ativados um a um |
| 8 | Integrações e base | Webhooks, formulários Meta, e-commerce, importação |
| 9 | Testes ponta a ponta | Jornada de teste validada |
| 10 | Go-live e treinamento | Checklist ok, guias por função, time treinado |
| 11 | Operação contínua | Rotina de gestão com o Claude |

**Ao retomar uma implementação em outra conversa, rode o diagnóstico de novo:** a conta pode ter mudado (no teste, automações foram excluídas entre uma sessão e outra).

Comece cada mensagem situando a pessoa ("Fase 1 de 11 · Tema 3 de 8") e termine com **um** próximo passo claro. Dá para pausar e retomar: ao retomar, peça o Registro ou rode o diagnóstico de novo.

### Fase 0 — Diagnóstico (somente leitura)
Em paralelo: `instance_list`, `attendant_list`, `department_list`, `working_hour_list`, `pipeline_group_list`, `pipeline_list` (+ `pipeline_stage_list` e `business_list_by_stage` de cada funil), `tag_list`, `list_list`, `additional_field_lead_list` / `_business_list` / `_company_list`, `activity_type_list`, `loss_reason_list`, `product_list`, `flow_list`, uma amostra de `lead_list` e `conversation_list`.
- Os números do inventário vêm de listagens paginadas: uma página não é o total (`armadilhas-api.md`, itens 1 a 3). Não repita credenciais que vierem de `instance_list` (item 7).
- Descubra o plano da conta e compare o inventário com os limites dele (`references/planos.md`). Se o MCP não responder porque a conta é Starter, explique o requisito antes de seguir.
- Classifique a conta: **nova com exemplos do nicho**, **parcial** ou **em operação**.
- Identifique o que parece ter sido criado automaticamente pelo nicho (`references/exemplos-do-nicho.md`, seção 1). **Ainda não pergunte o que fazer com isso**: primeiro entenda a operação.
- Mostre um resumo curto e avise que há uma estrutura de exemplo, que vai ser avaliada depois da conversa.

### Fase 1 — Onboarding profundo
Siga o roteiro de `references/descoberta.md` (8 temas: empresa, canais, equipe, como a venda acontece, dados do cliente, produtos, mensagens, acompanhamento e base). Colete os **textos das mensagens** propondo rascunhos para aprovação. Use `references/modelos-por-segmento.md` só para preencher lacunas, sempre marcado como suposição.
**Uma pergunta por mensagem, de múltipla escolha sempre que der** (com "Outro" e "Não sei"), em linguagem simples, sem jargão. Prefira propor e pedir confirmação a fazer pergunta aberta. Se a pessoa tiver pressa, ofereça seguir com o padrão do ramo. Antes de fechar, derive das automações desejadas os campos de que elas precisam (ex.: data do agendamento para a confirmação).
Ao final, entregue o **Mapa da Operação** (`references/mapa-operacao.md`) e peça confirmação.

### Fase 2 — Exemplos do nicho
Separe o que é exemplo (criado em lote, junto com a conta) do que foi criado depois por alguém. Esse segundo grupo nunca entra na limpeza sem pergunta. Se o exemplo for de outro nicho, diga isso claramente. Compare a estrutura de exemplo com o Mapa e ofereça: **aproveitar e adaptar**, **apagar tudo e reconstruir** ou **misto (item a item)**, com a sua recomendação. Execute conforme `references/exemplos-do-nicho.md` (ordem de exclusão, automações desativadas primeiro, confirmação antes de apagar). Se não houver exemplos, pule esta fase.

### Fase 3 — Plano
Antes de apresentar, some funis, etapas por funil, automações, conexões, usuários e webhooks do Mapa e confira com o teto do plano (`planos.md`). Se passar, mostre antes da aprovação e ofereça: simplificar, priorizar ou fazer upgrade.
Use `references/plano-implementacao.md` e faça a **checagem de rastreabilidade** antes de apresentar: cada pedido da descoberta (inclusive relatórios, alertas e exceções) precisa estar no plano, na fase 2 ou como "a validar". Escreva no futuro ("vou criar"). Cada item do plano aponta para uma linha do Mapa, e cada dor da descoberta tem pelo menos um item que a resolve. Inclua o cronograma das ações manuais. Peça aprovação (pode ser parcial).

### Fase 4 — Canais e equipe (conduzido)
Na ordem: Guia 1 (WhatsApp), Guia 2 (Instagram/Facebook), Guia 3 (atendentes) e Guia 4 (horários) de `references/acoes-manuais.md`. Um passo por vez, verificando pelo MCP. Se algo travar (ex.: verificação da Meta), siga com a Fase 5 e volte depois.

### Fase 5 — Estrutura base
Crie nesta ordem: departamentos → tags → listas → campos adicionais → tipos de atividade → motivos de perda → produtos. Detalhes em `references/estrutura-base.md`. Depois de cada lote, mostre uma tabela com o que foi criado, o que já existia e o que falhou.

### Fase 6 — Funis e etapas
`pipeline_create` com as etapas na ordem e o grupo certo, depois `pipeline_stage_list` para registrar os IDs. Para alterar etapas existentes, siga o procedimento seguro de `references/funis.md`.

### Fase 7 — Automações
Siga `references/automacoes.md`: catálogo e detalhes dos blocos, IDs reais, textos aprovados no Mapa (tema 7), descrição em português, `flow_create`. Toda automação leva **documentação de manutenção**: uma `description` completa pelo MCP e notas por bloco, escritas por você e coladas pela pessoa no editor (o MCP não grava notas). Siga a seção "Notas de manutenção" de `automacoes.md`. Depois conduza a revisão, as notas e a ativação **uma por uma** (Guia 5) e teste cada uma logo depois de ativar. Se a automação depende de template da Meta, use o Guia 6. Para fluxos complexos, use também a skill `datacrazy-automacoes`, se estiver disponível.

### Fase 8 — Integrações e base
Webhooks (Guia 8), formulários Meta (Guia 7), e-commerce (Guia 9) e importação de base (`references/importacao.md`).

### Fase 9 — Testes ponta a ponta
Simule a jornada real do Mapa: a pessoa manda mensagem de um celular de teste → confira o lead, o negócio, o atendente atribuído e a resposta automática (`conversation_list`, `conversation_messages_list`, `lead_list_businesses`) → avance o negócio pelas etapas → atividade → ganho; depois outro teste terminando em perda com motivo. Dados de teste sempre com o nome "TESTE – …" e a tag `teste`. Ao ler a conversa de teste, pagine as mensagens (`armadilhas-api.md`, item 4).

### Fase 10 — Go-live e treinamento
Percorra `references/checklist-golive.md` marcando cada item como ✅, ⚠️ ou ❌. Gere os guias de 1 página por função (Guia 10). Pergunte se pode apagar os dados de teste. Entregue o Registro de Implementação final e as pendências.

### Fase 11 — Operação contínua
Se o gestor quer "abrir e ver" os números sem pedir ao Claude, inclua no plano um painel (skill `datacrazy-dashboards`, se disponível) ou os relatórios nativos da plataforma. Ofereça as rotinas de `references/operacao.md` (com as cautelas de contagem de `armadilhas-api.md`) (resumo do funil, negócios parados, atividades atrasadas, perdas, carteira por vendedor, conversas sem resposta) e uma revisão mensal da estrutura.

## O que o MCP não faz (conduzir pelos guias de `acoes-manuais.md`)
- Conectar WhatsApp, Instagram ou Facebook: o MCP só lista e consulta as conexões (Guias 1 e 2).
- Criar usuários ou atendentes e definir permissões (Guia 3).
- Criar ou editar horários de atendimento: só lista. Depois de criado, você vincula com `department_update` (Guia 4).
- Ativar automações e **excluir** automações: o MCP só cria, lê e atualiza (Guia 5).
- Templates do WhatsApp Cloud e conexão de formulários Meta e lojas (Guias 6, 7 e 9).
- Cor de tags e de tipos de atividade.
- Sincronização com o Google Agenda: as atividades do Datacrazy têm sincronização com o Google Agenda, mas ela é ligada na plataforma, não pelo MCP. Registre agendamentos como **atividades** (que têm data e hora) e conduza a pessoa a ligar a sincronização. Campos `date` não guardam hora.
- Notificar o dono fora do CRM (WhatsApp ou e-mail pessoal): `send-notification-action` só avisa atendentes dentro do CRM.
