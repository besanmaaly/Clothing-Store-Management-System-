create database meraki ;
use meraki ;
create table Customer (
customer_ID int primary key , 
customer_name varchar(20) ,
email varchar(20) 
);

create table Customer_phone(
customer_ID int   , 
phone_number int  ,
primary key(customer_ID,phone_number),
FOREIGN KEY (customer_ID) REFERENCES Customer(customer_ID) 
);

create table Customer_address(
customer_ID int   , 
address varchar(20)  ,
primary key(customer_ID,address),
FOREIGN KEY (customer_ID) REFERENCES Customer(customer_ID) 
);

create table Orders (
order_ID int primary key ,
order_date date ,
payment_status varchar(20) ,
shipping_status varchar(20) , 
customer int ,
FOREIGN KEY (customer) REFERENCES Customer(customer_ID) 
);

Create Table Supplier (
supplier_ID  INT     PRIMARY KEY ,
supplier_name varchar(100)
) ;

create table Supplier_address(
Supplier_ID int   , 
address varchar(255)  ,
primary key(Supplier_ID,address),
FOREIGN KEY (Supplier_ID) REFERENCES Supplier(supplier_ID) 
);

create table Supplier_phone(
Supplier_ID int   , 
phone       int  ,
primary key(Supplier_ID,phone),
FOREIGN KEY (Supplier_ID) REFERENCES Supplier(supplier_ID) 
); 

Create  Table Category (
category_ID     INT     PRIMARY KEY,
category_name   VARCHAR(100)
) ; 

create table Product ( 
product_ID int primary key ,
product_title  varchar(20) ,
category int ,
supplier int , 
price numeric(5,2) ,
available_quantity int ,
FOREIGN KEY (category) REFERENCES Category(category_ID) ,
FOREIGN KEY (supplier) REFERENCES Supplier(supplier_ID) 
);

create table Product_sizes(
Product_ID int   , 
sizes       varchar(20)  ,
primary key(Product_ID,sizes),
FOREIGN KEY (Product_ID) REFERENCES Product(product_ID) 
);

create table Product_colors(
Product_ID int   , 
colors  varchar(60) ,
primary key(Product_ID,colors),
FOREIGN KEY (Product_ID) REFERENCES Product(product_ID) 
);
  
create table Order_product (
order_ID int  ,
product_ID int , 
quantity int ,
primary key ( order_ID,product_ID ),
FOREIGN KEY (product_ID) REFERENCES Product(product_ID),
FOREIGN KEY (order_ID) REFERENCES Orders(order_ID) 
) ;

Create  Table Branch(
branch_ID       INT     PRIMARY KEY ,
branch_name     VARCHAR(100),
city            VARCHAR(100)
) ;

Create  Table Employee (
employee_ID     INT    PRIMARY KEY,
employee_name  VARCHAR(100),
position        VARCHAR(50),
salary          DECIMAL(10,2),
working_hours   INT,
branch_ID       INT  ,
FOREIGN KEY (branch_ID) REFERENCES Branch(branch_ID)
) ;

create table Delivery ( 
delivery_ID int primary key ,
orders int , 
shipping_date date ,
delivery_status  varchar(20) , 
responsible_employee int ,
FOREIGN KEY (responsible_employee) REFERENCES Employee(employee_ID) ,
FOREIGN KEY (orders) REFERENCES Orders(order_ID) 
);  

Create  Table Branch_Product(
entry_date          DATE,
quantity_in_branch  INT,
branch_ID           INT, 
product_ID          INT,
PRIMARY KEY (branch_ID, product_ID) ,
FOREIGN KEY (branch_ID ) REFERENCES Branch(branch_ID),
FOREIGN KEY (product_ID) REFERENCES Product(product_ID)
) ;

insert into Customer values ( 122 , 'taima' ,  'taima@gmail.com') ;  
insert into Customer values ( 123 , 'besan' ,  'besan@gmail.com') ;
insert into Customer_phone values ( 122 , 05678910 ) ; 
insert into Customer_phone values ( 122 , 05978910 ) ; 
insert into Customer_address values ( 122 , 'ramallah' ) ;  
insert into Orders values ( 1 , '2025-11-20' , 'cash' , 'available' , 122 ) ; 
insert into Orders values ( 2 , '2025-11-20' , 'cash' , 'available' , 123 ) ;  
insert into Supplier values ( 200 , 'aseel'  ) ;  
insert into Supplier_address values ( 200 , 'ramallah'  ) ;  
insert into Supplier_phone values ( 200 , 05999999 ) ;  
insert into Category values ( 99 , ' blouses' ) ;  
insert into Product values ( 70 , 'tshirt' , 99 , 200 , 100.00 , 120  ) ;
insert into Product values ( 80 , 'jacket' , 99 , 200 , 140.00 , 150  ) ; 
insert into Product_sizes values ( 70 , 'small'   ) ;
insert into Product_sizes values ( 70 , 'medium'   ) ;
insert into Product_sizes values ( 80 , 'medium'  ) ;  
insert into Product_sizes values ( 80 , 'large'  ) ; 
insert into Product_colors values ( 70 , 'red'   ) ;
insert into Product_colors values ( 70 , 'white'   ) ;
insert into Product_colors values ( 80 , 'black'  ) ;  
insert into Product_colors values ( 80 , 'blue'  ) ;   
insert into Order_product values ( 1 , 70 , 2  ) ; 
insert into Order_product values ( 2 , 80 , 2  ) ; 
insert into Branch values ( 3 , 'meraki3' , 'ramallah' ) ; 
insert into  Employee values ( 6677 , 'danya' , 'online employee' , 7200.00 , 8 , 3 ) ;  
insert into Delivery values ( 1000 , 1 , '2025-11-20' , 'available' , 6677  ) ;
insert into Delivery values ( 1010 , 2 , '2025-11-20' , 'available' , 6677  ) ;
insert into  Branch_Product values ( '2025-10-20' , 75 , 3 , 70  ) ;  

select * from Product , Product_colors where Product.product_ID = Product_colors.product_ID AND  Product_colors.colors = 'red'   ;

SELECT  * , (Order_product.quantity * p.price) AS total_price
FROM Order_product 
JOIN Orders o ON Order_product.order_ID = o.order_ID
JOIN Product p ON Order_product.product_ID = p.product_ID
JOIN Customer c ON o.customer = c.customer_ID;

SELECT  d.delivery_ID, d.shipping_date, d.delivery_status, o.order_ID, c.customer_name, e.employee_name
FROM Delivery d
JOIN Orders o ON d.orders = o.order_ID
JOIN Customer c ON o.customer = c.customer_ID
JOIN Employee e ON d.responsible_employee = e.employee_ID
WHERE e.employee_name = 'danya';


use meraki;
select * from Branch;

#drop database meraki  ;