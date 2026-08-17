# practica_R

Proyecto de R con estructura estándar para análisis reproducible.

## Estructura

```         
practica_R/
├── practica_R.Rproj
├── 01_RawData/
│   └── datos_multivariados.csv      # dataset ficticio multivariado con NAs arbitrarios
├── 02_Scripts/
│   └── boxplot_colores.R            # boxplot de colores por grupo
└── 03_Results/
    ├── Plots/                       # gráficos generados (.png)
    ├── ProcessedData/                # datos procesados (ej. sin NAs)
    └── Tables/                       # tablas resumen
```

## Dataset (`01_RawData/datos_multivariados.csv`)

Datos ficticios de 60 muestras con las columnas:

- `ID_Muestra`, `Grupo` (Control / Tratamiento_A / Tratamiento_B), `Sitio`
- `Var1_Abundancia`, `Var2_Biomasa`, `Var3_Diversidad`, `Var4_Cobertura`, `pH`, `Temperatura`

Contiene valores `NA` distribuidos de forma arbitraria en las columnas numéricas, para practicar manejo de datos faltantes.

## Uso

1.  Abre `practica_R.Rproj` en RStudio.
2.  Corre `02_Scripts/boxplot_colores.R`.
3.  Revisa los boxplots en `03_Results/Plots/` y los datos sin NA en `03_Results/ProcessedData/`.
