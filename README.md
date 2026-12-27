# CRXLauncher: Threat Intelligence, Vulnerability Dossier & Forensic Analysis

![CI](https://github.com/LightYagamiDeveloper/crxlauncher-threat-research/actions/workflows/ci.yml/badge.svg)
![License](https://img.shields.io/github/license/LightYagamiDeveloper/crxlauncher-threat-research)
![Stars](https://img.shields.io/github/stars/LightYagamiDeveloper/crxlauncher-threat-research)
![Python](https://img.shields.io/badge/python-3.12%2B-blue) ![Versione](https://img.shields.io/badge/Versione-0.1.0-blue)
![Ruff](https://img.shields.io/endpoint?url=https://raw.githubusercontent.com/astral-sh/ruff/main/assets/badge/v2.json)

Static threat-intelligence artifacts (IOCs, STIX bundles, Sigma rules, YARA
rules) for the CRXLauncher Chrome extension research project, plus the tooling
that validates their integrity.

## Cos'è

Dossier di ricerca sulla estensione Chrome CRXLauncher: indicatori di
compromissione (IOC), bundle STIX 2.1, regole Sigma e YARA, più lo script
`scripts/check_artifacts.py` che ne valida forma e coerenza senza eseguire gli
artefatti. Il contesto metodologico è in [SPEC.md](SPEC.md), il rapporto in
[RESEARCH_REPORT.md](RESEARCH_REPORT.md), le decisioni in
[docs/adr/](docs/adr/README.md).

## Stato

Progetto di ricerca, versione `0.1.0` (`pyproject.toml`). Gli artefatti sono
validati in CI a ogni push su `main` e a ogni pull request: lint e formattazione
(ruff), tipi (mypy), YAML (yamllint), validazione artefatti, pytest con
copertura, bandit e pip-audit (`.github/workflows/ci.yml`). Roadmap in
[ROADMAP.md](ROADMAP.md), storico in [CHANGELOG.md](CHANGELOG.md).

## Requisiti

- Python 3.12 o superiore (`requires-python` in `pyproject.toml`; la CI usa 3.14).
- Dipendenze runtime: `PyYAML>=6.0`, `yara-x>=1.25.0`.
- Dipendenze di sviluppo: bandit, mypy, pip-audit, pytest, pytest-cov, ruff,
  types-PyYAML (extra `dev` in `pyproject.toml`).

## Installazione

```bash
python -m venv .venv
source .venv/bin/activate
python -m pip install --require-hashes --only-binary :all: -r requirements.txt
```

## Utilizzo

```bash
python scripts/check_artifacts.py
```

The checker exits with code `0` when every artifact (IOC list, STIX bundle,
Sigma and YARA rules) is valid, and with code `1` otherwise.

## Sviluppo

```bash
python -m pip install --only-binary :all: bandit==1.9.4 coverage==7.17.5 mypy==2.4.1 pip-audit==2.10.1 pytest==9.2.0 pytest-cov==7.1.0 ruff==0.17.6 types-PyYAML==6.0.12.20261122
ruff check .
ruff format --check .
mypy
python -m pytest tests --cov=scripts --cov-report=term-missing
bandit -r scripts tests
pip-audit -r requirements.txt
```

## Test

Comando usato dalla CI (dalla radice del repo, con le dipendenze di sviluppo
installate):

```bash
python -m pytest tests --cov=scripts --cov-report=term-missing
```

La soglia di copertura è `fail_under = 80` (`[tool.coverage.report]` in
`pyproject.toml`). Validazione degli artefatti: `python scripts/check_artifacts.py`
(exit `0` se IOC, STIX, Sigma e YARA sono validi, `1` altrimenti).

## Struttura

```text
threat-intel/   IOC (iocs.json fonte di verità, iocs.csv) e bundle STIX 2.1
rules/          regole Sigma (*.yml) e YARA (*.yar)
scripts/        check_artifacts.py, validatore statico degli artefatti
tests/          suite pytest del validatore
docs/           indice documentazione e ADR
poc/            artefatto proof-of-concept (postmessage_audit.html)
```

## Documentazione

- [Indice della documentazione](docs/README.md)
- [Architettura](ARCHITECTURE.md)
- [Specifica](SPEC.md)
- [Roadmap](ROADMAP.md)
- [FAQ](FAQ.md)
- [Glossario](GLOSSARY.md)
- [Risoluzione dei problemi](TROUBLESHOOTING.md)
- [Osservabilità](OBSERVABILITY.md)

## Contribuzione

Vedi [CONTRIBUTING.md](CONTRIBUTING.md). Per nuovi artefatti:

1. Aggiornare `threat-intel/iocs.json` (fonte di verità) e
   `threat-intel/iocs.csv`.
2. Aggiornare `threat-intel/stix_bundle.json`.
3. Aggiungere/aggiornare le regole in `rules/`.
4. Eseguire `python scripts/check_artifacts.py` e la suite pytest.

## Sicurezza

Vedi [SECURITY.md](SECURITY.md).

## Licenza

MIT: vedi [LICENSE](LICENSE). Copyright (c) 2026 Security Research Team.

## Crediti

- Autore e manutentore: Light Yagami ([@LightYagami28](https://github.com/LightYagami28)),
  ricerca, regole e manutenzione ([AUTHORS.md](AUTHORS.md)).
- Strumenti e formati: YARA-X, PyYAML, yamllint, formato regole Sigma, STIX 2.1
  (OASIS) — dettagli in [ACKNOWLEDGMENTS.md](ACKNOWLEDGMENTS.md) e licenze in
  [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).
