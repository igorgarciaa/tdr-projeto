test_that("arrumacao reproduz os numeros do LEIA-ME", {
  x <- arrumar()
  conf <- summary(x)
  expect_equal(nrow(x), 396)                          # 11 unidades x 36 meses
  expect_equal(length(unique(x$codigo)), 11)          # unidades com medicoes
  expect_equal(conf$sem_registro, c(5, 5, 4))         # 2023, 2024, 2025
  expect_equal(conf$soma, c(162366, 168400, 173687))
})

test_that("mes e fator na ordem do calendario", {
  x <- arrumar()
  expect_s3_class(x$mes, "factor")
  expect_equal(levels(x$mes), c("jan", "fev", "mar", "abr", "mai", "jun",
                                "jul", "ago", "set", "out", "nov", "dez"))
})

test_that("unidade sem medicao fica fora da tabela", {
  x <- arrumar()
  expect_equal(setdiff(ler_cadastro()$codigo, unique(x$codigo)), "US09")
})

test_that("cadastro sem colunas gera erro de classe propria", {
  expect_error(arrumar(cadastro = data.frame(codigo = "a")),
               class = "ubs_erro_colunas")
})

test_that("juncao sem correspondencia gera erro de classe propria", {
  cad <- ler_cadastro()
  cad$codigo <- paste0(cad$codigo, "_x")
  expect_error(arrumar(cadastro = cad), class = "ubs_erro_juncao")
})
