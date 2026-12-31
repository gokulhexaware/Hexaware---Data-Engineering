use LibraryDB;

--insert operations

insert into Authors (AuthorName, Country) values ('Robin Sharma', 'Canada');
insert into Books (BookTitle, AuthorId, Category, Price, AvailableCopies) values ('The 5 AM Club', (select AuthorId from Authors where AuthorName = 'Robin Sharma'), 'Self Help', 600, 10), ('The Monk Who Sold His Ferrari', (select AuthorId from Authors where AuthorName = 'Robin Sharma'), 'Self Help', 450, 8);
insert into Members (MemberName, Email, City) values ('Zaid', 'zaid@example.com', 'Hyderabad'), ('Kavya', 'kavya@example.com', 'Bangalore');
insert into Borrowings (MemberId, BookId, BorrowDate, DueDate, ReturnDate) values ((select MemberId from Members where Email = 'zaid@example.com'), (select BookId from Books where BookTitle = 'The 5 AM Club'), '2026-12-20', '2027-01-03', null);

--update operations

update Books set Price = 650 where BookTitle = 'Atomic Habits';
update Books set Price = Price * 1.10 where Category = 'Programming';
update Books set Price = Price * 0.95 where Category = 'Fiction';
update Members set City = 'Bangalore' where MemberName = 'Rahul';
update Members set IsActive = 0 where MemberName = 'Neha';
update Books set AvailableCopies = AvailableCopies + 5 where BookTitle = 'Clean Code';
update Books set AvailableCopies = 10 where BookTitle = 'Two States';
update Books set AvailableCopies = AvailableCopies - 1 where BookTitle = 'The 5 AM Club';
update Borrowings set ReturnDate = '2026-01-25' where BorrowId = 3;
update Borrowings set FineAmount = case when datediff(day, DueDate, ReturnDate) > 0 then datediff(day, DueDate, ReturnDate) * 10 else 0 end where BorrowId = 3;

--verify update

select * from Books;
select * from Members;
select * from Borrowings;

--delete operations

delete from Members where Email = 'kavya@example.com';
delete from Members where IsActive = 0 and MemberId not in (select MemberId from Borrowings);
delete from Books where BookTitle = 'The Pilgrimage';
delete from Authors where not exists (select 1 from Books where Books.AuthorId = Authors.AuthorId);
delete from Borrowings where ReturnDate < '2026-02-01';
delete from Authors where AuthorName = 'Robin Sharma';

--verify

select * from Authors;
select * from Books;
select * from Members;
select * from Borrowings;