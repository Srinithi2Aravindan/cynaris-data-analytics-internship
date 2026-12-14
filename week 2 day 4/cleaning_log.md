# Data Cleaning Log – Olist Customers Dataset

## 1. Dataset Overview
- Dataset: Olist Customers
- Original Rows: 99,441
- Original Columns: 5
- Final Rows: 99,441
- Final Columns: 5

## 2. Data Quality Assessment

| Data Quality Check | Before Cleaning |
|---|---:|
| Missing Values | 0 |
| Complete Duplicate Rows | 0 |
| Duplicate Customer IDs | 0 |
| Duplicate Customer Unique IDs | 3,345 |

## 3. Cleaning Operations

### Missing Values
- Checked using `isnull().sum()`.
- No missing values were identified.
- No imputation was required.

### Duplicate Records
- No complete duplicate rows were found.
- No duplicate customer IDs were found.
- Repeated customer_unique_id values were preserved because they do not necessarily represent duplicate records.

### String Standardisation
- Removed leading and trailing whitespace.
- Standardised customer city names to lowercase.
- Standardised customer state codes to uppercase.

### Outlier and Validity Checks
- Examined customer ZIP code prefix values.
- Checked for values outside the valid five-digit range.
- ZIP codes were not treated as statistical outliers because they are identifiers rather than continuous measurements.

## 4. Before and After Comparison

| Metric | Before | After |
|---|---:|---:|
| Rows | 99,441 | 99,441 |
| Columns | 5 | 5 |
| Missing Values | 0 | 0 |
| Complete Duplicate Rows | 0 | 0 |
| Duplicate Customer IDs | 0 | 0 |

## 5. Final Outcome
The customer dataset was inspected and standardised successfully. No records were deleted, and no missing-value imputation was necessary.

The cleaned dataset was exported as `cleaned_dataset.csv`.

## 6. Tools Used
- Python
- Pandas
- NumPy
- Jupyter Notebook