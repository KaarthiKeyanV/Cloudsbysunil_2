USE global_superstore_db;
GO

DROP TABLE IF EXISTS dbo.orders;
DROP TABLE IF EXISTS dbo.orders_staging;
DROP TABLE IF EXISTS dbo.people;
DROP TABLE IF EXISTS dbo.returns;
GO

CREATE TABLE dbo.orders (
    order_id NVARCHAR(50),
    order_date NVARCHAR(50),
    ship_date NVARCHAR(50),
    ship_mode NVARCHAR(50),
    customer_id NVARCHAR(50),
    customer_name NVARCHAR(200),
    segment NVARCHAR(50),
    city NVARCHAR(100),
    state NVARCHAR(100),
    country NVARCHAR(100),
    region NVARCHAR(50),
    market NVARCHAR(50),
    product_id NVARCHAR(50),
    category NVARCHAR(50),
    sub_category NVARCHAR(50),
    product_name NVARCHAR(MAX),
    sales FLOAT,
    quantity INT,
    discount FLOAT,
    profit FLOAT
);
GO

CREATE TABLE dbo.orders_staging (
    Row_ID NVARCHAR(MAX),
    Order_ID NVARCHAR(MAX),
    Order_Date NVARCHAR(MAX),
    Ship_Date NVARCHAR(MAX),
    Ship_Mode NVARCHAR(MAX),
    Customer_ID NVARCHAR(MAX),
    Customer_Name NVARCHAR(MAX),
    Segment NVARCHAR(MAX),
    City NVARCHAR(MAX),
    State NVARCHAR(MAX),
    Country NVARCHAR(MAX),
    Postal_Code NVARCHAR(MAX),
    Region NVARCHAR(MAX),
    Market NVARCHAR(MAX),
    Product_ID NVARCHAR(MAX),
    Category NVARCHAR(MAX),
    Sub_Category NVARCHAR(MAX),
    Product_Name NVARCHAR(MAX),
    Sales NVARCHAR(MAX),
    Quantity NVARCHAR(MAX),
    Discount NVARCHAR(MAX),
    Profit NVARCHAR(MAX),
    Shipping_Cost NVARCHAR(MAX),
    Order_Priority NVARCHAR(MAX)
);
GO

BULK INSERT dbo.orders_staging
FROM 'C:\Temp\orders.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n',
    FIELDQUOTE = '"',
    CODEPAGE = '65001',
    TABLOCK
);
GO

SELECT COUNT(*) AS staging_rows FROM dbo.orders_staging;


INSERT INTO dbo.orders (
    order_id, order_date, ship_date, ship_mode,
    customer_id, customer_name, segment, city, state,
    country, region, market, product_id, category,
    sub_category, product_name, sales, quantity,
    discount, profit
)
SELECT
    Order_ID,
    Order_Date,
    Ship_Date,
    Ship_Mode,
    Customer_ID,
    Customer_Name,
    Segment,
    City,
    State,
    Country,
    Region,
    Market,
    Product_ID,
    Category,
    Sub_Category,
    Product_Name,
    TRY_CAST(Sales AS FLOAT),
    TRY_CAST(Quantity AS INT),
    TRY_CAST(Discount AS FLOAT),
    TRY_CAST(Profit AS FLOAT)
FROM dbo.orders_staging;
GO

SELECT COUNT(*) AS orders_rows FROM dbo.orders;

CREATE TABLE dbo.people (
    person NVARCHAR(100),
    region NVARCHAR(50)
);
GO

BULK INSERT dbo.people
FROM 'C:\Temp\people.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n',
    CODEPAGE = '65001',
    TABLOCK
);
GO

SELECT COUNT(*) AS people_rows FROM dbo.people;

CREATE TABLE dbo.returns (
    returned NVARCHAR(10),
    order_id NVARCHAR(50),
    market NVARCHAR(50)
);
GO
BULK INSERT dbo.returns
FROM 'C:\Temp\returns.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n',
    CODEPAGE = '65001',
    TABLOCK
);
GO

SELECT COUNT(*) AS returns_rows FROM dbo.returns;











