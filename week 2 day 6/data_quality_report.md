# Week 2 Day 6 – Data Governance Report

## Dataset
Olist Customers Dataset

## 1. DAMA Data Quality Assessment

Evaluated the dataset using the six DAMA-DMBOK data quality dimensions:

- Completeness: Checked missing values.
- Accuracy: Validated ZIP code ranges.
- Consistency: Checked city formatting.
- Timeliness: Not measurable due to the absence of ingestion timestamps.
- Uniqueness: Checked duplicate customer IDs.
- Validity: Checked state code formats.

## 2. Great Expectations

Created eight data quality expectations covering:
- Missing values
- Duplicate customer IDs
- ZIP code range
- State code format
- Customer city completeness
- Customer ID length

Validated the original dataset against the expectation suite.

## 3. Error Injection

Introduced three intentional data quality errors:
1. Missing customer ID.
2. Invalid ZIP code.
3. Invalid state code.

Validated the corrupted dataset and checked whether Great Expectations detected the failures.

## 4. Data Contract

Created a YAML data contract defining:
- Producer and consumer responsibilities.
- Dataset schema.
- Required fields.
- Uniqueness and validity rules.
- PII classification.

## 5. PII Classification

Classified customer identifiers and location fields and proposed masking, tokenisation, access restrictions and aggregation strategies.

## Tools Used
Python, Pandas, NumPy, Great Expectations 1.8.1, YAML and Jupyter Notebook.

## Conclusion
Completed practical data governance exercises covering data quality assessment, automated validation, data contracts and PII protection.
