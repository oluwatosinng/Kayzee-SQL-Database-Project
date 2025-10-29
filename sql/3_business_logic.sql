USE `kayzee_db`;
START TRANSACTION;

-- --------------------------------------------------------
--
--           SECTION 1: AUTOMATION (TRIGGERS)
--
-- --------------------------------------------------------

--
-- This trigger automatically deducts stock from INVENTORY
-- every time a new item is added to an order.
--
DELIMITER $$
DROP TRIGGER IF EXISTS trg_AfterOrderItemInsert;
CREATE TRIGGER trg_AfterOrderItemInsert
AFTER INSERT ON `ORDER_ITEM`
FOR EACH ROW
BEGIN
    UPDATE `INVENTORY`
    SET `INV_QTY` = `INV_QTY` - NEW.`ORDER_QTY`
    WHERE `PROD_ID` = NEW.`PROD_ID`
    AND `INV_QTY` >= NEW.`ORDER_QTY`; -- Failsafe to prevent negative inventory
END$$
DELIMITER ;


-- --------------------------------------------------------
--
--           SECTION 2: ENCAPSULATION (VIEWS)
--
-- --------------------------------------------------------

--
-- View: V_OutOfStockProducts
-- Purpose: Creates a simple, virtual table for the inventory
-- department to quickly see which products need restocking.
--
DROP VIEW IF EXISTS V_OutOfStockProducts;
CREATE VIEW V_OutOfStockProducts AS
SELECT P.PROD_ID, P.PROD_NAME, P.PROD_TYPE
FROM PRODUCT P
JOIN INVENTORY I ON P.PROD_ID = I.PROD_ID
WHERE I.INV_QTY = 0;


-- --------------------------------------------------------
--
--      SECTION 3: ENCAPSULATION (STORED PROCEDURES)
--
-- --------------------------------------------------------

--
-- Procedure: sp_GetMaintCostForEquipment
-- Purpose: Allows an analyst or application to get the total
-- maintenance cost for a specific piece of equipment in a
-- given year without writing a complex join.
--
DELIMITTER $$
DROP PROCEDURE IF EXISTS sp_GetMaintCostForEquipment;
CREATE PROCEDURE sp_GetMaintCostForEquipment(IN equip_name_param VARCHAR(50), IN year_param INT)
BEGIN
    SELECT 
        E.EQUIP_NAME,
        YEAR(M.MAINT_DATE) AS MaintenanceYear,
        SUM(M.MAINT_COST) AS Total_Maintenance_Cost
    FROM MAINTENANCE M
    JOIN EQUIPMENT E ON M.EQUIP_ID = E.EQUIP_ID
    WHERE E.EQUIP_NAME = equip_name_param AND YEAR(M.MAINT_DATE) = year_param
    GROUP BY E.EQUIP_NAME, MaintenanceYear;
END$$
DELIMITTER ;

--
-- Procedure: sp_GetCustomerSpending
-- Purpose: Allows the sales team to get total spending for
-- a customer within a specific date range.
--
DELIMITTER $$
DROP PROCEDURE IF EXISTS sp_GetCustomerSpending;
CREATE PROCEDURE sp_GetCustomerSpending(IN cstm_lname_param VARCHAR(50), IN start_date_param DATE, IN end_date_param DATE)
BEGIN
    SELECT 
        C.CSTM_FNAME, 
        C.CSTM_LNAME,
        SUM(O.ORDER_AMOUNT) AS Total_Spent
    FROM ORDERS O
    JOIN CUSTOMER C ON O.CSTM_ID = C.CSTM_ID
    WHERE C.CSTM_LNAME = cstm_lname_param 
    AND O.ORDER_TIME BETWEEN start_date_param AND end_date_param
    GROUP BY C.CSTM_ID, C.CSTM_FNAME, C.CSTM_LNAME;
END$$
DELIMITTER ;

--
-- Example Calls:
-- CALL sp_GetMaintCostForEquipment('CAT 310_001', 2023);
-- CALL sp_GetCustomerSpending('Johnson', '2023-01-01', '2023-03-31');
--

-- --------------------------------------------------------
--
--        SECTION 4: SECURITY (ROLE-BASED ACCESS)
--
-- --------------------------------------------------------

--
-- Create roles for different business functions
--
DROP ROLE IF EXISTS 'sales_role', 'finance_role', 'maintenance_role';
CREATE ROLE 'sales_role', 'finance_role', 'maintenance_role';

-- Grant specific, limited permissions to each role
--
-- SALES: Can see customers, products, inventory. Can create and view orders.
GRANT SELECT ON `kayzee_db`.`CUSTOMER` TO 'sales_role';
GRANT SELECT ON `kayzee_db`.`PRODUCT` TO 'sales_role';
GRANT SELECT ON `kayzee_db`.`INVENTORY` TO 'sales_role';
GRANT SELECT ON `kayzee_db`.`V_OutOfStockProducts` TO 'sales_role';
GRANT SELECT, INSERT ON `kayzee_db`.`ORDERS` TO 'sales_role';
GRANT SELECT, INSERT ON `kayzee_d`b`.`ORDER_ITEM` TO 'sales_role';
GRANT EXECUTE ON PROCEDURE `kayzee_db`.`sp_GetCustomerSpending` TO 'sales_role';

-- FINANCE: Can see all financial transactions, orders, and maintenance costs.
GRANT SELECT, INSERT ON `kayzee_db`.`FINANCE` TO 'finance_role';
GRANT SELECT ON `kayzee_db`.`ORDERS` TO 'finance_role';
GRANT SELECT ON `kayzee_db`.`MAINTENANCE` TO 'finance_role';
GRANT EXECUTE ON PROCEDURE `kayzee_db`.`sp_GetMMaintCostForEquipment` TO 'finance_role';

-- MAINTENANCE: Can only view equipment and log maintenance activities.
GRANT SELECT ON `kayzee_db`.`EQUIPMENT` TO 'maintenance_role';
GRANT SELECT, INSERT ON `kayzee_db`.`MAINTENANCE` TO 'maintenance_role';

--
-- Create sample users and assign them their roles
--
DROP USER IF EXISTS 'sales_user'@'localhost';
DROP USER IF EXISTS 'finance_user'@'localhost';

CREATE USER 'sales_user'@'localhost' IDENTIFIED BY 'SafeSalesPass123!';
CREATE USER 'finance_user'@'localhost' IDENTIFIED BY 'SecureFinancePass456!';

GRANT 'sales_role' TO 'sales_user'@'localhost';
GRANT 'finance_role' TO 'finance_user'@'localhost';

FLUSH PRIVILEGES;
COMMIT;