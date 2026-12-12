// Create customers

CREATE (c1:Customer {id: 'C1', name: 'Customer 1'}),
       (c2:Customer {id: 'C2', name: 'Customer 2'}),
       (c3:Customer {id: 'C3', name: 'Customer 3'});


// Create products

CREATE (p1:Product {name: 'Wireless Mouse'}),
       (p2:Product {name: 'Yoga Mat'}),
       (p3:Product {name: 'Desk Lamp'});


// Create categories

CREATE (c1:Category {name: 'Electronics'}),
       (c2:Category {name: 'Fitness'}),
       (c3:Category {name: 'Home'});


// Connect products to their categories

MATCH (p:Product {name: 'Wireless Mouse'})
MATCH (c:Category {name: 'Electronics'})
CREATE (p)-[:BELONGS_TO]->(c);

MATCH (p:Product {name: 'Yoga Mat'})
MATCH (c:Category {name: 'Fitness'})
CREATE (p)-[:BELONGS_TO]->(c);

MATCH (p:Product {name: 'Desk Lamp'})
MATCH (c:Category {name: 'Home'})
CREATE (p)-[:BELONGS_TO]->(c);


// Connect customers to purchased products

MATCH (c:Customer {id: 'C1'})
MATCH (p:Product {name: 'Wireless Mouse'})
CREATE (c)-[:PURCHASED]->(p);

MATCH (c:Customer {id: 'C1'})
MATCH (p:Product {name: 'Yoga Mat'})
CREATE (c)-[:PURCHASED]->(p);

MATCH (c:Customer {id: 'C2'})
MATCH (p:Product {name: 'Desk Lamp'})
CREATE (c)-[:PURCHASED]->(p);

MATCH (c:Customer {id: 'C3'})
MATCH (p:Product {name: 'Yoga Mat'})
CREATE (c)-[:PURCHASED]->(p);

// Create reviews

CREATE (r1:Review {
    id: 'R1',
    text: 'Works fine but the battery died in a week.',
    sentiment: 'mixed'
}),
(r2:Review {
    id: 'R2',
    text: 'Exactly what I needed, five stars!',
    sentiment: 'positive'
}),
(r3:Review {
    id: 'R3',
    text: 'Arrived broken, waste of money.',
    sentiment: 'negative'
}),
(r4:Review {
    id: 'R4',
    text: "It's okay, nothing special.",
    sentiment: 'neutral'
});


// Connect customers to their reviews and reviewed products

MATCH (c:Customer {id: 'C1'})
MATCH (r:Review {id: 'R3'})
MATCH (p:Product {name: 'Wireless Mouse'})
CREATE (c)-[:WROTE]->(r),
       (r)-[:REVIEWS]->(p);

MATCH (c:Customer {id: 'C1'})
MATCH (r:Review {id: 'R2'})
MATCH (p:Product {name: 'Yoga Mat'})
CREATE (c)-[:WROTE]->(r),
       (r)-[:REVIEWS]->(p);

MATCH (c:Customer {id: 'C2'})
MATCH (r:Review {id: 'R4'})
MATCH (p:Product {name: 'Desk Lamp'})
CREATE (c)-[:WROTE]->(r),
       (r)-[:REVIEWS]->(p);

MATCH (c:Customer {id: 'C3'})
MATCH (r:Review {id: 'R1'})
MATCH (p:Product {name: 'Yoga Mat'})
CREATE (c)-[:WROTE]->(r),
       (r)-[:REVIEWS]->(p);

// Find all products purchased by customers
// who left at least one negative review

MATCH (c:Customer)-[:WROTE]->(r:Review)
WHERE r.sentiment = 'negative'

MATCH (c)-[:PURCHASED]->(p:Product)

RETURN DISTINCT p.name AS product
ORDER BY product;