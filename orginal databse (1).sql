use books;


select * 
from booksdetails1
where rating >=3 or lower(title) like '%mr%';

select title 
from booksdetails1
where rating >=3 or price >20;

select title,rating 
from booksdetails1
where rating != 3;


SELECT title
FROM booksdetails1
WHERE price BETWEEN 10 AND 40
or rating IN (1, 3, 4);


select title,price
from booksdetails1
order by price DESC
LiMIT 5 ;

select *
from booksdetails1
order by rating DESC ,price ASC
LIMIT 10 offset 20 ;


insert into categories (name)
values('Harry potter'),
('Harry potter2'),
('Harry potter3'),
('Harry potter4');


select * 
from booksdetails1
where  rating =3;


UPDATE booksdetails1
SET rating =3
where price < 20 and id >0;

delete  from booksdetails1
WHERE price >50 and rating <=2 and id>0;

select * 
from booksdetails1
WHERE price >50 and rating <=2;



##'Write a sql query to count the number of books that have 'Secret' in thier names and price between 10£ and 25£.'##

select count(*)
from booksdetails1
where title like '%Secret%' and price between 10 and 25;

## Write a sql query to get the minimum & maximum price for all the books that have rate 5.##
select title ,
min(price) over() as minum_books,
max(price) over() as maximum_books
from booksdetails1
where rating =5;

## Write a sql query to calculate the avg price for all the books that have rate 5##
select * ,
AVG(price) over() AS AVG_PRICE
from booksdetails1
where rating=5;
##  Write a sql query to sum all book's price that have rate 2 and price between 10 and 40
select * ,
sum(price) over() as total_prices
from booksdetails1
where rating=2 or price between 10 and 20;

##Write a sql query to join both books & categories table into one new table containing book_name & category_name & book_rate and book_price.##
CREATE TABLE book_category_summary AS
select b.title as book_name,c.name as category,b.rating,b.price
from booksdetails1 b inner join categories c
on b.category_id = c.id ;
##Write a sql query to calculate how many books each rate has and have price between 20£ and 30£.##
select rating, COUNT(*)  as books
from booksdetails1
where price between 20 and 30
group by rating;
## Write a sql query to calculate how many books each category has having count > 10.
SELECT category, COUNT(*) AS book_count
FROM book_category_summary
GROUP BY category
HAVING COUNT(*) > 10;
## Write a sql query to get all books with category_name='Music' using subquery.
select title 
from booksdetails1
where category_id = (select id from categories where name ='music' );