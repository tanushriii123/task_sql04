create table customer(
cm_id serial primary key,
customer_name varchar,
payment_method varchar
)

INSERT INTO customer (customer_name, payment_method)
VALUES ('Alice Johnson', 'Credit Card'),
		('Bob Smith', 'PayPal'),
		('Charlie Brown', 'Debit Card'),
		('Dana Scully', 'Cash on Delivery'),
		('Evan Williams', 'Credit Card'),
		('Fiona Green', 'Bank Transfer'),
		('George Harrison', 'PayPal'),
		('Hannah Scott', 'Credit Card'),
		('Ian McCloud', 'Gift Card'),
		('Jasmine Cole', 'Debit Card');
		
select * from customer
drop table Customer

create table vendor(
vendor_name varchar,
order_status varchar,
cus_id int
)

INSERT INTO vendor (vendor_name, order_status, cus_id)
VALUES ('Tech Supplies Inc.', 'Shipped', 2),
		('Global Electronics', 'Delivered', 1),
		('Office Depot Co.', 'Pending', 3),
		('Warehouse Goods Ltd.', 'Processing', 4),
		('Fast Track Logistics', 'Cancelled', 5),
		('Local Farm Produce', 'Delivered', 6),
		('Hardware Store', 'Delayed', 7),
		('Software Solutions', 'Backordered', 8),
		('Tech Supplies Inc.', 'Shipped', 10),
		('Warehouse Goods Ltd.', 'Pending', 9);

select * from vendor

select * from customer
join vendor
on customer.cm_id = vendor.cus_id