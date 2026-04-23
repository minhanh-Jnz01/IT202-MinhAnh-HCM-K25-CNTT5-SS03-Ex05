DROP DATABASE IF EXISTS shop_demo;
CREATE DATABASE shop_demo;
use shop_demo;
CREATE TABLE CART_ITEMS (
    CartItemID INT PRIMARY KEY AUTO_INCREMENT,
    UserID INT,
    ProductID INT,
    Quantity INT,
    AddedDate DATETIME DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
SET SQL_SAFE_UPDATES = 0;

insert into CART_ITEMS (UserID, ProductID, Quantity)
value (1, 505, 1)
ON DUPLICATE KEY UPDATE Quantity = Quantity + VALUES(Quantity);

select ProductID 
from CART_ITEMS
where UserID = 1;

update  CART_ITEMS
set quantity = greatest(1, 5)
where UserID = 1 and ProductID = 505;

DELETE FROM CART_ITEMS 
WHERE UserID = 1 
  AND ProductID = 505 
  AND CartItemID > 0;

SELECT * FROM CART_ITEMS WHERE UserID = 1;
select * from CART_ITEMS;