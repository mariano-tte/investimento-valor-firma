# 01 — Investimento e valor da empresa

**Pergunta:** o investimento de uma empresa responde ao seu valor de mercado e ao estoque de capital?
**Dados:** Grunfeld (pacote `plm`): 5 empresas dos EUA, 1935–1954, sem download.
**Método:** painel com efeitos fixos; teste de Hausman para escolher entre efeitos fixos e aleatórios.

**Resultados**
- Efeitos fixos: valor de mercado = 0,110 (EP 0,012); capital = 0,310 (EP 0,017); ambos significativos a 1%.
- Teste de Hausman: p = 0,31, então os efeitos aleatórios também seriam consistentes. Mantive os fixos por ser a escolha mais conservadora.

**Como rodar:** `Rscript analise.R` (saídas em `saidas/`).
