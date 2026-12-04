# CIA Research – Exploratory Data Analysis (EDA) Using Pandas

## Research Overview

CIA provided reference material explaining how Pandas methods are used in real-world Exploratory Data Analysis (EDA).

The key takeaway is that EDA is not just about writing code. It is about asking meaningful questions about a dataset, understanding its structure, identifying data-quality issues, and discovering useful patterns.

## 1. Understanding Dataset Structure and Size

| Pandas Method | Purpose |
|---|---|
| `df.head(n)` | Displays the first n rows of a dataset. |
| `df.shape` | Returns the number of rows and columns. |
| `df.info()` | Displays column names, data types, non-null counts and memory usage. |
| `df.columns` | Displays all column names. |

**Business importance:** These methods help analysts understand the dataset before beginning detailed analysis.

## 2. Quantitative Summary

| Pandas Method | Purpose |
|---|---|
| `df.describe()` | Generates statistical summaries of numerical columns. |
| `df.describe(include=['object'])` | Summarises categorical and text columns. |

The numerical summary includes count, mean, standard deviation, minimum, maximum and quartiles.

The categorical summary includes count, unique values, most frequent value and its frequency.

**Business importance:** Helps identify unusual values, understand distributions and obtain an initial statistical overview.

## 3. Handling Missing Data

| Pandas Method | Purpose |
|---|---|
| `df.isna().sum()` | Counts missing values in each column. |
| `df.dropna()` | Removes rows or columns containing missing values. |
| `df.fillna(value)` | Replaces missing values with a specified value. |

**Business importance:** Missing data can affect analysis accuracy. Analysts should understand why values are missing before deciding whether to remove or replace them.

## 4. Identifying and Removing Duplicates

| Pandas Method | Purpose |
|---|---|
| `df.duplicated().sum()` | Counts duplicate rows. |
| `df.drop_duplicates()` | Removes duplicate rows. |

**Business importance:** Duplicate records can result in incorrect counts, revenue calculations and reporting. Analysts should verify whether records are genuinely duplicated before removing them.

## 5. Statistical Insights and Relationships

| Pandas Method | Purpose |
|---|---|
| `df['column'].value_counts()` | Counts the occurrences of each unique value. |
| `df['column'].value_counts(normalize=True)` |