# A inteligência artificial do lado de dentro

Published: 2026-12-19
Author: Gilmar Pupo
Canonical: https://www.bpstrat.com.br/docs/empresa-agentica-2027/operacao.html

---

# A inteligência artificial do lado de dentro

**Especial de fim de ano · Capítulo 4 de 6 · Operação**
{: .especial-data }

Uma mensagem de voz pode virar uma ordem de serviço. O que precisa ser conferido antes de a equipe confiar nesse registro?
{: .especial-deck }

Por [Gilmar Pupo](https://www.gpupo.com/) · BP STRAT · [Índice do especial](/docs/empresa-agentica-2027/)
{: .especial-assinatura }

<figure class="especial-figura" markdown="1">
![Centro de controle da NASA com equipes diante de consoles e painéis de monitoramento.](/assets/images/empresa-agentica-2027/controle-apollo-10.jpg){: width="960" height="608" loading="eager" decoding="async"}

<figcaption markdown="span">Sala de controle da missão Apollo 10, Houston, 19 de maio de 1969. Informação, coordenação e responsabilidade em uma operação complexa. NASA, foto S69-34555 · domínio público nos EUA · imagem redimensionada · [Wikimedia Commons](https://commons.wikimedia.org/wiki/File:Apollo_10_Mission_Control.jpg).</figcaption>
</figure>

Imagine que, no fim da visita de sábado, o técnico mande este áudio para a empresa de manutenção.

> Troquei o filtro. A correia está gasta. Preciso voltar com a peça na terça, se o cliente confirmar.

Na segunda-feira, quem abrir a ordem de serviço precisa saber que o técnico trocou o filtro, que a correia ainda precisa de atenção e que a visita de terça depende do cliente. Se o resumo disser “retorno agendado para terça”, uma condição se perdeu pelo caminho.

É por aí que eu começaria a experimentar IA dentro dessa empresa. O técnico já contou quase tudo o que a equipe precisa saber. Quanto trabalho dá para transformar o relato num registro que outra pessoa consiga usar?

## Do áudio à ordem de serviço

Em [A liquidez da informação na era da inteligência artificial](https://www.gpupo.com/posts/a-liquidez-da-informacao-na-era-da-inteligencia-artificial/), propus receber a informação na forma em que ela surge durante o trabalho e organizá-la depois. No exemplo do compressor, um agente poderia transcrever o áudio e preparar um rascunho para o técnico conferir.

Eu esperaria encontrar algo assim na tela.

- **Serviço realizado** — troca do filtro.
- **Observação do técnico** — correia com desgaste.
- **Pendência** — identificar a correia e confirmar a disponibilidade da peça.
- **Retorno sugerido** — terça-feira, sujeito à confirmação do cliente.

Identificar a correia é uma tarefa que acrescentei ao ler o relato. O técnico pode até ter informado o código em uma foto, mas o áudio sozinho deixa essa informação em aberto. Para conferir o rascunho, ele precisa conseguir voltar à mensagem e às fotos da visita.

## O que aprendi classificando documentos

Numa prova de conceito, uma conta em nome de pessoa física foi classificada como pessoal. Depois veio a informação de que a despesa era da empresa. O destino correto passou a ser a pasta da contabilidade.

Contei esse caso em [Da caixa de entrada à pasta certa: um processador de documentos com IA](https://www.gpupo.com/posts/processador-documentos-ia-caixa-entrada-taxonomia/). O modelo propunha uma classificação e o programa limitava as pastas de destino. Ainda assim, foi preciso alguém que conhecia o uso daquela conta para corrigir a escolha.

Na manutenção, eu daria ao agente acesso aos documentos daquela visita e permissão para preparar o rascunho. O técnico confere o serviço realizado. A pessoa que cuida da agenda combina a data com o cliente. A equipe registra a confirmação na ordem de serviço.

É ali que o próximo turno vai procurar a resposta. Se ela ficou apenas na conversa de sábado, alguém vai precisar localizar o técnico para perguntar de novo. Foi esse problema que explorei em [O trabalho do agente precisa sobreviver à conversa](https://www.gpupo.com/posts/o-trabalho-do-agente-precisa-sobreviver-a-conversa/).

## O que a equipe sabe sobre aquela correia?

Suponha que, numa visita anterior, o técnico tenha descoberto que alguém trocou a polia do compressor. Desde então, a correia indicada no catálogo para aquele modelo deixou de servir. Quem fez a visita lembra da troca. Como o colega que vai voltar na terça poderia descobrir isso antes de sair com a peça errada?

Aqui eu experimentaria dois **agentes especializados**. O primeiro prepara o rascunho a partir do relato e das fotos. O segundo recebe o número do equipamento e consulta as ordens anteriores que a equipe autorizou para aquela tarefa. Se encontrar a troca da polia, mostra a data, o trecho do relatório e a foto ao técnico. Se faltar o número do equipamento, pede a identificação antes de sugerir uma peça.

A especialização me interessa porque posso avaliar cada tarefa separadamente. Um agente preservou a condição para o retorno? O outro encontrou o registro da modificação no compressor certo? Nenhum dos dois precisa comprar a correia ou escrever na agenda.

Aos poucos, a empresa pode formar um acervo de **conhecimento proprietário**. Para isso, alguém precisa registrar qual peça serviu, em que equipamento, por que a recomendação anterior falhou e quem conferiu a correção. Eu guardaria esse histórico junto às ordens, num formato que a equipe consiga consultar e levar consigo se mudar de ferramenta.

## Uma microaplicação para preparar a visita

Imagine uma tela que o encarregado abra antes de separar as peças do dia seguinte. À esquerda, a ordem de serviço. À direita, as intervenções que podem mudar a escolha da peça, cada uma com um link para o registro original. Ao conferir a correia, o encarregado pode aceitar a sugestão, corrigi-la ou pedir uma foto da placa.

É o que chamo aqui de **microaplicação**. Ela resolve uma tarefa pequena e aproveita o sistema que a equipe já usa. Talvez uma busca pelo número de série e um aviso de alteração sejam suficientes. Eu só acrescentaria um agente se procurar a informação nos relatos dos técnicos ainda tomasse tempo ou deixasse passar casos importantes.

O agente do cliente poderia consultar o preço da peça e a previsão de retorno. Para responder, a empresa usaria a conclusão que o encarregado aprovou. Os relatos de outros atendimentos, os custos de compra e os critérios de escolha continuariam sob controle da equipe.

## Onde experimentar sem mexer na agenda?

Eu montaria um ambiente de teste com ordens fictícias, um catálogo de exemplo e uma agenda sem conexão com a operação. A equipe poderia experimentar versões da tela e instruções diferentes para os agentes sem enviar mensagens, reservar horários ou fazer compras de verdade.

Começaria com dois compressores do mesmo modelo. Só um deles teve a polia trocada. Depois retiraria o número de série de uma das ordens. Se a ferramenta recomendasse a mesma correia para os dois ou escolhesse um equipamento por conta própria, teríamos um caso concreto para corrigir e repetir a cada mudança.

Antes de usar ordens reais, eu definiria quem pode consultar as gravações, onde elas serão guardadas, por quanto tempo e quem corrige um registro errado.

## Quando a equipe passa a depender da ferramenta

Eu ensaiaria um dia sem a ferramenta. Se a transcrição falhar, o técnico consegue registrar a visita? Se a equipe precisar corrigir várias ordens, consegue descobrir quais passaram pelo agente? São questões de manutenção que voltam assim que alguém passa a depender do programa. [Fazer software ficou fácil. Manter software continua difícil.](https://www.gpupo.com/posts/fazer-software-ficou-facil-manter-software-continua-dificil/)

## Quem vai cuidar da pendência?

Em [Encontrar problemas deixou de ser o problema](https://www.gpupo.com/posts/encontrar-problemas-deixou-de-ser-o-problema/), escrevi sobre a facilidade de produzir mais diagnósticos do que a equipe consegue resolver. Uma lista de correias gastas pode crescer por semanas enquanto cada técnico espera que outra pessoa encomende as peças.

Para avaliar a experiência, eu acompanharia quanto tempo passa entre o fim da visita e a revisão do registro, quantas ordens exigem correção e quantos retornos ficam sem responsável. Contaria também o tempo de quem ouve o áudio outra vez para conferir o rascunho.

Para saber se a empresa ganhou alguma vantagem, eu voltaria a uma pergunta do [capítulo anterior](/docs/empresa-agentica-2027/competitividade.html). Quantas visitas precisaram ser repetidas por falta da peça certa? Compararia equipamentos e serviços semelhantes e descontaria o trabalho de manter os registros em dia. Um concorrente pode copiar a tela. Para obter o mesmo resultado, teria de descobrir também quais exceções procurar e como conferir se a solução funcionou.

Na segunda-feira, eu abriria a ordem de sábado e procuraria o nome de quem ficou de falar com o cliente. Se ainda precisasse perguntar no grupo de mensagens, saberia por onde continuar o trabalho.

---

[← 3. Competitividade](/docs/empresa-agentica-2027/competitividade.html) · [5. Execução →](/docs/empresa-agentica-2027/execucao.html)
