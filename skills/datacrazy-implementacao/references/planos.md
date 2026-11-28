# Planos do Datacrazy e limites

Fonte: https://datacrazy.io/planos, lida em 28/11/2026. Os planos mudam: na dúvida, confira a página e atualize este arquivo com a data. Preços não ficam aqui; mande a pessoa para a página.

## Requisito para usar esta skill
**O MCP Server só existe nos planos Essential, Pro e Business.** No Starter não há MCP nem API REST.
- Se o conector MCP responde, a conta é Essential ou superior.
- Se a pessoa está no Starter: explique que a implementação pelo Claude exige upgrade para Essential ou superior. Sem upgrade, dá para usar a skill só como guia (o Claude orienta e a pessoa configura na plataforma), sem criar nada pelo MCP.

## Limites por plano

| Recurso | Starter | Essential | Pro | Business |
|---|---|---|---|---|
| **MCP Server** | ❌ | ✅ | ✅ | ✅ |
| **Requisições/min no MCP** | — | **15** | **30** | **30** |
| API REST | ❌ | ✅ | ✅ | ✅ |
| Requisições/min na API REST | — | 30 | 60 | 60 |
| Requisições/min em webhook | 60 | 60 | 120 | 120 |
| Funis (pipelines) | até 5 | até 20 | ilimitados | ilimitados |
| Etapas por funil | até 8 | até 15 | até 25 | até 25 |
| Leads | até 5 mil | até 100 mil | até 500 mil | ilimitados |
| Membros da empresa (usuários) | até 4 | até 15 | até 40 | ilimitados |
| Automações | 8 | 20 | 80 | ilimitadas |
| Conexões no multiatendimento (WhatsApp, Instagram etc.) | até 3 | até 10 | até 50 | ilimitadas |
| Integrações via webhook | 3 | 15 | 80 | ilimitadas |
| Dashboards de negócios dos funis | ❌ | ✅ | ✅ | ✅ |
| Tokens da Crazy IA por mês | 1 milhão | 1 milhão | 1 milhão | 100 milhões |

Gestão de negócios e produtos está em todos os planos. A página não informa armazenamento, suporte, implantação nem limite de disparos.

## Como usar na implementação
1. **Fase 0:** descubra o plano. Se a pessoa não souber, pergunte com múltipla escolha (Essential / Pro / Business / Não sei); com "Não sei", oriente onde ver na plataforma e siga com os limites do **Essential**, o mais restritivo com MCP. Anote o plano no Registro.
2. **Fase 0 — inventário contra o limite:** compare o que já existe (funis, automações, conexões, atendentes) com o teto do plano. Os itens de exemplo do nicho também ocupam vaga: apagar exemplos pode liberar espaço (Fase 2).
3. **Fase 1 e Fase 3 — plano dentro do teto:** some os funis, as etapas por funil, as automações, as conexões, os usuários e os webhooks do Mapa. Se algo passar do limite, mostre isso antes da aprovação e ofereça: A) simplificar (juntar funis, juntar automações), B) priorizar o que entra agora, C) fazer upgrade. Nunca descubra o limite com um erro na hora de criar.
4. **Fase 5 a 8 — ritmo das chamadas:** o teto do MCP é de 15 req/min no Essential e 30 no Pro e no Business. Antes de um lote, estime o tempo (ex.: 60 tags no Essential ≈ 4 min) e avise. Se vier erro de limite (429), pause cerca de 1 minuto e continue de onde parou.
5. **Importação:** confira se a base cabe no limite de leads do plano antes de começar.
6. **Fase 11:** dashboards de negócios dos funis existem do Essential em diante. São a opção nativa para o gestor "abrir e ver" os números.
