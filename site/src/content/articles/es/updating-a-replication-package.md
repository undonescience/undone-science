---
title: "El script funcionaba, pero las estimaciones salían como NA: un paquete de replicación de 2019 puesto al día para un mlogit más nuevo"
description: "Un análisis de 2019, ejecutado de nuevo en R 4.4.2. Una versión posterior de mlogit renombró sus coeficientes, y los resultados salían como NA sin dar ningún error. Revisa la actualización."
date: 2026-12-17
---

*Corregido el 20 de diciembre de 2026.* Una versión anterior de este artículo
se titulaba «cómo se reparó» y contaba lo que sigue bajo «Qué se había roto».
Esa redacción daba a entender que el paquete original tenía un error. No lo
tiene: el paquete documenta el software con el que se ejecutó, y con él el
código funciona. El problema viene de un cambio posterior en el paquete
`mlogit`. Gracias a Ingrid Mauerer por señalarlo.

Muchas revistas piden depositar los datos y el código para que otras personas
puedan comprobar los resultados. Pero el software alrededor de ese código
sigue cambiando. En 2022,
[Trisovic y sus colegas](https://doi.org/10.1038/s41597-022-01143-6) volvieron
a ejecutar en R 4.0 los archivos R de más de 2.000 paquetes de replicación de
Harvard Dataverse, y el 74% de los archivos no funcionó en ese entorno.

Uno de ellos es el del artículo de Ingrid Mauerer en *Political Analysis*
(2019), «The Neglected Role and Variability of Party Intercepts in the Spatial
Valence Approach» ([datos y código](https://doi.org/10.7910/DVN/PIV1KX), CC0).
Convertí el ejecutarlo en un R actual en un problema de Undone Science, un
proyecto pequeño y nuevo que mantengo yo. La solución también es mía, escrita
con un agente de IA (Claude Code).

## Ejecutado como se documenta, funciona

El paquete se depositó en octubre de 2019. Su archivo readme dice que los
modelos se estimaron en R 3.5.1 con los paquetes `mlogit` y `ggplot2`, y pide a
cada usuario que ponga su propia carpeta de trabajo en `setwd("...")`.

Lo ejecuté así, en Linux: R 3.5.1, con los paquetes tal como estaban en CRAN
el día del depósito (`mlogit` 1.0-1, `ggplot2` 3.2.1), y solo la carpeta de
trabajo puesta. El script original funciona de principio a fin, genera los
cuatro archivos de la figura 1, y su `Table1.txt` coincide con el depositado
salvo ruido de redondeo (mayor diferencia relativa de unos 2 × 10⁻¹⁴). No
comparé las figuras con las depositadas.

## Qué cambió en mlogit

En mayo de 2020, siete meses después del depósito, la versión 1.1 de `mlogit`
cambió la forma de llamar a las constantes: `(Intercept):SPD` en lugar de
`SPD:(intercept)`. El script pide el nombre que usaba `mlogit` cuando se
escribió:

```r
coef(InterceptC)["SPD:(intercept)"]   # NA con mlogit 1.1 o posterior
```

Con un `mlogit` actual, R no da ningún error. El script termina y escribe su
tabla, con `NA` donde deberían estar las constantes y sus errores estándar.
Quien ejecute hoy el paquete con paquetes actuales y no compare el resultado
con la tabla depositada puede no darse cuenta.

## La actualización de compatibilidad

El script actualizado envuelve `mlogit()` para que los modelos ajustados tengan
los nombres que el script espera. No cambia el modelo, ni los datos, ni la
estimación. También desactiva `setwd`, porque el verificador trabaja en su
propia carpeta, y `library(ggplot2)`, que solo necesitan las figuras.

Con eso, en R 4.4.2 y `mlogit` 1.1-1, regenera el `Table1.txt` depositado: la
mayor diferencia relativa es de unos 2 × 10⁻¹⁴, que es ruido de redondeo. El
verificador, además, quita las cinco últimas personas encuestadas y lo ejecuta
otra vez, para comprobar que las cifras se calculan a partir de los datos y no
están copiadas.

## Lo que esto no demuestra

- Compara con el archivo de la tabla depositado junto al código, no con el
  artículo impreso.
- No reproduce la figura 1: el script actualizado se detiene tras la tabla 1.
- No encuentra ningún error en el paquete original.
- No dice nada sobre si el modelo o su interpretación son correctos. Muestra
  que el código y los datos depositados siguen dando las cifras depositadas.

## Revísalo

Lee los
[cambios](https://github.com/undonescience/undone-science/blob/main/solutions/reproduce-mauerer-2019-party-intercepts/undonescience-20261201/CHANGES.md)
y el
[script actualizado](https://github.com/undonescience/undone-science/blob/main/solutions/reproduce-mauerer-2019-party-intercepts/undonescience-20261201/run.R).
Si crees que algún cambio va más allá de lo necesario, o que algo está mal,
[abre una incidencia](https://github.com/undonescience/undone-science/issues/new).
Se necesita una cuenta gratuita de GitHub.

Además, hasta el **23 de diciembre** está abierto el plazo de impugnación
formal. Solo admite cuatro motivos (por ejemplo, que la solución engañe al
verificador o que no se pueda reproducir) y tiene
[sus reglas](https://github.com/undonescience/undone-science/blob/main/GOVERNANCE.md#challenges).
