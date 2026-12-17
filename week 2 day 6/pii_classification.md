# PII Classification – Olist Customers Dataset

## 1. Dataset Classification

Overall classification: Confidential

## 2. Column-wise Classification

| Column | Classification | Reason | Protection Strategy |
|---|---|---|---|
| customer_id | Pseudonymous identifier | Identifies a customer record | Restrict access; tokenise for external sharing |
| customer_unique_id | Pseudonymous identifier | Links records belonging to the same customer | Tokenisation and access control |
| customer_zip_code_prefix | Quasi-identifier | Can help narrow down a person's location | Mask or generalise where possible |
| customer_city | Personal/location-related data | Provides city-level location | Limit access and aggregate for reporting |
| customer_state | General location data | Provides state-level location | Use aggregated reporting |

## 3. Protection Strategies

- Mask identifiers when displaying sample data.
- Use tokenisation for customer identifiers in analytics datasets.
- Restrict access to identifiable customer records.
- Share aggregated results with dashboard consumers.
- Apply data retention and deletion policies.
- Process personal data only for an authorised purpose.

## 4. Conclusion

Customer identifiers and location information should be protected through access controls, masking, tokenisation and appropriate data minimisation practices.