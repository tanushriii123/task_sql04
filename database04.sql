create table books(
id serial primary key,
book_name varchar,
genre varchar
)

INSERT INTO books (book_name, genre)
VALUES ('Dune', 'Science Fiction'),
		('Gone Girl', 'Mystery'),
		('A Game of Thrones', 'Fantasy'),
		('The Great Gatsby', 'Literary Fiction'),
		('The Da Vinci Code', 'Thriller'),
		('Steve Jobs', 'Biography'),
		('It', 'Horror'),
		('The Hunger Games', 'Young Adult'),
		('Pride and Prejudice', 'Romance'),
		('The Nightingale', 'Historical Fiction');

select * from books

create table author(
id int,
author_name varchar,
publisher varchar,
book_id int,

Foreign key(book_id) REFERENCES books(id)
)


insert into author(id,author_name,publisher,book_id)
values(201,'Frank Herbert','Chilton Books',1),
	  (202,'Gillian Flynn ','Crown Publishing Group',2),
	  (203,'George R. R. Martin','Bantam Spectra (US) / HarperCollins Voyager (UK)',3),
	  (204,'F. Scott Fitzgerald','Charles Scribners Sons',4),
	  (205,'Dan Brown','Doubleday',5),
	  (206,'Walter Isaacson','Simon & Schuster',6),
	  (207,'Stephen King','Viking',7),
	  (208,'Suzanne Collins','Scholastic Press',8),
	  (209,'Jane Austen','T. Egerton, Whitehall',9),
	  (210,'Kristin Hannah','	St. Martins Press',10);


select * from author

select * from books
join author
on books.id = author.book_id