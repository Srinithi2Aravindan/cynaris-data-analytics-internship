The Core Difference

| Feature | `pd.merge()` | `pd.concat()` |
| :---    | :---         |          :--- |
| **Analogy** | SQL `JOIN` | SQL `UNION` |
| **Purpose** | Combines data **width-wise** (adds new columns) based on a common key. | Combines data **height-wise** (adds new rows) by stacking DataFrames. |
| **Requirement** | Needs a common column (key) to join on. | Needs similar column structures (or handles missing columns with NaN). |
| **Use Case** | Enriching one dataset with details from another (e.g., User ID → User Name). | Aggregating data from multiple sources with the same schema (e.g., Jan Sales + Feb Sales). |

---

### 📊 Practical Data Pipeline Example

Imagine you are analyzing customer behavior. You have two separate data sources:
1.  **`customers.csv`**: Contains basic user profile info (ID, Name, Age, City).
2.  **`transactions.csv`**: Contains purchase history (Order_ID, User_ID, Product, Amount, Date).

#### Step 1: Load the Data
```python
import pandas as pd

# Simulating data from CSVs
customers = pd.DataFrame({
    'User_ID': [101, 102, 103],
    'Name': ['Alice', 'Bob', 'Charlie'],
    'City': ['New York', 'London', 'Tokyo']
})

transactions = pd.DataFrame({
    'Order_ID': ['A001', 'A002', 'B001', 'C001'],
    'User_ID': [101, 102, 103, 102],
    'Product': ['Laptop', 'Mouse', 'Phone', 'Keyboard'],
    'Amount': [1200.0, 50.0, 900.0, 30.0]
})
```

#### Step 2: Using `pd.merge()` (The "JOIN")
**Goal:** We want to know which *customers* made purchases, including their names and cities. We are adding columns from `customers` to `transactions`.
