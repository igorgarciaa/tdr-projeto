test_that("resumos devolvem uma linha por grupo", {
  expect_equal(nrow(resumo_unidade(consultas)), 11)
  expect_equal(nrow(resumo_distrito(consultas)), 4)
  expect_equal(nrow(resumo_distrito(consultas, por_ano = TRUE)), 12)
  expect_equal(nrow(resumo_ano(consultas)), 3)
  expect_equal(nrow(resumo_mes(consultas)), 12)
  expect_equal(nrow(resumo_mes(consultas, por_ano = TRUE)), 36)
})

test_that("totais por distrito e ano batem com a leitura", {
  r <- resumo_distrito(consultas, por_ano = TRUE)
  expect_equal(sum(r$total), 162366 + 168400 + 173687)
  expect_equal(resumo_ano(consultas)$total, summary(consultas)$soma)
})

test_that("resumos exigem a classe propria", {
  expect_error(resumo_ano(data.frame(a = 1)), class = "ubs_erro_classe")
})
