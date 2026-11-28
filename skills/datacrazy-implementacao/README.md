# Skill: Implementação Datacrazy via Claude

Transforma o Claude num **implantador do Datacrazy**: ele entende a operação da empresa, monta e aprova o plano com a pessoa, configura o CRM pelo MCP e conduz, passo a passo, o que precisa ser feito na plataforma.

## Pré-requisitos
- Conta Datacrazy nos planos **Essential, Pro ou Business**. O Starter não tem MCP ([datacrazy.io/planos](https://datacrazy.io/planos)).
- **MCP do Datacrazy** conectado ao Claude (conector do Datacrazy).
- Recomendado: um usuário administrador da conta acompanhando a conversa.

## Como instalar
- **App do Claude (claude.ai ou desktop):** baixe `datacrazy-implementacao.zip` em [Releases](https://github.com/crm-datacrazy-io/skills/releases/latest), sem descompactar. Abra [claude.ai/customize/skills](https://claude.ai/customize/skills) → **+** → **+ Create skill** → **Upload a skill** e selecione o `.zip`. Antes disso, ative **Code execution and file creation** em Settings → Capabilities. Passo a passo completo no [README do repositório](../../README.md#app-do-claude-claudeai-no-navegador-ou-app-desktop).
- **Claude Code:** `npx skills add crm-datacrazy-io/skills -g -y --agent claude-code`, ou copie a pasta `datacrazy-implementacao` para `~/.claude/skills/` (uso pessoal) ou em `.claude/skills/` do projeto.

## Como usar
Basta pedir, por exemplo:
- "Acabei de assinar o Datacrazy e quero implementar tudo pelo Claude."
- "Quero revisar a implementação do meu Datacrazy."
- "Monta o funil e as automações do meu escritório no Datacrazy."

## Fluxo (11 fases)
0. Diagnóstico da conta (somente leitura)
1. Onboarding com **uma pergunta por vez**, de múltipla escolha, em 8 temas, que gera o **Mapa da Operação**
2. Decisão sobre a estrutura de exemplo criada pelo nicho
3. Plano de implementação, com checagem de rastreabilidade, para aprovação
4. Canais e equipe (conduzido passo a passo)
5. Estrutura base (departamentos, tags, listas, campos, motivos de perda, produtos)
6. Funis e etapas
7. Automações, com descrição e notas de manutenção
8. Integrações e base de contatos
9. Testes de ponta a ponta
10. Go-live e treinamento
11. Operação contínua

## Garantias de segurança
- Nada é criado antes de o plano ser aprovado.
- Exclusões, envio de mensagens a clientes e alterações em etapas pedem confirmação.
- As automações são criadas **desligadas**; a ativação é feita pela pessoa, uma por vez.
- Itens criados por terceiros nunca são apagados sem perguntar.
- Respeita LGPD e, quando o nicho exige (ex.: advocacia/OAB), regras de publicidade do setor.

## O que o MCP não faz (a skill conduz manualmente)
- Conectar WhatsApp, Instagram e Facebook.
- Convidar usuários e definir permissões.
- Criar e editar horários de atendimento.
- Ativar e excluir automações, e adicionar notas no editor.
- Aprovar templates da Meta e configurar integrações.
- Preencher campos de **empresa** e gravar mais de um valor em campos de múltipla escolha.

## Conteúdo
| Arquivo | Para quê |
|---|---|
| `SKILL.md` | Roteiro principal e regras |
| `references/descoberta.md` | Onboarding: roteiro de perguntas de múltipla escolha |
| `references/mapa-operacao.md` | Modelo do Mapa da Operação |
| `references/exemplos-do-nicho.md` | Como tratar a estrutura de exemplo |
| `references/plano-implementacao.md` | Modelo do plano + checagem de rastreabilidade |
| `references/estrutura-base.md` | Departamentos, tags, campos etc., com comportamentos verificados do MCP |
| `references/funis.md` | Funis e alteração segura de etapas |
| `references/automacoes.md` | Regras, receitas testadas, notas de manutenção, armadilhas do validador |
| `references/exemplo-notas.md` | Exemplo completo de notas de manutenção |
| `references/acoes-manuais.md` | 10 guias passo a passo (WhatsApp, equipe, horários, ativação…) |
| `references/modelos-por-segmento.md` | Modelos: varejo, educação, B2B/agência, saúde/estética, advocacia, imobiliária |
| `references/lgpd-boas-praticas.md` | LGPD e boas práticas de mensagens |
| `references/planos.md` | Limites de cada plano e como planejar dentro deles |
| `references/armadilhas-api.md` | Armadilhas da API (contagem, paginação, lote, credenciais), **a validar** pelo MCP |
| `references/importacao.md` | Importação de base |
| `references/checklist-golive.md` | Checklist de go-live |
| `references/operacao.md` | Rotinas de gestão e relatórios |
| `references/registro-implementacao.md` | Modelo do registro do que foi criado (com IDs) |

## Histórico
Testada em 27/11/2026 em três cenários: estética (B2C), agência de marketing (B2B) e advocacia (implementação completa). Os comportamentos do MCP descobertos nesses testes estão documentados nos arquivos de referência.

Em 27/11/2026 entraram as armadilhas da API levantadas pelo time no `datacrazy-agent-plugin` (`references/armadilhas-api.md`), marcadas como **a validar** pelo MCP.
