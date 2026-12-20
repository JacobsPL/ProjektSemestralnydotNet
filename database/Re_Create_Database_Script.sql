DROP TABLE IF EXISTS Ordered_Items;
DROP TABLE IF EXISTS Warehouse;
DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Products;

PRAGMA foreign_keys = ON;


CREATE TABLE IF NOT EXISTS Orders (
    Id INTEGER PRIMARY KEY,
    Status INTEGER NOT NULL DEFAULT 0
        CHECK (Status IN (0,1,2,3,4,5,6,7)),
    Created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
) STRICT;


CREATE TABLE IF NOT EXISTS Products (
    Id INTEGER PRIMARY KEY,
    Name TEXT NOT NULL,
    Price INTEGER NOT NULL CHECK (Price >= 0)
) STRICT;


CREATE TABLE IF NOT EXISTS Warehouse (
    Product_id INTEGER PRIMARY KEY,
    Available_quantity INTEGER NOT NULL DEFAULT 0
        CHECK (Available_quantity >= 0),
    Reserved_quantity INTEGER NOT NULL DEFAULT 0
        CHECK (Reserved_quantity >= 0),

    FOREIGN KEY (Product_id) REFERENCES Products(Id)
) STRICT;


CREATE TABLE IF NOT EXISTS Ordered_Items (
    Id INTEGER PRIMARY KEY,
    Order_id INTEGER NOT NULL,
    Product_id INTEGER NOT NULL,
    Quantity INTEGER NOT NULL CHECK (Quantity > 0),
    Unit_price INTEGER NOT NULL CHECK (Unit_price >= 0),

    FOREIGN KEY (Order_id) REFERENCES Orders(Id),
    FOREIGN KEY (Product_id) REFERENCES Products(Id),

    UNIQUE (Order_id, Product_id)
) STRICT;
