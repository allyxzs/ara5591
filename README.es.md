# 🌳 ARA 5591 · Organizador · Bosque Ribereño

[![CI](https://github.com/allyxzs/ara5591/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5591/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5591/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5591/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5591/)

## Acerca de
Agente local-first y trilingüe para **Bosque Ribereño** en el rol de **Organizador**. Organiza invitados, confirmaciones, mesas y responsabilidades.

- 🌳 Metas de bosque ribereño
- 🌳 Kit de bosque ribereño
- 🌳 Calendario de bosque ribereño
- 🌳 Favoritos de bosque ribereño

## Captura
![ARA 5591 screenshot](docs/screenshot.png)

## Demostración
![ARA 5591 demo](docs/demo.gif)

## Cómo usar
Abre la página en vivo, elige English, Português o Español (la elección se guarda) y usa las herramientas de la página. Tus entradas se guardan automáticamente en este navegador.

## Privacidad y límites
Todo funciona localmente: los datos quedan en tu navegador (localStorage), sin cuentas y sin rastreo. Herramienta educativa: orientación general, sin sustituir organismos oficiales y profesionales.

## Desarrollo
Crystal is the primary language: the tested core lives in `src/ara5591.cr` with specs in `spec/ara5591_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
