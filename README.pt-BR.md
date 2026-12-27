# 📔 ARA 5310 · Planejador · Diário Emocional

[![CI](https://github.com/allyxzs/ara5310/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5310/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5310/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5310/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5310/)

## Sobre
Agent local-first e trilíngue para **Diário Emocional** no papel de **Planejador**. Planeje tarefas, prazos, orçamento e contagem regressiva.

- 📔 Metas de diário emocional
- 📔 Kit de diário emocional
- 📔 Calendário de diário emocional
- 📔 Favoritos de diário emocional

## Print
![ARA 5310 screenshot](docs/screenshot.png)

## Demonstração
![ARA 5310 demo](docs/demo.gif)

## Como usar
Abra a página ao vivo, escolha English, Português ou Español (a escolha fica salva) e use as ferramentas da página. Suas entradas são salvas automaticamente neste navegador.

## Privacidade e limites
Tudo roda localmente: os dados ficam no seu navegador (localStorage), sem contas e sem rastreamento. Conteúdo educativo de bem-estar: não faz diagnóstico e não substitui terapia nem acompanhamento profissional. Em crise, procure ajuda profissional ou de emergência.

## Desenvolvimento
Crystal is the primary language: the tested core lives in `src/ara5310.cr` with specs in `spec/ara5310_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
