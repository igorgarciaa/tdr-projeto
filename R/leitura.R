#' Caminho de um arquivo de dados do pacote
#'
#' Devolve o caminho completo de um arquivo guardado em `inst/extdata/`.
#' Sem argumento, lista os arquivos disponíveis.
#'
#' @param arquivo Nome do arquivo, como `"cadastro.csv"`. Se `NULL`,
#'   devolve os nomes de todos os arquivos.
#' @returns O caminho do arquivo, ou o vetor com os nomes dos arquivos
#'   quando `arquivo = NULL`.
#' @examples
#' caminho_dados()
#' caminho_dados("cadastro.csv")
#' @export
caminho_dados <- function(arquivo = NULL) {
  if (is.null(arquivo)) {
    return(dir(system.file("extdata", package = "ubs")))
  }
  caminho <- system.file("extdata", arquivo, package = "ubs")
  if (caminho == "") {
    rlang::abort(
      c(sprintf("Arquivo `%s` nao encontrado em inst/extdata.", arquivo),
        "i" = "Use `caminho_dados()` para ver os arquivos disponiveis."),
      class = "ubs_erro_arquivo"
    )
  }
  caminho
}

# Valida um caminho de arquivo (interna)
checar_arquivo <- function(arquivo) {
  if (!is.character(arquivo) || length(arquivo) != 1 || !file.exists(arquivo)) {
    rlang::abort(
      sprintf("Arquivo `%s` nao existe.", paste(arquivo, collapse = ", ")),
      class = "ubs_erro_arquivo"
    )
  }
  invisible(arquivo)
}

# Valida as colunas de uma tabela (interna)
checar_colunas <- function(tab, esperadas) {
  faltam <- setdiff(esperadas, names(tab))
  if (length(faltam) > 0) {
    rlang::abort(
      c("A tabela nao tem as colunas esperadas.",
        "x" = paste("Faltam:", paste(faltam, collapse = ", "))),
      class = "ubs_erro_colunas"
    )
  }
  invisible(tab)
}

#' Lê o cadastro das unidades básicas de saúde
#'
#' Lê o arquivo de cadastro (separador `;`, codificação latin1) com os
#' tipos das colunas declarados.
#'
#' @param arquivo Caminho do arquivo. O padrão é o cadastro guardado no pacote.
#' @returns Um tibble com uma linha por unidade e as colunas `codigo`,
#'   `nome`, `distrito` e `equipes`.
#' @examples
#' ler_cadastro()
#' @export
ler_cadastro <- function(arquivo = caminho_dados("cadastro.csv")) {
  checar_arquivo(arquivo)
  tab <- readr::read_delim(
    arquivo,
    delim = ";",
    locale = readr::locale(encoding = "latin1"),
    col_types = readr::cols(
      codigo = readr::col_character(),
      nome = readr::col_character(),
      distrito = readr::col_character(),
      equipes = readr::col_double()
    )
  )
  checar_colunas(tab, c("codigo", "distrito", "equipes"))
  tab
}

#' Lê um arquivo anual de consultas
#'
#' Lê um dos arquivos anuais (uma linha por unidade, uma coluna por mês,
#' separador `;`, mês sem registro marcado com `-`) e acrescenta a
#' coluna `ano`.
#'
#' @param ano Ano do arquivo: 2023, 2024 ou 2025.
#' @param arquivo Caminho do arquivo. O padrão é o arquivo do ano guardado
#'   no pacote.
#' @returns Um tibble com `codigo`, as colunas `jan` a `dez` e `ano`.
#' @examples
#' ler_anual(2023)
#' @export
ler_anual <- function(ano,
                      arquivo = caminho_dados(sprintf("consultas_%d.csv", ano))) {
  checar_arquivo(arquivo)
  tab <- readr::read_delim(
    arquivo,
    delim = ";",
    locale = readr::locale(encoding = "UTF-8"),
    na = "-",
    col_types = readr::cols(
      codigo = readr::col_character(),
      .default = readr::col_double()
    )
  )
  checar_colunas(tab, "codigo")
  tab$ano <- as.integer(ano)
  tab
}
