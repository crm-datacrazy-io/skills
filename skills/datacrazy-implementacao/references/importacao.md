# Importação de base existente

O MCP cria leads um a um (`lead_create`), então é indicado para bases pequenas (até algumas centenas). Para milhares de registros, recomende o importador de planilha da plataforma e use o Claude para preparar/limpar o arquivo e depois aplicar tags/listas e conferir.

## Passos
1. Receba a planilha/texto e mapeie colunas → campos nativos (nome, telefone, e-mail) e adicionais.
2. Limpe: telefone com DDI (+55…), e-mail minúsculo, nomes com capitalização, remova duplicados.
3. Mostre resumo: total, duplicados removidos, linhas com problema. Confirme.
4. Para cada registro: `lead_list` (search por telefone/e-mail) → se existe, atualizar (tags e listas só com `lead_add_tag` / `lead_add_list`, porque a atualização pode substituir o conjunto: `armadilhas-api.md`, item 5); se não, `lead_create(name, phone, email, tags)` → `lead_set_additional_field` → `lead_add_list`.
5. Opcional: `business_create` para quem está em negociação, na etapa correta.
6. Faça em lotes (ex.: 50), relatando progresso. Antes de começar, estime o tempo pelo limite de chamadas por minuto (`armadilhas-api.md`, item 6, a validar). Se aparecer erro de limite (429), pause e continue — veja a skill `datacrazy-api` se disponível.
7. Entregue relatório: criados, atualizados, falhas (com motivo).
