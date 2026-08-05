library("tidyverse")



matriz <- matrix(data = c(1,4,5,-3,2,7,0,5,1),
                 nrow = 3,
                 ncol = 3,
                 byrow = TRUE)
matriz

matriz_inversa <- solve(matriz)       
 
matriz_inversa

matriz_transposta <- t(matriz)
matriz_transposta

xxbarra <- matriz_transposta*matriz
xxbarra

xxbarrainversa <- solve(xxbarra)
xxbarrainversa



dados_gastos <- readr::read_csv("C:/Users/vinil/Downloads/dados_gastos.csv")
glimpse(dados_gastos)

dados_gastos <- as.data.frame(dados_gastos)

modelo_teste <- lm(dados_gastos$food_exp ~ dados_gastos$income, data = dados_gastos)
summary(modelo_teste)


dados_gastos|> 
ggplot()+
  geom_point(
    aes(x=income, y=food_exp, color = "Dados Observados"),
  )+
geom_smooth(
  aes(x=income,y=food_exp, color = "Reta de Regressão"),
  linewidth = 1.25,
  method = lm, se = FALSE
)+
  theme_minimal()
  ggtitle("Relação entre renda e gastos com consumo")+
  labs(x = "Renda", y= "gastos com consumo" ,color= "Legenda")+
  scale_color_manual(values = c("Dados Observados" = "black", "Reta de Regressão" = "red"))


