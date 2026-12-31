use StudentMarksLab;

select S.StudentName,C.CourseName from dbo.Students as S inner join dbo.Courses as C on S.CourseId=C.CourseId;
select S.StudentName,C.CourseName,S.Marks from dbo.Students as S inner join dbo.Courses as C on S.CourseId=C.CourseId;
select S.StudentName,C.CourseName,S.Marks from dbo.Students as S inner join dbo.Courses as C on S.CourseId=C.CourseId where C.CourseName='Python';
select S.StudentName,C.CourseName,S.Marks from dbo.Students as S inner join dbo.Courses as C on S.CourseId=C.CourseId where S.Marks>=90;
select C.CourseName,S.StudentId,S.StudentName,S.Marks from dbo.Courses as C left join dbo.Students as S on C.CourseId=S.CourseId;
select C.CourseName,count(S.StudentId) as StudentCount from dbo.Courses as C left join dbo.Students as S on C.CourseId=S.CourseId group by C.CourseName;

select StudentName,Marks from dbo.Students where Marks=(select max(Marks) from dbo.Students);
select StudentName,Marks from dbo.Students where Marks=(select min(Marks) from dbo.Students);
select StudentName,Marks from dbo.Students where Marks>(select avg(Marks) from dbo.Students);
select StudentName,Marks from dbo.Students where CourseId=(select CourseId from dbo.Courses where CourseName='Java');
select max(Marks) as SecondHighestMarks from dbo.Students where Marks<(select max(Marks) from dbo.Students);

select StudentName,Marks,
row_number() over (order by Marks desc,StudentId) as RowNum,
rank() over (order by Marks desc) as RankNum,
dense_rank() over (order by Marks desc) as DenseRankNum
from dbo.Students
where CourseId=1
order by Marks desc,StudentId;
select StudentName,Marks,
row_number() over (order by Marks desc,StudentId) as RowNum,
rank() over (order by Marks desc) as RankNum,
dense_rank() over (order by Marks desc) as DenseRankNum
from dbo.Students
where CourseId=2
order by Marks desc,StudentId;

create unique clustered index IX_StudentId on dbo.Students(StudentId);
select * from dbo.Students with (forcescan) where StudentId=4;
select * from dbo.Students with (forceseek) where StudentId=4;