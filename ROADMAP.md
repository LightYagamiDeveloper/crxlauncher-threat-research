---
repo: LightYagamiDeveloper/crxlauncher-threat-research
tags: [roadmap]
---
# Roadmap

## Obiettivo

Raccogliere e validare artefatti di threat intelligence (IOC, bundle STIX,
regole Sigma e YARA) per la ricerca sull'estensione Chrome CRXLauncher, con
gli strumenti che ne controllano l'integrità.

## Fatto recente

- 2026-11-21: rianalisi senza soppressioni completata. `ruff check .` e
  `ruff format --check .` puliti, `mypy` pulito,
  `pytest tests --cov=scripts` con 26 test e copertura 95%,
  `bandit -r scripts tests` con 0 issue, `pip-audit -r requirements.txt`
  senza vulnerabilità, `yamllint` pulito e `python scripts/check_artifacts.py`
  con exit 0.
- Corretti alias di tipo, sezione di configurazione coverage, stub PyYAML in
  CI e l'annuncio di tipo delle regole YARA compilate.

## In corso

- Nessuna PR aperta.
- CI rossa per l'upload su Codacy (404, token vecchio) secondo il piano di
  manutenzione del 22/12.

## Prossimi passi

1. Portare al 100% la copertura di `scripts/check_artifacts.py` e tenerla
   in CI.
2. Validare le regole Sigma convertendole in almeno un backend
   (`sigma-cli`).
3. Aggiungere uno snippet di policy enterprise Chromium e un esempio di
   query SIEM.
4. Ricontrollare l'estensione rispetto all'ultima versione del Web Store e
   aggiornare le regole solo con indicatori verificati.
5. Allineare il testo del README alle prove del report (vedi "Open
   decisions" in SPEC.md).
6. Registrare in README e CHANGELOG la risposta del fornitore alla
   segnalazione, quando arriva.
7. Portare le regole YARA nello scanner di Sentinella.
8. Redigere il segreto GA4 dell'estensione analizzata nel materiale
   pubblicato.
9. Decidere se `poc/` resta nel repository pubblico.
10. Major arretrate: da definire con un controllo aggiornato delle
    dipendenze Python.

## Problemi noti

- CI rossa: upload su Codacy con errore 404 per token vecchio.
- Segreto GA4 ancora presente nel materiale pubblicato.
- Risposta del fornitore alla disclosure non ancora registrata.

## Blocchi

- Rigenerare `CODACY_PROJECT_TOKEN` (Light).
- Conferma della risposta del fornitore.
- Decisione di Light sulla pubblicazione di `poc/`.
