-- Tạo schema sales
create schema sales;

-- Tạo bảng Customers vào nhóm schema sales
create table sales.customers (
	customer_id serial primary key,
	first_name varchar(50) not null,
	last_name varchar(50) not null,
	email varchar(100) not null unique,
	phone varchar(10)
);

-- Tạo bảng Products vào nhóm schema sales
create table sales.products (
	product_id serial primary key,
	product_name varchar(100) not null,
	price numeric(15,2) not null,
	stock_quantity int not null
);

-- Tạo bảng Orders vào nhóm schema sales
create table sales.orders (
	order_id serial primary key,
	customer_id int references sales.customers(customer_id),
	order_date date not null
);

-- Tạo bảng phụ OrderItems vào nhóm schema sales
create table sales.orderitems (
	order_item_id serial primary key,
	order_id int references sales.orders(order_id),
	product_id int references sales.products(product_id),
	quantity int check (quantity >= 1)
);
