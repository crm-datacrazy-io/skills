# Notas de manutenção — "[TESTE] Checkout parado → recuperação"

> Exemplo de como a skill entrega as notas. O Claude cria a automação e grava a descrição pelo MCP. As notas abaixo a pessoa cola no editor (crm.datacrazy.io/flow), cada uma ao lado do bloco indicado. O mesmo texto fica no Registro de Implementação.

**Onde está:** grupo **TESTE Notas** · status: desligada · ID `<id da automação>`

**Desenho do fluxo**
```
[1 Gatilho: entrou em Checkout] → [2 Espera 2h] → [3 Condição: ainda em Checkout E em aberto?]
                                                        ├─ sim → [4 Tag + tarefa de follow-up]
                                                        └─ não → fim (cliente avançou, comprou ou foi perdido)
```

---

## Nota 1 — ao lado do GATILHO (nota de abertura)
```
📌 CHECKOUT PARADO → RECUPERAÇÃO
Objetivo: não perder a venda de quem parou no checkout.
(Dor: carrinhos esquecidos, sem ninguém entrar em contato.)

Dispara quando: um negócio ENTRA na etapa "Checkout"
do funil "Vendas E-commerce".
⚠️ Negócio CRIADO direto em Checkout não dispara
(isso é outro gatilho: "negócio criado").

Faz: espera 2h → se ainda estiver parado → marca a tag
"Carrinho Abandonado" + cria a tarefa de follow-up para o vendedor.
NÃO faz: não manda mensagem automática ao cliente
e não marca perda.

Dono: gestor comercial
Implantado por: Claude + [nome] em 27/11/2026
Mudou algo? Atualize esta nota e o Registro de Implementação.
```

## Nota 2 — ao lado da ESPERA (2h)
```
⏱️ POR QUE 2 HORAS
Tempo para o cliente terminar sozinho (pagamento, Pix, dúvida rápida).
Menos de 1h = contato cedo demais, parece pressão.
Mais de 6h = o cliente esfria.

Para mudar: edite só este bloco.
A espera é em horas corridas (conta noite e fim de semana).
"Recarregar dados ao retomar" está LIGADO: a condição seguinte
vê a situação atual do negócio, não a de 2h atrás. Não desligue.
```

## Nota 3 — ao lado da CONDIÇÃO
```
🔀 REGRA: SÓ AGE SE O CLIENTE CONTINUA PARADO
As duas condições precisam ser verdadeiras (E):
 1) o negócio ainda está na etapa "Checkout"
 2) o negócio está em aberto (não foi ganho nem perdido)

SIM → segue para tag + tarefa
NÃO → termina sem fazer nada (o cliente avançou, comprou ou desistiu)

⚠️ A VALIDAR na primeira ativação: confirmar que "negócio em aberto"
olha o NEGÓCIO desta automação (o bloco usa dados do lead).
Teste: ganhe um negócio de teste antes das 2h; a tarefa NÃO deve aparecer.
```

## Nota 4 — ao lado da AÇÃO (tag + tarefa)
```
✅ O QUE ACONTECE
• Tag "Carrinho Abandonado" no lead (para relatório e campanhas)
• Tarefa "Recuperar checkout parado" (tipo Follow-up, prioridade alta,
  para hoje), presa ao negócio, com uma mensagem sugerida.
  O vendedor adapta e envia PESSOALMENTE.

🔗 DEPENDE DE (renomear ou apagar QUEBRA este fluxo):
• etapa "Checkout" (funil Vendas E-commerce) – gatilho e condição
• tag "Carrinho Abandonado"
• tipo de atividade "Follow-up"

👤 Responsável pela tarefa: o responsável pelo negócio.
Se o negócio estiver sem responsável, a tarefa fica sem dono:
garanta que a distribuição de leads roda antes deste fluxo.
```

## Nota 5 — COMO TESTAR (pode ficar junto da nota de abertura)
```
🧪 TESTE (5 minutos)
1. Troque a espera para 2 MINUTOS (só durante o teste).
2. Crie um lead "TESTE – Checkout" e um negócio em "Carrinho".
3. Mova o negócio para "Checkout".
4. Depois de 2 min: o lead deve ter a tag "Carrinho Abandonado"
   e a tarefa deve aparecer.
5. Repita, mas marque o negócio como GANHO antes de 2 min:
   nada deve acontecer.
6. VOLTE a espera para 2 HORAS e apague os dados de teste.
```

---

## O que ficou gravado pelo MCP (descrição da automação)
> OBJETIVO: não perder venda de quem parou no checkout (dor: carrinhos esquecidos sem contato). DISPARA: negócio entra na etapa Checkout do funil Vendas E-commerce. FAZ: espera 2h; se o negócio ainda está em Checkout e em aberto, marca a tag Carrinho Abandonado e cria tarefa de Follow-up para o vendedor ligar/escrever em até 1 dia. NÃO FAZ: não manda mensagem automática ao cliente nem marca perda. DEPENDE DE: etapa Checkout, tag Carrinho Abandonado, tipo de atividade Follow-up — renomear/apagar quebra o fluxo. DONO: gestor comercial. Implantado por Claude em 27/11/2026. Notas por bloco no editor e no Registro de Implementação.

✅ Conferido com `flow_get`: a descrição foi salva inteira.
⚠️ O `flow_update` não altera a descrição. Se a automação mudar, a descrição é atualizada **no editor** (a skill entrega o texto novo).
