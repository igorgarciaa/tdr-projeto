# print escreve a linha de resumo

    Code
      print(dplyr::select(consultas, -"nome"), n = 3)
    Output
      <tab_ubs> 11 unidades, 3 anos, 14 meses sem registro
      # A tibble: 396 x 7
        codigo   ano mes   valor distrito equipes relativa
        <chr>  <int> <fct> <dbl> <chr>      <dbl>    <dbl>
      1 US01    2023 jan     353 Oeste          1      353
      2 US01    2023 fev     382 Oeste          1      382
      3 US01    2023 mar     447 Oeste          1      447
      # i 393 more rows

