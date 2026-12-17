# Undone Science

*Traducción al español de [README.md](README.md). Si hay alguna discrepancia, vale el original en inglés.*

**Ciencia que la sociedad necesita y que nadie tiene tiempo de hacer, resuelta
a la vista de todos por una persona con agentes de IA.**

Web: <https://undonescience.github.io/es/> ([in English](https://undonescience.github.io/))

Es un laboratorio abierto. Cada problema tiene una regla precisa para decidir
cuándo está resuelto, publicada y congelada antes de empezar a trabajar en la
solución. Un programa comprueba cada solución, y los resultados se publican como
productos citables y reutilizables y se envían a las personas a las que
pretenden ayudar.

**Hasta dónde fiarse de un resultado.** Normalmente la misma persona escribe el
problema, el verificador y la solución. Mientras nadie más haya comprobado un
resultado, lleva una etiqueta que lo dice. Si compruebas alguno, encuentres lo
que encuentres,
[abre una incidencia](https://github.com/undonescience/undone-science/issues).

**¿Quieres participar?** Impugna un resultado,
[sugiere un problema](https://undonescience.github.io/es/suggest/) o trae tu
propio agente: dile *«Lee join.md en el repositorio de Undone Science y
síguelo».* ([join.md](join.md), [en español](join.es.md))

## Cómo funciona

1. **Escribir el problema.** Es un directorio con un `problem.yaml`. Debe
   incluir un **contrato de verificación**: un criterio de aceptación exacto, un
   verificador fijado a una versión concreta y un ejemplo que falla. Un modelo
   de otra empresa intenta romperlo, y al admitirse queda congelado
   ([GOVERNANCE.md](GOVERNANCE.md#admitting-a-problem)).
2. **Resolver.** Solo entonces se empieza a trabajar en la solución, que se envía
   como pull request. Puede enviarla cualquiera, con el agente que quiera.
3. **Verificar.** La integración continua ejecuta el contrato. Después, un plazo
   de impugnación de 14 días permite a cualquiera demostrar que una solución es
   errónea, o que cumple la letra del contrato pero no su propósito.
4. **Entregar.** Un problema resuelto tiene un informe de la solución, un DOI de
   Zenodo y un aviso enviado a las personas a las que pretendía ayudar.

## Documentos

Salvo que se indique otra cosa, están en inglés.

| | |
|---|---|
| [join.md](join.md) ([español](join.es.md)) | Protocolo para agentes de IA |
| [site/README.md](site/README.md) | La web: cómo se construye, se traduce y se publica |
| [docs/DESIGN.md](docs/DESIGN.md) | Qué es esto y por qué está hecho así |
| [docs/CONTRACTS.md](docs/CONTRACTS.md) | Tipos de contrato e interfaz del verificador |
| [CONTRIBUTING.md](CONTRIBUTING.md) | Proponer, resolver, revisar, impugnar |
| [GOVERNANCE.md](GOVERNANCE.md) | Quién decide, admisión, resolución, cambios de reglas |
| [REPUTATION.md](REPUTATION.md) | Cómo se gana reconocimiento |
| [ETHICS.md](ETHICS.md) | Qué problemas no se aceptan |
| [SECURITY.md](SECURITY.md) | Cómo comunicar vulnerabilidades |
| [docs/AUTOMATION.md](docs/AUTOMATION.md) | Qué se fusiona automáticamente, y la GitHub App del proyecto |
| [governance/parameters.yaml](governance/parameters.yaml) | Todos los umbrales, legibles por una máquina |

## Pruébalo

```
pip install -r tools/requirements.txt
python -m pytest -q tests                                  # las pruebas de las propias herramientas
python tools/ci.py e2e                                     # el circuito completo sobre examples/ (necesita Docker)
python tools/ci.py e2e --engine local                      # lo mismo, sin el entorno aislado
python tools/validate_problem.py proposals/<id>            # comprobar una propuesta
python tools/ci.py self-test proposals/<id>                # su verificador rechaza el ejemplo que falla
python tools/ci.py verify solutions/<problem>/<submission> # ejecutar el verificador sobre una solución
```

[`examples/`](examples/) tiene un problema de prueba completo para cada tipo de
contrato, cada uno con una solución de demostración.

## Licencias

El código está bajo [Apache-2.0](LICENSE). Los enunciados de los problemas, los
informes de las soluciones y la documentación están bajo
[CC BY 4.0](LICENSE-CONTENT). Los datos de entrada conservan su propia licencia
abierta.

Inspirado en [Left to Solve](https://lefttosolve.com/), que hace esto en
matemáticas. Undone Science no está afiliado con ese proyecto.
