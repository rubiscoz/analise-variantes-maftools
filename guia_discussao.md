# Discussão da prática com TCGA-STAD

Rubem Ferreira da Silva

## 16. Prática em R com o TCGA-STAD

**Importação e coorte**

O objeto `stad` reúne as variantes anotadas e os resumos da coorte.

**Qual comando lê o arquivo MAF?**

**Resposta curta**

O comando read.maf() lê o arquivo e guardamos o resultado em stad.

**Para aprofundar**

Retome a tabela fictícia. Uma linha associa uma variante a uma amostra. Um mesmo tumor pode aparecer em várias linhas. O arquivo já contém chamadas de variantes.

## 17. O que o read.maf() informa?

**Variantes silenciosas e FLAGS**

O pacote separou **45.460 registros** da tabela principal. A tabela de classes mostra quais anotações entram nesse grupo.

**A leitura terminou mesmo sem os dados clínicos?**

**Resposta curta**

Sim. A palavra Finished mostra que a leitura terminou.

**Para aprofundar**

Mostre que o grupo silent pode incluir outras classes além das sinônimas. FLAGS sinaliza genes que acumulam variantes com frequência. Genes longos oferecem mais posições para mutações. A sinalização pede cautela e não justifica excluir o gene automaticamente.

## 18. Quantas variantes e quantas amostras?

**Eventos e amostras**

Compare a contagem de eventos em `total` com a de amostras em `MutatedSamples`.

**Se encontramos duas mutações em TP53 na mesma amostra, quantas amostras têm mutação?**

**Resposta curta**

Uma amostra. Contamos duas mutações, mas as duas pertencem ao mesmo tumor.

**Para aprofundar**

O tumor contribui com dois eventos e uma amostra. Confira também quantas variantes têm contagens válidas para calcular a VAF. Os 211 registros vêm do gráfico de VAF.

## 19. Panorama mutacional das 431 amostras

**Mediana e dispersão**

Predominam as variantes *missense*. A mediana é de **97 variantes por amostra**. Algumas amostras apresentam milhares de eventos.

**Todas as amostras têm o mesmo número de variantes?**

**Resposta curta**

Não. No gráfico inferior esquerdo, algumas barras são muito mais altas que as outras.

**Para aprofundar**

Leia o painel inferior esquerdo. A média é sensível a valores extremos. Peça à turma que compare média e mediana no resumo anterior. A contagem bruta não expressa mutações por megabase.

## 20. Os 20 genes mais frequentes

**Recorrência e seleção**

**392 de 431 amostras (90,95%)** têm ao menos uma alteração nesses genes. TTN aparece em 51% das amostras e TP53 em 46%.

**Qual gene aparece alterado em mais amostras, TTN ou TP53?**

**Resposta curta**

TTN aparece em 51% e TP53 em 46% das amostras.

**Para aprofundar**

Leia uma coluna como uma amostra e uma linha como um gene. A cor indica a classe da alteração. Retome FLAGS e discuta tamanho gênico, taxa de mutação de fundo e evidência funcional.

## 21. Dez genes de interesse no câncer gástrico

**Painel e denominador**

O painel inclui alterações em **347 de 431 amostras (80,51%)**. ARID1A aparece em 27% e PIK3CA em 16%.

**Neste painel, qual gene aparece em mais amostras, ARID1A ou PIK3CA?**

**Resposta curta**

ARID1A aparece em 27% das amostras e PIK3CA em 16%.

**Para aprofundar**

A coorte continua a mesma. Mudamos os genes que contam para o numerador. Uma coluna vazia indica ausência de eventos representados naquele painel.

## 22. Transições e transversões

**Classes de substituição**

C>T é a substituição predominante. É uma transição porque citosina e timina são pirimidinas. Aqui incluímos variantes sinônimas.

**Qual barra é a mais alta no gráfico superior esquerdo?**

**Resposta curta**

A de C>T, que representa a troca de citosina por timina.

**Para aprofundar**

C>A é uma transversão, pois troca uma pirimidina por uma purina. Cada barra inferior mostra as proporções em uma amostra. O predomínio de C>T sozinho não identifica um processo mutacional específico.

## 23. Onde se concentram as variantes de TP53?

**Posições recorrentes**

A posição **175** concentra o maior número de eventos. A maioria das posições apresenta poucos registros.

**Em qual posição de TP53 está a haste mais alta?**

**Resposta curta**

Na posição 175. A haste mais alta indica o maior número de eventos.

**Para aprofundar**

O eixo horizontal indica a posição do aminoácido. A altura conta eventos naquela posição. Compare o pico em 175 com as posições vizinhas. A recorrência sugere um ponto de interesse para investigação funcional.

## 24. Onde se concentram as variantes de PIK3CA?

**Posições recorrentes**

As posições **542 e 545** ficam próximas na sequência. O maior pico aparece em **1047**, perto da extremidade final da proteína.

**Em PIK3CA, qual posição tem mais eventos, 545 ou 1047?**

**Resposta curta**

A posição 1047. Compare a altura das duas hastes.

**Para aprofundar**

A taxa de 15,55% considera amostras com alteração em qualquer posição do gene. A haste em 1047 reúne eventos naquele resíduo. Observe que os eixos dos dois gráficos têm escalas diferentes.

## 25. Como calcular a VAF no tumor?

**Leituras e profundidade**

A soma REF + ALT pode diferir de `t_depth`. Confira as contagens antes de escolher o denominador.

**De cada 100 leituras do exemplo, quantas mostram a variante?**

**Resposta curta**

São 30 leituras. As outras 70 mostram o alelo de referência.

**Para aprofundar**

Sem leituras informativas, a razão é indefinida. Use NA. Diferencie esse caso de uma posição com cobertura e nenhuma leitura alternativa.

## 26. VAF nos sete genes selecionados

**Pureza tumoral e número de cópias**

As medianas são de aproximadamente **42% em TP53** e **20% em RHOA**. Cada ponto representa uma observação de variante.

**Qual gene tem a linha central da caixa mais alta, TP53 ou RHOA?**

**Resposta curta**

TP53. A linha central indica a mediana da VAF, cerca de 42% em TP53 e 20% em RHOA.

**Para aprofundar**

Não. A fração de leituras depende da mistura de células e do número de cópias. A caixa delimita os quartis e a linha central marca a mediana. Compare os 211 registros de TP53 com os 22 de RHOA. A VAF isolada não estabelece clonalidade.

## 27. Coocorrência e exclusividade mútua

**Associação e testes múltiplos**

O verde indica coocorrência e o marrom indica exclusividade. O par **TTN e ARID1A** aparece em verde com asterisco (FDR < 0,01).

**O que o verde indica sobre as mutações em TTN e ARID1A?**

**Resposta curta**

Elas aparecem juntas nas mesmas amostras com mais frequência do que esperaríamos ao acaso.

**Para aprofundar**

Tumores com muitos eventos têm mais oportunidades de apresentar alterações em ambos os genes. A associação pode refletir a carga mutacional ou o subtipo. O teste não demonstra interação molecular. O ponto indica FDR abaixo de 0,05 e o asterisco abaixo de 0,01.

## 28. Quais pares passam pelo filtro estatístico?

**Direção e significância**

O valor de p ajustado define quais pares passam pelo filtro. A OR indica a direção da associação.

**Se o valor de p ajustado é 0,03, o par passa pelo filtro de 0,05?**

**Resposta curta**

Sim. O valor 0,03 é menor que 0,05. A OR ajuda a interpretar a direção da associação.

**Para aprofundar**

Não. Confira também o valor ajustado. Uma tabela vazia significa que nenhum par atendeu aos critérios naquela direção. Não implica ausência de associação na população.

## 29. Como reproduzir e discutir os resultados?

**Frequência na coorte e VAF**

TP53 aparece em **46%** das amostras e RHOA em **5%**. As medianas de VAF são de aproximadamente **42%** e **20%**, respectivamente.

**Para saber quantas amostras têm alteração em TP53, usamos o oncoplot ou o gráfico de VAF?**

**Resposta curta**

O oncoplot. Ele mostra a frequência nas amostras. A VAF mede a proporção de leituras que sustentam a variante.

**Para aprofundar**

A frequência por gene usa as 431 amostras. Cada VAF usa as leituras REF e ALT da variante naquela amostra. Encerre pedindo uma conclusão descritiva e uma hipótese que exigiria dados adicionais.