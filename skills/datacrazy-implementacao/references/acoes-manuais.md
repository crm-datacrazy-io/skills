# Ações que dependem da pessoa: condução passo a passo

Algumas coisas o MCP não faz e a pessoa precisa fazer na plataforma ou em sistemas de terceiros (Meta, site). Seu papel é **conduzir como um implantador ao lado dela**, não entregar uma lista e sumir.

## Método (vale para toda ação manual)
1. **Explique o porquê** em uma frase: "Sem conectar o WhatsApp, nenhuma mensagem entra no CRM."
2. **Confira os pré-requisitos** antes de começar (acessos, celular em mãos, login de administrador). Se faltar algo, pare e resolva isso primeiro.
3. **Um passo por mensagem** (no máximo dois, se forem triviais). Termine perguntando "Conseguiu? O que aparece na tela?".
4. **Peça print** quando a pessoa travar ou quando a tela não bater com o que você descreveu. Os nomes dos menus podem mudar com atualizações da plataforma, então guie pelo que ela está vendo e não insista em um caminho decorado.
5. **Verifique pelo MCP** ao terminar. Não confie só no "fiz". Use a ferramenta de verificação indicada em cada guia.
6. **Registre**: marque a pendência como concluída no Registro de Implementação, com o ID do que apareceu.
7. Se algo der errado e não for resolvido em 2 ou 3 tentativas, oriente a pessoa a procurar o suporte do Datacrazy, já com a descrição do problema escrita por você, e siga com outras fases enquanto isso.

Faça as ações manuais **no momento em que destravam a próxima fase**. Por exemplo: conectar o WhatsApp antes das automações de mensagem, cadastrar os atendentes antes da distribuição.

---

## Guia 1 — Conectar WhatsApp
**Por quê:** é por onde a maior parte dos leads chega.
**Antes, pergunte:** é API oficial (WhatsApp Cloud/Meta) ou conexão por QR Code? Qual número? Ele está em uso num celular?

**Primeiro decida: API oficial ou QR Code?** Explique em linguagem simples e recomende:

| | QR Code (app no celular) | API oficial (WhatsApp Cloud) |
|---|---|---|
| Começar | Rápido, no mesmo dia | Exige Gerenciador de Negócios da Meta e verificação; o número sai do app |
| Mensagem fora de 24h | Livre (com risco) | Só com template aprovado |
| Disparo/automação em volume | **Risco de bloqueio do número** | Seguro, dentro das regras |
| Saber de qual anúncio veio o lead (clique para WhatsApp) | Limitado | Recebe a identificação do anúncio (CTWA) |
| Depende do celular ligado | Sim | Não |

Recomende a **API oficial** quando: anuncia com clique para WhatsApp e quer saber qual anúncio vende; tem volume alto; ou vai fazer recompra/reativação em massa. Use **QR Code** para começar rápido e migre depois. Nesse caso, avise que a origem por anúncio fica limitada e que os disparos precisam ser moderados.

**Conexão por QR Code (não oficial)**
1. Tenha em mãos o celular do número, com o WhatsApp (ou WhatsApp Business) aberto e internet estável.
2. No Datacrazy, abra a área de conexões/instâncias (geralmente em Configurações) e escolha adicionar uma nova conexão de WhatsApp.
3. Dê um nome claro (ex.: "WhatsApp Comercial").
4. No celular: WhatsApp → Aparelhos conectados → Conectar um aparelho → leia o QR Code da tela.
5. Espere o status mudar para conectado.
6. Avise: o celular precisa continuar com bateria e internet; desconectar o aparelho no WhatsApp derruba a conexão.

**API oficial (WhatsApp Cloud)**
1. Pré-requisitos: acesso de administrador ao Gerenciador de Negócios da Meta, um número que **não** esteja ativo no aplicativo do WhatsApp (ou disposição para migrá-lo) e dados da empresa para a verificação.
2. No Datacrazy, adicione uma nova conexão do tipo WhatsApp Cloud/API oficial e siga o login com a Meta.
3. Escolha ou crie a conta do WhatsApp Business e o número, e confirme o código por SMS ou ligação.
4. Explique a regra da janela de 24 horas: fora dela, só é possível enviar template aprovado (Guia 6).

**Verificar:** `instance_list` → a conexão aparece com status ativo/conectado. Depois peça para a pessoa mandar um "oi" de outro celular e confira com `conversation_list` se a conversa entrou.

## Guia 2 — Conectar Instagram e Facebook
**Pré-requisitos:** Instagram profissional (comercial ou criador) ligado a uma página do Facebook; a pessoa precisa ser administradora da página.
1. Se a conta ainda não for profissional: no app do Instagram → Configurações → Tipo de conta → mudar para profissional.
2. Ligue o Instagram à página do Facebook (pelo Meta Business Suite ou pela própria página).
3. No Instagram, permita o acesso a mensagens por apps conectados (Configurações de mensagens → Ferramentas conectadas).
4. No Datacrazy, adicione uma conexão de Instagram/Facebook, faça login com a Meta e selecione a página e a conta.
**Verificar:** `instance_list`. Teste mandando uma mensagem no direct.

## Guia 3 — Convidar atendentes (usuários)
1. Tenha a lista do Mapa da Operação: nome, e-mail e função.
2. No Datacrazy, vá à área de usuários/equipe e convide cada pessoa por e-mail, definindo o perfil e as permissões (administrador, gestor ou atendente) conforme o tema 3 (Equipe) da descoberta.
3. Cada pessoa precisa aceitar o convite e criar a senha. Ofereça um texto curto para a pessoa mandar ao time explicando isso.
4. Coloque cada atendente no(s) departamento(s) certo(s).
**Verificar:** `attendant_list` → todos aparecem. Anote os IDs, porque a distribuição de leads depende deles.

## Guia 4 — Horário de atendimento
0. Se já existe um horário (ex.: veio com os exemplos), leia com `working_hour_get`. Os horários vêm como data/hora em **UTC** (ex.: `09:00:00Z` = 06:00 em São Paulo). Converta para o fuso do campo `timezone` antes de mostrar e compare com o horário real. Se estiver errado, conduza a edição na plataforma (o MCP não edita).
1. Tenha os horários do tema 3 em mãos (dias, horas, intervalo, feriados).
2. Na área de horários de atendimento, crie um horário para cada área que tiver horário diferente (ex.: "Comercial seg–sex 8h–18h, sáb 9h–12h").
3. Volte e me avise. **Eu vinculo** o horário ao departamento com `department_update(workingHoursId)`.
**Verificar:** `working_hour_list` / `working_hour_get`, depois `department_get`.

## Guia 5 — Revisar e ativar automações
Faça para **cada** automação criada (todas foram salvas desligadas):
1. Mande o link da área de automações (crm.datacrazy.io/flow), o nome e o grupo da automação.
2. Explique o desenho em português: "começa quando…, depois…, se…, senão…".
3. Peça para a pessoa abrir, conferir os textos e conferir a conexão escolhida nos blocos de mensagem.
4. **Colar as notas de manutenção:** entregue o texto pronto de cada nota (modelo em `automacoes.md`), indicando em qual bloco fica cada uma, e peça para a pessoa adicioná-las no editor. Comece pela nota de abertura, junto ao gatilho. Peça um print para conferir.
5. Se a automação usa template do WhatsApp Cloud, peça para escolher o template no bloco (Guia 6).
6. Peça para ativar uma automação por vez, começando pelas de menor risco (alerta de conexão caída, distribuição) e deixando as que mandam mensagem para o cliente por último.
7. Teste logo depois de ativar (veja o "Teste" de cada receita em `automacoes.md`).
**Verificar:** `flow_list(active=true)`.

## Guia 6 — Templates do WhatsApp (API oficial)
1. Liste os templates necessários a partir do tema 7 (follow-up fora da janela, confirmação, reativação).
2. **Escreva o texto de cada template** para a pessoa: categoria (Marketing ou Utilidade), variáveis como {{1}} e o nome sugerido em minúsculas_com_underline.
3. Conduza a criação no Gerenciador do WhatsApp da Meta (ou pela área de templates do Datacrazy, se houver) e o envio para aprovação.
4. A aprovação pode levar de minutos a horas. Siga com outras fases e volte depois.
5. Com o template aprovado, a pessoa o escolhe no bloco "enviar template" da automação.

## Guia 7 — Formulário de anúncio da Meta (Lead Ads)
1. Pré-requisito: Facebook/Instagram já conectado (Guia 2) e acesso de administrador à página.
2. No Datacrazy, conecte os formulários da página (integração Meta Forms).
3. Eu crio a automação com o gatilho de formulário Meta, que cria o lead e o negócio e manda a primeira mensagem.
4. Teste: use a ferramenta de teste de Lead Ads da Meta ou envie um formulário real.
**Verificar:** `lead_list(createdAtGreaterOrEqual=<agora>)`.

## Guia 8 — Webhook (site, formulário, ERP, outra ferramenta)
1. Eu crio a automação com o gatilho de requisição HTTP (webhook) e explico os campos que ela espera receber.
2. A pessoa ativa a automação e copia a URL do webhook no editor.
3. **Escreva a instrução para o técnico** (ou para quem cuida do site): a URL, o método POST, um exemplo de JSON e quais campos são obrigatórios.
4. Faça um envio de teste e confira se o lead chegou.
**Verificar:** `lead_list` com o dado do teste.

## Guia 9 — Integração com e-commerce (Tray, Yampi)
1. Na área de integrações do Datacrazy, conecte a loja com as credenciais dela (chave/token fornecidos pela plataforma da loja). A pessoa cola a credencial direto na plataforma, **nunca no chat**. Se ela colar no chat, siga "Credencial colada no chat" em `armadilhas-api.md`.
2. Eu crio as automações com o gatilho correspondente (pedido criado, carrinho abandonado etc., conforme `flow_block_details`).
3. Teste com um pedido de teste.

## Guia 10 — Treinar o time
Gere para a pessoa um **guia de 1 página por função**, com base no Mapa da Operação:
- Vendedor: onde ver os próprios negócios, como responder conversas, como mover de etapa, os critérios de cada etapa, como registrar atividade e como marcar ganho/perda com motivo.
- Gestor: como pedir relatórios ao Claude (`operacao.md`) e o que olhar toda semana.
Sugira uma reunião de 30 minutos com o time no dia do go-live.
