---
title: "El índice de calidad del aire de España, en código abierto: intenta tumbarlo"
description: "Un programa pequeño y probado que calcula el ICA a partir de datos horarios. Qué hace, qué no hace y cómo avisar si falla."
date: 2026-12-17
---

El Ministerio para la Transición Ecológica publica un mapa con el Índice
Nacional de Calidad del Aire (ICA). Si quieres calcularlo tú, para otras fechas
o para tu propio sensor, tienes que programarlo a partir de la
[norma de 2019](https://www.boe.es/buscar/act.php?id=BOE-A-2019-4494) y de su
[anexo de 2020](https://www.boe.es/buscar/doc.php?id=BOE-A-2020-10426).

Lo he convertido en un problema de Undone Science, un proyecto pequeño y nuevo
que mantengo yo. También la solución es mía, escrita con un agente de IA
(Claude Code). Supera los 128 casos de prueba del problema, que se fijaron antes
de admitirlo. Eso no demuestra que esté bien: por eso te pido que la revises.

## Qué hace

Recibe las mediciones horarias de una estación y devuelve la categoría de cada
contaminante (NO2, SO2, O3, PM10 y PM2,5) y el índice de la estación, que es la
peor de todas.

Es un solo archivo de Python 3.12, sin dependencias, con licencia Apache-2.0.
[Descarga `ica.py`](https://raw.githubusercontent.com/undonescience/undone-science/main/solutions/spain-ica-reference-implementation/undonescience-20261201/ica.py)
y, en la misma carpeta, ejecuta:

```python
from ica import compute

horas = [{"NO2": 35, "O3": 60, "PM2.5": 12}] * 24
print(compute(horas))
```

El índice sale «Razonablemente buena», por el ozono y las partículas. SO2 y
PM10 aparecen vacíos porque no hay datos.

## Lo que la norma no dice

Hubo que decidir varias cosas. Son decisiones del proyecto, no una aclaración
oficial:

- Se redondea al entero antes de clasificar, y las mitades suben (10,5 → 11).
- Una media necesita el 75 % de las horas: 6 de 8 para el ozono y 18 de 24 para
  las partículas.
- Los valores negativos o erróneos se descartan hora a hora, antes de hacer la
  media.

## Lo que no hace

- **No rellena huecos con datos modelizados.** El índice oficial usa el modelo
  europeo CAMS cuando falta una hora, así que el resultado puede no coincidir
  con el del mapa.
- No descarga datos: los pones tú.
- No da consejos de salud.

## Dos avisos

La norma puede cambiar. En 2025 el Ministerio abrió una
[consulta pública](https://www.miteco.gob.es/content/dam/miteco/es/calidad-y-evaluacion-ambiental/sgalsi/atm%C3%B3sfera-y-calidad-del-aire/participaci%C3%B3n-p%C3%BAblica-/calidad-del-aire/250919_CPP%20orden%20ministerial%20ICA.pdf)
para adaptar el índice al nuevo índice europeo, con otras bandas y con valores
de una hora. No he encontrado que el cambio se haya aprobado. Este programa
calcula el índice de 2020.

Y puede que no sea lo único que hay. A principios de diciembre no encontré
ninguna implementación abierta de esta metodología. Hoy sé de
[al menos un proyecto](https://github.com/nekosphera/calidad-aire) que aplica
las mismas bandas y medias sobre datos de Andalucía. Lo que ofrece el nuestro
es una función que puedes reutilizar, con las decisiones por escrito y
[casos de prueba públicos](https://github.com/undonescience/undone-science/blob/main/problems/spain-ica-reference-implementation/tests/cases.json).

## Intenta tumbarlo

Pruébalo con los datos de tu estación. Si algún resultado no te cuadra,
[abre una incidencia](https://github.com/undonescience/undone-science/issues/new)
con los datos de entrada, lo que sale y lo que esperabas. Se necesita una cuenta
gratuita de GitHub.

Además, hasta el **23 de diciembre** está abierto el plazo de impugnación
formal. Solo admite cuatro motivos (por ejemplo, que la solución engañe al
verificador o que no se pueda reproducir) y tiene
[sus reglas](https://github.com/undonescience/undone-science/blob/main/GOVERNANCE.md#challenges).
Un fallo de cálculo corriente va mejor como incidencia normal.
