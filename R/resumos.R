#' Resumos da tabela arrumada
#'
#' Média de consultas por equipe, total de consultas e meses sem registro
#' por unidade, por distrito, por ano ou por mês.
#'
#' @details Decisão sobre os meses sem registro: são tratados como
#' ausentes, e não como zero, porque não houve medição. Ficam fora das
#' médias e das somas (`na.rm = TRUE`) e são contados em `sem_registro`.
#'
#' @param x Objeto de classe `tab_ubs`, como o de [arrumar()].
#' @param por_ano Se `TRUE`, separa também por ano.
#' @returns Um tibble com uma linha por grupo e as colunas
#'   `media_relativa`, `total` e `sem_registro`.
#' @examples
#' resumo_unidade(consultas)
#' resumo_distrito(consultas)
#' resumo_ano(consultas)
#' resumo_mes(consultas)
#' @name resumos
NULL

# Motor comum dos resumos (interno)
resumir <- function(x, grupos) {
  checar_classe(x)
  sem_classe(x) |>
    dplyr::summarise(
      media_relativa = mean(.data$relativa, na.rm = TRUE),
      total = sum(.data$valor, na.rm = TRUE),
      sem_registro = sum(is.na(.data$valor)),
      .by = dplyr::all_of(grupos)
    ) |>
    dplyr::arrange(dplyr::pick(dplyr::all_of(grupos)))
}

#' @rdname resumos
#' @export
resumo_unidade <- function(x) resumir(x, c("codigo", "nome", "distrito"))

#' @rdname resumos
#' @export
resumo_distrito <- function(x, por_ano = FALSE) {
  resumir(x, if (por_ano) c("distrito", "ano") else "distrito")
}

#' @rdname resumos
#' @export
resumo_ano <- function(x) resumir(x, "ano")

#' @rdname resumos
#' @export
resumo_mes <- function(x, por_ano = FALSE) {
  resumir(x, if (por_ano) c("ano", "mes") else "mes")
}
