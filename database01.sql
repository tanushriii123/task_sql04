create table Employee (
emp_id serial primary key,
name varchar,
gender varchar,
phone_no varchar(10)
)

insert into Employee(name, gender, phone_no)
values('Hritik','Male',9988220033)

drop table Employee

select * from Employee

insert into Employee(name, gender, phone_no)
values('Harshal','Male',7766553344),
	  ('Minal','Female',9944225577),
	  ('Shantanu','Male',887294659),
	  ('Shree','Male',9047457383),
	  ('Shalmali','Female',7298397474),
	  ('Sudha','Female',9063527383),
	  ('Saransh','Male',8736540980),
	  ('Prisha','Female',7253639292),
	  ('Satya','Female',7393898575);

create table Department(
department_id serial primary key,
job_title varchar,
emp_status varchar,
manager_id int,

FOREIGN key(manager_id) REFERENCES Employee(emp_id)
)

drop table Department

insert into Department (job_title,emp_status,manager_id)
values('Software Engineer', 'Active', 10)


insert into Department (job_title,emp_status,manager_id)
values('HR Specialist', 'On Leave', 3),
	  ('Marketing Manager', 'Active', 2),
	  ('Financial Analyst', 'Terminated', 1),
	  ('Senior Data Scientist', 'Active', 5),
	  ('Administrative Assistant', 'Part-Time', 6),
	  ('Sales Representative', 'Terminated', 7),
	  ('Chief Technology Officer', 'Active', 8),
	  ('Summer Intern', 'Active', 9),
	  ('Product Designer', 'Active', 4);

select * from Department
 

select * from Employee as emp
inner join Department as dpt
on emp.emp_id = dpt.manager_id