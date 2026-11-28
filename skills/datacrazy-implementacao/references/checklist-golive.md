# Checklist de go-live

Verifique com as ferramentas de listagem e mostre ✅ / ⚠️ / ❌ com o que falta.

## Canais e equipe
- [ ] Pelo menos uma instância ativa e conectada (`instance_list isActive=true`)
- [ ] Todos os atendentes do plano cadastrados (`attendant_list`)
- [ ] Departamento principal definido e com horário vinculado (`department_list`, `working_hour_list`)

## Estrutura
- [ ] Funis e etapas conforme o plano (`pipeline_list`, `pipeline_stage_list`)
- [ ] Tags, listas, campos adicionais, tipos de atividade, motivos de perda, produtos — conferir contra o plano

## Automações
- [ ] Todas criadas (`flow_list`) e revisadas pela pessoa
- [ ] Notas de manutenção coladas no editor em todas as automações (nota de abertura + condições, esperas e dependências), conferidas por print
- [ ] Ativadas no editor (perguntar à pessoa)
- [ ] Teste real: mandar mensagem de um celular de teste para o WhatsApp conectado e conferir lead + negócio + resposta automática (`conversation_list`, `conversation_messages_list`, `lead_list_businesses`)

## Fluxo de teste ponta a ponta
- [ ] Lead teste criado → negócio na 1ª etapa → produto adicionado → movido entre etapas → atividade criada e concluída → ganho
- [ ] Segundo teste → perdido com motivo
- [ ] Dados de teste apagados (com confirmação) ou mantidos com tag "teste"

## Time
- [ ] Vendedores sabem: onde ver seus negócios, como mover etapa, registrar atividade, marcar ganho/perda com motivo
- [ ] Gestor sabe pedir os relatórios do `operacao.md`
