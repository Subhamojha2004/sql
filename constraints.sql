-- PRODUCT TABLE WITH CONSTRAINTS

CREATE TABLE product (
    id SERIAL PRIMARY KEY, 
    -- PRIMARY KEY ensures every row is uniquely identifiable
    -- SERIAL auto-generates increasing integer values

    name VARCHAR(100) NOT NULL,
    -- NOT NULL ensures product name must be provided
    -- Prevents blank or missing names

    quantity INT DEFAULT 1 CHECK (quantity > 0),
    -- DEFAULT sets a value automatically when nothing is given
    -- CHECK ensures only positive quantities are allowed
);


-- SHOW ALL PRODUCTS
SELECT * FROM product ORDER BY id ASC;



-- COSTUMER TABLE 

CREATE TABLE costumer (
    id SERIAL PRIMARY KEY,
    -- PRIMARY KEY creates a unique identifier for each costumer

    name VARCHAR(100) NOT NULL,
    -- NOT NULL ensures every costumer must have a name

    email VARCHAR(100) NOT NULL UNIQUE,
    -- NOT NULL prevents blank emails
    -- UNIQUE ensures no two costumers can have the same email
);



SELECT * FROM costumer ORDER BY id ASC;



-- ORDERS TABLE SHOWING FOREIGN KEY USAGE
-- FOREIGN KEY maintains relational integrity by linking related tables.

CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    -- Primary identifier for each order

    costumer_id INT NOT NULL,
    -- Stores which costumer made the order
    -- NOT NULL because an order must belong to a costumer

    product_id INT NOT NULL,
    -- Stores which product was ordered
    -- NOT NULL because an order must include a product

    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    -- Automatically inserts current date and time if not provided

    FOREIGN KEY (costumer_id) REFERENCES costumer(id),
    -- FOREIGN KEY ensures the costumer ID must exist in costumer table
    -- Prevents inserting orders for non-existent costumers

    FOREIGN KEY (product_id) REFERENCES product(id)
    -- FOREIGN KEY ensures product ID must exist in product table other wise throw error
);


-- CHECK ALL ORDERS
SELECT * FROM orders ORDER BY id ASC;
