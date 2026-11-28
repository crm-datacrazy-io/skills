# Importação de base existente

O MCP cria leads um a um (`lead_create`), então é indicado para bases pequenas (até algumas centenas). Para milhares de registros, recomende o importador de planilha da plataforma e use o Claude para preparar/limpar o arquivo e depois aplicar tags/listas e conferir.

## Passos
1. Receba a planilha/texto e mapeie colunas → campos nativos (nome, telefone, e-mail) e adicionais.
2. Limpe: telefone com DDI (+55…), e-mail minúsculo, nomes com capitalização, remova duplicados.
3. Mostre resumo: total, duplicados removidos, linhas com problema. Confirme.
4. Para cada registro: `lead_list` (search por telefone/e-mail) → se existe, atualizar; se não, `lead_create(name, phone, email, tags)` → `lead_set_additional_field` → `lead_add_list`.
5. Opcional: `business_create` para quem está em negociação, na etapa correta.
6. Faça em lotes (ex.: 50), relatando progresso. Se aparecer erro de limite (429), pause e continue — veja a skill `datacrazy-api` se disponível.
7. Entregue relatório: criados, atualizados, falhas (com motivo).
