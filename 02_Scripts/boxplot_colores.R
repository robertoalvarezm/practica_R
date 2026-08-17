# ============================================================
# Script: boxplot_colores.R
# Objetivo: Generar un boxplot de colores para comparar una
#           variable numerica entre grupos, a partir de la
#           base de datos multivariada ficticia.
# ============================================================

# --- 1. Cargar datos --------------------------------------------------
# Nota: el archivo tiene NAs codificados como texto "NA"
datos <- read.csv("01_RawData/datos_multivariados.csv",
                   na.strings = "NA",
                   stringsAsFactors = FALSE)

# Vistazo rapido a los datos
str(datos)
summary(datos)

# Convertir la variable de agrupacion a factor
datos$Grupo <- factor(datos$Grupo,
                       levels = c("Control", "Tratamiento_A", "Tratamiento_B"))

# --- 2. Definir colores por grupo --------------------------------------
colores_grupo <- c(
  "Control"       = "#4C72B0",
  "Tratamiento_A" = "#DD8452",
  "Tratamiento_B" = "#55A868"
)

# --- 3. Boxplot: Var1_Abundancia por Grupo -----------------------------
# na.action = na.omit para ignorar filas con NA en esta variable


png("03_Results/Plots/boxplot_Var1_Abundancia_por_Grupo.png",
    width = 1200, height = 900, res = 150)

boxplot(Var1_Abundancia ~ Grupo,
        data = datos,
        col = colores_grupo[levels(datos$Grupo)],
        main = "Abundancia por grupo experimental",
        xlab = "Grupo",
        ylab = "Var1_Abundancia",
        border = "gray30",
        outline = TRUE,
        na.action = na.omit)

# Agregar los puntos individuales (jitter) para ver la dispersion real
stripchart(Var1_Abundancia ~ Grupo,
           data = datos,
           vertical = TRUE,
           method = "jitter",
           pch = 19,
           col = adjustcolor("black", alpha.f = 0.4),
           add = TRUE)

dev.off()


pdf("03_Results/Plots/la_misma.pdf")
boxplot(Var1_Abundancia ~ Grupo,
        data = datos,
        col = colores_grupo[levels(datos$Grupo)],
        main = "Abundancia por grupo experimental",
        xlab = "Grupo",
        ylab = "Var1_Abundancia",
        border = "gray30",
        outline = TRUE,
        na.action = na.omit)

# Agregar los puntos individuales (jitter) para ver la dispersion real
stripchart(Var1_Abundancia ~ Grupo,
           data = datos,
           vertical = TRUE,
           method = "jitter",
           pch = 19,
           col = adjustcolor("black", alpha.f = 0.4),
           add = TRUE)

dev.off()

# --- 4. (Opcional) Boxplot de una segunda variable: Var2_Biomasa -------
png("03_Results/Plots/boxplot_Var2_Biomasa_por_Grupo.png",
    width = 1200, height = 900, res = 150)

boxplot(Var2_Biomasa ~ Grupo,
        data = datos,
        col = colores_grupo[levels(datos$Grupo)],
        main = "Biomasa por grupo experimental",
        xlab = "Grupo",
        ylab = "Var2_Biomasa",
        border = "gray30",
        na.action = na.omit)

dev.off()

# --- 5. Guardar version procesada (sin NAs) para referencia ------------
datos_completos <- na.omit(datos)
write.csv(datos_completos,
          "03_Results/ProcessedData/datos_multivariados_sin_NA.csv",
          row.names = FALSE)

cat("Listo. Boxplots guardados en 03_Results/Plots/\n")
cat("Filas originales:", nrow(datos), "| Filas completas (sin NA):", nrow(datos_completos), "\n")
