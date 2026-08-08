# AdTarget — Uplift Modeling for Digital Advertising

> Identifying customers whose behavior is most likely to change because of advertising.

## Overview

This project applies uplift modeling and causal machine learning to a large-scale randomized advertising experiment from the Criteo AI Lab.

The objective is not simply to predict who will convert.

Instead, the project asks:

**Who is most likely to convert because of advertising?**

This distinction allows marketers to focus advertising spend on customers with the highest incremental response.

## Business Problem

Traditional conversion models identify customers who are likely to purchase.

However, some customers would purchase regardless of whether they see an advertisement.

Uplift modeling attempts to estimate the incremental effect of treatment at the individual level.

The goal is therefore to identify:

- Persuadables
- Sure Things
- Lost Causes
- Sleeping Dogs

and use these segments to improve campaign targeting and marketing ROI.

## Dataset

The dataset contains approximately 13 million observations from a randomized controlled advertising experiment.

Features include:

- f0–f11
- treatment
- exposure
- visit
- conversion

Source:

Criteo AI Lab — A Large Scale Benchmark for Uplift Modeling

## Project Pipeline

1. Data quality and exploration
2. Randomized experiment analysis
3. Treatment effect estimation
4. Baseline conversion modeling
5. Uplift modeling
6. Qini/AUUC evaluation
7. Customer uplift segmentation
8. Marketing targeting simulation
9. ROI analysis
10. Interactive dashboard

## Project Structure

```text
adtarget-uplift-modeling/
│
├── data/
│   ├── raw/
│   ├── processed/
│   └── external/
│
├── notebooks/
│   ├── 01_data_quality.ipynb
│   ├── 02_experiment_analysis.ipynb
│   ├── 03_feature_analysis.ipynb
│   ├── 04_baseline_conversion_model.ipynb
│   ├── 05_uplift_models.ipynb
│   ├── 06_uplift_evaluation.ipynb
│   └── 07_marketing_simulation.ipynb
│
├── src/
│   ├── config.py
│   ├── data_loader.py
│   ├── preprocessing.py
│   ├── experiment.py
│   ├── models.py
│   ├── evaluation.py
│   ├── simulation.py
│   └── visualization.py
│
├── models/
├── figures/
├── reports/
├── dashboard/
│   └── app.py
│
├── tests/
├── requirements.txt
├── Makefile
└── README.md
