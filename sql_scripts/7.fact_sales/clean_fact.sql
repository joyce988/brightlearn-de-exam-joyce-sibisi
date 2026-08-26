create or alter  procedure [dbo].[sp_create_clean_fact_sales] as

begin

if object_id ('[stg_brightlearn_store].[dbo].[clean_fact_sales]') is not null
    drop table [stg_brightlearn_store].[dbo].[clean_fact_sales];

   


    CREATE TABLE [stg_brightlearn_store].[dbo].[clean_fact_sales](
    [salesID] INT IDENTITY(1,1) PRIMARY KEY,
	[storeID] INT ,
	[productID] INT,
	[customerID] INT,
	[supplierID] INT,
	[paymentID] INT,
	[dateID] INT,
    [transaction_amount] [varchar](50) NULL,
	[transaction_discount] [varchar](50) NULL,
	[unit_price] [varchar](50) NULL,
	[cost_price] [varchar](50) NULL,
	[qty] [varchar](50) NULL,
	[line_amount] [varchar](50) NULL,
	[stock_on_hand] [varchar](50) NULL,
	[reorder_threshold] [varchar](50) NULL,
	 constraint fk_storeID
            foreign key (storeID)
            references [stg_brightlearn_store].[dbo].[clean_store] (storeID) ,
 constraint fk_productID
            foreign key (productID)
            references [stg_brightlearn_store].[dbo].[clean_product] (productID) ,
 constraint fk_customerID
            foreign key (customerID)
            references [stg_brightlearn_store].[dbo].[clean_customers] (customerID) ,
 constraint fk_supplierID
            foreign key (supplierID)
            references [stg_brightlearn_store].[dbo].[clean_supplier]  (supplierID) ,
 constraint fk_paymentID
            foreign key (paymentID)
            references [stg_brightlearn_store].[dbo].[clean_payment](paymentID) ,
 constraint fk_dateID
            foreign key (dateID)
            references [stg_brightlearn_store].[dbo].[clean_date] (dateID),
	 [load_date] DATETIME DEFAULT GETDATE()
    );

   

    INSERT INTO   [stg_brightlearn_store].[dbo].[clean_fact_sales](
    storeID,
	productID,
	customerID,
	supplierID,
	paymentID,
	dateID,
	transaction_amount,
	transaction_discount,
	unit_price,
	cost_price,
	qty,
	line_amount,
	stock_on_hand,
	reorder_threshold  )
SELECT  
    stg.storeID,
	stg.productID,
	stg.customerID,
	stg.supplierID,
	stg.paymentID,
	stg.dateID,
	cast (stg.transaction_amount as decimal (18,0)) as transaction_amount ,
	cast (stg.transaction_discount as decimal (18,0)) as transaction_discount ,
	cast ( stg.unit_price as decimal (18,0)) as unit_price ,
	cast (stg.cost_price as decimal (18,0)) as cost_price ,
	cast (stg.qty as INT) as qty,
	cast (stg.line_amount as decimal (18,0)) as line_amount ,
	cast (stg.stock_on_hand as INT) as stock_on_hand,
	cast (stg.reorder_threshold as INT) as reorder_threshold

    
FROM [stg_brightlearn_store].[dbo].[stg_fact_sales] stg

--view data in table
select * 
from  [stg_brightlearn_store].[dbo].[clean_fact_sales]
    end;