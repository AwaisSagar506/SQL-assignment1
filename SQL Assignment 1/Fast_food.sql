CREATE DATABASE fastfood_chains;
USE fastfood_chains;
CREATE TABLE Menu (
    ItemID INT AUTO_INCREMENT PRIMARY KEY,
    ItemName VARCHAR(100),
    Category VARCHAR(50),
    Price INT,
    IsAvailable BOOLEAN
);
INSERT INTO Menu (ItemName, Category, Price, IsAvailable) VALUES
('Zinger Burger', 'Burgers', 650, TRUE),
('Cheese Burger', 'Burgers', 750, TRUE),
('Premium Burger', 'Burgers', 1200, TRUE),
('Out of Stock Burger', 'Burgers', 500, FALSE),
('Pizza', 'Pizza', 900, TRUE);
SELECT ItemName, Price
FROM Menu
WHERE Category = 'Burgers'
AND Price < 800
AND IsAvailable = TRUE
ORDER BY Price ASC;