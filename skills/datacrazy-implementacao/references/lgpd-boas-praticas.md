# LGPD e boas práticas de mensagens

Isto **não é consultoria jurídica**. Seu papel é levantar os riscos durante a implementação, propor práticas seguras e recomendar que a empresa confirme com quem cuida do jurídico dela. Levante estes pontos quando aparecerem na descoberta.

## Base antiga sem consentimento registrado
- Clientes que já compraram podem, em geral, ser contatados sobre assuntos ligados ao relacionamento, mas o ideal é **registrar a origem** (lista "Base antiga – <data>") e **oferecer saída em toda mensagem** ("se não quiser mais receber, é só responder SAIR").
- Não faça disparo em massa para milhares de contatos de uma vez, ainda mais em conexão por QR Code: risco alto de **bloqueio do número**. Vá em lotes pequenos e espaçados, começando pelos contatos mais recentes.
- Toda resposta "sair/parar/não quero" vira a tag "não perturbe" (dá para automatizar com `message-received-trigger` + palavras-chave), e todos os fluxos checam essa tag.

## Dados sensíveis (saúde, por exemplo)
- Colete só o necessário para o atendimento (ex.: alergias relevantes para o procedimento). Use um campo de observação opcional e não peça esses dados em mensagem automática.
- Limite quem preenche e quem vê, conforme as permissões disponíveis na plataforma.

## Imagens de clientes (antes e depois, documentos)
- Envie só para a própria cliente. Para usar em divulgação, só com autorização expressa por escrito.
- Sugira guardar a autorização (ex.: campo "Autoriza uso de imagem": sim/não).

## Na primeira mensagem
- Identifique a empresa e, em fluxos de marketing, ofereça a saída.

## Quando falar disso
- Tema 7 (mensagens), tema 8 (base existente) e na Fase 8 (importação). Seja breve e prático, sem assustar. Registre as decisões no Registro de Implementação.
