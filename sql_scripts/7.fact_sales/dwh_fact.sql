create or alter  procedure [dbo].[sp_dwh_fact_sales] as

begin

 if object_id ('[dwh_brightlearn_store].[dbo].[dwh_fact_sales]') is not null
    

   


    CREATE TABLE [dwh_brightlearn_store].[dbo].[dwh_fact_sales](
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
               references [dwh_brightlearn_store].[dbo].[dwh_store] ,
    constraint fk_productID
               foreign key (productID)
               references [dwh_brightlearn_store].[dbo].[dwh_product] ,
    constraint fk_customerID
               foreign key (customerID)
               references [dwh_brightlearn_store].[dbo].[dwh_customers] ,
    constraint fk_supplierID
               foreign key (supplierID)
               references [dwh_brightlearn_store].[dbo].[dwh_supplier] ,
    constraint fk_paymentID
               foreign key (paymentID)
               references [dwh_brightlearn_store].[dbo].[dwh_payment] ,
    constraint fk_dateID
               foreign key (dateID)
               references [dwh_brightlearn_store].[dbo].[dwh_date] ,
    [load_date] DATETIME DEFAULT GETDATE()
    );

 

   

    INSERT INTO [dwh_brightlearn_store].[dbo].[dwh_fact_sales](
    storeID ,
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
    cle.storeID,
	cle.productID,
	cle.customerID,
	cle.supplierID,
	cle.paymentID,
	cle.dateID,
	cast (cle.transaction_amount as decimal (18,0)) as transaction_amount ,
	cast (cle.transaction_discount as decimal (18,0)) as transaction_discount ,
	cast (cle.unit_price as decimal (18,0)) as unit_price ,
	cast (cle.cost_price as decimal (18,0)) as cost_price ,
	cast (cle.qty as INT) as qty,
	cast (cle.line_amount as decimal (18,0)) as line_amount ,
	cast (cle.stock_on_hand as INT) as stock_on_hand,
	cast (cle.reorder_threshold as INT) as reorder_threshold

    
FROM [stg_brightlearn_store].[dbo].[clean_fact_sales] cle




    --view data in table
    select * from [dwh_brightlearn_store].[dbo].[dwh_fact_sales]

    end;