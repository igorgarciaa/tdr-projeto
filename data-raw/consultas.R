## Monta o conjunto `consultas` a partir dos arquivos de inst/extdata
devtools::load_all()
consultas <- arrumar()
usethis::use_data(consultas, overwrite = TRUE)
