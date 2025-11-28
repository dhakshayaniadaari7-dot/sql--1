SELECT * FROM `sales analysisreatail`.`sql  (portfull) - retail sales analysis_utf`;
-
-- Query 1: Check missing transactions_id
SELECT * FROM `sales analysisreatail`  
WHERE transactions_id IS NULL;

-- Query 2: Check missing sale_time
SELECT * FROM `sales analysisreatail`  
WHERE sale_time IS NULL;

-- Query 3: Check missing sale_date
SELECT * FROM `sales analysisreatail`  
WHERE sale_date IS NULL;

-- Query 4: Data celecaion
SELECT * FROM `sales analysisreatail`
WHERE
transactions_id IS NULL
or
sale_date IS NULL
or
sale_time IS NULL
or
category is null
or
quantiy is null
or
cogs is null
or
total_sale is null;

-- Query 5:

Delete   FROM `sales analysisreatail`
WHERE
transactions_id IS NULL
or
sale_date IS NULL
or
sale_time IS NULL
or
category is null
or
quantiy is null
or
cogs is null
or
total_sale is null;


-- Query 6: Data exploration
---- how  many sales  we have  ?
SELECT count(*) as total_sales  FROM `sales analysisreatail`  ;

---- how many  unique customer we have?
select count( distinct customer_id) as total_sales  FROM `sales analysisreatail`  ;

----- how many  unique category  we have?
select  distinct category   FROM `sales analysisreatail`  ;

------ Data  Analysis and key problems

--- 1.write a sql qurey to retrieve all coloum for sales made on '2022-11-05'

SELECT * FROM `sales analysisreatail` 
where  sale_date = '2022-11-05';

---- 2. write a sql query to retrieve all transactions where the category is 'closing' and the quantity  sold is more than 10 in the month of nov-2022
Select
category,
 sum(quantity)
 FROM `sales analysisreatail` 
 where category ='clothing';

--- end the project--
