create table Students(
stud_id serial primary key,
name varchar,
roll_no int
)

insert into Students(name,roll_no)
values('Tanushri Kelkar',122),
	   ('Riya Rathod',289),
	   ('Pranay Jadhao',212),
	   ('Shritej Bacchuwar',511),
	   ('Arpit Kale',179),
	   ('Sakshi Sapkal',149),
	   ('Anisha Gedam',165),
	   ('Pranay Raut',120),
	   ('Rutwik Kale',203),
	   ('Shivam Tiwari',240);

select * from Students

create table Courses(
course_id int,
course_name varchar, 
enroll_status varchar,
student_id int,

Foreign key(student_id) REFERENCES Students(stud_id)
)
 
drop table Courses
 
insert into Courses(course_id,course_name,enroll_status,student_id)
values(101,'MCA','Enrolled',1),
	  (102,'MSC','Enrolled',2),
	  (103,'MCA','Enrolled',3),
	  (104,'BCCA','Enrolled',4),
	  (105,'BTECH','Enrolled',5),
	  (106,'BCA','Enrolled',6),
	  (107,'BCA','Enrolled',7),
	  (108,'MCA','Enrolled',8),
	  (109,'MCA','Enrolled',9),
	  (110,'MBA','Enrolled',10)
	  
select * from Courses

select * from Students
join Courses 
on Students.stud_id = Courses.student_id
	  