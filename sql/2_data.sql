USE `kayzee_db`;
START TRANSACTION;

--
-- Dumping data for table `CUSTOMER`
--
INSERT INTO `CUSTOMER` (`CSTM_ID`, `CSTM_TYPE`, `CSTM_FNAME`, `CSTM_LNAME`, `CSTM_PHONE`, `CSTM_DOB`, `CSTM_ADD`, `CSTM_CITY`, `CSTM_ST`, `CSTM_ZIP`) VALUES
(1, 'Local', 'John', 'Doe', '1234567890', '1980-01-01', '123 Elm St', 'Jos', 'PL', '93011'),
(2, 'International', 'Jane', 'Smith', '2345678901', '1990-12-31', '456 Maple St', 'Lagos', 'LA', '12055'),
(3, 'Local', 'Sam', 'Well', '2345678902', '1991-01-02', '789 Oak St', 'Kaduna', 'KD', '12056'),
(4, 'International', 'Sara', 'Jones', '2345678903', '1992-02-03', '654 Pine St', 'Aba', 'AB', '12057'),
(5, 'Local', 'Alex', 'Johnson', '2345678904', '1993-03-04', '321 Birch St', 'Warri', 'DE', '12058'),
(6, 'International', 'Patricia', 'Brown', '2345678905', '1994-04-05', '987 Cedar St', 'Enugu', 'EN', '12059'),
(7, 'Local', 'Linda', 'Davis', '2345678906', '1995-05-06', '543 Spruce St', 'Calabar', 'CR', '12060'),
(8, 'International', 'Barbara', 'Miller', '2345678907', '1996-06-07', '210 Elm St', 'Ibadan', 'IB', '12061'),
(9, 'Local', 'Elizabeth', 'Wilson', '2345678908', '1997-07-08', '678 Ash St', 'Abuja', 'AB', '12062'),
(10, 'International', 'Jennifer', 'Moore', '2345678909', '1998-08-09', '345 Hickory St', 'Kano', 'KN', '12063');

--
-- Dumping data for table `DEPARTMENT`
--
INSERT INTO `DEPARTMENT` (`DEPT_ID`, `DEPT_NAME`) VALUES
(1, 'Mining'),
(2, 'Sales'),
(3, 'Logistics'),
(4, 'Maintenance'),
(5, 'IT'),
(6, 'HR'),
(7, 'Finance'),
(8, 'Procurement'),
(9, 'R&D'),
(10, 'Supply Chain');

--
-- Dumping data for table `EMPLOYEE`
--
INSERT INTO `EMPLOYEE` (`EMP_ID`, `DEPT_ID`, `EMP_FNAME`, `EMP_LNAME`, `EMP_PHONE`, `EMP_DOB`, `EMP_ADD`, `EMP_CITY`, `EMP_ST`, `EMP_ZIP`, `EMP_HIRE_DATE`) VALUES
(1, 1, 'Michael', 'Johnson', '9988776655', '1990-01-01', '101 Main St', 'Jos', 'PL', '93011', '2015-01-01'),
(2, 2, 'Alice', 'Waters', '9988776656', '1985-02-11', '102 Main St', 'Lagos', 'LA', '12055', '2016-02-01'),
(3, 3, 'John', 'Adams', '9988776677', '1982-03-15', '103 Main St', 'Abuja', 'AB', '93012', '2014-03-15'),
(4, 4, 'Karen', 'Will', '9988776688', '1983-04-17', '104 Main St', 'Calabar', 'CR', '93013', '2013-04-17'),
(5, 5, 'Bob', 'Marley', '9988776699', '1981-05-19', '105 Main St', 'Kano', 'KN', '93014', '2012-05-19'),
(6, 6, 'Steve', 'Jobs', '9988776600', '1979-06-21', '106 Main St', 'Sokoto', 'SO', '93015', '2011-06-21'),
(7, 7, 'Tim', 'Cook', '9988776611', '1978-07-23', '107 Main St', 'Ibadan', 'IB', '93016', '2010-07-23'),
(8, 8, 'Mark', 'Zuckerberg', '9988776622', '1977-08-25', '108 Main St', 'Enugu', 'EN', '93017', '2009-08-25'),
(9, 9, 'Larry', 'Page', '9988776633', '1976-09-27', '109 Main St', 'Maiduguri', 'BR', '93018', '2008-09-27'),
(10, 10, 'Sergey', 'Brin', '9988776644', '1975-10-29', '110 Main St', 'Onitsha', 'AN', '93019', '2007-10-29');

--
-- Dumping data for table `PRODUCT`
--
INSERT INTO `PRODUCT` (`PROD_ID`, `PROD_NAME`, `PROD_TYPE`, `PROD_PRICE`) VALUES
(1, 'Topaz', 'Gemstone', '200.00'),
(2, 'Sapphire', 'Gemstone', '500.00'),
(3, 'Emerald', 'Gemstone', '250.00'),
(4, 'Ruby', 'Gemstone', '350.00'),
(5, 'Diamond', 'Gemstone', '400.00'),
(6, 'Amethyst', 'Gemstone', '220.00'),
(7, 'Citrine', 'Gemstone', '180.00'),
(8, 'Garnet', 'Gemstone', '210.00'),
(9, 'Pearl', 'Gemstone', '150.00'),
(10, 'Quartz', 'Gemstone', '190.00');

--
-- Dumping data for table `GEMSTONE`
--
INSERT INTO `GEMSTONE` (`PROD_ID`, `GEM_CLA`, `GEM_COL`, `GEM_CUT`) VALUES
(1, 'Flawless', 'Blue', 'Round'),
(2, 'Flawless', 'Green', 'Oval'),
(3, 'Flawless', 'Red', 'Princess'),
(4S, 'Flawless', 'Blue', 'Heart'),
(5, 'Flawless', 'Yellow', 'Emerald'),
(6, 'Flawless', 'Purple', 'Marquise'),
(7, 'Flawless', 'Orange', 'Pear'),
(8, 'Flawless', 'Red', 'Cushion'),
(9, 'Flawless', 'Black', 'Trillion'),
(10, 'Flawless', 'White', 'Baguette');

--
-- Dumping data for table `INVENTORY`
--
INSERT INTO `INVENTORY` (`INV_ID`, `PROD_ID`, `INV_QTY`) VALUES
(1, 1, 50),
(2, 2, 0),
(3, 3, 30),
(4, 4, 20),
(5, 5, 15),
(6, 6, 0),
(7, 7, 40),
(8, 8, 25),
(9, 9, 60),
(10, 10, 0);

--
-- Dumping data for table `EQUIPMENT`
--
INSERT INTO `EQUIPMENT` (`EQUIP_ID`, `DEPT_ID`, `EQUIP_NAME`, `EQUIP_TYPE`, `EQUIP_STAT`) VALUES
(1, 4, 'Excavator', 'Heavy', 'Operational'),
(2, 4, 'Loader', 'Heavy', 'Operational'),
(3, 4, 'Dump Truck', 'Transport', 'Operational'),
(4, 4, 'Drill Rig', 'Heavy', 'Maintenance'),
(5, 4, 'CAT 310_001', 'Heavy', 'Operational'),
(6, 5, 'Server', 'IT Equipment', 'Operational'),
(7, 5, 'Router', 'IT Equipment', 'Operational'),
(8, 5, 'Switch', 'IT Equipment', 'Operational'),
(9, 10, 'Security Drone', 'Surveillance', 'Operational'),
(10, 10, 'CCTV Camera', 'Surveillance', 'Operational');

--
-- Dumping data for table `MAINTENANCE`
--
INSERT INTO `MAINTENANCE` (`MAINT_ID`, `EQUIP_ID`, `MAINT_DATE`, `MAINT_TYPE`, `MAINT_DESC`, `MAINT_COST`) VALUES
(1, 1, '2023-01-10', 'Routine', 'Oil Change', '200.00'),
(2, 1, '2023-02-10', 'Emergency', 'Hydraulic Repair', '300.00'),
(3, 2, '2023-03-10', 'Routine', 'Brake Check', '150.00'),
(4, 2, '2023-04-10', 'Routine', 'Engine Tune-up', '250.00'),
(5, 3, '2023-05-10', 'Emergency', 'Tire Replacement', '100.00'),
(6, 3, '2023-06-10', 'Routine', 'Oil Change', '200.00'),
(7, 4, '2023-07-10', 'Routine', 'Battery Check', '110.00'),
(8, 4, '2023-08-10', 'Emergency', 'Transmission Repair', '500.00'),
(9, 5, '2023-09-10', 'Routine', 'Coolant Refill', '90.00'),
(10, 5, '2023-10-10', 'Emergency', 'Gearbox Replacement', '400.00');

--
-- Dumping data for table `FINANCE`
--
INSERT INTO `FINANCE` (`TRANSC_ID`, `DEPT_ID`, `TRANSC_TYPE`, `TRANSC_AMOUNT`, `TRANSC_DATE`, `TRANSC_DESC`) VALUES
(1, 7, 'Income', '5000.00', '2023-01-01', 'Sale of gems'),
(2, 7, 'Expense', '1500.00', '2023-01-15', 'Employee Bonuses'),
(3, 7, 'Income', '3000.00', '2023-02-01', 'Sale of minerals'),
(4, 7, 'Expense', '2000.00', '2023-02-15', 'Repair Costs'),
(5, 7, 'Income', '4500.00', '2023-03-01', 'Contract Services'),
(6, 7, 'Expense', '1200.00', '2023-03-15', 'Utilities'),
(7, 7, 'Income', '2500.00', '2023-04-01', 'Lease Income'),
(8, 7, 'Expense', '800.00', '2023-04-15', 'Office Supplies'),
(9, 7, 'Income', '5500.00', '2023-05-01', 'Consulting Fees'),
(10, 7, 'Expense', '1100.00', '2023-05-15', 'Travel Expenses');

--
-- Dumping data for table `ORDERS`
--
INSERT INTO `ORDERS` (`ORDER_ID`, `CSTM_ID`, `ORDER_TIME`, `ORDER_AMOUNT`) VALUES
(1, 1, '2023-01-01 10:00:00', '300.00'),
(2, 2, '2023-01-02 15:30:00', '450.00'),
(3, 3, '2023-01-03 11:00:00', '500.00'),
(4, 4, '2023-01-04 16:00:00', '400.00'),
(5, 5, '2023-01-05 14:00:00', '350.00'),
(6, 6, '2023-01-06 10:00:00', '280.00'),
(7, 7, '2023-01-07 13:00:00', '430.00'),
(8, 8, '2023-01-08 15:00:00', '390.00'),
(9, 9, '2023-01-09 12:00:00', '460.00'),
(10, 10, '2023-01-10 17:00:00', '510.00');

--
-- Dumping data for table `ORDER_ITEM`
--
INSERT INTO `ORDER_ITEM` (`ORDERITEM_ID`, `ORDER_ID`, `PROD_ID`, `ORDER_QTY`, `ITEM_PRICE`) VALUES
(1, 1, 1, 2, '100.00'),
(2, 2, 2, 1, '500.00'),
(3, 3, 3, 3, '250.00'),
(4, 4, 4, 4, '350.00'),
(5, 5, 5, 2, '400.00'),
(6, 6, 6, 5, '220.00'),
(7, 7, 7, 1, '180.00'),
(8, 8, 8, 2, '210.00'),
(9, 9, 9, 3, '150.00'),
(10, 10, 10, 2, '190.00');

COMMIT;