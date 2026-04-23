CREATE DATABASE IF NOT EXISTS BookStoreDB;
use BookStoreDB;
DROP TABLE IF EXISTS Category;
DROP TABLE IF EXISTS Book;
DROP TABLE IF EXISTS BookOrder;
CREATE TABLE Category(
	category_id INT PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    description VARCHAR(255)
);
CREATE TABLE Book(
	book_id INT PRIMARY KEY auto_increment NOT NULL,
    title VARCHAR(150) NOT NULL,
    status INT DEFAULT 1,
    publish_date DATE,
    price DECIMAL(10,3),
    category_id INT,
    FOREIGN KEY (category_id) REFERENCES Category(category_id)
);
CREATE TABLE BookOrder(
	order_id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    customer_name VARCHAR(100) NOT NULL,
    book_id INT ,
    FOREIGN KEY(book_id) REFERENCES Book(book_id) ON DELETE CASCADE,
    order_date DATE DEFAULT(CURRENT_DATE),
    delivery_date DATE 
);
ALTER TABLE Book
ADD author_name VARCHAR(100) NOT NULL;

ALTER TABLE BookOrder
MODIFY customer_name VARCHAR(200);

ALTER TABLE BookOrder
ADD CHECK (delivery_date>order_date);

INSERT INTO Category(category_id,category_name,description)
VALUES
(1,'IT&Tech','Sáchlậptrình'),
(2,'Business','Sáchkinhdoanh'),
(3,'Novel','Tiểu Thuyết');

INSERT INTO Book(book_id,title,status,publish_date,price,category_id,author_name)
VALUES
(1,'clean code',1,'2020-05-10',500000,1,'ROBERT C MARTIN'),
(2,'Đắc nhân tâm',0,'2018-08-20',150000,2,'DaleCarnegie'),
(3,'JavaScriptNângcao',1,'2023-01-15',350000,1,'KyleSimpson'),
(4,'Nhà Giả Kim',0,'2015-11-25',120000,3,'PauloCoelho');

INSERT INTO BookOrder(order_id,customer_name,book_id,order_date,delivery_date)
VALUES
(101,'Nguyen Hai Nam',1,'2025-01-10','2025-01-15'),
(102,'TranBaoNgoc',3,'2025-02-05','2025-02-10'),
(103,'Le Hoang Yen',4,'2025-03-12',NULL);

UPDATE Book
SET price=price+50000
WHERE category_id=1;

UPDATE BookOrder
SET delivery_date='2025-12-31'
WHERE delivery_date IS NULL;

DELETE FROM BookOrder
WHERE order_date<'2025-02-01';

SELECT title,status,author_name ,
CASE 
WHEN status=1 THEN 'Còn hàng'
WHEN status=0 THEN 'Hết hàng'
END AS status_name
FROM Book;

SELECT Book.title,price,CateGory.category_name FROM Book
JOIN Category 
ON Book.category_id=Category.category_id;

SELECT *FROM BOOK
ORDER BY price
LIMIT 2;

SELECT title FROM Book
WHERE price>(SELECT AVG(price) FROM Book);

SELECT * FROM book b
WHERE price>=(SELECT MAX(price) FROM book b2 WHERE b.category_id=b2.category_id)







 


