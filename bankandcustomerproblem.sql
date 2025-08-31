create database newprolem;
use newprolem;
create table customer(customer_id int primary key,customer_name varchar(40),city varchar(50));
CREATE TABLE Bank (
    account_id INT PRIMARY KEY,
    customer_id INT,  -- must match type in customer table
    bank_name VARCHAR(50),
    balance DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id)
);
INSERT INTO customer (customer_id, customer_name, city) VALUES
(1, 'Anuj Kumar', 'Delhi'),
(2, 'Riya Sharma', 'Mumbai'),
(3, 'Mohit Verma', 'Bangalore'),
(4, NULL, 'Kolkata'),
(5, 'Sneha Gupta', NULL); 
INSERT INTO Bank (account_id, customer_id, bank_name, balance) VALUES
(101, 1, 'HDFC Bank', 50000.00),
(102, 2, 'SBI', 25000.50),
(103, 3, 'ICICI', 30000.00),
(104, 4, NULL, 15000.00),
(105, 5, 'Axis Bank', NULL);

select* from customer;
select * from bank;
-- Question1 list all the customers with their bank account
select c.customer_id,b.bank_name
from customer c
left join bank b
using(customer_id);

-- QUSTION 2 show customers with their account balance.

select c.customer_id,b.balance
from customer c
join bank b
using(customer_id);


-- question 3 find all the customers who live in 'pune' with their bank details.
select *
from bank b
left join customer c
using(customer_id)
where city='Bangalore';

-- QUESTION 4 list customer who donot have any bank account.
select b.account_id,c.customer_id,c.customer_name
from customer c
left join bank b
using(customer_id)
where b.bank_name is null;
-- Question 5 show all the bank account and their customer name.
select c.customer_name,b.bank_name
from customer c
left join bank b
using(customer_id);
-- QUESTION 6 Display customer with more than 50000 balance.
select c.customer_name
from customer c
join bank b
using(customer_id)
where b.balance> 500;