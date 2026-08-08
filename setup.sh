#!/usr/bin/env bash

# ============================================================
# AdTarget — Uplift Modeling Project
# Repository Initialization Script
# ============================================================

set -e

PROJECT_NAME="adtarget-uplift-modeling"

echo "Creating project: $PROJECT_NAME"

# ------------------------------------------------------------
# Create project directories
# ------------------------------------------------------------

mkdir -p "$PROJECT_NAME"/{data/{raw,processed,external},notebooks,src,tests,models,reports,figures,dashboard}

cd "$PROJECT_NAME"

# ------------------------------------------------------------
# Create Python package files
# ------------------------------------------------------------

touch src/__init__.py
touch tests/__init__.py

# ------------------------------------------------------------
# Create project files
# ------------------------------------------------------------

touch \
    README.md \
    requirements.txt \
    .gitignore \
    .env.example \
    LICENSE \
    Makefile \
    notebooks/01_data_quality.ipynb \
    notebooks/02_experiment_analysis.ipynb \
    notebooks/03_feature_analysis.ipynb \
    notebooks/04_baseline_conversion_model.ipynb \
    notebooks/05_uplift_models.ipynb \
    notebooks/06_uplift_evaluation.ipynb \
    notebooks/07_marketing_simulation.ipynb \
    src/config.py \
    src/data_loader.py \
    src/preprocessing.py \
    src/experiment.py \
    src/models.py \
    src/evaluation.py \
    src/simulation.py \
    src/visualization.py \
    tests/test_preprocessing.py \
    dashboard/app.py

# ------------------------------------------------------------
# Create .gitkeep files for empty directories
# ------------------------------------------------------------

touch data/raw/.gitkeep
touch data/processed/.gitkeep
touch data/external/.gitkeep
touch models/.gitkeep
touch reports/.gitkeep
touch figures/.gitkeep

# ------------------------------------------------------------
# requirements.txt
# ------------------------------------------------------------

cat > requirements.txt << 'EOF'
# Core data science
numpy
pandas
scipy

# Machine learning
scikit-learn
lightgbm
xgboost

# Uplift / causal modeling
causalml

# Explainability
shap

# Visualization
matplotlib
seaborn
plotly

# Data processing
pyarrow
polars
duckdb

# Dashboard
streamlit

# Notebooks
jupyter
ipykernel

# Utilities
python-dotenv
joblib
tqdm

# Testing
pytest
EOF

# ------------------------------------------------------------
# .gitignore
# ------------------------------------------------------------

cat > .gitignore << 'EOF'
# ==============================
# Python
# ==============================
__pycache__/
*.py[cod]
*.so
.Python
*.egg-info/
dist/
build/

# ==============================
# Virtual environments
# ==============================
.venv/
venv/
env/

# ==============================
# Jupyter
# ==============================
.ipynb_checkpoints/

# ==============================
# Data
# ==============================
data/raw/*
data/processed/*
data/external/*

# Keep directory structure
!data/raw/.gitkeep
!data/processed/.gitkeep
!data/external/.gitkeep

# ==============================
# Models
# ==============================
models/*
!models/.gitkeep
*.pkl
*.joblib
*.h5
*.onnx

# ==============================
# Environment
# ==============================
.env

# ==============================
# OS
# ==============================
.DS_Store
Thumbs.db

# ==============================
# VS Code
# ==============================
.vscode/

# ==============================
# Logs
# ==============================
*.log

# ==============================
# Temporary files
# ==============================
*.tmp
*.temp
EOF

# ------------------------------------------------------------
# README
# ------------------------------------------------------------

cat > README.md << 'EOF'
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