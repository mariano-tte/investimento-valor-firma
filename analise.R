# Projeto 01 — Investimento e valor da empresa (painel de 5 empresas, 1935–1954)
# Dados: Grunfeld, incluído no pacote plm (sem download).
# Pergunta: o investimento de uma empresa responde ao valor de mercado e ao estoque de capital?
library(plm)
data("Grunfeld", package = "plm")
painel <- pdata.frame(Grunfeld, index = c("firm", "year"))

m_fe <- plm(inv ~ value + capital, data = painel, model = "within")   # efeitos fixos
m_re <- plm(inv ~ value + capital, data = painel, model = "random")   # efeitos aleatórios
print(summary(m_fe))
teste <- phtest(m_fe, m_re)                                             # Hausman: FE ou RE?
print(teste)

tab <- data.frame(termo = names(coef(m_fe)), estimativa = coef(m_fe), erro_padrao = sqrt(diag(vcov(m_fe))))
dir.create("saidas", showWarnings = FALSE)
write.csv(tab, "saidas/efeitos_fixos.csv", row.names = FALSE)
writeLines(capture.output(teste), "saidas/teste_hausman.txt")
