CREATE DATABASE Employees;

USE Employees;

CREATE TABLE Customer(
	Customer_id INT PRIMARY KEY AUTO_INCREMENT,
    Cust_name VARCHAR(50) NOT NULL,
    City VARCHAR(20) NOT NULL,
    Grade VARCHAR(13) NOT NULL,
    Salesman_id INT
    );
    
INSERT INTO Customer(Cust_name,City,Grade,Salesman_id)    
VALUES
("Nick Rimando" ,"New York",100,1),
("Brad Davis", "New York" ,200,2),
("Graham Zusi","California",200,3),
("Julian Green","London",300,4),
("Fabian Johnson","Paris",300,5),
("Geoff Cameron","Berlin",100,6),
("Jozy Altidor","Moscow",200 ,7),
("Brad Guzan","London","null",8);

SELECT * FROM Customer;

CREATE TABLE Orders(
Order_no INT PRIMARY KEY AUTO_INCREMENT,
Purch_amt Float,
Ord_date DATE DEFAULT (CURRENT_DATE),
Customer_id INT,
Salesman_id INT
);

INSERT INTO Orders(Purch_amt,Ord_date,Customer_id,Salesman_id) Values
(150.5,"2012-10-05",1,1),
(270.65,"2012-09-10",2,2),
(65.26,"2012-10-05",3,3),
(110.5,"2012-08-17",4,4),
(948.5,"2012-09-10",5,5),
(2400.6,"2012-07-27",6,6),
(5760,"2012-09-10",7,7),
(1983.43,"2012-10-10",8,8),
(2480.4,"2012-10-10",9,9),
(250.45,"2012-06-27",10,10),
(75.29,"2012-08-17",11,11),
(3045.6,"2012-04-25",12,12);

SELECT * FROM Orders;

CREATE TABLE Salesman(
Salesman_id INT PRIMARY KEY AUTO_INCREMENT,
Name VARCHAR(50) NOT NULL,
City Text(20) NOT NULL,
Commission FLOAT
);

INSERT INTO Salesman(Name,City,Commission) Values
("James Hoog","New York",0.15),
("Nail Knite","Paris",0.13),
("Pit Alex","London",0.11),
("Mc Lyon","Paris",0.14),
("Paul Adam","Rome",0.13),
("Lauson Hen","San Jose",0.12);

SELECT * FROM Salesman;

CREATE TABLE Emp_details(
	Emp_id INT PRIMARY KEY AUTO_INCREMENT,
    Emp_fname VARCHAR(50) NOT NULL,
    Emp_lname VARCHAR(20) NOT NULL,
    Emp_dept VARCHAR(13) NOT NULL 
    );
    
INSERT INTO Emp_details(Emp_fname,Emp_lname,Emp_dept) Values
("Michale","Robbin",57),
("Carlos","Snares",63),
("Enric","Dosio",57),
("Jhon","Snares",63),
("Joseph","Dosni",47),
("Zanifer","Emily",47),
("Kuleswar","Sitaraman",57),
("Henrey","Gabriel",47),
("Alex","Manuel",57),
("George","Mardy",27),
("Mario","Saule",63),
("Alan","Snappy",27),
("Maria","Foster",57);

SELECT * FROM Emp_details;

CREATE TABLE Item_mast(
	Pro_id INT PRIMARY KEY AUTO_INCREMENT,
    Pro_name VARCHAR(50) NOT NULL,
    Pro_price DECIMAL(10,2),
    Pro_com INT
    );
  
INSERT INTO Item_mast(Pro_name,Pro_price,Pro_com) VALUES
('Motherboard', 3200.00, 15),
('Keyboard', 450.00, 16),
('ZIP drive',250.00, 14),
('Speaker',550.00, 16),
('Monitor',5000.00, 11),
('DVD drive',900.00, 12),
('CD drive',800.00, 12),
('Printer',2600.00, 13),
('Refill cartridge',350.00, 13),
('Mouse',250.00, 12);

SELECT * FROM Item_mast;

CREATE TABLE Regions (
	Region_id INT PRIMARY KEY AUTO_INCREMENT,
	Region_name VARCHAR(25) NOT NULL
	);
    
INSERT INTO Regions(Region_name) 
VALUES
('Europe'),
('Americas'),
('Asia'),
('Middle East and Africa');

SELECT * FROM Regions;

CREATE Table Countries (
	Country_id INT PRIMARY KEY AUTO_INCREMENT,
	Country_name VARCHAR(40) NOT NULL,
	Region_id INT
);

INSERT INTO Countries(Country_name,Region_id)
VALUES
('Italy',1),
('Japan',2),
('United States of America',3),
('Canada',4),
('China',5),
('India',6),
('Australia',7),
('Zimbabwe',8),
('Singapore',9),
('United Kingdom',10),
('France',11),
('Germany',12),
('Zambia',13),
('Egypt',14),
('Brazil',15),
('Switzerland',16),
('Netherlands',17),
('Mexico',18),
('Kuwait',19),
('Israel',20),
('Denmark',21),
('HongKong',22),
('Nigeria',23),
('Argentina',24),
('Belgium',25);

SELECT * FROM Countries;

CREATE TABLE Locations (
	Location_id INT PRIMARY KEY AUTO_INCREMENT,
	Street_address VARCHAR(40) NOT NULL,
	Postal_code VARCHAR(12),
	City VARCHAR(30) NOT NULL,
	State_province VARCHAR(25),
	Country_id INT
	);
    
    
INSERT INTO Locations(Street_address,Postal_code,City,State_province,Country_id)
VALUES
('1297 Via Cola di Rie','00989','Roma',NULL,1),
('93091 Calle della Testa','10934','Venice',NULL,2),
('2017 Shinjuku-ku','1689','Tokyo','Tokyo Prefecture',3),
('9450 Kamiya-cho','6823','Hiroshima',NULL,4),
('2014 Jabberwocky Rd','26192','Southlake','Texas',5),
('2011 Interiors Blvd','99236','South San Francisco','California',6),
('2007 Zagora St','50090','South Brunswick','New Jersey',7),
('2004 Charade Rd','98199','Seattle','Washington',8),
('147 Spadina Ave','M5V 2L7','Toronto','Ontario',9),
('6092 Boxwood St','YSW 9T2','Whitehorse','Yukon',10),
('40-5-12 Laogianggen','190518','Beijing',NULL,11),
('1298 Vileparle (E)','490231','Bombay','Maharashtra',12),
('12-98 Victoria Street','2901','Sydney','New South Wales',13),
('198 Clementi North','540198','Singapore',NULL,14),
('8204 Arthur St',NULL,'London',NULL,15),
('Magdalen Centre, The Oxford Science Park','OX9 9ZB','Oxford','Oxford',16),
('9702 Chester Road','09629850293','Stretford','Manchester',17),
('Schwanthalerstr. 7031','80925','Munich','Bavaria',18),
('Rua Frei Caneca 1360 ','01307-002','Sao Paulo','Sao Paulo',19),
('20 Rue des Corps-Saints','1730','Geneva','Geneve',20),
('Murtenstrasse 921','3095','Bern','BE',21),
('Pieter Breughelstraat 837','3029SK','Utrecht','Utrecht',22),
('Mariano Escobedo 9991','11932','Mexico City','Distrito Federal,',23);

SELECT * FROM Locations;

CREATE TABLE  Departments (
	Department_id INT PRIMARY KEY AUTO_INCREMENT,
	Department_name VARCHAR(30) NOT NULL,
	Manager_id INT,
	Location_id INT NOT NULL
	);
INSERT INTO Departments(Department_name,Manager_id,Location_id) VALUES
('Administration',200,1),
('Marketing',201,2),
('Purchasing',114,3),
('Human Resources',203,4),
('Shipping',121,5),
('IT',103,6),
('Public Relations',204,7),
('Sales',145,8),
('Executive',100,9),
('Finance',108,10),
('Accounting',205,11),
('Treasury',NULL,12),
('Corporate Tax',NULL,13),
('Control And Credit',NULL,14),
('Shareholder Services',NULL,15),
('Benefits',NULL,16),
('Manufacturing',NULL,17),
('Construction',NULL,18),
('Contracting',NULL,19),
('Operations',NULL,20),
('IT Support',NULL,21),
('NOC',NULL,22),
('IT Helpdesk',NULL,23),
('Government Sales',NULL,24),
('Retail Sales',NULL,25),
('Recruiting',NULL,26),
('Payroll',NULL,27);

SELECT * FROM Departments;

CREATE TABLE Jobs (
	Job_id INT PRIMARY KEY AUTO_INCREMENT,
	Job_title VARCHAR(35) NOT NULL,
	Min_salary DECIMAL(8, 0),
	Max_salary DECIMAL(8, 0)
	);
    
INSERT INTO Jobs(Job_title,Min_salary,Max_salary) 
VALUES
('President',20000,40000),
('Administration Vice President',15000,30000),
('Administration Assistant',3000,6000),
('Finance Manager',8200,16000),
('Accountant',4200,9000),
('Accounting Manager',8200,16000),
('Public Accountant',4200,9000),
('Sales Manager',10000,20000),
('Sales Representative',6000,12000),
('Purchasing Manager',8000,15000),
('Purchasing Clerk',2500,5500),
('Stock Manager',5500,8500),
('Stock Clerk',2000,5000),
('Shipping Clerk',2500,5500),
('Programmer',4000,10000),
('Marketing Manager',9000,15000),
('Marketing Representative',4000,9000),
('Human Resources Representative',4000,9000),
('Public Relations Representative',4500,10500);

SELECT * FROM Jobs;

CREATE TABLE Employees( 
	Employee_id INT PRIMARY KEY AUTO_INCREMENT,
	First_name VARCHAR(20) NOT NULL,
	Last_name VARCHAR(25) NOT NULL,
	Email VARCHAR(25) NOT NULL,
	Phone_number VARCHAR(20) NOT NULL,
	Hire_date DATE NOT NULL,
	Job_id VARCHAR(10) NOT NULL,
	Salary DECIMAL(8, 2),
	Commission_pct DECIMAL(2, 2),
	Manager_id int,
	Department_id int
	);
    
INSERT INTO Employees(First_name,Last_name,Email,Phone_number,Hire_date,Job_id,Salary,Commission_pct,Manager_id,Department_id) 
VALUES
('Steven','King','SKING','515.123.4567',STR_TO_DATE('17-JUN-1987','%d-%M-%Y'),1,24000,NULL,NULL,1),
('Neena','Kochhar','NKOCHHAR','515.123.4568',STR_TO_DATE('21-SEP-1989','%d-%M-%Y'),2,17000,NULL,100,2),
('Lex','De Haan','LDEHAAN','515.123.4569',STR_TO_DATE('13-JAN-1993','%d-%M-%Y'),3,17000,NULL,100,3),
('Alexander','Hunold','AHUNOLD','590.423.4567',STR_TO_DATE('03-JAN-1990','%d-%M-%Y'),4,9000,NULL,102,4),
('Bruce','Ernst','BERNST','590.423.4568',STR_TO_DATE('21-MAY-1991','%d-%M-%Y'),5,6000,NULL,103,5),
('David','Austin','DAUSTIN','590.423.4569',STR_TO_DATE('25-JUN-1997','%d-%M-%Y'),6,4800,NULL,103,6),
('Valli','Pataballa','VPATABAL','590.423.4560',STR_TO_DATE('05-FEB-1998','%d-%M-%Y'),7,4800,NULL,103,7),
('Diana','Lorentz','DLORENTZ','590.423.5567',STR_TO_DATE('07-FEB-1999','%d-%M-%Y'),8,4200,NULL,103,8),
('Nancy','Greenberg','NGREENBE','515.124.4569',STR_TO_DATE('17-AUG-1994','%d-%M-%Y'),9,12000,NULL,101,9),
('Daniel','Faviet','DFAVIET','515.124.4169',STR_TO_DATE('16-AUG-1994','%d-%M-%Y'),10,9000,NULL,108,10),
('John','Chen','JCHEN','515.124.4269',STR_TO_DATE('28-SEP-1997','%d-%M-%Y'),11,8200,NULL,108,11),
('Ismael','Sciarra','ISCIARRA','515.124.4369',STR_TO_DATE('30-SEP-1997','%d-%M-%Y'),12,7700,NULL,108,12),
('Jose Manuel','Urman','JMURMAN','515.124.4469',STR_TO_DATE('07-MAR-1998','%d-%M-%Y'),13,7800,NULL,108,13),
('Luis','Popp','LPOPP','515.124.4567',	STR_TO_DATE('07-DEC-1999','%d-%M-%Y'),14,6900,NULL,108,14),
('Den','Raphaely','DRAPHEAL','515.127.4561',STR_TO_DATE('07-DEC-1994','%d-%M-%Y'),15,11000,NULL,100,15),
('Alexander','Khoo','AKHOO','515.127.4562',STR_TO_DATE('18-MAY-1995','%d-%M-%Y'),16,3100,NULL,114,16),
('Shelli','Baida','SBAIDA','515.127.4563',STR_TO_DATE('24-DEC-1997','%d-%M-%Y'),17,2900,NULL,114,17),
('Sigal','Tobias','STOBIAS','515.127.4564',STR_TO_DATE('24-JUL-1997','%d-%M-%Y'),18,2800,NULL,114,18),
('Guy','Himuro','GHIMURO','515.127.4565',STR_TO_DATE('15-NOV-1998','%d-%M-%Y'),19,2600,NULL,114,19),
('Karen','Colmenares','KCOLMENA','515.127.4566',STR_TO_DATE('10-AUG-1999','%d-%M-%Y'),20,2500,NULL,114,20),
('Matthew','Weiss','MWEISS','650.123.1234',STR_TO_DATE('18-JUL-1996','%d-%M-%Y'),21,8000,NULL,100,21),
('Adam','Fripp','AFRIPP','650.123.2234',STR_TO_DATE('10-APR-1997','%d-%M-%Y'),22,8200,NULL,100,22),
('Payam','Kaufling','PKAUFLIN','650.123.3234',STR_TO_DATE('01-MAY-1995','%d-%M-%Y'),23,7900,NULL,100,23),
('Shanta','Vollman','SVOLLMAN','650.123.4234',STR_TO_DATE('10-OCT-1997','%d-%M-%Y'),24,6500,NULL,100,24),
('Kevin','Mourgos','KMOURGOS','650.123.5234',STR_TO_DATE('16-NOV-1999','%d-%M-%Y'),25,5800,NULL,100,25),
('Julia','Nayer','JNAYER','650.124.1214',STR_TO_DATE('16-JUL-1997','%d-%M-%Y'),26,3200,NULL,120,26),
('Irene','Mikkilineni','IMIKKILI','650.124.1224',STR_TO_DATE('28-SEP-1998','%d-%M-%Y'),27,2700,NULL,120,27),
('James','Landry','JLANDRY','650.124.1334',STR_TO_DATE('14-JAN-1999','%d-%M-%Y'),28,2400,NULL,120,28),
('Steven','Markle','SMARKLE','650.124.1434',STR_TO_DATE('08-MAR-2000','%d-%M-%Y'),29,2200,NULL,120,29),
('Laura','Bissot','LBISSOT','650.124.5234',STR_TO_DATE('20-AUG-1997', '%d-%M-%Y'),30,3300,NULL,121,30),
('Mozhe','Atkinson','MATKINSO','650.124.6234',STR_TO_DATE('30-OCT-1997','%d-%M-%Y'),31,2800,NULL,121,31),
('James','Marlow','JAMRLOW','650.124.7234',STR_TO_DATE('16-FEB-1997','%d-%M-%Y'),32,2500,NULL,121,32),
('TJ','Olson','TJOLSON','650.124.8234',STR_TO_DATE('10-APR-1999','%d-%M-%Y'),33,2100,NULL,121,33),
('Jason','Mallin','JMALLIN','650.127.1934',STR_TO_DATE('14-JUN-1996','%d-%M-%Y'),34,3300,NULL,122,34),
('Michael','Rogers','MROGERS','650.127.1834',STR_TO_DATE('26-AUG-1998','%d-%M-%Y'),35,2900,NULL,122,35),
('Ki','Gee','KGEE','650.127.1734',STR_TO_DATE('12-DEC-1999','%d-%M-%Y'),'ST_CLERK',36,NULL,122,36),
('Hazel','Philtanker','HPHILTAN','650.127.1634',STR_TO_DATE('06-FEB-2000','%d-%M-%Y'),37,2200,NULL,122,37),
('Renske','Ladwig','RLADWIG','650.121.1234',STR_TO_DATE('14-JUL-1995','%d-%M-%Y'),38,3600,NULL,123,38),
('Stephen','Stiles','SSTILES','650.121.2034',STR_TO_DATE('26-OCT-1997','%d-%M-%Y'),39,3200,NULL,123,39),
('John','Seo','JSEO','650.121.2019',STR_TO_DATE('12-FEB-1998','%d-%M-%Y'),40,2700,NULL,123,40),
('Joshua','Patel','JPATEL','650.121.1834',STR_TO_DATE('06-APR-1998','%d-%M-%Y'),41,2500,NULL,123,41),
('Trenna','Rajs','TRAJS','650.121.8009',STR_TO_DATE('17-OCT-1995','%d-%M-%Y'),42,3500,NULL,124,42),
('Curtis','Davies','CDAVIES','650.121.2994',STR_TO_DATE('29-JAN-1997','%d-%M-%Y'),43,3100,NULL,124,43),
('Randall','Matos','RMATOS','650.121.2874',STR_TO_DATE('15-MAR-1998','%d-%M-%Y'),44,2600,NULL,124,44),
('Peter','Vargas','PVARGAS','650.121.2004',STR_TO_DATE('09-JUL-1998','%d-%M-%Y'),45,2500,NULL,124,45),
('John','Russell','JRUSSEL','011.44.1344.429268',STR_TO_DATE('01-OCT-1996','%d-%M-%Y'),46,14000,.4,100,46),
('Karen','Partners','KPARTNER','011.44.1344.467268',STR_TO_DATE('05-JAN-1997','%d-%M-%Y'),47,13500,.3,100,47),
('Alberto','Errazuriz','AERRAZUR','011.44.1344.429278',STR_TO_DATE('10-MAR-1997','%d-%M-%Y'),48,12000,.3,100,48),
('Gerald','Cambrault','GCAMBRAU','011.44.1344.619268',STR_TO_DATE('15-OCT-1999','%d-%M-%Y'),49,11000,.3,100,49),
('Eleni','Zlotkey','EZLOTKEY','011.44.1344.429018',STR_TO_DATE('29-JAN-2000','%d-%M-%Y'),50,10500,.2,100,50),
('Peter','Tucker','PTUCKER','011.44.1344.129268',STR_TO_DATE('30-JAN-1997','%d-%M-%Y'),51,10000,.3,145,51),
('David','Bernstein','DBERNSTE','011.44.1344.345268',STR_TO_DATE('24-MAR-1997','%d-%M-%Y'),52,9500,.25,145,52),
('Peter','Hall','PHALL','011.44.1344.478968',STR_TO_DATE('20-AUG-1997','%d-%M-%Y'),53,9000,.25,145,53),
('Christopher','Olsen','COLSEN','011.44.1344.498718',STR_TO_DATE('30-MAR-1998','%d-%M-%Y'),54,8000,.2,145,54),
('Nanette','Cambrault','NCAMBRAU','011.44.1344.987668',STR_TO_DATE('09-DEC-1998','%d-%M-%Y'),55,7500,.2,145,55),
('Oliver','Tuvault','OTUVAULT','011.44.1344.486508',STR_TO_DATE('23-NOV-1999','%d-%M-%Y'),56,7000,.15,145,56),
('Janette','King','JKING','011.44.1345.429268',STR_TO_DATE('30-JAN-1996','%d-%M-%Y'),57,10000,.35,146,57),
('Patrick','Sully','PSULLY','011.44.1345.929268',STR_TO_DATE('04-MAR-1996','%d-%M-%Y'),58,9500,.35,146,58),
('Allan','McEwen','AMCEWEN','011.44.1345.829268',STR_TO_DATE('01-AUG-1996','%d-%M-%Y'),59,9000,.35,146,59),
('Lindsey','Smith','LSMITH','011.44.1345.729268',STR_TO_DATE('10-MAR-1997','%d-%M-%Y'),60,8000,.3,146,60),
('Louise','Doran','LDORAN','011.44.1345.629268',STR_TO_DATE('15-DEC-1997','%d-%M-%Y'),61,7500,.3,146,61),
('Sarath','Sewall','SSEWALL','011.44.1345.529268',STR_TO_DATE('03-NOV-1998','%d-%M-%Y'),62,7000,.25,146,62),
('Clara','Vishney','CVISHNEY','011.44.1346.129268',STR_TO_DATE('11-NOV-1997','%d-%M-%Y'),63,10500,.25,147,63),
('Danielle','Greene','DGREENE','011.44.1346.229268',STR_TO_DATE('19-MAR-1999','%d-%M-%Y'),64,9500,.15,147,64),
('Mattea','Marvins','MMARVINS','011.44.1346.329268',STR_TO_DATE('24-JAN-2000','%d-%M-%Y'),65,7200,.10,147,65),
('David','Lee','DLEE','011.44.1346.529268',STR_TO_DATE('23-FEB-2000','%d-%M-%Y'),66,6800,.1,147,66),
('Sundar','Ande','SANDE','011.44.1346.629268',STR_TO_DATE('24-MAR-2000','%d-%M-%Y'),67,6400,.10,147,67),
('Amit','Banda','ABANDA','011.44.1346.729268',	STR_TO_DATE('21-APR-2000','%d-%M-%Y'),68,6200,.10,147,68),
('Lisa','Ozer','LOZER',	'011.44.1343.929268',STR_TO_DATE('11-MAR-1997','%d-%M-%Y'),69,11500,.25,148,69),
('Harrison','Bloom','HBLOOM','011.44.1343.829268',STR_TO_DATE('23-MAR-1998','%d-%M-%Y'),70,10000,.20,148,70),
('Tayler','Fox','TFOX','011.44.1343.729268',STR_TO_DATE('24-JAN-1998','%d-%M-%Y'),71,9600,.20,148,71),
('William','Smith','WSMITH','011.44.1343.629268',STR_TO_DATE('23-FEB-1999','%d-%M-%Y'),72,7400,.15,148,72),
('Elizabeth','Bates','EBATES','011.44.1343.529268',STR_TO_DATE('24-MAR-1999','%d-%M-%Y'),73,7300,.15,148,73),
('Sundita','Kumar','SKUMAR','011.44.1343.329268',STR_TO_DATE('21-APR-2000','%d-%M-%Y'),74,6100,.10,148,74),
('Ellen','Abel','EABEL','011.44.1644.429267',STR_TO_DATE('11-MAY-1996','%d-%M-%Y'),75,11000,.30,149,75),
('Alyssa','Hutton','AHUTTON','011.44.1644.429266',STR_TO_DATE('19-MAR-1997','%d-%M-%Y'),76,8800,.25,149,76),
('Jonathon','Taylor','JTAYLOR','011.44.1644.429265',STR_TO_DATE('24-MAR-1998','%d-%M-%Y'),77,8600,.20,149,77),
('Jack','Livingston','JLIVINGS','011.44.1644.429264',STR_TO_DATE('23-APR-1998','%d-%M-%Y'),78,8400,.20,149,78),
('Kimberely','Grant','KGRANT','011.44.1644.429263',STR_TO_DATE('24-MAY-1999','%d-%M-%Y'),79,7000,.15,149,79),
('Charles','Johnson','CJOHNSON','011.44.1644.429262',STR_TO_DATE('04-JAN-2000','%d-%M-%Y'),80,6200,.10,149,80),
('Winston','Taylor','WTAYLOR','650.507.9876',STR_TO_DATE('24-JAN-1998','%d-%M-%Y'),81,3200,NULL,120,81),
('Jean','Fleaur','JFLEAUR','650.507.9877',STR_TO_DATE('23-FEB-1998','%d-%M-%Y'),82,3100,NULL,120,82),
('Martha','Sullivan','MSULLIVA','650.507.9878',STR_TO_DATE('21-JUN-1999','%d-%M-%Y'),83,2500,NULL,120,83),
('Girard','Geoni','GGEONI','650.507.9879',STR_TO_DATE('03-FEB-2000','%d-%M-%Y'),84,2800,NULL,120,84),
('Nandita','Sarchand','NSARCHAN','650.509.1876',STR_TO_DATE('27-JAN-1996','%d-%M-%Y'),85,4200,NULL,121,85),
('Alexis','Bull','ABULL','650.509.2876',STR_TO_DATE('20-FEB-1997','%d-%M-%Y'),86,4100,NULL,121,86),
('Julia','Dellinger','JDELLING','650.509.3876',STR_TO_DATE('24-JUN-1998','%d-%M-%Y'),87,3400,NULL,121,87),
('Anthony','Cabrio','ACABRIO','650.509.4876',STR_TO_DATE('07-FEB-1999','%d-%M-%Y'),88,3000,NULL,121,88),
('Kelly','Chung','KCHUNG','650.505.1876',STR_TO_DATE('14-JUN-1997','%d-%M-%Y'),89,800,NULL,122,89),
('Jennifer','Dilly','JDILLY','650.505.2876',STR_TO_DATE('13-AUG-1997','%d-%M-%Y'),90,3600,NULL,122,90),
('Timothy','Gates','TGATES','650.505.3876',STR_TO_DATE('11-JUL-1998','%d-%M-%Y'),91,2900,NULL,122,91),
('Randall','Perkins','RPERKINS','650.505.4876',STR_TO_DATE('19-DEC-1999','%d-%M-%Y'),92,2500,NULL,122,92),
('Sarah','Bell','SBELL','650.501.1876',STR_TO_DATE('04-FEB-1996','%d-%M-%Y'),93,4000,NULL,123,93),
('Britney','Everett','BEVERETT','650.501.2876',STR_TO_DATE('03-MAR-1997','%d-%M-%Y'),94,3900,NULL,123,94),
('Samuel','McCain','SMCCAIN','650.501.3876',STR_TO_DATE('01-JUL-1998','%d-%M-%Y'),95,3200,NULL,123,95),
('Vance','Jones','VJONES','650.501.4876',STR_TO_DATE('17-MAR-1999','%d-%M-%Y'),96,2800,NULL,123,96),
('Alana','Walsh','AWALSH','650.507.9811',STR_TO_DATE('24-APR-1998', '%d-%M-%Y'),97,3100,NULL,124,97),
('Kevin','Feeney','KFEENEY','650.507.9822',STR_TO_DATE('23-MAY-1998','%d-%M-%Y'),98,3000,NULL,124,98),
('Donald','OConnell','DOCONNEL','650.507.9833',STR_TO_DATE('21-JUN-1999','%d-%M-%Y'),99,2600,NULL,124,99),
('Douglas','Grant','DGRANT','650.507.9844',STR_TO_DATE('13-JAN-2000','%d-%M-%Y'),100,2600,NULL,124,100),
('Jennifer','Whalen','JWHALEN','515.123.4444',STR_TO_DATE('17-SEP-1987','%d-%M-%Y'),101,4400,NULL,101,101),
('Michael','Hartstein','MHARTSTE','515.123.5555',STR_TO_DATE('17-FEB-1996','%d-%M-%Y'),102,13000,NULL,100,102),
('Pat','Fay','PFAY','603.123.6666',STR_TO_DATE('17-AUG-1997','%d-%M-%Y'),103,6000,NULL,201,103),
('Susan','Mavris','SMAVRIS','515.123.7777',STR_TO_DATE('07-JUN-1994','%d-%M-%Y'),104,6500,NULL,101,104),
('Hermann','Baer','HBAER','515.123.8888',STR_TO_DATE('07-JUN-1994','%d-%M-%Y'),105,10000,NULL,101,105),
('Shelley','Higgins','SHIGGINS','515.123.8080',STR_TO_DATE('07-JUN-1994','%d-%M-%Y'),106,12000,NULL,101,106),
('William','Gietz','WGIETZ','51hr5.123.8181',STR_TO_DATE('07-JUN-1994','%d-%M-%Y'),107,8300,NULL,205,107);

SELECT * FROM Employees;

CREATE TABLE Job_history (
	Employee_id INT PRIMARY KEY AUTO_INCREMENT,
	Start_date DATE NOT NULL,
	End_date DATE NOT NULL,
	Job_id VARCHAR(10) NOT NULL,
	Department_id INT NOT NULL
	);
    
INSERT INTO Job_history(Start_date,End_date,Job_id,Department_id)
VALUES
(STR_TO_DATE('13-Jan-1993','%d-%M-%Y'),STR_TO_DATE('24-Jul-1998','%d-%M-%Y'),1,1),
(STR_TO_DATE('21-Sep-1989', '%d-%M-%Y'),STR_TO_DATE('27-Oct-1993','%d-%M-%Y'),2,2),
(STR_TO_DATE('28-Oct-1993','%d-%M-%Y'),STR_TO_DATE('15-Mar-1997','%d-%M-%Y'),3,3),
(STR_TO_DATE('27-Feb-1996','%d-%M-%Y'),STR_TO_DATE('19-Dec-1999','%d-%M-%Y'),4,4),
(STR_TO_DATE('24-Mar-1998','%d-%M-%Y'),STR_TO_DATE('31-Dec-1999','%d-%M-%Y'),5,5),
(STR_TO_DATE('01-Jan-1999','%d-%M-%Y'),STR_TO_DATE('31-Dec-1999','%d-%M-%Y'),6,6),
(STR_TO_DATE('17-Sep-1987','%d-%M-%Y'),STR_TO_DATE('17-Jun-1993','%d-%M-%Y'),7,7),
(STR_TO_DATE('24-Mar-1998','%d-%M-%Y'),STR_TO_DATE('31-Dec-1998','%d-%M-%Y'),8,8),
(STR_TO_DATE('01-Jan-1999','%d-%M-%Y'),STR_TO_DATE('31-Dec-1999','%d-%M-%Y'),9,9),
(STR_TO_DATE('01-Jul-1994','%d-%M-%Y'),STR_TO_DATE('31-Dec-1998','%d-%M-%Y'),10,10);

SELECT * FROM Job_history;

-- 1. write a SQL query to find customers who are either from the city 'New York' or who do not have a grade greater than 100. Return customer_id, cust_name, city, grade, and salesman_id. --
    SELECT Customer_id,Cust_name,City,Grade,Salesman_id FROM Customer
    WHERE city="New York" OR NOT Grade >100;
    
-- 2. write a SQL query to find all the customers in ‘New York’ city who have a gradevalue above 100. Return customer_id, cust_name, city, grade, and salesman_id. 
	SELECT Customer_id,Cust_name,City,Grade,Salesman_id FROM Customer
    WHERE City="New York" OR Grade >100;
    
-- 3. write a SQL query to calculate the total purchase amount of all orders. Return total purchase amount. 
	SELECT SUM(Purch_amt) AS "Total purchase amount" FROM Orders; 

-- 4. write a SQL query to find the highest purchase amount ordered by each customer. Return customer ID, maximum purchase amount. 
	SELECT Customer_id,MAX(Purch_amt) AS "Maximum purchase amount" FROM Orders
    GROUP BY Customer_id;

-- 5. write a SQL query to calculate the average product price. Return average product price. 
	SELECT AVG(Pro_price) AS "Average product price" FROM Item_mast;

-- 6. write a SQL query to find those employees whose department is located at ‘Munich’. Return first name, last name, employee ID, job ID. 
	SELECT First_name,Last_name,Employee_id,Job_id FROM Employees WHERE Department_id=(
	SELECT Department_id FROM Departments WHERE Location_id=(
	SELECT Location_id FROM Locations WHERE City='Munich'
	)
	);
    
-- 7. write a SQL query to find those employees whose salary is lower than that of employees whose job title is "MK_MAN". Exclude employees of the Job title ‘MK_MAN’. Return employee ID, first name, last name, job ID. 
	SELECT First_name,Last_name,Employee_id,Job_id FROM Employees WHERE salary<(
	SELECT MAX(Salary) FROM Employees WHERE Job_id=5
	);

-- 8. write a SQL query to find all those employees who work in department ID 80 or 40. Return first name, last name, department number and department name. 
SELECT e.First_name, e.Last_name, d.Department_id, d.Department_name
FROM Employees e
join Departments d ON e.Department_id = d.Department_id
where e.Department_id = 80 or 40;
                  
-- 9.write a SQL query to calculate the average salary, the number of employees receiving commissions in that department. Return department name, average salary and number of employees. 
SELECT d.Department_name, AVG(e.Salary) AS 'Average_salary', COUNT(e.Commission_pct) as 'Number_of_salary' FROM Departments d
JOIN  Employees e ON d.Department_id =e.Department_id
GROUP BY d.Department_id;

-- 10.write a SQL query to find out which employees have the same designation as the employee whose ID is 107. Return first name, last name, department ID and job ID.
SELECT First_name,Last_name,Department_id,Job_id FROM Employees WHERE Job_id=(
SELECT Job_id FROM Employees WHERE Employee_id=107
);

-- 11.write a SQL query to find those employees who earn more than the average salary. Return employee ID, first name, last name. 
SELECT Employee_id,First_name,Last_name FROM Employees WHERE Salary>(
SELECT AVG(Salary) as 'Average_salary' FROM Employees);

-- 12.write a SQL query to find all those employees who work in the Finance department. Return department ID, name (first), job ID and department name. 
select d.Department_id,d.Department_name,e.First_name,e.Job_id FROM Employees e
JOIN Departments d ON e.Department_id = d.Department_id
WHERE Department_name='Finance';

-- 13. From the following table, write a SQL query to find the employees who earn less than the employee of ID 107. Return first name, last name and salary. 
SELECT First_name,Last_name,Salary FROM Employees WHERE Salary<(
SELECT Salary FROM Employees
WHERE Employee_id=107);

-- 14.Create a stored procedure CountEmployeesByDept that returns the number of employees in each department
DELIMITER //
CREATE PROCEDURE CountEmployeesByDept()
    BEGIN
		SELECT Department_id,COUNT(*) AS 'Number of employees' FROM Employees
        GROUP BY Department_id;
	END//
DELIMITER ;

-- 15.Create a stored procedure AddNewEmployee that adds a new employee to thedatabase. 
DELIMITER //
CREATE PROCEDURE AddNewEmployee(
	IN eFirst_name VARCHAR(20),
	IN eLast_name VARCHAR(25),
	in eEmail VARCHAR(25),
	IN ePhone_number VARCHAR(20),
	IN eHire_date DATE,
	IN eJob_id VARCHAR(10),
	IN eSalary DECIMAL(8, 2),
	IN eCommission_pct decimal(2, 2),
	IN eManager_id int,
	IN eDepartment_id int
)
BEGIN 
	INSERT INTO Employees(First_name,Last_name,Email,Phone_number,Hire_date,Job_id,Salary,Commission_pct,Manager_id,Department_id) 
    VALUES (eFirst_name,eLast_name,eEmail,ePhone_number,eHire_date,eJob_id,eSalary,eCommission_pct,eManager_id,eDepartment_id);
END//
DELIMITER ;
call AddNewEmployee('Steven','King','SKING','515.123.4567',STR_TO_DATE('17-JUN-1987','%d-%M-%Y'),1,24000,NULL,NULL,1),
call AddNewEmployee('Neena','Kochhar','NKOCHHAR','515.123.4568',STR_TO_DATE('21-SEP-1989','%d-%M-%Y'),2,17000,NULL,100,2),
call AddNewEmployee('Lex','De Haan','LDEHAAN','515.123.4569',STR_TO_DATE('13-JAN-1993','%d-%M-%Y'),3,17000,NULL,100,3),
call AddNewEmployee('Alexander','Hunold','AHUNOLD','590.423.4567',STR_TO_DATE('03-JAN-1990','%d-%M-%Y'),4,9000,NULL,102,4),
call AddNewEmployee('Bruce','Ernst','BERNST','590.423.4568',STR_TO_DATE('21-MAY-1991','%d-%M-%Y'),5,6000,NULL,103,5),
call AddNewEmployee('David','Austin','DAUSTIN','590.423.4569',STR_TO_DATE('25-JUN-1997','%d-%M-%Y'),6,4800,NULL,103,6),
call AddNewEmployee('Valli','Pataballa','VPATABAL','590.423.4560',STR_TO_DATE('05-FEB-1998','%d-%M-%Y'),7,4800,NULL,103,7),
call AddNewEmployee('Diana','Lorentz','DLORENTZ','590.423.5567',STR_TO_DATE('07-FEB-1999','%d-%M-%Y'),8,4200,NULL,103,8),
call AddNewEmployee('Nancy','Greenberg','NGREENBE','515.124.4569',STR_TO_DATE('17-AUG-1994','%d-%M-%Y'),9,12000,NULL,101,9),
call AddNewEmployee('Daniel','Faviet','DFAVIET','515.124.4169',STR_TO_DATE('16-AUG-1994','%d-%M-%Y'),10,9000,NULL,108,10),
call AddNewEmployee('John','Chen','JCHEN','515.124.4269',STR_TO_DATE('28-SEP-1997','%d-%M-%Y'),11,8200,NULL,108,11),
call AddNewEmployee('Ismael','Sciarra','ISCIARRA','515.124.4369',STR_TO_DATE('30-SEP-1997','%d-%M-%Y'),12,7700,NULL,108,12),
call AddNewEmployee('Jose Manuel','Urman','JMURMAN','515.124.4469',STR_TO_DATE('07-MAR-1998','%d-%M-%Y'),13,7800,NULL,108,13),
call AddNewEmployee('Luis','Popp','LPOPP','515.124.4567',	STR_TO_DATE('07-DEC-1999','%d-%M-%Y'),14,6900,NULL,108,14),
call AddNewEmployee('Den','Raphaely','DRAPHEAL','515.127.4561',STR_TO_DATE('07-DEC-1994','%d-%M-%Y'),15,11000,NULL,100,15),
call AddNewEmployee('Alexander','Khoo','AKHOO','515.127.4562',STR_TO_DATE('18-MAY-1995','%d-%M-%Y'),16,3100,NULL,114,16),
call AddNewEmployee('Shelli','Baida','SBAIDA','515.127.4563',STR_TO_DATE('24-DEC-1997','%d-%M-%Y'),17,2900,NULL,114,17),
call AddNewEmployee('Sigal','Tobias','STOBIAS','515.127.4564',STR_TO_DATE('24-JUL-1997','%d-%M-%Y'),18,2800,NULL,114,18),
call AddNewEmployee('Guy','Himuro','GHIMURO','515.127.4565',STR_TO_DATE('15-NOV-1998','%d-%M-%Y'),19,2600,NULL,114,19),
call AddNewEmployee('Karen','Colmenares','KCOLMENA','515.127.4566',STR_TO_DATE('10-AUG-1999','%d-%M-%Y'),20,2500,NULL,114,20);


-- 16.Create a stored procedure DeleteEmployeesByDept that removes all employees from a specific department
DELIMITER //
CREATE PROCEDURE DeleteEmployeesByDept(
	IN eDepartment_id INT
)
BEGIN 
	DELETE FROM Employees
	WHERE Department_id=eDepartment_id;
END//
DELIMITER ;

-- 17.Create a stored procedure GetTopPaidEmployees that retrieves the highest-paid employee in each department. 
DELIMITER //
CREATE PROCEDURE GetTopPaidEmployees(IN Top_n INT)
    BEGIN
		SELECT Employee_id,First_name,Last_name,Job_id,Salary,Department_id
        FROM Employees
        ORDER BY Department_id ASC
        LIMIT Top_n;
	END//
DELIMITER ;
call GetTopPaidEmployees(20);

SELECT * FROM Employees;
-- 18.Create a stored procedure PromoteEmployee that increases an employee’s salary and changes their job role. 
DELIMITER //
CREATE PROCEDURE PromoteEmployee(
	IN eEmployee_id INT,
    IN eJob_id VARCHAR(10),
	IN eSalary DECIMAL(8, 2)
)
BEGIN 
	UPDATE Employees
    SET Job_id=eJob_id,Salary=eSalary
	WHERE Employee_id=eEmployee_id;
end//
DELIMITER ;

-- 19.Create a stored procedure AssignManagerToDepartment that assigns a new manager to all employees in a specific department.
DELIMITER //
CREATE PROCEDURE AssistantManagerToDepartment(	
    IN eManager_id INT,
	IN eDepartment_id INT
)
BEGIN
UPDATE Employees
SET Manager_id=eManager_id
WHERE Employee_id=eEmployee_id;
END//
DELIMITER ;