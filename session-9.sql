USE hrdb;


CREATE TABLE delivery_partners (
partner_id INT PRIMARY KEY,
partner_name VARCHAR(50),
manager_id INT,
FOREIGN KEY (manager_id) REFERENCES delivery_partners(partner_id)
);


INSERT INTO delivery_partners
(partner_id, partner_name, manager_id)
VALUES
(1, 'Asha', NULL),
(2, 'Bharat', NULL),
(3, 'Chitra', 1),
(4, 'Dev', 1),
(5, 'Esha', 2),
(6, 'Farhan', 2),
(7, 'Gita', 3),
(8, 'Harsh', 3);


SELECT
p.partner_name,
m.partner_name AS manager_name
FROM delivery_partners p
LEFT JOIN delivery_partners m
ON p.manager_id = m.partner_id;





-- Q2
CREATE TABLE meal_types (
meal_id INT PRIMARY KEY,
meal_name VARCHAR(30)
);

INSERT INTO meal_types
VALUES
(1, 'Veg'),
(2, 'Jain'),
(3, 'Diet');

CREATE TABLE delivery_slots (
slot_id INT PRIMARY KEY,
slot_name VARCHAR(30)
);

INSERT INTO delivery_slots
VALUES
(1, 'Lunch'),
(2, 'Dinner');

SELECT
m.meal_name,
d.slot_name
FROM meal_types m
CROSS JOIN delivery_slots d;


-- Q3 
CREATE TABLE customer_feedback (
feedback_id INT PRIMARY KEY,
customer_id INT,
rating INT CHECK (rating BETWEEN 1 AND 5)
);


INSERT INTO customer_feedback
(feedback_id, customer_id, rating)
VALUES
(1, 1, 5),
(2, 2, 4),
(3, 3, 5),
(4, 4, 3),
(5, 5, 4),
(6, 6, 5),
(7, 99, 2),
(8, 100, 1);

-- left join 
SELECT
cf.feedback_id,
cf.customer_id,
cf.rating,
c.customer_name
FROM customer_feedback cf
LEFT JOIN customers c
ON cf.customer_id = c.customer_id
WHERE c.customer_id IS NULL;

-- Right join 
SELECT
cf.feedback_id,
c.customer_id,
cf.rating,
c.customer_name
FROM customer_feedback cf
RIGHT JOIN customers c
ON cf.customer_id = c.customer_id
WHERE cf.feedback_id IS NULL;

