# Orders Data Analysis, LLM Evaluation and Knowledge Graph

## Technologies Used

- Python
- Pandas
- Neo4j
- Cypher

## Part A: Orders Data Analysis

### Approach

- Standardized product and category names.
- Filled missing categories using existing product-category information.
- Calculated revenue using quantity and unit price.
- Grouped revenue by category.
- Identified the top two best-selling products by quantity.

### Revenue per Category

| Category | Revenue |
|---|---:|
| Electronics | 100.00 |
| Fitness | 105.00 |
| Home | 25.00 |

### Top 2 Best-Selling Products

| Product | Quantity |
|---|---:|
| Yoga Mat | 7 |
| Wireless Mouse | 5 |

### Assumption

The missing category for Yoga Mat was filled using its existing Fitness category.

## Part B: LLM Sentiment Evaluation

The reference labels were compared with the LLM-generated labels to calculate accuracy.

### Results

- Total reviews: 4
- Correct predictions: 2
- Incorrect predictions: 2
- Accuracy: 50%

The model correctly classified clearly positive and negative reviews but struggled with mixed and neutral sentiments.

A detailed discussion of ambiguous cases is available in `evaluation.md`.

## Part B: Knowledge Graph

The knowledge graph was created and tested using Neo4j and Cypher.

### Nodes

- Customer
- Product
- Category
- Review

### Relationships

- Customer — PURCHASED → Product
- Product — BELONGS_TO → Category
- Customer — WROTE → Review
- Review — REVIEWS → Product

### Graph Results

- Total nodes: 13
- Total relationships: 15

### Query Objective

Find all products purchased by customers who left at least one negative review.

### Query Results

| Product |
|---|
| Wireless Mouse |
| Yoga Mat |

Both products were purchased by Customer 1, who left a negative review.

### Assumptions

Sample customer identities, purchase relationships and review associations were created because the assignment did not provide these details.

Reference sentiment labels were used for the Review nodes.

## How to Run

Install the dependencies:

`python3 -m pip install -r requirements.txt`

Run Part A:

`python3 orders.py`

Run the sentiment evaluation:

`python3 evaluation.py`

For the Knowledge Graph, connect to an empty Neo4j database and execute the statements in `knowledge_graph.cypher` individually in order. Run the creation statements only once to avoid duplicate nodes and relationships.



## Screenshots

### Knowledge Graph

![Knowledge Graph](screenshots/knowledge_graph.png)

### Query Results

![Query Results](screenshots/query_results.png)