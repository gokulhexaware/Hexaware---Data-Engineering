create database LibraryDB;
go

use LibraryDB;
go

--creating tables
create table Authors (
    AuthorId int identity(1,1) primary key,
    AuthorName varchar(100) not null,
    Country varchar(50) not null
);

create table Books (
    BookId int identity(1,1) primary key,
    BookTitle varchar(150) not null,
    AuthorId int not null,
    Category varchar(50) not null,
    Price decimal(10,2) not null check (Price > 0),
    AvailableCopies int not null check (AvailableCopies >= 0),
    foreign key (AuthorId) references Authors(AuthorId)
);

create table Members (
    MemberId int identity(1,1) primary key,
    MemberName varchar(100) not null,
    Email varchar(100) unique not null,
    City varchar(50) not null,
    JoiningDate date default getdate(),
    IsActive bit default 1
);

create table Borrowings (
    BorrowId int identity(1,1) primary key,
    MemberId int not null,
    BookId int not null,
    BorrowDate date not null,
    DueDate date not null,
    ReturnDate date null,
    FineAmount decimal(10,2) default 0 check (FineAmount >= 0),
    foreign key (MemberId) references Members(MemberId),
    foreign key (BookId) references Books(BookId)
);

select name
from sys.tables;

--inserting values
insert into Authors (AuthorName, Country) values
('James Clear', 'USA'),
('Robert Martin', 'USA'),
('A P J Abdul Kalam', 'India'),
('J K Rowling', 'UK'),
('Morgan Housel', 'USA'),
('Chetan Bhagat', 'India'),
('Paulo Coelho', 'Brazil'),
('George Orwell', 'UK');

insert into Books (BookTitle, AuthorId, Category, Price, AvailableCopies) values
('Atomic Habits', 1, 'Self Help', 550, 10),
('Clean Code', 2, 'Programming', 850, 5),
('Clean Architecture', 2, 'Programming', 950, 3),
('Wings of Fire', 3, 'Biography', 350, 12),
('Ignited Minds', 3, 'Motivation', 300, 8),
('Harry Potter 1', 4, 'Fiction', 650, 6),
('Harry Potter 2', 4, 'Fiction', 700, 4),
('Psychology of Money', 5, 'Finance', 450, 15),
('Five Point Someone', 6, 'Fiction', 250, 7),
('Two States', 6, 'Fiction', 300, 0),
('The Alchemist', 7, 'Fiction', 400, 9),
('The Pilgrimage', 7, 'Fiction', 500, 2);

insert into Members (MemberName, Email, City, JoiningDate) values
('Rahul', 'rahul@example.com', 'Hyderabad', '2025-01-10'),
('Ayesha', 'ayesha@example.com', 'Chennai', '2025-02-15'),
('Vikram', 'vikram@example.com', 'Mumbai', '2025-03-20'),
('Sneha', 'sneha@example.com', 'Hyderabad', '2025-04-12'),
('Arjun', 'arjun@example.com', 'Bangalore', '2025-05-18'),
('Fatima', 'fatima@example.com', 'Pune', '2025-06-25'),
('Kiran', 'kiran@example.com', 'Hyderabad', '2025-07-14'),
('Divya', 'divya@example.com', 'Chennai', '2025-08-30'),
('Imran', 'imran@example.com', 'Mumbai', '2025-09-11'),
('Neha', 'neha@example.com', 'Delhi', '2025-10-22');

insert into Borrowings (MemberId, BookId, BorrowDate, DueDate, ReturnDate, FineAmount) values
(1, 1, '2026-01-01', '2026-01-15', '2026-01-14', 0),
(2, 2, '2026-01-03', '2026-01-17', '2026-01-20', 30),
(3, 4, '2026-01-05', '2026-01-19', null, 0),
(4, 3, '2026-01-07', '2026-01-21', '2026-01-25', 40),
(1, 5, '2026-02-01', '2026-02-15', '2026-02-12', 0),
(5, 6, '2026-02-03', '2026-02-17', null, 0),
(6, 7, '2026-02-05', '2026-02-19', '2026-02-22', 30),
(7, 8, '2026-02-07', '2026-02-21', '2026-02-20', 0),
(2, 1, '2026-03-01', '2026-03-15', null, 0),
(3, 9, '2026-03-03', '2026-03-17', '2026-03-20', 30),
(4, 2, '2026-03-05', '2026-03-19', null, 0),
(8, 4, '2026-03-07', '2026-03-21', '2026-03-21', 0),
(1, 8, '2026-04-01', '2026-04-15', '2026-04-20', 50),
(5, 3, '2026-04-03', '2026-04-17', null, 0),
(6, 11, '2026-04-05', '2026-04-19', '2026-04-18', 0);

--verification of records
select * from Authors;
select * from Books;
select * from Members;
select * from Borrowings;

