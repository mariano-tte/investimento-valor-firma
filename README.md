# Investimento e valor da empresa

Análise de dados em painel sobre como o investimento de empresas responde ao valor de mercado e ao estoque de capital.

## Pergunta

O investimento de uma empresa responde ao seu valor de mercado (sinal de oportunidades) e ao estoque de capital (restrição de capacidade)?

## Dados

Painel de Grunfeld: 5 empresas norte-americanas, 1935–1954 (200 observações). Disponível no pacote `plm`; não requer download.

## Metodologia

- Modelo de efeitos fixos (`within`) para controlar características não observadas de cada empresa.
- Teste de Hausman para comparar efeitos fixos e aleatórios.

## Resultados

| Variável | Coeficiente | Erro-padrão | p-valor |
|---|---|---|---|
| Valor de mercado | 0,110 | 0,012 | < 0,001 |
| Capital | 0,310 | 0,017 | < 0,001 |

- Teste de Hausman: p = 0,31. Não há evidência contra efeitos aleatórios; os efeitos fixos foram mantidos por serem a escolha mais conservadora.

## Limitações

- Amostra pequena (5 empresas) e período antigo; os coeficientes não devem ser usados como estimativas atuais.
- Relações de associação, sem identificação causal.

## Estrutura

- `analise.R`: script completo, da leitura dos dados à exportação dos resultados.
- `saidas/`: tabelas e teste de Hausman gerados pelo script.

## Como reproduzir

Requer R e o pacote `plm`.

```r
install.packages("plm")
```

```bash
Rscript analise.R
```
