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

### App do Claude (claude.ai no navegador ou app desktop)

Funciona nos planos Free, Pro, Max, Team e Enterprise do Claude. A skill é enviada uma vez por conta.

**1. Ligue a execução de código (uma vez só)**
- Vá em **Settings → Capabilities** (Configurações → Capacidades).
- Ative **Code execution and file creation**. No layout novo, o nome é **Create and edit files**.
- Em conta **Team ou Enterprise**: se a opção não aparecer, peça ao administrador para liberar *Code execution* e *Skills* em **Organization settings → Plugins & skills**.

**2. Baixe o `.zip` da skill**
- Abra a página de [Releases](https://github.com/crm-datacrazy-io/skills/releases/latest) e baixe o `.zip` da skill que você quer (ex.: `datacrazy-implementacao.zip`).
- **Não descompacte.** O arquivo vai do jeito que baixou.
- **Não use** o botão verde *Code → Download ZIP* do GitHub. Ele baixa o repositório inteiro, e o Claude recusa.

**3. Envie para o Claude**
- Abra [claude.ai/customize/skills](https://claude.ai/customize/skills) (menu **Customize → Skills**).
- Clique em **+** → **+ Create skill** → **Upload a skill**.
- Selecione o `.zip` baixado.
- A skill aparece na lista. Confira se a chave ao lado dela está **ligada**.

**4. Conecte o Datacrazy**
- Ligue o conector MCP do Datacrazy na conta do Claude (exige plano Datacrazy Essential, Pro ou Business).

**5. Teste**
- Abra uma conversa nova e peça, por exemplo: *"Acabei de assinar o Datacrazy e quero implementar tudo pelo Claude."*
- O Claude deve avisar que está usando a skill.

**Atualizar para uma versão nova:** em Customize → Skills, abra a skill → **...** → **Delete**. Depois envie o `.zip` novo (passo 3). No app a skill não se atualiza sozinha.

**Usa também o Claude Code?** As skills ligadas no app aparecem sozinhas no Claude Code quando você entra com a mesma conta.

> Os nomes dos menus estão em inglês, como na central de ajuda da Anthropic ([Use skills in Claude](https://support.claude.com/en/articles/12512180-using-skills-in-claude)). Com o Claude em português, os rótulos podem aparecer traduzidos. O link direto do passo 3 funciona em qualquer idioma.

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
