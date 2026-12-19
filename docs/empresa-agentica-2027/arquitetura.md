# Uma empresa legível não precisa ser uma empresa transparente

Published: 2026-12-19
Author: Gilmar Pupo
Canonical: https://www.bpstrat.com.br/docs/empresa-agentica-2027/arquitetura.html

---

# Uma empresa legível não precisa ser uma empresa transparente

**Especial de fim de ano · Capítulo 2 de 6 · Arquitetura**
{: .especial-data }

O agente do cliente pode consultar um horário. Quem tem autoridade para reservar a visita e assumir o custo do deslocamento?
{: .especial-deck }

Por [Gilmar Pupo](https://www.gpupo.com/) · BP STRAT · [Índice do especial](/docs/empresa-agentica-2027/)
{: .especial-assinatura }

<figure class="especial-figura" markdown="1">
![Corredor de um antigo cofre bancário, com compartimentos metálicos nos dois lados.](/assets/images/empresa-agentica-2027/cofre-museu-design.jpg){: width="960" height="720" loading="eager" decoding="async"}

<figcaption markdown="span">Antigo cofre do Museu do Design e da Moda, Lisboa. A imagem ilustra o valor de delimitar o acesso. Kent Wang · [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) · imagem redimensionada · [Wikimedia Commons](https://commons.wikimedia.org/wiki/File:Former_bank_vault_of_Museu_do_Design_e_da_Moda_51.jpg).</figcaption>
</figure>

Imagine que uma empresa de manutenção informe que tem um horário livre no sábado. O cliente organiza a parada da fábrica. Chega o sábado e o técnico está em outra cidade. Para a empresa, o cliente tinha feito uma consulta. Para o cliente, a visita estava marcada.

**Disponível** descreve a agenda no momento da consulta. **Reservado** indica que a empresa assumiu um compromisso. Se um agente de IA intermediar a conversa, como ele vai saber qual das duas respostas recebeu?

Quando contrato um serviço, quero clareza sobre preço, prazo, condições e responsabilidade pela entrega. Posso receber tudo isso sem conhecer a escala dos técnicos, a margem do fornecedor ou a lista dos outros clientes. É essa distinção que eu levaria para o desenho do sistema.

## O que a empresa promete em cada etapa?

Antes de contratar uma integração, eu pediria à equipe comercial e a quem monta a escala que descrevessem o atendimento em três etapas.

1. **Consulta.** A empresa informa se atende aquele modelo de compressor na cidade do cliente. Se indicar horários livres, informa também quando verificou a disponibilidade.
2. **Orçamento.** A equipe calcula o preço, inclui o deslocamento e informa até quando a proposta vale. Se houver uma reserva provisória, o cliente precisa saber quando ela expira.
3. **Confirmação.** O sistema verifica quem pode aceitar a proposta, confere preço e horário e registra a visita. O cliente recebe um número de reserva que pode consultar depois.

Uma fabricante de componentes pode fazer algo parecido. O cliente envia as dimensões da peça e recebe uma lista de produtos compatíveis, com prazo estimado. A fabricante consulta estoque e regras de engenharia internamente. Ela decide quais informações o cliente precisa receber para escolher a peça.

## Como isso aparece no sistema?

A figura mostra um caminho possível para a solicitação de uma visita. As setas representam o pedido e a resposta em cada etapa.

```mermaid
flowchart TD
    cliente["Agente do cliente<br/>Consulta horários e solicita uma visita"] <--> externa["Canal de atendimento<br/>Exibe a oferta e recebe o pedido"]
    externa <--> fronteira["Controles da empresa<br/>Verificam identidade, permissão e condições"]
    fronteira <--> interno["Sistemas internos<br/>Consultam a escala e registram a reserva"]
```

A empresa pode mudar a forma de distribuir as visitas entre os técnicos. Para o cliente, a reserva de sábado continua valendo. Essa liberdade de reorganizar o trabalho por dentro é uma das vantagens de definir com precisão o que cada resposta significa.

## Quem autoriza uma ação?

Em [Dar ferramentas à IA não é dar autorização](https://www.gpupo.com/posts/dar-ferramentas-a-ia-nao-e-dar-autorizacao/), discuti a diferença entre o agente conseguir pedir uma operação e o sistema ter permissão para executá-la. No exemplo da fábrica, quem pesquisa fornecedores pode ter autorização para pedir preços, enquanto só o gerente pode aprovar a despesa.

O que acontece se o gerente aprovar a visita de sábado e, entre a aprovação e a reserva, o horário ficar indisponível? Eu esperaria que o sistema informasse o ocorrido e apresentasse novas opções. A autorização para sábado vale para as condições que o gerente aceitou. Trocar a visita para segunda, com a fábrica em produção, exige outra decisão.

Também evitaria pedir confirmação a cada consulta. Em [O teatro da segurança na era dos agentes de IA](https://www.gpupo.com/posts/o-teatro-da-seguranca-na-era-dos-agentes-de-ia/), escrevi sobre o risco de transformar a aprovação em hábito. Na hora de assumir um compromisso, quero que a pessoa veja o que está aprovando, quanto vai pagar e em que data.

## Quanto vale integrar?

Uma página pública pode explicar quais equipamentos a empresa atende. Para consultar a agenda em tempo real, talvez seja preciso conectar dois sistemas por uma API, uma interface que permite a troca de dados entre eles.

Se a equipe técnica sugerir um protocolo, eu perguntaria qual parte do atendimento ele resolve. O [MCP](https://modelcontextprotocol.io/docs/getting-started/intro) conecta aplicações de IA a dados e ferramentas. O [Universal Commerce Protocol](https://developers.googleblog.com/under-the-hood-universal-commerce-protocol-ucp/) trata de operações de comércio. O [Agent2Agent Protocol](https://a2a-protocol.org/) permite que agentes de sistemas diferentes trabalhem juntos. A escolha depende também do que o canal usado pelos clientes aceita.

Antes de colocar a reserva em operação, eu pediria uma demonstração com dois clientes tentando marcar o último horário de sábado. Quem conseguiu a vaga? Que resposta o outro recebeu? Onde a equipe confere o resultado?

Um concorrente pode reproduzir a tela de agendamento. Quanto trabalho teria para cumprir as mesmas promessas?

---

[← 1. Mercado](/docs/empresa-agentica-2027/mercado.html) · [3. Competitividade →](/docs/empresa-agentica-2027/competitividade.html)
