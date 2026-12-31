use LibraryDB;

--check expected counts
select 'Authors' as TableName, count(*) as TotalRecords from Authors
union all
select 'Books', count(*) from Books
union all
select 'Members', count(*) from Members
union all
select 'Borrowings', count(*) from Borrowings;

--verify records
select count(*) as total_authors
from Authors;

select count(*) as total_books
from Books;

select count(*) as total_members
from Members;

select count(*) as total_borrowings
from Borrowings;

select count(*) as unreturned_books
from Borrowings
where ReturnDate is null;

select count(*) as members_never_borrowed
from Members m
left join Borrowings b on m.MemberId = b.MemberId
where b.BorrowId is null;

select count(*) as books_never_borrowed
from Books bk
left join Borrowings b on bk.BookId = b.BookId
where b.BorrowId is null;

select count(*) as authors_without_books
from Authors a
left join Books b on a.AuthorId = b.AuthorId
where b.BookId is null;

select sum(FineAmount) as total_fines
from Borrowings;

select count(*) as total_combinations
from Members
cross join Books;

select count(distinct Category) as total_categories
from Books;

-- select queries
select * from Authors;

select BookTitle, Price from Books;

select * from Books where Category = 'Fiction';

select * from Books where Price > 500;

select * from Books where Price between 300 and 700;

select * from Members where City = 'Hyderabad';

select * from Members where City in ('Hyderabad', 'Chennai');

select * from Members where MemberName like 'A%';

select * from Books where BookTitle like '%Clean%';

select * from Books where AvailableCopies < 5;

select * from Books where AvailableCopies = 0;

select top 5 * from Books order by Price desc;

select distinct Category from Books;

select * from Books order by Price desc;

select * from Members where JoiningDate > '2025-06-01';

select * from Borrowings where ReturnDate is null;

select * from Borrowings where FineAmount > 0;

select bk.BookTitle, b.BorrowDate from Borrowings b inner join Books bk on b.BookId = bk.BookId where b.BorrowDate >= '2026-02-01' and b.BorrowDate < '2026-03-01';