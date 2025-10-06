create table car(
id serial primary key,
name varchar,
model varchar
)

INSERT INTO car (name, model)
VALUES ('Honda', 'Accord'),
		('Toyota', 'RAV4'),
		('Ford', 'Mustang'),
		('Tesla', 'Model 3'),
		('Chevrolet', 'Silverado'),
		('BMW', '3 Series'),
		('Chrysler', 'Pacifica'),
		('Volkswagen', 'Golf'),
		('Nissan', 'Rogue'),
		('Porsche', 'Cayenne');

select * from car

create table details(
d_id int,
color varchar,
price float,
c_id int,

Foreign key(c_id) REFERENCES car(id)
)

insert into details(d_id,color,price,c_id)
values(301,'Gray',30000,1),
	  (302,'Silver',31000,2),
	  (303,'Race Red',35000,3),
	  (304,'Pearl White Multi-Coat',42000,4),
	  (305,'Silver',39000,5),
	  (306,'Jet Black',47000,6),
	  (307,'Gray',43000,7),
	  (308,'Black',45000,8),
	  (309,'Black',31000,9),
	  (310,'Carmine Red',85000,10);

select * from details


select * from car
join details 
on car.id = details.c_id