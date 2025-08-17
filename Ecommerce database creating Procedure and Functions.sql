use Ecommerce

SELECT*FROM USERS
SELECT*FROM ORDERS
SELECT*FROM PRODUCTS
SELECT*FROM ORDER_ITEMS

-----CREATING PROCEDURE FOR ECOMMERCE DATABASE

CREATE PROCEDURE All_data
AS
SELECT*FROM USERS
GO

EXEC All_data

----CREATE PROCEDURE FOR USERNAME AND SHIPPING ADDRESS
CREATE PROCEDURE Address_info @username VARCHAR(255),@email VARCHAR(255)
AS
SELECT *FROM USERS WHERE username=@username AND email=@email
GO

EXEC Address_info @username='alex',@email='alex34@gmail.com'
EXEC Address_info @username='ron',@email='ron53@gmail.com'

-----CREATING FUNCTIONS 
---1)SCALAR FUNCTION
CREATE FUNCTION fn_order_info (@userID int)
RETURNS VARCHAR(100)
AS
BEGIN
DECLARE @Full_order_info VARCHAR(100)
SELECT @Full_order_info = username+'  '+email
FROM USERS
WHERE userID=@userID
RETURN @Full_order_info 
END

SELECT DBO.fn_order_info (1001)

SELECT*, DBO.fn_order_info(userID) AS Full_order_info FROM [dbo].[USERS]


----TABLE VALUED FUNCTION
CREATE FUNCTION fn_status_info (@order_status VARCHAR(100))
RETURNS TABLE
AS
RETURN
(
SELECT*FROM ORDERS WHERE order_status=@order_status
)

SELECT*FROM DBO.fn_status_info ('SHIPPED')
