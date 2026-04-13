BEGIN TRANSACTION;
CREATE TABLE IF NOT EXISTS "assignment2" (
	"field1"	TEXT,
	"field2"	TEXT
);
INSERT INTO "assignment2" VALUES ('/* ASSIGNMENT 2 */',NULL);
INSERT INTO "assignment2" VALUES ('--Please write responses between the QUERY # and END QUERY blocks',NULL);
INSERT INTO "assignment2" VALUES ('/* SECTION 2 */',NULL);
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES ('-- COALESCE',NULL);
INSERT INTO "assignment2" VALUES ('/* 1. Our favourite manager wants a detailed long list of products','but is afraid of tables!');
INSERT INTO "assignment2" VALUES ('We tell them','no problem! We can produce a list with all of the appropriate details.');
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES ('Using the following syntax you create our super cool and not at all needy manager a list:',NULL);
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES ('SELECT',NULL);
INSERT INTO "assignment2" VALUES ('product_name || ''',''' || product_size|| '' ('' || product_qty_type || '')''');
INSERT INTO "assignment2" VALUES ('FROM product',NULL);
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES ('But wait! The product table has some bad data (a few NULL values).',NULL);
INSERT INTO "assignment2" VALUES ('Find the NULLs and then using COALESCE','replace the NULL with a blank for the first column with');
INSERT INTO "assignment2" VALUES ('nulls','and ''unit'' for the second column with nulls.');
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES ('**HINT**: keep the syntax the same','but edited the correct components with the string.');
INSERT INTO "assignment2" VALUES ('The `||` values concatenate the columns into strings.',NULL);
INSERT INTO "assignment2" VALUES ('Edit the appropriate columns -- you''re making two edits -- and the NULL rows will be fixed.',NULL);
INSERT INTO "assignment2" VALUES ('All the other rows will remain the same. */',NULL);
INSERT INTO "assignment2" VALUES ('--QUERY 1',NULL);
INSERT INTO "assignment2" VALUES ('SELECT 
COALESCE(product_name, '''') || '', '' || 
product_size || '' ('' || COALESCE(product_qty_type, ''unit'') || '')''
FROM product;',NULL);
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES ('--END QUERY',NULL);
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES ('--Windowed Functions',NULL);
INSERT INTO "assignment2" VALUES ('/* 1. Write a query that selects from the customer_purchases table and numbers each customer’s',NULL);
INSERT INTO "assignment2" VALUES ('visits to the farmer’s market (labeling each market date with a different number).',NULL);
INSERT INTO "assignment2" VALUES ('Each customer’s first visit is labeled 1','second visit is labeled 2');
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES ('You can either display all rows in the customer_purchases table','with the counter changing on');
INSERT INTO "assignment2" VALUES ('each new market date for each customer','or select only the unique market dates per customer');
INSERT INTO "assignment2" VALUES ('(without purchase details) and number those visits.',NULL);
INSERT INTO "assignment2" VALUES ('HINT: One of these approaches uses ROW_NUMBER() and one uses DENSE_RANK().',NULL);
INSERT INTO "assignment2" VALUES ('Filter the visits to dates before April 29','2022. */');
INSERT INTO "assignment2" VALUES ('--QUERY 2',NULL);
INSERT INTO "assignment2" VALUES ('SELECT
customer_id,
market_date,
ROW_NUMBER() OVER (
    PARTITION BY customer_id
    ORDER BY market_date
) AS visit_number
FROM customer_purchases
WHERE market_date < ''2022-04-29'';',NULL);
INSERT INTO "assignment2" VALUES ('',NULL);
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES ('--END QUERY',NULL);
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES ('/* 2. Reverse the numbering of the query so each customer’s most recent visit is labeled 1',NULL);
INSERT INTO "assignment2" VALUES ('then write another query that uses this one as a subquery (or temp table) and filters the results to',NULL);
INSERT INTO "assignment2" VALUES ('only the customer’s most recent visit.',NULL);
INSERT INTO "assignment2" VALUES ('HINT: Do not use the previous visit dates filter. */',NULL);
INSERT INTO "assignment2" VALUES ('--QUERY 3',NULL);
INSERT INTO "assignment2" VALUES ('SELECT
customer_id,
market_date,
ROW_NUMBER() OVER (
    PARTITION BY customer_id
    ORDER BY market_date DESC
) AS visit_number
FROM customer_purchases;',NULL);
INSERT INTO "assignment2" VALUES ('SELECT *
FROM (
    SELECT
        customer_id,
        market_date,
        ROW_NUMBER() OVER (
            PARTITION BY customer_id
            ORDER BY market_date DESC
        ) AS visit_number
    FROM customer_purchases
) ranked
WHERE visit_number = 1;',NULL);
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES ('--END QUERY',NULL);
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES ('/* 3. Using a COUNT() window function','include a value along with each row of the');
INSERT INTO "assignment2" VALUES ('customer_purchases table that indicates how many different times that customer has purchased that product_id.',NULL);
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES ('You can make this a running count by including an ORDER BY within the PARTITION BY if desired.',NULL);
INSERT INTO "assignment2" VALUES ('Filter the visits to dates before April 29','2022. */');
INSERT INTO "assignment2" VALUES ('--QUERY 4',NULL);
INSERT INTO "assignment2" VALUES ('SELECT
customer_id,
product_id,
market_date,
COUNT(*) OVER (
    PARTITION BY customer_id, product_id
    ORDER BY market_date
) AS purchase_count
FROM customer_purchases
WHERE market_date < ''2022-04-29'';',NULL);
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES ('--END QUERY',NULL);
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES ('-- String manipulations',NULL);
INSERT INTO "assignment2" VALUES ('/* 1. Some product names in the product table have descriptions like Jar or Organic.',NULL);
INSERT INTO "assignment2" VALUES ('These are separated from the product name with a hyphen.',NULL);
INSERT INTO "assignment2" VALUES ('Create a column using SUBSTR (and a couple of other commands) that captures these','but is otherwise NULL.');
INSERT INTO "assignment2" VALUES ('Remove any trailing or leading whitespaces. Don''t just use a case statement for each product!',NULL);
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES ('| product_name               | description |',NULL);
INSERT INTO "assignment2" VALUES ('|----------------------------|-------------|',NULL);
INSERT INTO "assignment2" VALUES ('| Habanero Peppers - Organic | Organic     |',NULL);
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES ('Hint: you might need to use INSTR(product_name','''-'') to find the hyphens. INSTR will help split the column. */');
INSERT INTO "assignment2" VALUES ('--QUERY 5',NULL);
INSERT INTO "assignment2" VALUES ('SELECT
product_name,
CASE
    WHEN INSTR(product_name, ''-'') > 0
    THEN TRIM(SUBSTR(product_name, INSTR(product_name, ''-'') + 1))
    ELSE NULL
END AS description
FROM product;',NULL);
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES ('--END QUERY',NULL);
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES ('/* 2. Filter the query to show any product_size value that contain a number with REGEXP. */',NULL);
INSERT INTO "assignment2" VALUES ('--QUERY 6',NULL);
INSERT INTO "assignment2" VALUES ('SELECT *
FROM product
WHERE product_size REGEXP ''[0-9]'';',NULL);
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES ('--END QUERY',NULL);
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES ('-- UNION',NULL);
INSERT INTO "assignment2" VALUES ('/* 1. Using a UNION','write a query that displays the market dates with the highest and lowest total sales.');
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES ('HINT: There are a possibly a few ways to do this query','but if you''re struggling');
INSERT INTO "assignment2" VALUES ('1) Create a CTE/Temp Table to find sales values grouped dates;',NULL);
INSERT INTO "assignment2" VALUES ('2) Create another CTE/Temp table with a rank windowed function on the previous query to create',NULL);
INSERT INTO "assignment2" VALUES ('best day and worst day;',NULL);
INSERT INTO "assignment2" VALUES ('3) Query the second temp table twice','once for the best day');
INSERT INTO "assignment2" VALUES ('with a UNION binding them. */',NULL);
INSERT INTO "assignment2" VALUES ('--QUERY 7',NULL);
INSERT INTO "assignment2" VALUES ('SELECT
market_date,
total_sales,
''Highest Sales Day'' AS category
FROM ranked
WHERE high_rank = 1

UNION ALL

SELECT
market_date,
total_sales,
''Lowest Sales Day'' AS category
FROM ranked
WHERE low_rank = 1;',NULL);
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES ('--END QUERY',NULL);
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES ('/* SECTION 3 */',NULL);
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES ('-- Cross Join',NULL);
INSERT INTO "assignment2" VALUES ('/*1. Suppose every vendor in the `vendor_inventory` table had 5 of each of their products to sell to **every**',NULL);
INSERT INTO "assignment2" VALUES ('customer on record. How much money would each vendor make per product?',NULL);
INSERT INTO "assignment2" VALUES ('Show this by vendor_name and product name','rather than using the IDs.');
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES ('HINT: Be sure you select only relevant columns and rows.',NULL);
INSERT INTO "assignment2" VALUES ('Remember','CROSS JOIN will explode your table rows');
INSERT INTO "assignment2" VALUES ('Think a bit about the row counts: how many distinct vendors','product names are there (x)?');
INSERT INTO "assignment2" VALUES ('How many customers are there (y).',NULL);
INSERT INTO "assignment2" VALUES ('Before your final group by you should have the product of those two queries (x*y).  */',NULL);
INSERT INTO "assignment2" VALUES ('--QUERY 8',NULL);
INSERT INTO "assignment2" VALUES ('SELECT
v.vendor_name,
p.product_name,
COUNT(cp.customer_id) * 5 * vi.original_price AS total_revenue
FROM vendor_inventory vi
JOIN vendor v
    ON vi.vendor_id = v.vendor_id
JOIN product p
    ON vi.product_id = p.product_id
CROSS JOIN customer_purchases cp
GROUP BY
v.vendor_name,
p.product_name,
vi.original_price;',NULL);
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES ('--END QUERY',NULL);
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES ('-- INSERT',NULL);
INSERT INTO "assignment2" VALUES ('/*1.  Create a new table product_units.',NULL);
INSERT INTO "assignment2" VALUES ('This table will contain only products where the `product_qty_type = ''unit''`.',NULL);
INSERT INTO "assignment2" VALUES ('It should use all of the columns from the product table','as well as a new column for the `CURRENT_TIMESTAMP`.');
INSERT INTO "assignment2" VALUES ('Name the timestamp column `snapshot_timestamp`. */',NULL);
INSERT INTO "assignment2" VALUES ('--QUERY 9',NULL);
INSERT INTO "assignment2" VALUES ('CREATE TABLE product_units AS
SELECT
p.*,
CURRENT_TIMESTAMP AS snapshot_timestamp
FROM product p
WHERE p.product_qty_type = ''unit'';',NULL);
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES ('--END QUERY',NULL);
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES ('/*2. Using `INSERT`','add a new row to the product_units table (with an updated timestamp).');
INSERT INTO "assignment2" VALUES ('This can be any product you desire (e.g. add another record for Apple Pie). */',NULL);
INSERT INTO "assignment2" VALUES ('--QUERY 10',NULL);
INSERT INTO "assignment2" VALUES ('INSERT INTO product_units (
    product_id,
    product_name,
    product_size,
    product_qty_type,
    snapshot_timestamp
)
VALUES (
    9999,
    ''Apple Pie'',
    ''1 slice'',
    ''unit'',
    CURRENT_TIMESTAMP
);',NULL);
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES ('--END QUERY',NULL);
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES ('-- DELETE',NULL);
INSERT INTO "assignment2" VALUES ('/* 1. Delete the older record for the whatever product you added.',NULL);
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES ('HINT: If you don''t specify a WHERE clause','you are going to have a bad time.*/');
INSERT INTO "assignment2" VALUES ('--QUERY 11',NULL);
INSERT INTO "assignment2" VALUES ('DELETE FROM product_units
WHERE product_name = ''Apple Pie''
AND snapshot_timestamp < (
    SELECT MAX(snapshot_timestamp)
    FROM product_units
    WHERE product_name = ''Apple Pie''
);',NULL);
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES ('--END QUERY',NULL);
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES ('-- UPDATE',NULL);
INSERT INTO "assignment2" VALUES ('/* 1.We want to add the current_quantity to the product_units table.',NULL);
INSERT INTO "assignment2" VALUES ('First','add a new column');
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES ('ALTER TABLE product_units',NULL);
INSERT INTO "assignment2" VALUES ('ADD current_quantity INT;',NULL);
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES ('Then','using UPDATE');
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES ('HINT: This one is pretty hard.',NULL);
INSERT INTO "assignment2" VALUES ('First','determine how to get the last quantity per product.');
INSERT INTO "assignment2" VALUES ('Second','coalesce null values to 0 (if you don''t have null values');
INSERT INTO "assignment2" VALUES ('Third','SET current_quantity = (...your select statement...)');
INSERT INTO "assignment2" VALUES ('Finally','make sure you have a WHERE statement to update the right row');
INSERT INTO "assignment2" VALUES ('you''ll need to use product_units.product_id to refer to the correct row within the product_units table.',NULL);
INSERT INTO "assignment2" VALUES ('When you have all of these components','you can run the update statement. */');
INSERT INTO "assignment2" VALUES ('--QUERY 12',NULL);
INSERT INTO "assignment2" VALUES ('ALTER TABLE product_units
ADD current_quantity INTEGER;
',NULL);
INSERT INTO "assignment2" VALUES ('UPDATE product_units
SET current_quantity = (
    SELECT COALESCE(vi.quantity, 0)
    FROM vendor_inventory vi
    WHERE vi.product_id = product_units.product_id
    ORDER BY vi.rowid DESC
    LIMIT 1
);',NULL);
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES ('--END QUERY',NULL);
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES (NULL,NULL);
INSERT INTO "assignment2" VALUES (NULL,NULL);
COMMIT;
