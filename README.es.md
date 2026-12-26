# 📺 ARA 4322 · Cronista · Series de TV

[![CI](https://github.com/allyxzs/ara4322/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara4322/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara4322/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara4322/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara4322/)

## Acerca de
Agente local-first y trilingüe para **Series de TV** en el rol de **Cronista**. Conduce el día: guion, bienvenida y plan B.

- 📺 Seguir temporadas
- 📺 Notas de episodios
- 📺 Final de temporada
- 📺 Lista para rever

## Captura
![ARA 4322 screenshot](docs/screenshot.png)

## Demostración
![ARA 4322 demo](docs/demo.gif)

## Cómo usar
Abre la página en vivo, elige English, Português o Español (la elección se guarda) y usa las herramientas de la página. Tus entradas se guardan automáticamente en este navegador.

## Privacidad y límites
Todo funciona localmente: los datos quedan en tu navegador (localStorage), sin cuentas y sin rastreo. Herramienta educativa: no descarga ni redistribuye obras protegidas.

## Desarrollo
Crystal is the primary language: the tested core lives in `src/ara4322.cr` with specs in `spec/ara4322_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
