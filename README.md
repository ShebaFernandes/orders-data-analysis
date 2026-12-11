# Orders Data Analysis

## Objective

Clean the given orders dataset and calculate the total revenue per category and the top two best-selling products by quantity.

## Technologies Used

- Python
- Pandas

## Approach

1. Convert the given dataset into a Pandas DataFrame.
2. Standardize product and category names.
3. Fill missing categories using existing product-category information.
4. Calculate revenue by multiplying quantity and unit price.
5. Group revenue by category.
6. Calculate total product quantities and identify the top two products.

## Assumption

The same product belongs to the same category. Therefore, the missing category for Yoga Mat is filled using its existing Fitness category.

## Results

| Category | Total Revenue |
|---|---:|
| Electronics | 100.0 |
| Fitness | 105.0 |
| Home | 25.0 |

Top two best-selling products:

| Product | Quantity |
|---|---:|
| Yoga Mat | 7 |
| Wireless Mouse | 5 |

## How to Run

Install the dependencies:

`pip install -r requirements.txt`

Run the Python script:

`python3 orders.py`