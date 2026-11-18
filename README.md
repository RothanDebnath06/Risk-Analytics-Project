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

## Initial findings
- ~95% of policies have no claims; a few have implausibly high counts (up to 16), likely data errors.
- Most policies have less than a full year of exposure, so frequency must be measured per year of exposure.
- Claim amounts are heavily right-skewed (median €1,172, mean €2,279, max ~€4.08m).
- The log of claim amounts looks roughly normal, suggesting a lognormal model.
- Over a third of claims sit at a few fixed amounts (e.g. €1,204, €1,128.12), likely standard payouts.
- Claim counts show slight overdispersion (variance 0.0577 vs mean 0.0532).

## Next steps
Fit frequency models (Poisson vs negative binomial) and severity models (gamma, lognormal, Weibull).
