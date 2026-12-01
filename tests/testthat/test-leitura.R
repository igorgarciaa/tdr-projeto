test_that("caminho_dados lista e encontra os arquivos", {
  expect_length(caminho_dados(), 5)
  expect_true(file.exists(caminho_dados("cadastro.csv")))
})

test_that("arquivo inexistente gera erro de classe propria", {
  expect_error(caminho_dados("nao_existe.csv"), class = "ubs_erro_arquivo")
  expect_error(ler_cadastro("nao_existe.csv"), class = "ubs_erro_arquivo")
  expect_error(ler_anual(2023, arquivo = "nao_existe.csv"),
               class = "ubs_erro_arquivo")
})

test_that("tabela sem as colunas gera erro de classe propria", {
  expect_error(checar_colunas(data.frame(x = 1), "codigo"),
               class = "ubs_erro_colunas")
})

test_that("ler_cadastro devolve uma linha por unidade", {
  cad <- ler_cadastro()
  expect_s3_class(cad, "tbl_df")
  expect_equal(nrow(cad), 12)              # LEIA-ME: unidades no cadastro
  expect_equal(anyDuplicated(cad$codigo), 0L)
  expect_named(cad, c("codigo", "nome", "distrito", "equipes"))
})

test_that("ler_anual tem codigo, 12 meses e ano", {
  a <- ler_anual(2023)
  expect_equal(ncol(a), 14)
  expect_type(a$codigo, "character")
  expect_true(all(a$ano == 2023L))
  expect_equal(sum(is.na(a)), 5)          # "-" lido como NA
})
