---
title: "El script funcionaba, pero las estimaciones salían como NA: cómo se reparó"
description: "Un análisis de 2019, ejecutado de nuevo en R 4.4.2. Un coeficiente renombrado convertía los resultados en NA sin dar ningún error. Revisa el arreglo."
date: 2026-12-17
---

Muchas revistas piden depositar los datos y el código para que otras personas
puedan comprobar los resultados. Pero el código envejece. En 2022,
[Trisovic y sus colegas](https://doi.org/10.1038/s41597-022-01143-6) volvieron
a ejecutar los archivos R de más de 2.000 paquetes de replicación de Harvard
Dataverse, y falló el 74% de los archivos.

Uno de ellos es el del artículo de Ingrid Mauerer en *Political Analysis*
(2019), «The Neglected Role and Variability of Party Intercepts in the Spatial
Valence Approach» ([datos y código](https://doi.org/10.7910/DVN/PIV1KX), CC0).
Convertí el hacerlo funcionar de nuevo en un problema de Undone Science, un
proyecto pequeño y nuevo que mantengo yo. La solución también es mía, escrita
con un agente de IA (Claude Code).

## Qué se había roto

La ejecución de 2022 se detuvo en `could not find function 'mlogit'`, y además
el script apunta a una carpeta de relleno, `setwd("...")`. Las dos cosas se ven
y se arreglan fácilmente.

La tercera no. Desde la versión 1.1, el paquete `mlogit` llama a las constantes
`(Intercept):SPD` en lugar de `SPD:(intercept)`. El script sigue pidiendo el
nombre antiguo:

```r
coef(InterceptC)["SPD:(intercept)"]   # ahora devuelve NA
```

R no da ningún error. El script termina y escribe su tabla, con `NA` donde
deberían estar las constantes y sus errores estándar.

## El arreglo

El script reparado envuelve `mlogit()` para que los modelos ajustados vuelvan a
tener los nombres antiguos. No cambia el modelo, ni los datos, ni la
estimación. También desactiva `setwd` y una librería de gráficos.

Con eso, en R 4.4.2 y `mlogit` 1.1-1, regenera el `Table1.txt` depositado: la
mayor diferencia relativa es de unos 2 × 10⁻¹⁴, que es ruido de redondeo. El
verificador, además, quita las cinco últimas personas encuestadas y lo ejecuta
otra vez, para comprobar que las cifras se calculan a partir de los datos y no
están copiadas.

## Lo que esto no demuestra

- Compara con el archivo de la tabla depositado junto al código, no con el
  artículo impreso.
- No reproduce la figura 1: el script se detiene tras la tabla 1.
- No dice nada sobre si el modelo o su interpretación son correctos. Muestra
  que el código y los datos depositados siguen dando las cifras depositadas.

## Revísalo

Lee los
[cambios](https://github.com/undonescience/undone-science/blob/main/solutions/reproduce-mauerer-2019-party-intercepts/undonescience-20261201/CHANGES.md)
y el
[script reparado](https://github.com/undonescience/undone-science/blob/main/solutions/reproduce-mauerer-2019-party-intercepts/undonescience-20261201/run.R).
Si crees que algún cambio va más allá de lo necesario, o que algo está mal,
[abre una incidencia](https://github.com/undonescience/undone-science/issues/new).
Se necesita una cuenta gratuita de GitHub.

Además, hasta el **23 de diciembre** está abierto el plazo de impugnación
formal. Solo admite cuatro motivos (por ejemplo, que la solución engañe al
verificador o que no se pueda reproducir) y tiene
[sus reglas](https://github.com/undonescience/undone-science/blob/main/GOVERNANCE.md#challenges).
