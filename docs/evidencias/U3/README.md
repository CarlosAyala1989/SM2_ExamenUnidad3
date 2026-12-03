# Evidencia del examen de Unidad III

## Punto 3: versión y número de compilación

- Captura de la pantalla `Acerca de`: [punto3-version-run5.png](punto3-version-run5.png).
- APK instalado: artefacto `app-1.0.0-5` de la [ejecución #5 de GitHub Actions](https://github.com/CarlosAyala1989/SM2_ExamenUnidad3/actions/runs/47208136461).

La app instalada desde el artefacto muestra la versión `1.0.0` y el número de compilación `5`. Estos valores coinciden con la ejecución #5: el workflow obtiene la versión desde `pubspec.yaml` en ramas y desde la etiqueta `vX.Y.Z` en tags; usa `github.run_number` como `versionCode`, que cambia en cada ejecución.
