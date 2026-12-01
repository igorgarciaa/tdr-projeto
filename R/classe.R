# Construtor (interno): classe propria seguida das classes do tibble
nova_tab_ubs <- function(x) {
  class(x) <- unique(c("tab_ubs", class(x)))
  x
}

# Remove a classe propria antes de usar verbos do dplyr (interno)
sem_classe <- function(x) {
  class(x) <- setdiff(class(x), "tab_ubs")
  x
}

# Valida a classe do argumento (interno)
checar_classe <- function(x) {
  if (!inherits(x, "tab_ubs")) {
    rlang::abort(
      "`x` deve ser de classe tab_ubs, como o resultado de arrumar().",
      class = "ubs_erro_classe"
    )
  }
  invisible(x)
}

#' Imprime a tabela arrumada
#'
#' Escreve uma linha de resumo (unidades, anos e meses sem registro) e
#' depois imprime a tabela como um tibble.
#'
#' @param x Objeto de classe `tab_ubs`.
#' @param ... Repassados ao `print()` do tibble, como `n`.
#' @returns `x`, de forma invisível.
#' @examples
#' print(consultas, n = 3)
#' @export
print.tab_ubs <- function(x, ...) {
  cat(sprintf(
    "<tab_ubs> %d unidades, %d anos, %d meses sem registro\n",
    length(unique(x$codigo)), length(unique(x$ano)), sum(is.na(x$valor))
  ))
  NextMethod()
}

#' Conferência por ano
#'
#' @param object Objeto de classe `tab_ubs`.
#' @param ... Não usado.
#' @returns Um tibble com uma linha por ano e as colunas `linhas`,
#'   `sem_registro` e `soma` (soma dos valores registrados).
#' @examples
#' summary(consultas)
#' @export
summary.tab_ubs <- function(object, ...) {
  sem_classe(object) |>
    dplyr::summarise(
      linhas = dplyr::n(),
      sem_registro = sum(is.na(.data$valor)),
      soma = sum(.data$valor, na.rm = TRUE),
      .by = "ano"
    )
}

#' Gráfico de sazonalidade
#'
#' Média mensal de consultas por equipe, com uma linha por ano.
#'
#' @param x Objeto de classe `tab_ubs`.
#' @param y Não usado.
#' @param ... Repassados a [graphics::matplot()].
#' @returns `x`, de forma invisível.
#' @examples
#' plot(consultas)
#' @export
plot.tab_ubs <- function(x, y, ...) {
  m <- resumo_mes(x, por_ano = TRUE)
  tab <- tapply(m$media_relativa, list(m$mes, m$ano), sum)
  graphics::matplot(tab, type = "b", pch = 19, lty = 1, xaxt = "n",
                    xlab = "Mes", ylab = "Consultas por equipe (media)", ...)
  graphics::axis(1, at = seq_len(nrow(tab)), labels = rownames(tab))
  graphics::legend("topright", legend = colnames(tab),
                   col = seq_len(ncol(tab)), pch = 19, lty = 1, bty = "n")
  invisible(x)
}
