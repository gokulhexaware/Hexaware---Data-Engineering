use LibraryDB;

-- agrregating grouping and having

select count(*) as total_books from Books;
select sum(AvailableCopies) as total_available_copies from Books;
select max(Price) as highest_price from Books;
select min(Price) as lowest_price from Books;
select avg(Price) as average_price from Books;
select sum(FineAmount) as total_fines from Borrowings;
select City, count(*) as total_members from Members group by City;
select Category, count(*) as total_books from Books group by Category;
select Category, avg(Price) as average_price from Books group by Category;
select a.AuthorName, count(b.BookId) as total_books from Authors a left join Books b on a.AuthorId = b.AuthorId group by a.AuthorId, a.AuthorName;
select m.MemberName, count(br.BorrowId) as total_borrowings from Members m left join Borrowings br on m.MemberId = br.MemberId group by m.MemberId, m.MemberName;
select m.MemberName, count(br.BorrowId) as total_borrowings from Members m inner join Borrowings br on m.MemberId = br.MemberId group by m.MemberId, m.MemberName having count(br.BorrowId) > 1;
select Category, count(*) as total_books from Books group by Category having count(*) > 2;
select m.MemberName, sum(br.FineAmount) as total_fine from Members m inner join Borrowings br on m.MemberId = br.MemberId group by m.MemberId, m.MemberName;
select bk.BookTitle, count(br.BorrowId) as borrow_count from Books bk inner join Borrowings br on bk.BookId = br.BookId group by bk.BookId, bk.BookTitle having count(br.BorrowId) = (select max(borrow_count) from (select count(*) as borrow_count from Borrowings group by BookId) x);
select sum(Price * AvailableCopies) as total_inventory_value from Books;

--verifying results

select count(*) as total_books, sum(AvailableCopies) as available_copies, avg(Price) as average_price from Books;
select sum(FineAmount) as total_fines from Borrowings;

--challenge queries

select max(Price) as second_highest_price from Books where Price < (select max(Price) from Books);
select * from Books where Price > (select avg(Price) from Books);
select b.BookTitle, b.Category, b.Price from Books b where b.Price = (select max(b2.Price) from Books b2 where b2.Category = b.Category);
select m.MemberId, m.MemberName from Members m inner join Borrowings br on m.MemberId = br.MemberId inner join Books b on br.BookId = b.BookId group by m.MemberId, m.MemberName having count(distinct b.Category) > 1;
select m.MemberId, m.MemberName from Members m where exists (select 1 from Borrowings br where br.MemberId = m.MemberId) and not exists (select 1 from Borrowings br where br.MemberId = m.MemberId and br.FineAmount > 0);
select br.BorrowId, m.MemberName, b.BookTitle, br.DueDate, datediff(day, br.DueDate, '2026-12-29') as overdue_days from Borrowings br inner join Members m on br.MemberId = m.MemberId inner join Books b on br.BookId = b.BookId where br.ReturnDate is null and br.DueDate < '2026-12-29';
select sum(datediff(day, br.DueDate, '2026-12-29') * 10) as total_pending_fines from Borrowings br where br.ReturnDate is null and br.DueDate < '2026-12-29';
select a.AuthorName, count(br.BorrowId) as total_borrowings from Authors a inner join Books b on a.AuthorId = b.AuthorId inner join Borrowings br on b.BookId = br.BookId group by a.AuthorId, a.AuthorName having count(br.BorrowId) = (select max(author_count) from (select count(br2.BorrowId) as author_count from Authors a2 inner join Books b2 on a2.AuthorId = b2.AuthorId inner join Borrowings br2 on b2.BookId = br2.BookId group by a2.AuthorId) x);
select top 3 m.MemberId, m.MemberName, count(br.BorrowId) as borrowing_count from Members m left join Borrowings br on m.MemberId = br.MemberId group by m.MemberId, m.MemberName order by borrowing_count desc, m.MemberId asc;
select m.MemberName, m.City, b.BookTitle, a.AuthorName, br.BorrowDate, br.DueDate, br.ReturnDate, br.FineAmount, case when br.ReturnDate is null and br.DueDate < '2026-12-29' then 'Overdue' when br.ReturnDate is null then 'Currently Borrowed' when br.ReturnDate <= br.DueDate then 'Returned on Time' else 'Returned Late' end as BorrowStatus from Borrowings br inner join Members m on br.MemberId = m.MemberId inner join Books b on br.BookId = b.BookId inner join Authors a on b.AuthorId = a.AuthorId;