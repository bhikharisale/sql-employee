USE employee; -- employee DB schema needs to exists

GO
--creating table
create table Employee
(
	employeeID INT IDENTITY (1,1) primary key, -- starts at 1, with increment of 1
	fname NVARCHAR(50) not null,
	lname NVARCHAR(50) NOT NULL,
	email NVARCHAR(150),
	phone NVARCHAR(15) NOT NULL,
    locationID int not null default 1,
	jobtitleID int null,
	departmentID int null,
	managerID int null,
	salary decimal(15,2) check (salary>=0),
	salaryCurrencyID INT not null default 1,
	dob date,
	constraint FK_MANAGER foreign key (managerID) references Employee(employeeID)
)