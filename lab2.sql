create database RegionalAirlineOperations;
use RegionalAirlineOperations;

create table Employee (
    EmpID      int           not null,
    FName      varchar(50)   not null,
    LName      varchar(50)   not null,
    BDate      date          not null,
    Salary     decimal(10,2) null,
    Sex        char(1)       null check (Sex in ('M','F')),
    Address    varchar(150)  not null,
    SuperEmpID int           null,
    DeptID     int           null,
    constraint PK_Employee primary key (EmpID)
);

create table Department (
    DeptID       int          not null,
    DeptName     varchar(50)  not null,
    MgrStartDate date         null,
    MgrEmpID     int          null,
    constraint PK_Department primary key (DeptID)
);

create table Flight (
    FlightNo    int         not null,
    FlightName  varchar(50) not null,
    Origin      varchar(50) not null,
    Destination varchar(50) not null,
    DeptID      int         not null,
    constraint PK_Flight primary key (FlightNo)
);

create table FlightAssignment (
    EmpID        int not null,
    FlightNo     int not null,
    HoursPerWeek int null,
    constraint PK_FlightAssignment primary key (EmpID, FlightNo)
);

create table CrewFamilyMember (
    FamilyMemberID int          not null,
    EmpID          int          not null,
    MemberName     varchar(100) not null,
    BDate          date         not null,
    Sex            char(1)      null check (Sex in ('M','F')),
    constraint PK_CrewFamilyMember primary key (FamilyMemberID)
);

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
    
    
    
use RegionalAirlineOperations;
alter table Department modify MgrEmpID int null;




update Employee set SuperEmpID = 101001 where EmpID in (100420, 100633);


insert into Department (DeptID, DeptName, MgrStartDate, MgrEmpID) values
(10,'Operations','20150101',null),
(20,'Customer Service','20160301',null),
(30,'Maintenance','20160601',null);

insert into Employee (EmpID, FName, LName, BDate, Address, Sex, Salary, SuperEmpID, DeptID) values
(100201,'Yasser','Adel','1968-03-05','12 Talaat Harb St, Cairo','M',3200.00,null,null),
(100305,'Mostafa','Hassan','1975-07-14','9 Gomhouria St, Giza','M',2400.00,100201,10),
(100420,'Heba','Younis','1988-11-02','27 Al-Nasr Rd, Cairo','F',1500.00,100305,10),
(100512,'Dalia','Kamal','1980-09-20','5 Corniche St, Alexandria','F',2100.00,100201,20),
(100633,'Ramy','Adel','1992-04-08','31 Abu Qir St, Alexandria','M',1200.00,100512,20),
(100714,'Sherif','Naguib','1972-01-17','44 El-Nasr St, Hurghada','M',2600.00,100201,30),
(100825,'Mona','Farouk','1990-06-25','3 Sheraton Rd, Hurghada','F',1400.00,100714,30),
(100936,'Tarek','Samir','1985-12-12','16 El-Salam St, Cairo','M',1350.00,100714,30);

update Department set MgrEmpID = 100305 where DeptID = 10;
update Department set MgrEmpID = 100512 where DeptID = 20;
update Department set MgrEmpID = 100714 where DeptID = 30;

insert into Flight (FlightNo, FlightName, Origin, Destination, DeptID) values
(100,'Nile Explorer','Cairo','Luxor',10),
(200,'Red Sea Link','Cairo','Hurghada',10),
(300,'Delta Connector','Alexandria','Cairo',10),
(400,'Oasis Route','Cairo','Aswan',20),
(500,'Coastal Hop','Alexandria','Marsa Matrouh',30),
(600,'Sinai Shuttle','Cairo','Sharm El Sheikh',30),
(700,'Southern Cross','Cairo','Aswan',20);

insert into FlightAssignment (EmpID, FlightNo, HoursPerWeek) values
(100305,100,10),(100305,200,10),(100305,300,10),(100420,100,40),
(100512,400,15),(100512,700,15),(100512,300,10),(100825,400,20),
(100305,500,10),(100825,700,7),(100825,300,10),(100714,500,10),
(100714,600,25),(100936,500,10),(100936,600,20),(100936,300,6),(100936,400,4);

insert into CrewFamilyMember (FamilyMemberID, EmpID, MemberName, Sex, BDate) values
(1,100420,'Nourhan Adel Younis','F','1995-02-05'),
(2,100305,'Ahmed Mostafa Hassan','M','2005-03-27'),
(3,100305,'Laila Mostafa Hassan','F','2008-04-25'),
(4,100633,'Youssef Ramy Adel','M','2015-01-26'),
(5,100633,'Ali Ramy Adel','M','2018-03-30'),
(6,100633,'Salwa Adel Kamal','F','1990-05-16'),
(7,100714,'Nada Sherif Naguib','F','2010-09-15'),
(8,100714,'Kareem Sherif Naguib','M','2012-06-22');


update Employee set DeptID = 10 where EmpID in (100305, 100420);
update Employee set DeptID = 20 where EmpID in (100512, 100633);
update Employee set DeptID = 30 where EmpID in (100714, 100825, 100936);


insert into Employee (EmpID, FName, LName, BDate, Address, Sex, Salary, SuperEmpID, DeptID)
values (200100, 'Nenna', 'Abdussamad', '20030923', 'Minya', 'F', 2000, 100714, 30);


insert into Employee (EmpID, FName, LName, BDate, Address, Sex, DeptID)
values (200200, 'Hanan', 'Qutob', '20030429', 'Minya', 'F', 30);


insert into Department(DeptID,MgrEmpID,MgrStartDate,DeptName)
values (40,100305,'20261101','Ground Handling');

insert into Department (DeptID, DeptName, MgrStartDate, MgrEmpID)
values (100, 'Billing', '20161231', 200200);

update Employee set DeptID = 100 where EmpID = 200200;


update Employee set DeptID = 40 where EmpID = 100305;
update Department set  MgrEmpID=200100 where DeptID = 10;


update Employee set DeptID = 10 where EmpID = 200100;

update Department set MgrStartDate='20261213' where DeptID=10;

update Employee set SuperEmpID=200100 where EmpID=200200;

select * from CrewFamilyMember where EmpID=100305;
delete from CrewFamilyMember where EmpID=100305;

select * from Department where MgrEmpID=100305;
update Department set MgrEmpID=200100 where MgrEmpID=100305;

select * from FlightAssignment where EmpID=100305;
delete from FlightAssignment where EmpID=100305;

update Employee set SuperEmpID = 200100 where SuperEmpID = 100305;

delete from Employee where EmpID=100305;

update Employee set salary=salary*1.15 where EmpID = 200100;



select * from Employee;

select FName,Lname,salary,DeptID from Employee;

select flightName,origin,destination,DeptID from Flight;

select FName +' '+ LName as full_name, salary*12*0.08 as ANNUAL_BONUS from Employee;

select EmpID,FName,LName  from Employee where salary >1500 ;

select EmpID,FName,LName  from Employee where salary*12 >18000 ;

select FName,LName,salary  from Employee where Sex= 'F' ;


select DeptID,DeptName from Department where MgrEmpID=100714;

select FlightNo,flightName,destination from Flight where DeptID=10;



select FlightName, origin 
from Flight 
where destination = 'Aswan';


select FName, LName, Address, Salary
from Employee
where Salary > 2000;

select DeptName, MgrStartDate
from Department
where MgrStartDate >= '20160101'
  and MgrStartDate <  '20170101';


-- lab 3
-- 1
select d.DeptID,
       d.DeptName,
       d.MgrEmpID,
       e.FName
from Department d
join Employee e on d.MgrEmpID = e.EmpID;


-- 2
select cfm.*,
       e.FName as EmployeeName
from CrewFamilyMember cfm
join Employee e on cfm.EmpID = e.EmpID;


-- 4
select f.FlightName,f.FlightNo, f.Destination
from Flight f
join Flight fdis on f.FlightNo=fdis.FlightNo
where fdis.Destination in ('Cairo','Hurghada');


-- 5

select *
from Flight
where FlightName like 'S%';

-- 6

select e.FName,e.LName 
from Employee e 
join FlightAssignment fa  on fa.EmpID=e.EmpID
join Flight f on f.FlightNo=fa.FlightNo
where e.DeptID=20 and fa.HoursPerWeek>=10 and f.FlightName = 'Oasis Route';


use RegionalAirlineOperations;

insert into Employee (EmpID, FName, LName, BDate, Address, Sex, Salary, SuperEmpID, DeptID)
values (101001,'Amira','Fathallah','1978-08-10','Alex','F',2300.00,100201,190);




-- 7
select e.FName from Employee e 
join Employee s on e.SuperEmpID=s.EmpID
where e.SuperEmpID=101001;

-- 9
select e.FName, e.LName, f.FlightName
from Employee e
join FlightAssignment fa on fa.EmpID = e.EmpID
join Flight f on f.FlightNo = fa.FlightNo
order by f.FlightName;

-- 10
select *
from Department
where MgrEmpID = (select min(MgrEmpID) from Department);

-- 12

select Lname 
from Employee e
left join CrewFamilyMember cfm 

on cfm.EmpID is null;




-- correct 2
select fa.EmpID, fa.FlightNo, e.DeptID
from FlightAssignment as fa
inner join Employee as e
    on fa.EmpID = e.EmpID
inner join Flight as f
    on fa.FlightNo = f.FlightNo;