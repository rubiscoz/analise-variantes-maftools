# Análise de variantes somáticas com maftools

**[Abrir a aula online](https://rubiscoz.github.io/analise-variantes-maftools/)** · [Script em R](scripts/analise_stad.R) · [Guia de discussão com respostas](guia_discussao.md)

**[Rubem Ferreira da Silva](https://github.com/rubiscoz)**  
MSc em Oncologia e Ciências Médicas

Por que um gene pode apresentar mais mutações do que o número de tumores em que aparece alterado? Nesta aula introdutória, usamos dados de adenocarcinoma gástrico do TCGA-STAD para investigar essa e outras questões em R.

## Roteiro

| Slides | Conteúdo |
| --- | --- |
| 1 a 15 | Chamada de variantes, cobertura, profundidade, anotação e formatos VCF e MAF |
| 16 a 19 | Importação do MAF e contagem de eventos por gene e por amostra |
| 20 a 24 | Oncoplots, substituições e posições recorrentes em TP53 e PIK3CA |
| 25 a 29 | Frequência alélica, coocorrência, exclusividade mútua e exportação |

Para estudar offline, [baixe o projeto](https://github.com/rubiscoz/analise-variantes-maftools/archive/refs/heads/main.zip), extraia o ZIP e abra **index.html** no navegador. Use as setas para navegar, Esc para ver todos os slides e clique nos gráficos da prática para ampliá-los.

## Como acompanhar a prática

Abra o RStudio na pasta que contém o arquivo index.qmd. Instale os pacotes uma vez.

```r
install.packages(c("BiocManager", "data.table"))
BiocManager::install("maftools")
```

### Dados

Use o arquivo da aula em `data/TCGA-STAD.maf.gz`. Crie a pasta data se necessário. O repositório não inclui o MAF original. Para consultar os dados públicos, abra o [projeto TCGA-STAD](https://portal.gdc.cancer.gov/projects/TCGA-STAD) no GDC e procure arquivos de mutações somáticas mascaradas (Masked Somatic Mutation) em formato MAF e de acesso aberto. Se o portal oferecer arquivos por amostra, será necessário consolidá-los antes da análise.

Os gráficos da aula representam 431 amostras. A versão dos dados, o fluxo de processamento e os filtros podem alterar os resultados. Registre a origem do MAF e confira as colunas de anotação proteica e contagem de leituras.

### Execução

```r
stopifnot(file.exists("data/TCGA-STAD.maf.gz"))
source("scripts/analise_stad.R", echo = TRUE)
```

Para acompanhar cada figura, execute os blocos do script em ordem. Se o R indicar que as margens são grandes demais, amplie o painel Plots. Confira se a versão de `somaticInteractions()` aceita `plotPadj` e `returnAll`. O script salva tabelas CSV, o objeto MAF e as informações da sessão em `results/`.

## Edição dos slides

Edite [os fundamentos](modules/01-conceitual.qmd) ou [a prática](modules/02-pratica.qmd). Execute `quarto render` na raiz e copie `_output/index.html` para `index.html` antes de atualizar o GitHub Pages. O Quarto exibe os trechos de R e incorpora as figuras salvas. Para atualizar resultados, substitua os gráficos em figures/pratica e revise as contagens nos slides.

## Referências

- Mayakonda et al. (2018). [Maftools: efficient and comprehensive analysis of somatic variants in cancer](https://doi.org/10.1101/gr.239244.118).
- [Pacote maftools no Bioconductor](https://bioconductor.org/packages/maftools/)
- [Especificação do formato MAF pelo GDC](https://docs.gdc.cancer.gov/Data/File_Formats/MAF_Format/)
