use LibraryDB;

--inner join

select b.BookTitle, a.AuthorName from Books b inner join Authors a on b.AuthorId = a.AuthorId;
select b.BookTitle, a.AuthorName, a.Country from Books b inner join Authors a on b.AuthorId = a.AuthorId;
select m.MemberName, bk.BookTitle from Members m inner join Borrowings br on m.MemberId = br.MemberId inner join Books bk on br.BookId = bk.BookId;
select m.MemberName, bk.BookTitle, br.BorrowDate from Members m inner join Borrowings br on m.MemberId = br.MemberId inner join Books bk on br.BookId = bk.BookId;
select m.MemberName, bk.BookTitle, br.FineAmount from Members m inner join Borrowings br on m.MemberId = br.MemberId inner join Books bk on br.BookId = bk.BookId where br.FineAmount > 0;
select bk.BookTitle, m.MemberName from Books bk inner join Borrowings br on bk.BookId = br.BookId inner join Members m on br.MemberId = m.MemberId where m.City = 'Hyderabad';
select bk.BookTitle, m.MemberName from Books bk inner join Borrowings br on bk.BookId = br.BookId inner join Members m on br.MemberId = m.MemberId where bk.Category = 'Programming';
select m.MemberName, bk.BookTitle, a.AuthorName, br.BorrowDate from Members m inner join Borrowings br on m.MemberId = br.MemberId inner join Books bk on br.BookId = bk.BookId inner join Authors a on bk.AuthorId = a.AuthorId;

--Left join

select m.MemberName, br.BorrowId, br.BorrowDate, br.ReturnDate from Members m left join Borrowings br on m.MemberId = br.MemberId;
select m.MemberId, m.MemberName from Members m left join Borrowings br on m.MemberId = br.MemberId where br.BorrowId is null;
select bk.BookTitle, br.BorrowId, br.BorrowDate, br.ReturnDate from Books bk left join Borrowings br on bk.BookId = br.BookId;
select bk.BookId, bk.BookTitle from Books bk left join Borrowings br on bk.BookId = br.BookId where br.BorrowId is null;
select a.AuthorId, a.AuthorName from Authors a left join Books bk on a.AuthorId = bk.AuthorId where bk.BookId is null;

--Right join

select a.AuthorName, bk.BookTitle from Books bk right join Authors a on bk.AuthorId = a.AuthorId;
select m.MemberName, br.BorrowId, br.BorrowDate from Borrowings br right join Members m on br.MemberId = m.MemberId;

--Full outer join

select a.AuthorId, a.AuthorName, bk.BookId, bk.BookTitle from Authors a full outer join Books bk on a.AuthorId = bk.AuthorId;
select a.AuthorId, a.AuthorName, bk.BookId, bk.BookTitle from Authors a full outer join Books bk on a.AuthorId = bk.AuthorId where a.AuthorId is null or bk.BookId is null;

--self join

select m1.MemberName as Member1, m2.MemberName as Member2, m1.City from Members m1 inner join Members m2 on m1.City = m2.City and m1.MemberId < m2.MemberId;
select b1.BookTitle as Book1, b2.BookTitle as Book2, a.AuthorName from Books b1 inner join Books b2 on b1.AuthorId = b2.AuthorId and b1.BookId < b2.BookId inner join Authors a on b1.AuthorId = a.AuthorId;

--cross join

select m.MemberName, bk.BookTitle from Members m cross join Books bk;

-- verficiation of join results

select count(*) as total_combinations from Members cross join Books;