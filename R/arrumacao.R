#' Arruma os dados em formato longo
#'
#' Empilha os três anos, com uma linha por unidade, ano e mês, junta ao
#' cadastro e calcula a medida relativa: consultas por equipe de saúde da
#' família (`valor / equipes`).
#'
#' @details O mês vira fator na ordem do calendário (a ordem das colunas
#' do arquivo). A junção usa `relationship = "many-to-one"`: cada linha
#' das medições encontra no máximo uma unidade no cadastro, e a função para
#' se alguma não encontrar nenhuma ou se o número de linhas mudar.
#'
#' Os meses sem registro ficam como `NA` em `valor` e `relativa`. Os
#' resumos os excluem das médias e das somas e os contam à parte.
#'
#' @param cadastro Tabela do cadastro, como a de [ler_cadastro()].
#' @param anuais Lista de tabelas anuais, como as de [ler_anual()].
#' @returns Um objeto de classe `tab_ubs`, que também é um tibble.
#' @examples
#' x <- arrumar()
#' x
#' @export
arrumar <- function(cadastro = ler_cadastro(),
                    anuais = lapply(2023:2025, ler_anual)) {
  checar_colunas(cadastro, c("codigo", "distrito", "equipes"))
  meses <- setdiff(names(anuais[[1]]), c("codigo", "ano"))
  longa <- anuais |>
    lapply(\(tab) tidyr::pivot_longer(tab, cols = dplyr::all_of(meses),
                                      names_to = "mes", values_to = "valor")) |>
    dplyr::bind_rows() |>
    dplyr::mutate(mes = factor(.data$mes, levels = meses))
  tab <- dplyr::left_join(longa, cadastro, by = "codigo",
                          relationship = "many-to-one")
  if (nrow(tab) != nrow(longa) || anyNA(tab$equipes)) {
    rlang::abort("A juncao com o cadastro falhou.",
                 class = "ubs_erro_juncao")
  }
  tab <- dplyr::mutate(tab, relativa = .data$valor / .data$equipes)
  tab   # na Etapa 3: nova_tab_ubs(tab)
}
