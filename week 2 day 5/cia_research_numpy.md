 1. What is NumPy Broadcasting?

**Broadcasting** is NumPy’s way of handling binary operations between arrays of different shapes. Instead of forcing arrays to have the exact same dimensions, NumPy stretches (or "broadcasts") the smaller array to match the larger one’s shape, without actually copying the data in memory. This makes it incredibly fast and memory-efficient.

**The Rules (Simplified for Logic Thinking):**
1. If arrays do not have the same number of dimensions, pad the shape of the smaller array with 1s on its left until both shapes match.
2. If shapes differ in any dimension, one of them must be 1 (so it’s repeated) or they must be equal.
3. If an array has a size 1 dimension, it is repeated to match the size in the other array.

### 2. Practical Data Analysis Example: Customer Spend Analysis

**Scenario:**
You are a Data Analyst at a product-based company. You have:
- A list of **1,000 customers’ monthly spend**: `customer_spend` (shape: `(1000,)`)
- A list of **5 discount tiers** (e.g., 5%, 10%, 15%, 20%, 25%): `discount_tiers` (shape: `(5,)`)

**Goal:**
Calculate the **final price** that each customer would pay if assigned to each discount tier. This creates a **1,000 x 5 matrix** of final prices, allowing you to analyze which discount strategy yields the highest revenue for each customer segment.

