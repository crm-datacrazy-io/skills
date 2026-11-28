# Modelos por segmento

Pontos de partida. Sempre adapte às respostas da descoberta e diga o que foi suposto.

## Base comum (vale para quase todos)
- **Tags:** `origem: whatsapp`, `origem: instagram`, `origem: anúncio`, `origem: indicação`, `origem: site`, `cliente`, `ex-cliente`, `quente`, `frio`, `não perturbe`, `teste`
- **Motivos de perda:** Preço, Sem retorno/parou de responder, Comprou com concorrente, Sem perfil/não qualificado, Sem orçamento no momento, Adiou a decisão, Outro (justificativa obrigatória)
- **Tipos de atividade:** Ligação, Reunião, Follow-up WhatsApp, Enviar proposta, E-mail
- **Listas:** Base importada, Clientes ativos, Reativação

## Varejo / E-commerce
- Funil **Vendas**: Novo contato → Atendimento → Orçamento enviado → Aguardando pagamento → Pedido fechado
- Funil **Pós-venda**: Pedido confirmado → Enviado → Entregue → Avaliação
- Campos lead: Cidade (string), Interesse (options), Data de aniversário (date)
- Campos negócio: Forma de pagamento (options: Pix, Cartão, Boleto), Código de rastreio (string)
- Automações: boas-vindas + fora do horário; carrinho/orçamento sem resposta 24h; pós-venda pedindo avaliação; aniversário; lead sem comprar há X dias (reativação). Integrações: gatilhos `tray-trigger` / `yampi-trigger` se usar.

## Educação / Infoproduto
- Funil **Matrículas**: Lead novo → Qualificação → Apresentação/Aula experimental → Proposta → Matrícula feita
- Funil **Alunos**: Onboarding → Ativo → Renovação
- Campos lead: Curso de interesse (options), Turma/Período (options), Como conheceu (options)
- Campos negócio: Turma (string), Valor da matrícula (currency), Forma de pagamento (options)
- Automações: resposta imediata a lead de anúncio (Meta Form); lembrete da aula experimental; follow-up D+1/D+3; boas-vindas ao aluno quando ganho.

## Serviços B2B / Agência / SaaS
- Funil **Comercial**: Lead → Qualificado (MQL) → Reunião agendada → Diagnóstico feito → Proposta enviada → Negociação → Fechado
- Funil **Implantação/CS**: Kickoff → Em implantação → Go-live → Acompanhamento
- Campos empresa: CNPJ, Segmento (options), Nº de funcionários (options)
- Campos negócio: Valor mensal (currency), Duração do contrato (number), Data prevista de fechamento (date), Decisor (string)
- Atividades extra: Demo, Diagnóstico
- Automações: distribuição em rodízio; tarefa de follow-up ao entrar em "Proposta enviada"; aviso ao CS quando ganho; reunião sem atividade há X dias.
- **Outbound:** funil separado "Prospecção" (Respondeu → Conversa ativa → Qualificado), só para quem respondeu. Os contatos frios ficam numa **lista**, fora do funil. Ao chegar em "Qualificado", a automação abre o negócio no funil de Vendas.
- **Pós-venda recorrente:** funis "Onboarding" (Kickoff → Acessos → Planejamento → Em operação) e "Contas ativas" (Ativo → Em risco → Renovação → Renovado), com reuniões mensais em série, renovação no 5º mês e upsell por gatilho manual.
- **Dados:** em B2B, prefira campos de **negócio** a campos de empresa (o MCP não preenche empresa). BANT como campos visíveis do negócio; "Tipo de receita" (Recorrente/Projeto) e SKU com prefixo REC-/PROJ- para separar receita recorrente de projetos.
- Cliente B2B costuma rejeitar robô: follow-up de proposta como **tarefa com texto sugerido**, não como mensagem automática.

## Saúde / Clínica / Estética
- Funil **Agendamentos**: Novo contato → Triagem → Avaliação agendada → Compareceu → Tratamento fechado
- Funil **Retorno**: Em tratamento → Retorno agendado → Concluído
- Campos lead: Procedimento de interesse (options), Convênio (options), Data de nascimento (date)
- Automações: confirmação de consulta (dia anterior); falta → reagendar; retorno após N dias; aniversário.
- Atenção a dado sensível de saúde (LGPD): colete só o necessário.

## Advocacia (implementado e testado em 27/11/2026)
- **Funil Captação de Clientes:** Novo contato → Triagem → Consulta agendada → Consulta realizada → Proposta de honorários → Negociação. **Ganho = contrato de honorários assinado.**
- **Funis de pós-contratação:**
  - Onboarding do Cliente: Contrato assinado → Documentos pendentes → Documentos completos → Caso aberto. O processo em si vive no sistema jurídico; guarde o nº do processo/pasta no negócio.
  - Consultivo Empresarial (recorrente): Ativo → Em risco → Renovação → Renovado.
- **Campos de triagem:**
  - no lead: área do direito, cidade/UF, como conheceu, quem indicou;
  - no negócio: resumo do caso, **prazo fatal/prescrição**, **conflito de interesse verificado**, advogado responsável.
  - Tudo que descreve o caso com `isPublic: false` (sigilo profissional).
- **Honorários:** tipo (fixo, êxito, fixo + êxito, mensal), valor fixo, % de êxito, valor estimado da causa. Produtos de êxito com preço 0.
- **Motivos de perda:** honorários acima do orçamento, sem viabilidade*, outro escritório, sem retorno, fora da área, conflito de interesse*, desistiu, outro*.
- **Automações:** entrada pelo chat/WhatsApp com resposta sóbria; SLA de triagem; tag "urgente: prazo" → alerta imediato ao jurídico; consulta agendada → tarefa de conflito de interesse + orientação de documentos; proposta em 48h + follow-up humano; ganho → onboarding com cobrança de documentos; renovação do consultivo.
- **Ética (OAB, Código de Ética e Provimento 205/2021):** mensagem automática só informativa (sem preço, sem promessa de resultado, sem orientação jurídica); nada de captação ativa em massa; follow-up de proposta sempre humano; os textos precisam ser validados por um sócio.

## Corretora de seguros (implementado em 27/11/2026)
- **Funil Vendas de Seguros:** Novo contato → Em atendimento → Coletando dados → Cotação enviada → Negociação. **Ganho = proposta assinada.**
- **Funil Pós-venda:** Emissão da apólice → Vistoria (auto) → Ativo → Renovação.
- **Setores por ramo** (Auto, Vida, Saúde) como departamentos, com roleta em cada um, mais Central e Pós-venda.
- **Entrada:** botões Auto/Vida/Saúde → tag → 2 ou 3 perguntas gravadas direto em campos (auto: placa, CEP de pernoite; vida: nascimento, profissão, cobertura; saúde: pessoas, idades, cidade) → negócio → roleta do setor.
- **Campos:** tipo de seguro, vencimento do seguro atual (oportunidade), quem indicou; no negócio: seguradora escolhida (opções), valor do prêmio, nº da apólice, fim da vigência.
- **Produtos** sem preço (Auto, Vida, Saúde); o prêmio entra como preço do produto em cada negócio.
- **Perdas:** preço, sumiu, não aprovado pela seguradora*.
- **Bloqueios de mensagem:** não perturbe, sinistro em andamento, reclamação aberta.
- **Automações:** entrada/roleta, vendedor respondeu → Em atendimento, sem resposta em 15 min → próximo da roleta, acompanhamento da cotação (1/3/7 dias com modelo Meta fora da janela), proposta assinada → parabéns + pós-venda, vistoria + indicação (30d) + outro seguro (60d), renovação 335 dias após "Ativo", aniversário (no editor), alerta de conexão.

## Imobiliária
- Funil **Compra/Locação**: Novo lead → Qualificação → Visita agendada → Visita realizada → Proposta → Documentação → Fechado
- Campos lead: Finalidade (options: Compra, Locação), Faixa de valor (options), Bairros de interesse (string), Financiamento (options)
- Campos negócio: Código do imóvel (string), Valor do imóvel (currency)
- Atividades extra: Visita
- Automações: distribuição por corretor; lembrete de visita; follow-up pós-visita.
