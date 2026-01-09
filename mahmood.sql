DROP DATABASE IF EXISTS cosmetics_company;
CREATE DATABASE cosmetics_company
DEFAULT CHARACTER SET utf8mb4
DEFAULT COLLATE utf8mb4_unicode_ci;
USE cosmetics_company;

DROP TABLE IF EXISTS city;
CREATE TABLE city (
  id_city INT AUTO_INCREMENT PRIMARY KEY,
  city_name VARCHAR(120) NOT NULL UNIQUE
) ENGINE=InnoDB;

DROP TABLE IF EXISTS store;
CREATE TABLE store (
  id_store INT AUTO_INCREMENT PRIMARY KEY,
  store_name VARCHAR(140) NOT NULL,
  store_address VARCHAR(255) NOT NULL,
  id_city INT NOT NULL,
  FOREIGN KEY (id_city) REFERENCES city(id_city)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

DROP TABLE IF EXISTS supplier;
CREATE TABLE supplier (
  id_supplier INT AUTO_INCREMENT PRIMARY KEY,
  supplier_name VARCHAR(160) NOT NULL,
  supplier_address VARCHAR(255) NOT NULL,
  supplier_email VARCHAR(190),
  type_supplier ENUM('local','international') NOT NULL DEFAULT 'local'
) ENGINE=InnoDB;

DROP TABLE IF EXISTS product;
CREATE TABLE product (
  id_product INT AUTO_INCREMENT PRIMARY KEY,
  unit_product VARCHAR(50) NOT NULL,
  category VARCHAR(80) NOT NULL,
  quantity INT NOT NULL DEFAULT 0,
  product_name VARCHAR(170) NOT NULL,
  price_product DECIMAL(10,2) NOT NULL,
  CHECK (quantity >= 0),
  CHECK (price_product >= 0)
) ENGINE=InnoDB;

DROP TABLE IF EXISTS supply;
CREATE TABLE supply (
  id_supplier INT NOT NULL,
  id_product INT NOT NULL,
  PRIMARY KEY (id_supplier, id_product),
  FOREIGN KEY (id_supplier) REFERENCES supplier(id_supplier)
    ON UPDATE CASCADE ON DELETE CASCADE,
  FOREIGN KEY (id_product) REFERENCES product(id_product)
    ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB;

DROP TABLE IF EXISTS store_product;
CREATE TABLE store_product (
  id_store INT NOT NULL,
  id_product INT NOT NULL,
  PRIMARY KEY (id_store, id_product),
  FOREIGN KEY (id_store) REFERENCES store(id_store)
    ON UPDATE CASCADE ON DELETE CASCADE,
  FOREIGN KEY (id_product) REFERENCES product(id_product)
    ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB;

DROP TABLE IF EXISTS distribution_line;
CREATE TABLE distribution_line (
  id_linc INT AUTO_INCREMENT PRIMARY KEY,
  name_line VARCHAR(140) NOT NULL UNIQUE
) ENGINE=InnoDB;

DROP TABLE IF EXISTS employee;
CREATE TABLE employee (
  id_employee INT AUTO_INCREMENT PRIMARY KEY,
  fname VARCHAR(60) NOT NULL,
  mname VARCHAR(60),
  lname VARCHAR(60) NOT NULL,
  employee_email VARCHAR(190) UNIQUE,
  employee_phone VARCHAR(40),
  job_title VARCHAR(120),
  basic_salary DECIMAL(10,2) NOT NULL DEFAULT 0,
  hidden_salary DECIMAL(10,2) NOT NULL DEFAULT 0,
  employee_birthday DATE,
  employee_address VARCHAR(255),
  id_linc INT,
  FOREIGN KEY (id_linc) REFERENCES distribution_line(id_linc)
    ON UPDATE CASCADE ON DELETE SET NULL,
  CHECK (basic_salary >= 0),
  CHECK (hidden_salary >= 0)
) ENGINE=InnoDB;

DROP TABLE IF EXISTS car;
CREATE TABLE car (
  id_car INT AUTO_INCREMENT PRIMARY KEY,
  garage_num VARCHAR(60),
  model_of_car VARCHAR(120) NOT NULL,
  id_employee INT UNIQUE,
  FOREIGN KEY (id_employee) REFERENCES employee(id_employee)
    ON UPDATE CASCADE ON DELETE SET NULL
) ENGINE=InnoDB;

DROP TABLE IF EXISTS customer;
CREATE TABLE customer (
  id_customer INT AUTO_INCREMENT PRIMARY KEY,
  first_name VARCHAR(60) NOT NULL,
  mid_name VARCHAR(60),
  last_name VARCHAR(60) NOT NULL,
  customer_phone VARCHAR(40),
  customer_email VARCHAR(190) UNIQUE,
  address_dtt VARCHAR(255),
  id_city INT NOT NULL,
  id_linc INT,
  id_employee INT,
  FOREIGN KEY (id_city) REFERENCES city(id_city)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  FOREIGN KEY (id_linc) REFERENCES distribution_line(id_linc)
    ON UPDATE CASCADE ON DELETE SET NULL,
  FOREIGN KEY (id_employee) REFERENCES employee(id_employee)
    ON UPDATE CASCADE ON DELETE SET NULL
) ENGINE=InnoDB;

DROP TABLE IF EXISTS orders;
CREATE TABLE orders (
  id_order INT AUTO_INCREMENT PRIMARY KEY,
  order_date DATE NOT NULL,
  order_value DECIMAL(12,2) NOT NULL DEFAULT 0,
  id_customer INT NOT NULL,
  id_employee INT,
  FOREIGN KEY (id_customer) REFERENCES customer(id_customer)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  FOREIGN KEY (id_employee) REFERENCES employee(id_employee)
    ON UPDATE CASCADE ON DELETE SET NULL,
  CHECK (order_value >= 0)
) ENGINE=InnoDB;

DROP TABLE IF EXISTS order_details;
CREATE TABLE order_details (
  id_order_details INT AUTO_INCREMENT PRIMARY KEY,
  id_order INT NOT NULL,
  id_product INT NOT NULL,
  order_quantity INT NOT NULL,
  order_price DECIMAL(10,2) NOT NULL,
  supervisor_id INT,
  FOREIGN KEY (id_order) REFERENCES orders(id_order)
    ON UPDATE CASCADE ON DELETE CASCADE,
  FOREIGN KEY (id_product) REFERENCES product(id_product)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  FOREIGN KEY (supervisor_id) REFERENCES employee(id_employee)
    ON UPDATE CASCADE ON DELETE SET NULL,
  CHECK (order_quantity > 0),
  CHECK (order_price >= 0)
) ENGINE=InnoDB;

DROP TABLE IF EXISTS bank;
CREATE TABLE bank (
  id_bank INT AUTO_INCREMENT PRIMARY KEY,
  bank_name VARCHAR(160) NOT NULL,
  bank_branch VARCHAR(160)
) ENGINE=InnoDB;

DROP TABLE IF EXISTS payment;
CREATE TABLE payment (
  id_payment INT AUTO_INCREMENT PRIMARY KEY,
  value_amount DECIMAL(12,2) NOT NULL,
  id_receipt_book VARCHAR(60) NOT NULL,
  payment_date DATE NOT NULL,
  id_customer INT NOT NULL,
  id_employee INT,
  FOREIGN KEY (id_customer) REFERENCES customer(id_customer)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  FOREIGN KEY (id_employee) REFERENCES employee(id_employee)
    ON UPDATE CASCADE ON DELETE SET NULL,
  CHECK (value_amount >= 0)
) ENGINE=InnoDB;

DROP TABLE IF EXISTS payment_detail;
CREATE TABLE payment_detail (
  id_payment_detail INT AUTO_INCREMENT PRIMARY KEY,
  the_value_of_debt DECIMAL(12,2) NOT NULL DEFAULT 0,
  date_payment DATE NOT NULL,
  other_payment_name VARCHAR(160),
  id_payment INT NOT NULL,
  id_bank INT NOT NULL,
  FOREIGN KEY (id_payment) REFERENCES payment(id_payment)
    ON UPDATE CASCADE ON DELETE CASCADE,
  FOREIGN KEY (id_bank) REFERENCES bank(id_bank)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  CHECK (the_value_of_debt >= 0)
) ENGINE=InnoDB;
INSERT INTO city (city_name) VALUES
('Gaza'),
('Ramallah'),
('Hebron'),
('Nablus'),
('Jenin');

INSERT INTO store (store_name, store_address, id_city) VALUES
('Glam Beauty Store',     'Main Street - Branch 1', 1),
('Bloom Cosmetics Shop',  'Al-Wehda St - Mall 2',   1),
('Rose & Co',             'Al-Manara Square',       2),
('Silk Beauty Market',    'Downtown - Old Souq',    4),
('PureCare Outlet',       'City Center',            3);

INSERT INTO supplier (supplier_name, supplier_address, supplier_email, type_supplier) VALUES
('Local Herbs Supplier',      'Gaza - Industrial Area',      'localherbs@supply.com', 'local'),
('Pal Beauty Ingredients',    'Ramallah - AlTireh',          'info@palbeauty.com',    'local'),
('Levant Packaging',          'Nablus - Rafidia',            'sales@levantpack.com',  'local'),
('Global Cosmetics Raw',      'Istanbul - Turkey',           'support@gcr.com',       'international'),
('K-Beauty Import House',     'Seoul - Korea',               'hello@kbeautyimport.kr','international');

INSERT INTO product (unit_product, category, quantity, product_name, price_product) VALUES
('ml',  'Skincare',  150, 'Hyaluronic Acid Serum 30ml', 19.99),
('pcs', 'Makeup',    200, 'Matte Lipstick - Velvet Red', 12.50),
('g',   'Skincare',  120, 'Vitamin C Cream 50g',         22.00),
('pcs', 'Haircare',   90, 'Argan Shampoo 400ml',         15.75),
('ml',  'Fragrance',  70, 'Jasmine Body Mist 100ml',      9.90);

INSERT INTO supply (id_supplier, id_product) VALUES
(1, 3),
(2, 1),
(3, 2),
(4, 5),
(5, 4);

INSERT INTO store_product (id_store, id_product) VALUES
(1, 1),
(1, 2),
(2, 3),
(3, 4),
(5, 5);

INSERT INTO distribution_line (name_line) VALUES
('North Line'),
('South Line'),
('Center Line'),
('Coastal Line'),
('Valley Line');

INSERT INTO employee
(fname, mname, lname, employee_email, employee_phone, job_title,
 basic_salary, hidden_salary, employee_birthday, employee_address, id_linc)
VALUES
('Ahmad',  'S', 'Khalil', 'ahmad.khalil@cosco.com', '+970-599-700001', 'Sales Rep',     2200, 150, '1996-03-12', 'Gaza - AlRimal',   4),
('Sara',   'M', 'Omar',   'sara.omar@cosco.com',    '+970-599-700002', 'Supervisor',   3200, 300, '1994-07-22', 'Ramallah - AlTireh',3),
('Yousef', NULL,'Nassar', 'yousef.nassar@cosco.com','+970-599-700003', 'Cashier',      2000, 120, '1998-01-05', 'Hebron - Center',  2),
('Lina',   'A', 'Haddad', 'lina.haddad@cosco.com',  '+970-599-700004', 'Warehouse',    2100, 100, '1997-11-19', 'Nablus - Rafidia', 1),
('Majd',   'H', 'Salem',  'majd.salem@cosco.com',   '+970-599-700005', 'Order Preparer',2400, 180, '1993-09-30', 'Jenin - Downtown', 5);

INSERT INTO car (garage_num, model_of_car, id_employee) VALUES
('G-01', 'Toyota Hiace', 5),
('G-02', 'Hyundai H100', 1),
('G-03', 'Kia Bongo',    NULL),
('G-04', 'Isuzu D-Max',  4),
('G-05', 'Ford Transit', NULL);

INSERT INTO customer
(first_name, mid_name, last_name, customer_phone, customer_email, address_dtt, id_city, id_linc, id_employee)
VALUES
('Mona',   'A', 'Yassin', '+970-599-800001', 'mona.yassin@mail.com',   'Gaza - Beach Camp',     1, 4, 1),
('Hiba',   NULL,'Kanaan', '+970-599-800002', 'hiba.kanaan@mail.com',   'Ramallah - AlMasyoun',  2, 3, 2),
('Omar',   'N', 'Jaber',  '+970-599-800003', 'omar.jaber@mail.com',    'Hebron - University St',3, 2, 3),
('Dina',   'R', 'Masri',  '+970-599-800004', 'dina.masri@mail.com',    'Nablus - Old City',     4, 1, 4),
('Khaled', NULL,'Barakat','+970-599-800005', 'khaled.barakat@mail.com','Jenin - Main Road',     5, 5, 5);

INSERT INTO orders (order_date, order_value, id_customer, id_employee) VALUES
('2026-01-01',  44.99, 1, 5),
('2026-01-02',  25.00, 2, 5),
('2026-01-03',  22.00, 3, 5),
('2026-01-04',  31.50, 4, 1),
('2026-01-05',  19.99, 5, 2);

INSERT INTO order_details (id_order, id_product, order_quantity, order_price, supervisor_id) VALUES
(1, 1, 1, 19.99, 2),
(1, 2, 2, 12.50, 2),
(2, 5, 1,  9.90, 2),
(3, 3, 1, 22.00, 2),
(4, 4, 2, 15.75, 2);

INSERT INTO bank (bank_name, bank_branch) VALUES
('Palestine Bank', 'Gaza Branch'),
('Arab Bank',      'Ramallah Branch'),
('Quds Bank',      'Hebron Branch'),
('National Bank',  'Nablus Branch'),
('AlSafwa Bank',   'Jenin Branch');

INSERT INTO payment (value_amount, id_receipt_book, payment_date, id_customer, id_employee) VALUES
(44.99, 'RB-1001', '2026-01-02', 1, 3),
(25.00, 'RB-1001', '2026-01-03', 2, 3),
(22.00, 'RB-1002', '2026-01-04', 3, 3),
(31.50, 'RB-1002', '2026-01-05', 4, 3),
(19.99, 'RB-1003', '2026-01-06', 5, 3);

INSERT INTO payment_detail
(the_value_of_debt, date_payment, other_payment_name, id_payment, id_bank)
VALUES
(0.00,  '2026-01-02', 'Cash',      1, 1),
(2.00,  '2026-01-03', 'Card Fee',  2, 2),
(0.00,  '2026-01-04', 'Cash',      3, 3),
(1.50,  '2026-01-05', 'Transfer',  4, 4),
(0.00,  '2026-01-06', 'Cash',      5, 5);
select *from store;
