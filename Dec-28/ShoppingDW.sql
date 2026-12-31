create database ShoppingDW;
go

use ShoppingDW;
go

create table dimcustomer
(
    customerkey int primary key identity(1,1),
    customerid int not null,
    customername varchar(100),
    email varchar(100),
    city varchar(50)
);

create table dimproduct
(
    productkey int primary key identity(1,1),
    productid int unique not null,
    productname varchar(100),
    category varchar(50),
    price decimal(10,2)
);

create table dimdate
(
    datekey int primary key,
    fulldate date unique not null,
    daynumber int,
    monthnumber int,
    monthname varchar(20),
    quarternumber int,
    yearnumber int
);

create table factsales
(
    saleskey int primary key identity(1,1),
    orderid int unique not null,
    customerkey int not null,
    productkey int not null,
    datekey int not null,
    quantity int not null,
    unitprice decimal(10,2) not null,
    totalamount decimal(18,2) not null,

    foreign key (customerkey)
        references dimcustomer(customerkey),

    foreign key (productkey)
        references dimproduct(productkey),

    foreign key (datekey)
        references dimdate(datekey)
);

insert into dimcustomer
(
    customerid,
    customername,
    email,
    city
)
select
    customerid,
    customername,
    email,
    city
from shoppingdb.dbo.customers;

insert into dimproduct
(
    productid,
    productname,
    category,
    price
)
select
    productid,
    productname,
    category,
    price
from shoppingdb.dbo.products;

insert into dimdate
select distinct
    convert(int, convert(char(8), orderdate, 112)),
    orderdate,
    day(orderdate),
    month(orderdate),
    datename(month, orderdate),
    datepart(quarter, orderdate),
    year(orderdate)
from shoppingdb.dbo.orders
where orderdate is not null;

insert into factsales
(
    orderid,
    customerkey,
    productkey,
    datekey,
    quantity,
    unitprice,
    totalamount
)
select
    o.orderid,
    c.customerkey,
    p.productkey,
    d.datekey,
    o.quantity,
    p.price,
    o.quantity * p.price
from shoppingdb.dbo.orders o

inner join dimcustomer c
    on o.customerid = c.customerid

inner join dimproduct p
    on o.productid = p.productid

inner join dimdate d
    on o.orderdate = d.fulldate

where o.orderstatus <> 'cancelled';

SELECT
    C.City,
    SUM(F.TotalAmount) AS TotalSales
FROM FactSales F
JOIN DimCustomer C
    ON F.CustomerKey = C.CustomerKey
GROUP BY C.City
ORDER BY TotalSales DESC;


SELECT
    P.Category,
    SUM(F.TotalAmount) AS TotalSales
FROM FactSales F
JOIN DimProduct P
    ON F.ProductKey = P.ProductKey
GROUP BY P.Category;