create database RegionalAirlineOperations

create table Employee(
EmpID int not null constraint emp_id primary key ,
FName varchar(50) not null,
LName varchar(50) not null,
BDate date default '20030420',
salary decimal(10,2) null,
Sex char(1) NULL CHECK (sex in ('M','F')),
Address varchar(150) not null,
SuperEmpID int null,
DeptID int null

)

create table Flight(
FlightNo int not null constraint flight_num primary key,
flightName varchar(50) not null,
origin varchar(50) not null,
destination varchar(50) not null,
DeptID int not null



)

create table FlightAssignment(
hoursPerWeek int null,
FlightNo int not null,
EmpID int not null,
constraint  PK_FlightAssignment primary key (EmpID, FlightNo)



)

create table Department(
DeptID int not null constraint Dept_id primary key,
DeptName varchar(50) not null,
MgrStartDate datetime not null,
MgrEmpID int not null


)

create table CrewFamilyMember(
FamilyMemberID int not null constraint f_member_id primary key,
MemberName varchar(100) not null,
BDate date not null,
Sex char(1) NULL CHECK (Sex in ('M','F')),
EmpID int not null


)


alter table Employee add constraint Fk_Emp_super
    foreign key (SuperEmpID) references Employee (EmpID);

alter table Employee add constraint Fk_Dept_ID
    foreign key (DeptID) references Department (DeptID);


alter table Department add constraint Fk_Mgr_Emp_ID
    foreign key (MgrEmpID) references Employee (EmpID);

alter table CrewFamilyMember add constraint Fk_Family_Emp
    foreign key (EmpID) references Employee (EmpID);

alter table Flight add constraint Fk_Depy_ID
    foreign key (DeptID) references Department (DeptID);

alter table FlightAssignment add constraint Fk_FA_Emp
    foreign key (EmpID) references Employee (EmpID);

alter table FlightAssignment add constraint Fk_Flight_No
    foreign key (FlightNo) references Flight (FlightNo);



insert into Employee (EmpID, FName, LName, BDate, Address, Sex, Salary, SuperEmpID, DeptID) values
(100201, 'Yasser',  'Adel',   '19680305', '12 Talaat Harb St, Cairo',  'M', 3200, NULL,   NULL),
(100305, 'Mostafa', 'Hassan', '19750714', '9 Gomhouria St, Giza',      'M', 2400, 100201, NULL),
(100420, 'Heba',    'Younis', '19881102', '27 Al-Nasr Rd, Cairo',      'F', 1500, 100305, NULL),
(100512, 'Dalia',   'Kamal',  '19800920', '5 Corniche St, Alexandria', 'F', 2100, 100201, NULL),
(100633, 'Ramy',    'Adel',   '19920408', '31 Abu Qir St, Alexandria', 'M', 1200, 100512, NULL),
(100714, 'Sherif',  'Naguib', '19720117', '44 El-Nasr St, Hurghada',   'M', 2600, 100201, NULL),
(100825, 'Mona',    'Farouk', '19900625', '3 Sheraton Rd, Hurghada',   'F', 1400, 100714, NULL),
(100936, 'Tarek',   'Samir',  '19851212', '16 El-Salam St, Cairo',     'M', 1350, 100714, NULL);
go

-- 2) Department
insert into Department (DeptID, DeptName, MgrStartDate, MgrEmpID) values
(10, 'Operations',       '20150101', 100305),
(20, 'Customer Service', '20160301', 100512),
(30, 'Maintenance',      '20160601', 100714);
go

-- 3) update dept for employees
update Employee SET DeptID = 10 WHERE EmpID IN (100305, 100420);
update Employee SET DeptID = 20 WHERE EmpID IN (100512, 100633);
update Employee SET DeptID = 30 WHERE EmpID IN (100714, 100825, 100936);
go

-- 4) Flight
insert into Flight (FlightNo, FlightName, Origin, Destination, DeptID) values
(100, 'Nile Explorer',   'Cairo',      'Luxor',           10),
(200, 'Red Sea Link',    'Cairo',      'Hurghada',        10),
(300, 'Delta Connector', 'Alexandria', 'Cairo',           10),
(400, 'Oasis Route',     'Cairo',      'Aswan',           20),
(500, 'Coastal Hop',     'Alexandria', 'Marsa Matrouh',   30),
(600, 'Sinai Shuttle',   'Cairo',      'Sharm El Sheikh', 30),
(700, 'Southern Cross',  'Cairo',      'Aswan',           20);
go

-- 5) FlightAssignment
insert into FlightAssignment (EmpID, FlightNo, HoursPerWeek) values
(100305, 100, 10), (100305, 200, 10), (100305, 300, 10),
(100420, 100, 40),
(100512, 400, 15), (100512, 700, 15), (100512, 300, 10),
(100825, 400, 20),
(100305, 500, 10),
(100825, 700, 7),  (100825, 300, 10),
(100714, 500, 10), (100714, 600, 25),
(100936, 500, 10), (100936, 600, 20), (100936, 300, 6), (100936, 400, 4);
go

-- 6) CrewFamilyMember
insert into CrewFamilyMember (FamilyMemberID, EmpID, MemberName, Sex, BDate) values
(1, 100420, 'Nourhan Adel Younis',  'F', '19950205'),
(2, 100305, 'Ahmed Mostafa Hassan', 'M', '20050327'),
(3, 100305, 'Laila Mostafa Hassan', 'F', '20080425'),
(4, 100633, 'Youssef Ramy Adel',    'M', '20150126'),
(5, 100633, 'Ali Ramy Adel',        'M', '20180330'),
(6, 100633, 'Salwa Adel Kamal',     'F', '19900516'),
(7, 100714, 'Nada Sherif Naguib',   'F', '20100915'),
(8, 100714, 'Kareem Sherif Naguib', 'M', '20120622');
go



--Part A
---1
insert into Employee (EmpID, FName, LName, BDate, Address, Sex, Salary, SuperEmpID, DeptID)
values (200100, 'Nenna', 'Abdussamad', '20030923', 'Minya', 'F', 2000, 100714, 30);

--2

insert into Employee (EmpID, FName, LName, BDate, Address, Sex, DeptID)
values (200200, 'Hanan', 'Qutob', '20030429', 'Minya', 'F', 30);

--3

insert into Department(DeptID,MgrEmpID,MgrStartDate,DeptName)
values (40,100305,'20261101','Ground Handling');

--4
insert into Department (DeptID, DeptName, MgrStartDate, MgrEmpID)
values (100, 'Billing', '20161231', 200200);

update Employee set DeptID = 100 where EmpID = 200200;

--5

update Employee set DeptID = 40 where EmpID = 100305;
update Department set  MgrEmpID=200100 where DeptID = 10;


--6
update Employee set DeptID = 10 where EmpID = 200100;

update Department set MgrStartDate='20261213' where DeptID=10;

--7 
update Employee set SuperEmpID=200100 where EmpID=200200;

--8
select * from CrewFamilyMember where EmpID=100305;
delete from CrewFamilyMember where EmpID=100305;

select * from Department where MgrEmpID=100305;
update Department set MgrEmpID=200100 where MgrEmpID=100305;

select * from FlightAssignment where EmpID=100305;
delete from FlightAssignment where EmpID=100305;

update Employee set SuperEmpID = 200100 where SuperEmpID = 100305;

delete from Employee where EmpID=100305;

--9
update Employee set salary=salary*1.15 where EmpID = 200100;



---B
--10
select * from Employee;

--11
select FName,Lname,salary,DeptID from Employee;

---12
select flightName,origin,destination,DeptID from Flight;

--13
select FName +' '+ LName as full_name, salary*12*0.08 as ANNUAL_BONUS from Employee;

--14
select EmpID,FName,LName  from Employee where salary >1500 ;

--15
select EmpID,FName,LName  from Employee where salary*12 >18000 ;

--16
select FName,LName,salary  from Employee where Sex= 'F' ;

--17

select DeptID,DeptName from Department where MgrEmpID=100714;

--18
select FlightNo,flightName,destination from Flight where DeptID=10;




---C
select FlightName, origin 
from Flight 
where destination = 'Aswan';


select FName, LName, Address, Salary
from Employee
where Salary > 2000;

----D
select DeptName, MgrStartDate
from Department
where MgrStartDate >= '20160101'
  AND MgrStartDate <  '20170101';






























