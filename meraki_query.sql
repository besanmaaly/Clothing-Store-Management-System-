USE meraki;

# new 
CREATE TABLE Product_Images (
image_ID INT PRIMARY KEY AUTO_INCREMENT,
product_ID INT,
image_path VARCHAR(255),
FOREIGN KEY (product_ID) REFERENCES Product(product_ID)
);

#new 
ALTER TABLE Employee
ADD CONSTRAINT employee_ibfk_1
FOREIGN KEY (branch_ID)
REFERENCES Branch(branch_ID)
ON DELETE CASCADE;

# new 
ALTER TABLE delivery
DROP FOREIGN KEY delivery_ibfk_2;
ALTER TABLE order_product
DROP FOREIGN KEY fk_orderproduct_order;
ALTER TABLE orders
MODIFY order_ID INT NOT NULL AUTO_INCREMENT;
ALTER TABLE delivery
ADD CONSTRAINT delivery_ibfk_2
FOREIGN KEY (order_ID) REFERENCES orders(order_ID);
ALTER TABLE order_product
ADD CONSTRAINT fk_orderproduct_order
FOREIGN KEY (order_ID) REFERENCES orders(order_ID);
ALTER TABLE delivery
MODIFY delivery_ID INT NOT NULL AUTO_INCREMENT;

#new 
ALTER TABLE customer_phone
DROP FOREIGN KEY customer_phone_ibfk_1;
ALTER TABLE customer_address
DROP FOREIGN KEY customer_address_ibfk_1;
ALTER TABLE orders
DROP FOREIGN KEY orders_ibfk_1;
ALTER TABLE Customer
MODIFY customer_ID INT NOT NULL AUTO_INCREMENT;
ALTER TABLE customer_phone
MODIFY customer_ID INT NOT NULL;
ALTER TABLE customer_address
MODIFY customer_ID INT NOT NULL;
ALTER TABLE orders
MODIFY customer INT NOT NULL;
ALTER TABLE customer_phone
ADD CONSTRAINT customer_phone_ibfk_1
FOREIGN KEY (customer_ID)
REFERENCES Customer(customer_ID)
ON DELETE CASCADE;
ALTER TABLE customer_address
ADD CONSTRAINT customer_address_ibfk_1
FOREIGN KEY (customer_ID)
REFERENCES Customer(customer_ID)
ON DELETE CASCADE;
ALTER TABLE orders
ADD CONSTRAINT orders_ibfk_1
FOREIGN KEY (customer)
REFERENCES Customer(customer_ID)
ON DELETE CASCADE;