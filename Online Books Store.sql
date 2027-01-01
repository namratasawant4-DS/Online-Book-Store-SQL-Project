drop table if exists books;
create table Books(
Book_ID	int	primary key,
Title varchar(50),	
Author varchar(50),	
Genre varchar(50),	
Published_Year int,	
Price numeric(10,2),	
Stock int	

);

create table Customers(
Customer_ID	int	primary key,
Name	varchar(100),	
Email	varchar(100),	
Phone	varchar(11)	,
City	varchar(100),	
Country	varchar(100)	

);

create table Orders(
Order_ID int primary key,		
Customer_ID	int References Customers(customer_ID),
Book_ID	int References Books(Book_ID),
Order_Date date,			
Quantity int,			
Total_Amount numeric(10,2)			

);

select * from Books;
select * from Customers;
select * from Orders;

alter table Books
alter column title type varchar(255);
--Basic Queries--

--1) Retrieve all books in the "Fiction" genre
select * from books
where genre='Fiction';

--2) Find books published after the year 1950
select * from books
where published_year > 1950;

--3) List all customers from the Canada
select * from customers
where country ='Canada';

--4) Show orders placed in November 2023
select * from orders
where order_date between '2023-11-01' and '2023-11-30';

--5) Retrieve the total stock of books available
select  sum(stock) as total_stock
from books;

--6) Find the details of the most expensive books
select * from books order by price desc limit 1;

--7) Show all customers who ordered more than 1 quantity of a book
select * from orders
where quantity > 1;


--8)Retrieve all orders when the total amount exceeds $20
select * from orders
where total_amount>20;

--9) List all genre available in the Books table
select distinct genre from books;

--10) Find the book with the lowest stock
select * from books 
order by stock asc;

--11)Calculate the total revenue generated from all orders
select sum(total_amount) as revenue from orders;

--Advance Queries--


--1) Retrieve the total number of books sold for each genre
select b.genre,sum(o.quantity) as Total_books_sold
from orders o
join books b 
on o.book_id=b.book_id
group by b.genre;

--2) Find the average price of books in the "Fantasy" genre
select avg (price) as average_price
from books
where genre='Fantasy';

--3) List customers who have placed at least 2 orders
select customer_id,count(order_id) as order_count
from orders
group by customer_id
having count(order_id)>=2;

--or using joins

select c.name,c.customer_id,count(o.order_id) as count_order
from orders o
join customers c
on o.customer_id=c.customer_id
group by c.customer_id
having count(o.order_id)>=2;

--4) Find the most frequently ordered book
select book_id ,count(order_id) as order_count
from orders
group by book_id
order by order_count desc;

--5) Show the top 3 expensive books of 'Fantasy' genre

select * from books
where genre='Fantasy'
order by price desc
limit 3;


--6) Retrieve the total quantity of books sold by each author

select b.author,sum(o.quantity) as books_sold
from books b
join orders o
on b.book_id = o.book_id
group by b.author;

--7) List the cities where customers who spent over $30 are located


select distinct c.city,o.total_amount
from customers c
join orders o
on c.customer_id =o.customer_id
where o.total_amount > 30;

--8) Find the customer who spent the most an orders

select c.customer_id,c.name,sum(o.total_amount) as total_spent
from orders o
join customers c
on c.customer_id = o.customer_id
group by c.customer_id,c.name
order by total_spent desc
limit 1;

--9) Calculate the stock remaining after fulfilling all orders

select b.book_id,b.title,b.stock,coalesce(sum(o.quantity),0) as Order_quantity,
		b.stock-coalesce(sum(o.quantity),0)	as remaining_stock	
from books b
left join orders o
on b.book_id = o.book_id
group by b.book_id 
order by b.book_id asc;
