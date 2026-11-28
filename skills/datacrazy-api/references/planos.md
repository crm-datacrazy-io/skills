# Planos do Datacrazy e limites

Fonte: https://datacrazy.io/planos, lida em 28/11/2026. Os planos mudam: na dúvida, confira a página e atualize este arquivo com a data. Preços não ficam aqui; mande a pessoa para a página.

## Acesso por plano

| Recurso | Starter | Essential | Pro | Business |
|---|---|---|---|---|
| **API REST** | ❌ | ✅ | ✅ | ✅ |
| **Requisições/min na API REST** (página de planos) | — | **30** | **60** | **60** |
| **MCP Server** | ❌ | ✅ | ✅ | ✅ |
| **Requisições/min no MCP** | — | **15** | **30** | **30** |
| Requisições/min em webhook | 60 | 60 | 120 | 120 |
| Leads | até 5 mil | até 100 mil | até 500 mil | ilimitados |
| Membros da empresa | até 4 | até 15 | até 40 | ilimitados |
| Funis / etapas por funil | 5 / 8 | 20 / 15 | ilimitados / 25 | ilimitados / 25 |
| Automações | 8 | 20 | 80 | ilimitadas |
| Conexões no multiatendimento | até 3 | até 10 | até 50 | ilimitadas |
| Integrações via webhook | 3 | 15 | 80 | ilimitadas |
| Tokens da Crazy IA por mês | 1 milhão | 1 milhão | 1 milhão | 100 milhões |

## Como usar com esta skill
1. **Starter não tem API REST nem MCP.** Nenhum código desta skill funciona nele: explique que é preciso Essential ou superior.
2. **Descubra o plano antes de dimensionar.** As cotas medidas na seção 2 do `SKILL.md` (60/min na maioria das rotas) vieram de contas reais. A página de planos põe a REST do **Essential em 30/min**. Na dúvida, comece pelo menor valor e deixe o cliente se ajustar pelos cabeçalhos `X-RateLimit-*`, como a seção 2 já manda.
3. **Estimativa de tempo e custo** (sync, ingestão, carga completa): faça a conta com o limite do plano, não só com o da rota.
4. **Volume de leads:** a carga completa cresce com o teto do plano (até 100 mil no Essential, 500 mil no Pro). Use isso para prever quantas páginas e quanto tempo.
