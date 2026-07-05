CREATE TABLE retail_raw (
    InvoiceNo VARCHAR(20),
    StockCode VARCHAR(50),
    Description TEXT,
    Quantity INTEGER,
    InvoiceDate TIMESTAMP,
    UnitPrice NUMERIC(10,2),
    CustomerID VARCHAR(20),
    Country VARCHAR(100)
);

SELECT *
FROM retail_raw
LIMIT 10;


SELECT COUNT(*)
FROM retail_raw;

SELECT COUNT(*)
FROM retail_raw
WHERE CustomerID IS NULL;


SELECT COUNT(*)
FROM retail_raw
WHERE Description IS NULL;


SELECT COUNT(DISTINCT Country)
FROM retail_raw;


SELECT COUNT(DISTINCT CustomerID)
FROM retail_raw;


SELECT COUNT(DISTINCT StockCode)
FROM retail_raw;

SELECT COUNT(*)
FROM retail_raw
WHERE Quantity < 0;


SELECT COUNT(*)
FROM retail_raw
WHERE UnitPrice <= 0;


SELECT COUNT(*)
FROM retail_raw
WHERE InvoiceNo LIKE 'C%';


SELECT
    MIN(Quantity),
    MAX(Quantity),
    AVG(Quantity)
FROM retail_raw;


SELECT
    MIN(UnitPrice),
    MAX(UnitPrice),
    AVG(UnitPrice)
FROM retail_raw;



-- 1. إنشاء الجدول المنظف بناءً على معايير العمل التي حددتها
CREATE TABLE retail_clean AS
SELECT *
FROM retail_raw
WHERE InvoiceNo NOT LIKE 'C%'
  AND Quantity > 0
  AND UnitPrice > 0;

-- 2. التحقق من عدد الصفوف الجديد (يجب أن يظهر لك 530,100 صف)
SELECT COUNT(*) FROM retail_clean;

-- 3. التحقق من الأعداد الفريدة للعملاء والمنتجات والدول
SELECT
    COUNT(DISTINCT CustomerID) AS customers,
    COUNT(DISTINCT StockCode) AS products,
    COUNT(DISTINCT Country) AS countries
FROM retail_clean;


-- 1. حساب إجمالي الإيرادات الحقيقية للشركة
SELECT
    SUM(Quantity * UnitPrice) AS total_revenue
FROM retail_clean;

-- 2. تحديد النطاق الزمني الدقيق للبيانات
SELECT
    MIN(InvoiceDate) AS start_date,
    MAX(InvoiceDate) AS end_date
FROM retail_clean;



-- 3. تحليل المبيعات شهرياً لمعرفة الاتجاه العام (Trend Analysis)
SELECT
    DATE_TRUNC('month', InvoiceDate) AS month,
    ROUND(SUM(Quantity * UnitPrice)::numeric, 2) AS revenue
FROM retail_clean
GROUP BY month
ORDER BY month;



WITH product_sales AS (
    SELECT
        StockCode,
        Description,
        SUM(Quantity) AS total_units_sold,
        ROUND(SUM(Quantity * UnitPrice)::numeric, 2) AS total_product_revenue,
        -- استخدام الدالة النافذية لترتيب المنتجات بناءً على الإيرادات
        DENSE_RANK() OVER (ORDER BY SUM(Quantity * UnitPrice) DESC) AS product_rank
    FROM retail_clean
    GROUP BY StockCode, Description
)
SELECT
    product_rank,
    StockCode,
    Description,
    total_units_sold,
    total_product_revenue
FROM product_sales
WHERE product_rank <= 10
ORDER BY product_rank;

WITH monthly_sales AS (
    SELECT
        DATE_TRUNC('month', InvoiceDate) AS month,
        ROUND(SUM(Quantity * UnitPrice)::numeric, 2) AS revenue
    FROM retail_clean
    GROUP BY month
)
SELECT
    month,
    revenue,
    -- استخدام Window Function لحساب الإيرادات التراكمية
    SUM(revenue) OVER (ORDER BY month) AS running_total_revenue,
    -- حساب النسبة المئوية لمساهمة كل شهر من إجمالي إيرادات السنة
    ROUND((revenue / SUM(revenue) OVER () * 100), 2) AS month_contribution_pct
FROM monthly_sales
ORDER BY month;



SELECT
    CustomerID,
    Country,
    COUNT(DISTINCT InvoiceNo) AS total_orders,
    SUM(Quantity) AS total_items_bought,
    ROUND(SUM(Quantity * UnitPrice)::numeric, 2) AS total_spent,
    ROUND(AVG(Quantity * UnitPrice)::numeric, 2) AS avg_order_value
FROM retail_clean
WHERE CustomerID IS NOT NULL -- استبعاد المعرفات المفقودة لتحليل العملاء بدقة
GROUP BY CustomerID, Country
ORDER BY total_spent DESC
LIMIT 5;




CREATE OR REPLACE VIEW view_sales_performance_master AS
SELECT 
    InvoiceNo,
    StockCode,
    Description,
    Quantity,
    InvoiceDate,
    UnitPrice,
    CustomerID,
    Country,
    -- حساب الإيراد لكل سطر مبيعات تلقائياً لتوفير الوقت لاحقاً
    ROUND((Quantity * UnitPrice)::numeric, 2) AS line_revenue,
    -- استخراج السنة والشهر لتسهيل الفلترة الزمنية في الداشبورد
    EXTRACT(YEAR FROM InvoiceDate) AS sales_year,
    EXTRACT(MONTH FROM InvoiceDate) AS sales_month
FROM retail_clean;



SELECT * FROM view_sales_performance_master LIMIT 5;



WITH customer_summary AS (
    SELECT 
        CustomerID,
        Country,
        SUM(Quantity * UnitPrice) AS total_spent,
        COUNT(InvoiceNo) AS total_transactions,
        -- تطبيق CASE WHEN لتصنيف العملاء تجارياً
        CASE 
            WHEN SUM(Quantity * UnitPrice) > 50000 THEN 'VIP Customer'
            WHEN SUM(Quantity * UnitPrice) BETWEEN 10000 AND 50000 THEN 'High-Value'
            ELSE 'Standard'
        END AS customer_segment,
        -- تطبيق Window Function لمعرفة ترتيب العميل داخل دولته
        ROW_NUMBER() OVER (PARTITION BY Country ORDER BY SUM(Quantity * UnitPrice) DESC) AS rank_in_country
    FROM retail_clean
    WHERE CustomerID IS NOT NULL
    GROUP BY CustomerID, Country
    -- تطبيق HAVING لفلترة المجموعات (إظهار فقط من اشترى أكثر من مرتين)
    HAVING COUNT(InvoiceNo) > 2
)
SELECT 
    c.CustomerID,
    c.Country,
    c.total_spent,
    c.customer_segment,
    c.rank_in_country
FROM customer_summary c
WHERE c.rank_in_country = 1 -- إظهار العميل الأول فقط في كل دولة
ORDER BY c.total_spent DESC
LIMIT 5;



SELECT * FROM view_sales_performance_master;



COPY (SELECT * FROM view_sales_performance_master) 
TO 'C:\tmp\retail_data_master.csv' 
WITH CSV HEADER;