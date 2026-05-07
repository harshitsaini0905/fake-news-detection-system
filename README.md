# Fake News Detection System

This project is a simple **Fake News Detection System** developed for the subject **Artificial Intelligence**. The project uses Natural Language Processing (NLP) and Deep Learning concepts in **R** to classify a news article as **Real** or **Fake**.

## Project Objective
The main objective of this project is to detect fake news using text analysis, preprocessing, and classification techniques. The system accepts news text as input, processes it, extracts useful features, and predicts the output label.

## Tools and Technologies
- R Programming
- keras
- tensorflow
- shiny
- tm
- tidyverse
- tokenizers
- ggplot2

## Project Structure
```text
fake-news-detection-system/
│── README.md
│── requirements.txt
│── fake_news_model.R
│── app.R
│── sample_news.csv
│── dataset/
│── screenshots/
│── report/
```

## Dataset Format
The dataset should be a CSV file with at least the following columns:
- `text` → news article text
- `label` → fake or real

Example:

| text | label |
|------|-------|
| This is a sample fake news headline | fake |
| Government announces new education policy | real |

## How to Run the Project
1. Install R and RStudio.
2. Install required packages.
3. Place the dataset file in the project folder.
4. Run `fake_news_model.R` to train the model.
5. Run `app.R` to start the Shiny interface.

## Installation of Packages
```r
install.packages(c("shiny", "tm", "ggplot2", "readr", "dplyr", "tokenizers"))
install.packages("keras")
library(keras)
install_keras()
```

## Output
The model predicts whether the input news is fake or real. The Shiny app provides a basic user interface for testing a news statement.

## Academic Use
This repository is prepared for academic submission and demonstration purposes.
