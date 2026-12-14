------------------------PERFORMANCE TUNING & INDEXING-------------------------------------------
USE consumerelectronics;
GO

-- 1. Non-Clustered Index on orders.order_date (Optimizes monthly trends & Power BI Incremental Refresh)
CREATE NONCLUSTERED INDEX IX_Orders_OrderDate
ON dbo.orders (order_date)
INCLUDE (customer_id, product_id, quantity, total_amount);
GO

-- 2. Composite Index on orders(customer_id, order_date) (Speeds up VIP customer revenue & retention CTEs)
CREATE NONCLUSTERED INDEX IX_Orders_CustomerID_OrderDate
ON dbo.orders (customer_id, order_date)
INCLUDE (total_amount, quantity);
GO

-- 3. Filtered Index on transactions for Settled Orders Only (Eliminates 'Failed' & 'Refunded' rows from scans)
CREATE NONCLUSTERED INDEX IX_Transactions_SuccessOnly
ON dbo.transactions (order_id)
INCLUDE (payment_method)
WHERE payment_status = 'Success';
GO
