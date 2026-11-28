# Como contribuir

## Criar uma skill nova
1. Crie `skills/<nome-em-kebab-case>/` com prefixo `datacrazy-` (ex.: `datacrazy-relatorios`).
2. `SKILL.md` com frontmatter:
   ```yaml
   ---
   name: datacrazy-relatorios      # igual ao nome da pasta
   description: O que faz e QUANDO usar (gatilhos). É o que o Claude lê para decidir ativar a skill.
   ---
   ```
3. Mantenha o `SKILL.md` enxuto (idealmente < 500 linhas). Detalhes vão em `references/`, citados pelo caminho.
4. Adicione um `README.md` na pasta da skill (para humanos).
5. Adicione uma linha na tabela do `README.md` da raiz e abra um pull request para a `main`.

## Regras
- Toda skill que usa o MCP deixa explícito, no `SKILL.md` e no `README.md`, que o MCP exige plano **Essential, Pro ou Business**. Ela também respeita os limites do plano (funis, etapas, automações, conexões, usuários, leads e requisições/min): inclua uma cópia de `references/planos.md` (cada skill é instalada sozinha) e mantenha a data atualizada.
- **Nunca** inclua tokens, chaves de API, senhas, IDs de contas reais ou dados de clientes. Use exemplos fictícios ("TESTE – Maria").
- Use só nomes de ferramentas reais do MCP do Datacrazy.
- Ações destrutivas ou externas (delete, envio de mensagem, ganho/perda) devem pedir confirmação.
- Teste a skill numa conta de teste antes de abrir o PR e descreva o cenário testado.

## Versões
Ao mudar uma skill, crie um Release novo com o `.zip` (`scripts/empacotar.ps1`) e anote no `README.md` da skill (seção Histórico).
