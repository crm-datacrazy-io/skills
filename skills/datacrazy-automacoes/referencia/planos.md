# Planos do Datacrazy e limites

Fonte: https://datacrazy.io/planos, lida em 28/11/2026. Os planos mudam: na dúvida, confira a página e atualize este arquivo com a data. Preços não ficam aqui; mande a pessoa para a página.

## O que cada caminho desta skill exige

| Caminho | Plano mínimo |
|---|---|
| Gerar o JSON e importar no editor, ou montar o fluxo na tela | qualquer plano (respeitando o limite de automações) |
| Criar ou editar automações pelo **MCP** (`flow_create`, `flow_update`) | **Essential, Pro ou Business**. No Starter não há MCP |
| Bloco API ou JavaScript chamando a **API REST do Datacrazy** (KB-07) | **Essential, Pro ou Business**. No Starter não há API REST |
| Gatilho de webhook | qualquer plano (respeitando o limite de integrações via webhook) |

## Limites por plano

| Recurso | Starter | Essential | Pro | Business |
|---|---|---|---|---|
| **Automações** | **8** | **20** | **80** | ilimitadas |
| MCP Server | ❌ | ✅ | ✅ | ✅ |
| Requisições/min no MCP | — | 15 | 30 | 30 |
| API REST | ❌ | ✅ | ✅ | ✅ |
| Requisições/min na API REST | — | 30 | 60 | 60 |
| Integrações via webhook | 3 | 15 | 80 | ilimitadas |
| Requisições/min em webhook | 60 | 60 | 120 | 120 |
| Funis (pipelines) | até 5 | até 20 | ilimitados | ilimitados |
| Etapas por funil | até 8 | até 15 | até 25 | até 25 |
| Conexões no multiatendimento | até 3 | até 10 | até 50 | ilimitadas |
| Membros da empresa | até 4 | até 15 | até 40 | ilimitados |
| Leads | até 5 mil | até 100 mil | até 500 mil | ilimitados |
| Tokens da Crazy IA por mês (bloco IA) | 1 milhão | 1 milhão | 1 milhão | 100 milhões |

## Como usar
1. **Antes do plano de automações:** pergunte o plano (Starter / Essential / Pro / Business / Não sei). Com "Não sei", oriente onde ver na plataforma e siga com o plano mais restritivo para o caminho escolhido.
2. **Conte as vagas:** automações já existentes + novas ≤ limite do plano. Se passar, ofereça: A) juntar fluxos (um fluxo com Condições no lugar de vários), B) priorizar, C) upgrade. Faça o mesmo com webhooks.
3. **Bloco API chamando o Datacrazy:** no Starter não funciona (sem API REST). Nos outros planos, o teto do plano vale sobre o "60 por minuto por rota" do KB-07: no Essential, a API REST aceita 30/min. Dimensione filtros e esperas por esse número.
4. **Bloco IA:** os tokens da Crazy IA são da conta inteira e renovam todo mês. Fluxo de IA em gatilho de alto volume consome rápido: estime antes.
