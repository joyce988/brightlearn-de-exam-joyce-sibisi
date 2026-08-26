create or alter  procedure [dbo].[sp_create_stg_fact_sales] as

begin

if object_id ('[stg_brightlearn_store].[dbo].[stg_fact_sales]') is not null
   

    


    CREATE TABLE [stg_brightlearn_store].[dbo].[stg_fact_sales](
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
            references [stg_brightlearn_store].[dbo].[stg_store] (storeID) ,
 constraint fk_productID
            foreign key (productID)
            references [stg_brightlearn_store].[dbo].[stg_product] (productID) ,
 constraint fk_customerID
            foreign key (customerID)
            references [stg_brightlearn_store].[dbo].[stg_customers] (customerID) ,
 constraint fk_supplierID
            foreign key (supplierID)
            references [stg_brightlearn_store].[dbo].[stg_supplier]  (supplierID) ,
 constraint fk_paymentID
            foreign key (paymentID)
            references [stg_brightlearn_store].[dbo].[stg_payment](paymentID) ,
 constraint fk_dateID
            foreign key (dateID)
            references [stg_brightlearn_store].[dbo].[stg_date] (dateID),
 [load_date] DATETIME DEFAULT GETDATE()

    );


   

    INSERT INTO [stg_brightlearn_store].[dbo].[stg_fact_sales](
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
	reorder_threshold 
	)

	SELECT DISTINCT
    sto.storeID,
    pro.productID,
    cust.customerID,
    sup.supplierID,
    pay.paymentID,
    d.dateID,
	r.transaction_amount,
	r.transaction_discount,
	r.unit_price,
	r.cost_price,
	r.qty,
	r.line_amount,
	r.stock_on_hand,
	r.reorder_threshold
   
FROM [stg_brightlearn_store].[dbo].[raw_data] AS r
INNER JOIN [stg_brightlearn_store].[dbo].[stg_store] AS sto
    ON sto.store_name = r.store_name
   AND sto.store_city = r.store_city
   AND sto.store_province = r.store_province
   AND sto.store_region = r.store_region
   AND sto.store_manager = r.store_manager
INNER JOIN [stg_brightlearn_store].[dbo].[stg_product] AS pro
    ON pro.product_name = r.product_name
   AND pro.category = r.category
   AND pro.sub_category = r.sub_category
   AND pro.sku = r.sku
INNER JOIN [stg_brightlearn_store].[dbo].[stg_customers] AS cust
    ON cust.customer_first_name = r.customer_first_name
   AND cust.customer_last_name = r.customer_last_name
   AND cust.customer_email = r.customer_email
   AND cust.customer_city = r.customer_city
   AND cust.customer_province = r.customer_province
   AND cust.customer_loyalty_tier = r.customer_loyalty_tier
   AND cust.customer_since = r.customer_since
INNER JOIN [stg_brightlearn_store].[dbo].[stg_supplier] AS sup
    ON sup.supplier = r.supplier
INNER JOIN [stg_brightlearn_store].[dbo].[stg_payment] AS pay
    ON pay.payment_method = r.payment_method
INNER JOIN [stg_brightlearn_store].[dbo].[stg_dim_date] AS d
    ON d.transaction_date = r.transaction_date
    


--view data in table
select * 
from [stg_brightlearn_store].[dbo].[stg_fact_sales]



    end;