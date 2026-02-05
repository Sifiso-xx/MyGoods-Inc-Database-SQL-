CREATE TABLE Employee(
EmployeeID VARCHAR(5) UNIQUE NOT NULL,
FirstName VARCHAR(50) NOT NULL,
LastName VARCHAR(50) NOT NULL,
PRIMARY KEY(EmployeeID)
);

CREATE TABLE SalesAgent(
 EmployeeID VARCHAR(5) UNIQUE NOT NULL,
 PRIMARY KEY(EmployeeID),
 FOREIGN KEY(EmployeeID) REFERENCES Employee(EmployeeID)
);

CREATE TABLE ProductManager(
EmployeeID VARCHAR(5) UNIQUE NOT NULL,
CategoryManaged VARCHAR(50) UNIQUE NOT NULL,
PRIMARY KEY(EmployeeID),
FOREIGN KEY(EmployeeID) REFERENCES Employee(EmployeeID)
);

CREATE TABLE Client(
ClientID VARCHAR(5) UNIQUE NOT NULL,
ClientName VARCHAR(100) NOT NULL,
ContactEmail VARCHAR(100),
PRIMARY KEY(ClientID)
);

CREATE TABLE Products(
ProductID VARCHAR(5) UNIQUE NOT NULL,
ProductName VARCHAR(225) NOT NULL,
Manufacturer VARCHAR(225) NOT NULL,
Price DECIMAL(10,2) NOT NULL,
Category VARCHAR(50) NOT NULL,
PRIMARY KEY(ProductID),
FOREIGN KEY (Category) REFERENCES ProductManager(CategoryManaged)
);

CREATE TABLE Invoice (
InvoiceID VARCHAR(5) UNIQUE NOT NULL,
ClientID VARCHAR(5) NOT NULL,
SalesAgentID VARCHAR(5) NOT NULL,
InvoiceDate DATE NOT NULL,
PRIMARY KEY(InvoiceID ),
FOREIGN KEY (ClientID) REFERENCES Client(ClientID),
FOREIGN KEY (SalesAgentID) REFERENCES SalesAgent(EmployeeID)
);

CREATE TABLE InvoiceLine (
InvoiceID VARCHAR(5) NOT NULL,
ProductID VARCHAR(5) NOT NULL,
Quantity INT NOT NULL ,
PriceAtPurchase DECIMAL(10, 2) NOT NULL,
PRIMARY KEY (InvoiceID, ProductID),
FOREIGN KEY (InvoiceID) REFERENCES Invoice(InvoiceID),
FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

INSERT INTO Employee(EmployeeID, FirstName, LastName) VALUES
('E1','Alex','Dawson'),
('E2','Eren','Yeager'),
('E3','Gon','Freeks'),
('E4','Naruto','Uzumaki'),
('E5','Levi','Ackerman'),
('E6','Edward','Elric'),
('E7','Zoro','Roranoa'),
('E8','Ken','Kaneki'),
('E9','Ichigo','Kurosaki'),
('E10','Muzan','Kibutsuji');

INSERT INTO SalesAgent (EmployeeID) VALUES
('E1'), ('E2'), ('E3'), ('E4'), ('E5');

INSERT INTO ProductManager (EmployeeID, CategoryManaged) VALUES
('E6', 'Stationery'),
('E7', 'Electronics'),
('E8', 'Kitchen Appliances'),
('E9', 'Toys'),
('E10', 'Furniture');

INSERT INTO Client (ClientID, ClientName, ContactEmail) VALUES
('C1', 'OfficePlus', 'info@gmail.com'),
('C2', 'TechShop', 'contact@techshop.com'),
('C3', 'HomeGoods', 'sales@homegoods.com'),
('C4', 'ToyStore', 'support@toystore.com'),
('C5', 'FurnishNow', 'help@furnishnow.com');

INSERT INTO Products(ProductID, ProductName, Manufacturer, Price, Category) VALUES
('P1', 'Notebook', 'PaperCo', 2.50, 'Stationery'),
('P2', 'Laptop', 'TechCorp', 800.00, 'Electronics'),
('P3', 'Blender', 'KitchenWare', 50.00, 'Kitchen Appliances'),
('P4', 'Teddy Bear', 'ToyMakers', 15.00, 'Toys'),
('P5', 'Chair', 'FurnitureCo', 120.00, 'Furniture');

INSERT INTO Invoice (InvoiceID, ClientID, SalesAgentID, InvoiceDate) VALUES
('I1', 'C1', 'E1', '2025-02-07'),
('I2', 'C2', 'E2', '2025-01-04'),
('I3', 'C3', 'E3', '2025-03-09'),
('I4', 'C4', 'E4', '2025-04-16'),
('I5', 'C5', 'E5', '2025-05-12');

INSERT INTO InvoiceLine (InvoiceID, ProductID, Quantity, PriceAtPurchase) VALUES
('I1', 'P1', 10, 2.50),
('I2', 'P2', 1, 800.00),
('I3', 'P3', 2, 50.00),
('I4', 'P4', 5, 15.00),
('I5', 'P5', 3, 120.00);

