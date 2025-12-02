
-- PRODUCT TABLE CREATION
--================================================================
CREATE TABLE product(
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    quantity INT DEFAULT 1
);


-- CHECKING ALL PRODUCTS
--========================================================
SELECT * FROM product ORDER BY id ASC;


-- SINGLE INSERT
--======================================================
INSERT INTO product (name, quantity)
VALUES ('shoe');

-- check after insert
SELECT * FROM product ORDER BY id ASC;


-- MULTIPLE INSERT
--====================================================================
INSERT INTO product (name, quantity)
VALUES
('purse', 10),
('mobile', 5),
('mouse', 3),
('keyboard', 2);

-- check again
SELECT * FROM product ORDER BY id ASC;




-- COSTUMER TABLE (FROM YOUR CRUD EXAMPLES)
--========================================================
CREATE TABLE costumer(
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE
);


-- INSERT SOME COSTUMERS
--==============================================================
INSERT INTO costumer (name, email)
VALUES
('subham', 'subham@gmail.com'),
('subham2', 'subham2@gmail.com'),
('satya', 'satya2@gmail.com'),
('subham5', 'subham5@gmail.com');

-- check data
SELECT * FROM costumer;



-- UPDATE OPERATION
--========================================================================
UPDATE costumer
SET email = 'updatedemail@gmail.com'
WHERE id = 2;


-- DELETE OPERATION
--========================================================
DELETE FROM costumer
WHERE id = 1;

--========================================================
-- FINAL SELECT (CHECK REMAINING DATA)
--========================================================
SELECT name, email FROM costumer;
