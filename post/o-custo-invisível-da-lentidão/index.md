# Como Medir o Custo da Lentidão em uma Operação de Software

Published: 2025-06-11
Author: Gilmar Pupo
Canonical: https://www.bpstrat.com.br/post/o-custo-invis%C3%ADvel-da-lentid%C3%A3o/
Tags: Produtividade

---

Nem toda demora tem o mesmo custo. Atrasar uma experiência descartável por uma semana é diferente de manter uma falha crítica ativa, bloquear uma obrigação regulatória ou adiar um investimento cujo retorno depende de uma janela específica.

No texto anterior, tratei dos [mecanismos pelos quais velocidade pode criar vantagem](/post/a-velocidade-como-vantagem-competitiva/). Aqui, a pergunta é complementar:

> **Que custo cresce enquanto este trabalho permanece parado ou incompleto?**

## Custo de oportunidade

Recursos alocados a um projeto não podem ser usados simultaneamente em todas as outras alternativas. O custo relevante não é uma narrativa genérica sobre perder o mercado, mas a melhor alternativa que foi adiada ou abandonada.

Eu registraria:

- pessoas e orçamento comprometidos
- outras iniciativas que aguardam a mesma capacidade
- prazo em que a oportunidade ainda é relevante
- evidência de demanda, adoção ou retorno esperado
- custo de interromper o projeto atual

Uma oportunidade sem prazo, demanda observável ou alternativa identificada não permite estimar um custo econômico apenas porque o desenvolvimento demorou.

## Custo de manter uma falha ativa

Clientes não observam diretamente o ciclo de desenvolvimento, mas sentem por quanto tempo um problema permanece sem correção. O impacto depende da atividade afetada, da quantidade de pessoas expostas e da existência de alternativas.

[Dados da Zendesk](https://www.zendesk.com/blog/customer-service/satisfaction/customer-service-statistics/) indicam que parte dos consumidores considera trocar de fornecedor depois de experiências ruins recorrentes. A pesquisa ajuda a dimensionar o risco, mas não demonstra que uma correção lenta isoladamente causará cancelamento.

Para avaliar o caso local, eu acompanharia:

- duração do problema
- clientes e transações afetados
- contatos de suporte associados
- cancelamentos durante e depois do incidente
- recuperação do uso após a correção
- erros ou retrabalho introduzidos pela resposta

## Custo de capital

Um ciclo mais longo pode exigir mais investimento antes de receita, economia ou redução de risco. A comparação precisa incluir adoção e operação, não somente a data do deploy.

Indicadores possíveis:

- desembolso acumulado antes do primeiro resultado
- tempo entre entrega técnica e uso real
- receita, economia ou risco evitado no período
- custo de integração, suporte e manutenção
- custo de mudar de direção se a hipótese falhar

Em alguns casos, gastar mais tempo reduz risco e evita uma correção muito mais cara. Por isso, o objetivo não é minimizar toda duração, mas encontrar um ciclo compatível com impacto, incerteza e reversibilidade.

## Capacidade parada em filas

O tempo total mistura execução e espera. Um item pode passar poucos dias sendo trabalhado e semanas aguardando aprovação, ambiente, revisão ou informação externa.

Eu separaria:

```text
tempo total
├── tempo em execução
├── espera por pessoa ou decisão
├── espera por ambiente ou ferramenta
├── retrabalho
└── bloqueio externo
```

Essa decomposição evita recomendar “programar mais rápido” quando o problema está em coordenação, dependências ou prioridade concorrente.

## Um teste antes de uma transformação ampla

Escolha um fluxo relevante, estabeleça uma linha de base e trate um gargalo por um período definido. Compare tempo, esforço, erros, retrabalho e o resultado econômico ou operacional que motivou a mudança.

Se o ciclo diminuir sem alterar uma decisão ou resultado relevante, houve uma melhora de processo cujo valor ainda precisa ser demonstrado. Se o ganho vier acompanhado de mais falhas, supervisão ou carga operacional, a intervenção pode apenas ter transferido o custo.

A lentidão merece atenção quando conseguimos relacioná-la a uma consequência. Essa relação transforma uma reclamação genérica sobre velocidade em uma decisão que pode ser priorizada, testada e revista.

O próximo texto discute [quando qualidade pode melhorar a velocidade de entrega](/post/a-qualidade-como-acelerador/).
