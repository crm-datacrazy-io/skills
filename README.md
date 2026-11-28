# Skills Datacrazy

Skills do Claude para quem usa o **CRM Datacrazy**. Cada skill ensina o Claude a fazer um trabalho no Datacrazy, como implantação, automações e rotina de gestão, usando o **conector MCP do Datacrazy**.

| Skill | Para quem | O que faz |
| --- | --- | --- |
| [datacrazy-implementacao](skills/datacrazy-implementacao) | Clientes e implantadores | Implementação completa da operação comercial em 11 fases: diagnóstico, onboarding, plano, estrutura, funis, automações, testes, go-live e operação contínua. |
| [datacrazy-automacoes](skills/datacrazy-automacoes) | Quem monta automações | Construir, revisar, depurar e documentar automações (fluxos) do editor do Datacrazy, com validador de JSON e organizador de layout. Autor: Marcos Miranda. |
| [datacrazy-api](skills/datacrazy-api) | Quem integra com o CRM | Consumir a API REST e o MCP do Datacrazy sem estourar limite, sem perder registro na paginação e sem gastar requisição à toa. Inclui as rotas de agentes de IA. Autor: Marcos Miranda ([licença MIT](skills/datacrazy-api/LICENSE)). |

## Pré-requisitos
- Conta Datacrazy nos planos **Essential, Pro ou Business**. O **MCP Server não está disponível no Starter** ([datacrazy.io/planos](https://datacrazy.io/planos)).
- Conector MCP do Datacrazy ligado no Claude.

| Plano | MCP | Requisições/min no MCP |
| --- | --- | --- |
| Starter | ❌ | — |
| Essential | ✅ | 15 |
| Pro | ✅ | 30 |
| Business | ✅ | 30 |

Os limites de cada plano (funis, etapas, automações, conexões, usuários, leads) ficam em [`planos.md`](skills/datacrazy-implementacao/references/planos.md), conferidos em 28/11/2026.

## Instalar

### Claude Code
```bash
npx skills add crm-datacrazy-io/skills -g -y --agent claude-code
```
A instalação é no usuário (`~/.claude/skills/`). Para atualizar: `npx skills update -g`.

Sem o `npx skills`, copie a pasta da skill:
```bash
git clone https://github.com/crm-datacrazy-io/skills.git
cp -R skills/skills/datacrazy-implementacao ~/.claude/skills/
```

### Claude.ai / app desktop
1. Baixe o `.zip` da skill em [Releases](https://github.com/crm-datacrazy-io/skills/releases).
2. Configurações → Capacidades → Skills → **Enviar skill** → selecione o `.zip`.

## Estrutura
```
skills/<nome-da-skill>/
  SKILL.md        instruções principais (frontmatter name + description)
  README.md       documentação para humanos
  references/     material de apoio, carregado sob demanda
scripts/empacotar.ps1   gera dist/<skill>.zip para os Releases
```

## Nova skill
Veja [CONTRIBUTING.md](CONTRIBUTING.md).

## Aviso
Revise sempre o que o Claude propõe antes de aprovar mudanças na sua conta. As skills pedem confirmação antes de exclusões, envio de mensagens e alterações sensíveis.

## Licença
[Apache-2.0](LICENSE). A licença não concede uso do nome nem da marca Datacrazy.
