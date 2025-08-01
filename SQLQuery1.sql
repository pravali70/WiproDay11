use sqlpractice
Go

-- Display List of tables available in current database

select *from  INFORMATION_SCHEMA.TABLES
Go

--Display information about Emp Table

sp_help Emp
Go

--Display all records from Emp table

select *from Emp
Go

--Display Empno,Name, Basic from Emp table

select Empno,nam,basic from Emp
Go

---- Display All records whose Basic > 50000

select *from Emp
where basic>50000
Go

-- Display All records whose Dept is 'DOTNET'

select *from Emp
where dept='DOTNET'
Go

-- Display all records whose name is 'Swetha'

select *from Emp
where nam='kalyan'
Go

-- Between...AND : Display records from specific Range (works for numbers and date only)

select *from Emp
where basic between 50000 and 70000
Go

-- IN Clause : Used to check for multiple values of particular column 

-- Display all records whose Dept is Java or Dotnet or Sql 

select *from Emp
where dept in ('java','sql','dotnet')
Go

select *from Emp
where dept not in ('java','sql','dotnet')
Go

-- LIKE operator : Used to display data w.r.t. wild cards

-- Display all records whose name starts with 'S'

select *from Emp
where nam like 'S%'
Go

-- Display all records whose name ends with 'A' 

select * from Emp where nam LIKE '%A'
GO

-- Distinct : Eliminate duplicate entries at the time of display 

select distinct dept from Emp

-- Order By : Used to display values w.r.t. Particular field(s) in ascending or descending order 

select *from Emp
order by nam 
Go

select *from Emp order by basic desc
Go

select * from Emp order by Dept, Nam 
GO

select * from Emp order by Dept, Nam DESC
GO