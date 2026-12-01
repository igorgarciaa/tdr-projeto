test_that("arrumar devolve a classe propria sobre o tibble", {
  expect_equal(class(consultas)[1:2], c("tab_ubs", "tbl_df"))
  expect_equal(consultas, arrumar())
})

test_that("print escreve a linha de resumo", {
  expect_snapshot(print(dplyr::select(consultas, -"nome"), n = 3))
})

test_that("summary confere por ano", {
  s <- summary(consultas)
  expect_equal(nrow(s), 3)
  expect_named(s, c("ano", "linhas", "sem_registro", "soma"))
})

test_that("plot roda e devolve x invisivel", {
  pdf(NULL)
  on.exit(dev.off())
  expect_invisible(plot(consultas))
})
