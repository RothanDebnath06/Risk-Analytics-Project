# Risk Analytics Project

Modelling claim frequency, severity and aggregate losses for a French motor insurance portfolio, using R.

## Research question
How much could an insurer holding this portfolio expect to pay out in a year, and how large could losses be in a particularly bad year?

This is broken into two parts:
1. **Frequency** – how often do policyholders make claims?
2. **Severity** – when a claim is made, how large is it?

These are then combined, by simulating many possible years, to estimate the distribution of total annual losses, including a typical year and a bad (e.g. 1-in-200) year.

## Data
French motor third-party liability dataset (freMTPL2), available on Kaggle:
https://www.kaggle.com/datasets/karansarpal/freMTPL2-french-motor-tpl-insurance-claims

- `freMTPL2freq.csv` – policy details and number of claims
- `freMTPL2sev.csv` – individual claim amounts

The data files are not included in this repository due to their size. Download them from Kaggle and place them in the same folder as the R script.

## Tools
- R / RStudio
- Mistral Vibe (AI coding assistant)

## Status
Early stages – currently exploring the data.
