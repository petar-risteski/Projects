create database Video_rental_shop;
use Video_rental_shop;

create table Employee
(
EmployeeID numeric identity not null primary key,
Emp_Personal_ID numeric(15),
Emp_FN varchar(50),
Emp_LN varchar(50),
Emp_Phone varchar(20),
Emp_Email varchar(50),
Emp_Salary money,
Emp_Start_Date date,
Emp_Position varchar(50) constraint position check(Emp_Position in ('Manager','Cashier','Janitor')),
Emp_Status varchar(50) constraint status_ check(Emp_Status in ('Active','Pasive','Non-active'))
);

create table Supplier
(
SupID numeric identity not null primary key,
Sup_Name varchar(50),
Sup_Phone varchar(20),
Sup_Adsress varchar(100)
);

create table Movie
(
Mov_ID numeric identity not null primary key,
Mov_Name varchar(50),
Mov_Author varchar(50),
Mov_Release_Date date,
Mov_Price money,
Number_of_Movies numeric(10),
Mov_Genre varchar(20) constraint genre check(Mov_Genre in('Action', 'Horror', 'Comedy', 'Romance')),
Mov_Rating numeric(5) constraint rating check(Mov_Rating in('1','2','3','4','5','6','7','8','9','10'))
);

create table Customer
(
CustomerID numeric identity not null primary key,
Personal_ID numeric(15),
Customer_FN varchar(50),
Customer_LN varchar(50),
Customer_Phone varchar(20),
Customer_Email varchar(50),
Mov_ID numeric,
foreign key(Mov_ID) references Movie(Mov_ID)
);

create table Supplying
(
SupID numeric references Supplier(SupID),
Mov_ID numeric references Movie(Mov_ID),
primary key(SupID, Mov_ID),
Sup_date date,
Mov_Name varchar(50),
foreign key(Mov_ID) references Movie(Mov_ID),
Copies# numeric(10)
);

create table Rent
(
CustomerID numeric references Customer(CustomerID),
Mov_ID numeric references Movie(Mov_ID),
primary key(CustomerID, Mov_ID),
Rent_ID numeric(15),
Rent_Date date,
Return_Date date,
Fine money
);

create table Organize
(
EmployeeID numeric references Employee(EmployeeID),
Mov_ID numeric references Movie(Mov_ID),
primary key(EmployeeID, Mov_ID),
Drawer# numeric(20)
);

INSERT INTO Employee VALUES(1345, 'John', 'Doe', '555-1234', 'john.doe@example.com', 55000.00, '2015-01-15', 'Manager','Active' );
INSERT INTO Employee VALUES(8765, 'Jane', 'Smith', '555-5678', 'jane.smith@example.com', 30000.00, '2021-03-12', 'Cashier', 'Active');
INSERT INTO Employee VALUES(6677, 'Emily', 'Johnson', '555-8765', 'emily.johnson@example.com', 25000.00, '2019-06-10', 'Janitor', 'Non-active');
INSERT INTO Employee VALUES(1789, 'Michael', 'Brown', '555-4321', 'michael.brown@example.com', 60000.00, '2022-06-23', 'Cashier', 'Active');
INSERT INTO Employee VALUES(9000, 'Sara', 'Davis', '555-1122', 'sara.davis@example.com', 32000.00, '2023-09-01', 'Cashier', 'Pasive');

INSERT INTO Supplier VALUES('Alpha Supplies', '123-456-7890', '123 Main St, Cityville');
INSERT INTO Supplier VALUES('Beta Products', '234-567-8901', '456 Elm St, Townsville');
INSERT INTO Supplier VALUES('Gamma Goods', '345-678-9012', '789 Oak St, Villageburg');
INSERT INTO Supplier VALUES('Delta Distributors', '456-789-0123', '101 Pine St, Metropolis');
INSERT INTO Supplier VALUES('Epsilon Enterprises', '567-890-1234', '202 Maple St, Greenfield');
INSERT INTO Supplier VALUES('Zeta Solutions', '678-901-2345', '303 Birch St, Rivertown');
INSERT INTO Supplier VALUES('Eta Tech', '789-012-3456', '404 Cedar St, Lakeside');
INSERT INTO Supplier VALUES('Theta Traders', '890-123-4567', '505 Willow St, Hilltop');
INSERT INTO Supplier VALUES('Iota Industries', '901-234-5678', '606 Redwood St, Coastcity');
INSERT INTO Supplier VALUES('Kappa Corp', '012-345-6789', '707 Chestnut St, Sunvalley');

INSERT INTO Movie VALUES('Avengers: Endgame', 'Anthony Russo', '2019-04-26', 19.99, 200, 'Action', 9);
INSERT INTO Movie VALUES('The Conjuring', 'James Wan', '2013-07-19', 14.99, 150, 'Horror', 8);
INSERT INTO Movie VALUES('The Hangover', 'Todd Phillips', '2009-06-05', 12.99, 300, 'Comedy', 7);
INSERT INTO Movie VALUES('The Notebook', 'Nick Cassavetes', '2004-06-25', 9.99, 100, 'Romance', 8);
INSERT INTO Movie VALUES('Mad Max: Fury Road', 'George Miller', '2015-05-15', 22.99, 180, 'Action', 8);
INSERT INTO Movie VALUES('It', 'Andy Muschietti', '2017-09-08', 16.99, 220, 'Horror', 9);
INSERT INTO Movie VALUES('Superbad', 'Greg Mottola', '2007-08-17', 11.99, 250, 'Comedy', 7);
INSERT INTO Movie VALUES('Titanic', 'James Cameron', '1997-12-19', 18.99, 80, 'Romance', 10);
INSERT INTO Movie VALUES('Spider-Man: No Way Home', 'Jon Watts', '2021-12-17', 24.99, 210, 'Action', 9);
INSERT INTO Movie VALUES('The Exorcist', 'William Friedkin', '1973-12-26', 15.99, 140, 'Horror', 10);
INSERT INTO Movie VALUES('The Big Lebowski', 'Joel Coen', '1998-03-06', 10.99, 190, 'Comedy', 8);
INSERT INTO Movie VALUES('La La Land', 'Damien Chazelle', '2016-12-09', 19.99, 130, 'Romance', 9);
INSERT INTO Movie VALUES('John Wick', 'Chad Stahelski', '2014-10-24', 21.99, 160, 'Action', 8);
INSERT INTO Movie VALUES('A Quiet Place', 'John Krasinski', '2018-04-06', 14.99, 170, 'Horror', 8);
INSERT INTO Movie VALUES('Dumb and Dumber', 'Peter Farrelly', '1994-12-16', 9.99, 270, 'Comedy', 7);
INSERT INTO Movie VALUES('The Fault in Our Stars', 'Josh Boone', '2014-06-06', 13.99, 110, 'Romance', 8);
INSERT INTO Movie VALUES('Guardians of the Galaxy', 'James Gunn', '2014-08-01', 19.99, 160, 'Action', 8);
INSERT INTO Movie VALUES('Hereditary', 'Ari Aster', '2018-06-08', 16.99, 130, 'Horror', 9);
INSERT INTO Movie VALUES('Anchorman', 'Adam McKay', '2004-07-09', 12.99, 230, 'Comedy', 8);
INSERT INTO Movie VALUES('The Vow', 'Michael Sucsy', '2012-02-10', 14.99, 90, 'Romance', 7);

INSERT INTO Customer VALUES(345, 'John', 'Doe', '123-555-0001', 'john.doe@email.com', 1);
INSERT INTO Customer VALUES(346, 'Jane', 'Smith', '123-555-0002', 'jane.smith@email.com', 2);
INSERT INTO Customer VALUES(347, 'Michael', 'Johnson', '123-555-0003', 'michael.johnson@email.com', 3);
INSERT INTO Customer VALUES(348, 'Emily', 'Williams', '123-555-0004', 'emily.williams@email.com', 4);
INSERT INTO Customer VALUES(349, 'Chris', 'Brown', '123-555-0005', 'chris.brown@email.com', 5);
INSERT INTO Customer VALUES(350, 'Olivia', 'Davis', '123-555-0006', 'olivia.davis@email.com', 6);
INSERT INTO Customer VALUES(351, 'James', 'Miller', '123-555-0007', 'james.miller@email.com', 7);
INSERT INTO Customer VALUES(352, 'Isabella', 'Garcia', '123-555-0008', 'isabella.garcia@email.com', 8);
INSERT INTO Customer VALUES(353, 'Liam', 'Martinez', '123-555-0009', 'liam.martinez@email.com', 9);
INSERT INTO Customer VALUES(354, 'Sophia', 'Hernandez', '123-555-0010', 'sophia.hernandez@email.com', 10);
INSERT INTO Customer VALUES(355, 'Daniel', 'Lopez', '123-555-0011', 'daniel.lopez@email.com', 11);
INSERT INTO Customer VALUES(356, 'Charlotte', 'Gonzalez', '123-555-0012', 'charlotte.gonzalez@email.com', 12);
INSERT INTO Customer VALUES(357, 'Benjamin', 'Wilson', '123-555-0013', 'benjamin.wilson@email.com', 13);
INSERT INTO Customer VALUES(358, 'Amelia', 'Anderson', '123-555-0014', 'amelia.anderson@email.com', 14);
INSERT INTO Customer VALUES(359, 'William', 'Thomas', '123-555-0015', 'william.thomas@email.com', 15);
INSERT INTO Customer VALUES(360, 'Mia', 'Jackson', '123-555-0016', 'mia.jackson@email.com', 16);
INSERT INTO Customer VALUES(361, 'Alexander', 'White', '123-555-0017', 'alexander.white@email.com', 17);
INSERT INTO Customer VALUES(362, 'Zoe', 'Lewis', '123-555-0018', 'zoe.lewis@email.com', 18);
INSERT INTO Customer VALUES(363, 'Elijah', 'Young', '123-555-0019', 'elijah.young@email.com', 19);
INSERT INTO Customer VALUES(364, 'Lily', 'King', '123-555-0020', 'lily.king@email.com', 20);
INSERT INTO Customer VALUES(365, 'Daniel', 'Scott', '123-555-0021', 'daniel.scott@email.com', 1);
INSERT INTO Customer VALUES(366, 'Grace', 'Green', '123-555-0022', 'grace.green@email.com', 2);
INSERT INTO Customer VALUES(367, 'Ethan', 'Adams', '123-555-0023', 'ethan.adams@email.com', 3);
INSERT INTO Customer VALUES(368, 'Ava', 'Baker', '123-555-0024', 'ava.baker@email.com', 4);
INSERT INTO Customer VALUES(369, 'Henry', 'Nelson', '123-555-0025', 'henry.nelson@email.com', 5);
INSERT INTO Customer VALUES(370, 'Chloe', 'Carter', '123-555-0026', 'chloe.carter@email.com', 6);
INSERT INTO Customer VALUES(371, 'Sebastian', 'Mitchell', '123-555-0027', 'sebastian.mitchell@email.com', 7);
INSERT INTO Customer VALUES(372, 'Madison', 'Perez', '123-555-0028', 'madison.perez@email.com', 8);
INSERT INTO Customer VALUES(373, 'Lucas', 'Roberts', '123-555-0029', 'lucas.roberts@email.com', 9);
INSERT INTO Customer VALUES(374, 'Harper', 'Murphy', '123-555-0030', 'harper.murphy@email.com', 10);

INSERT INTO Supplying VALUES(1, 1, '2024-01-15', 'Avengers: Endgame', 200);
INSERT INTO Supplying VALUES(2, 2, '2024-02-20', 'The Conjuring', 150);
INSERT INTO Supplying VALUES(3, 3, '2024-03-05', 'The Hangover', 300);
INSERT INTO Supplying VALUES(4, 4, '2024-04-10', 'The Notebook', 100);
INSERT INTO Supplying VALUES(5, 5, '2024-05-01', 'Mad Max: Fury Road', 180);
INSERT INTO Supplying VALUES(6, 6, '2024-06-12', 'It', 220);
INSERT INTO Supplying VALUES(7, 7, '2024-07-14', 'Superbad', 250);
INSERT INTO Supplying VALUES(8, 8, '2024-08-01', 'Titanic', 80);
INSERT INTO Supplying VALUES(9, 9, '2024-09-20', 'Spider-Man: No Way Home', 210);
INSERT INTO Supplying VALUES(10, 10, '2024-10-11', 'The Exorcist', 140);
INSERT INTO Supplying VALUES(1, 11, '2024-11-07', 'The Big Lebowski', 190);
INSERT INTO Supplying VALUES(2, 12, '2024-12-01', 'La La Land', 130);
INSERT INTO Supplying VALUES(3, 13, '2024-01-20', 'John Wick', 160);
INSERT INTO Supplying VALUES(4, 14, '2024-02-10', 'A Quiet Place', 170);
INSERT INTO Supplying VALUES(5, 15, '2024-03-30', 'Dumb and Dumber', 270);
INSERT INTO Supplying VALUES(6, 16, '2024-04-22', 'The Fault in Our Stars', 110);
INSERT INTO Supplying VALUES(7, 17, '2024-05-15', 'Guardians of the Galaxy', 160);
INSERT INTO Supplying VALUES(8, 18, '2024-06-06', 'Hereditary', 130);
INSERT INTO Supplying VALUES(9, 19, '2024-07-21', 'Anchorman', 230);
INSERT INTO Supplying VALUES(10, 20, '2024-08-19', 'The Vow', 90);

INSERT INTO Rent VALUES(1, 1, 1, '2024-01-10', '2024-01-20', 10.50);
INSERT INTO Rent VALUES(2, 2, 2, '2024-01-12', '2024-01-22', 5.75);
INSERT INTO Rent VALUES(3, 3, 3, '2024-01-15', '2024-01-25', 0.00);
INSERT INTO Rent VALUES(4, 4, 4, '2024-01-18', '2024-01-28', 8.25);
INSERT INTO Rent VALUES(5, 5, 5, '2024-01-20', '2024-01-30', 15.00);
INSERT INTO Rent VALUES(6, 6, 6, '2024-01-22', '2024-02-01', 12.00);
INSERT INTO Rent VALUES(7, 7, 7, '2024-01-25', '2024-02-04', 0.00);
INSERT INTO Rent VALUES(8, 8, 8, '2024-01-27', '2024-02-06', 7.50);
INSERT INTO Rent VALUES(9, 9, 9, '2024-01-29', '2024-02-08', 2.50);
INSERT INTO Rent VALUES(10, 10, 10, '2024-02-01', '2024-02-11', 0.00);
INSERT INTO Rent VALUES(11, 11, 11, '2024-02-03', '2024-02-13', 5.00);
INSERT INTO Rent VALUES(12, 12, 12, '2024-02-05', '2024-02-15', 11.75);
INSERT INTO Rent VALUES(13, 13, 13, '2024-02-07', '2024-02-17', 0.00);
INSERT INTO Rent VALUES(14, 14, 14, '2024-02-10', '2024-02-20', 14.25);
INSERT INTO Rent VALUES(15, 15, 15, '2024-02-12', '2024-02-22', 6.50);
INSERT INTO Rent VALUES(16, 16, 16, '2024-02-14', '2024-02-24', 0.00);
INSERT INTO Rent VALUES(17, 17, 17, '2024-02-17', '2024-02-27', 3.25);
INSERT INTO Rent VALUES(18, 18, 18, '2024-02-20', '2024-03-01', 10.00);
INSERT INTO Rent VALUES(19, 19, 19, '2024-02-22', '2024-03-02', 0.00);
INSERT INTO Rent VALUES(20, 20, 20, '2024-02-25', '2024-03-05', 4.75);
INSERT INTO Rent VALUES(41, 1, 21, '2024-03-01', '2024-03-11', 7.00);
INSERT INTO Rent VALUES(42, 2, 22, '2024-03-03', '2024-03-13', 12.50);
INSERT INTO Rent VALUES(43, 3, 23, '2024-03-05', '2024-03-15', 2.00);
INSERT INTO Rent VALUES(44, 4, 24, '2024-03-08', '2024-03-18', 0.00);
INSERT INTO Rent VALUES(45, 5, 25, '2024-03-10', '2024-03-20', 9.25);
INSERT INTO Rent VALUES(46, 6, 26, '2024-03-12', '2024-03-22', 13.50);
INSERT INTO Rent VALUES(47, 7, 27, '2024-03-14', '2024-03-24', 0.00);
INSERT INTO Rent VALUES(48, 8, 28, '2024-03-16', '2024-03-26', 4.00);
INSERT INTO Rent VALUES(49, 9, 29, '2024-03-18', '2024-03-28', 10.75);
INSERT INTO Rent VALUES(50, 10, 30, '2024-03-20', '2024-03-30', 0.00);

INSERT INTO Organize VALUES(2, 1, 1);
INSERT INTO Organize VALUES(4, 2, 1);
INSERT INTO Organize VALUES(5, 3, 1);
INSERT INTO Organize VALUES(2, 4, 1);
INSERT INTO Organize VALUES(4, 5, 1);
INSERT INTO Organize VALUES(5, 6, 1);
INSERT INTO Organize VALUES(2, 7, 2);
INSERT INTO Organize VALUES(4, 8, 2);
INSERT INTO Organize VALUES(5, 9, 2);
INSERT INTO Organize VALUES(2, 10, 2);
INSERT INTO Organize VALUES(4, 11, 3);
INSERT INTO Organize VALUES(5, 12, 3);
INSERT INTO Organize VALUES(2, 13, 3);
INSERT INTO Organize VALUES(4, 14, 3);
INSERT INTO Organize VALUES(5, 15, 4);
INSERT INTO Organize VALUES(2, 16, 4);
INSERT INTO Organize VALUES(4, 17, 4);
INSERT INTO Organize VALUES(5, 18, 5);
INSERT INTO Organize VALUES(2, 19, 5);
INSERT INTO Organize VALUES(4, 20, 5);

select * from Customer
select * from Employee
select * from Movie
select * from Supplier
select * from Supplying
select * from Rent
select * from Organize

