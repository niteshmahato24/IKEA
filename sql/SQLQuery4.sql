-- CONFIRM THE CONVERSION WORKED CLEANLY
SELECT COUNT(*) AS Total_Rows From dbo.RetailCombined;
SELECT COUNT(*) AS Failed_Dates From dbo.RetailCombined where InvoiceDate is NULL;
SELECT COUNT(*) AS Failed_Prices From dbo.RetailCombined where Price is NULL;