# E-Commerce Sales Data Analysis

An end-to-end analysis of 1,200 e-commerce orders (Jan 2023 – Jun 2025) using Python, SQL, Excel, and Power BI.

![Dashboard](sales_data_analysis.png)

## Objectives

- Clean and validate the raw order data
- Find sales trends over time
- Analyze products, customers, payment methods, and referral sources
- Answer business questions using SQL
- Present results in an interactive Power BI dashboard

## Tools Used

- Python (Pandas, NumPy, Matplotlib, Seaborn)
- SQL
- Power BI
- Microsoft Excel
- Jupyter Notebook

## Project Files

| File | Description |
|------|-------------|
| `sales_Data_Analysis.ipynb` | Data cleaning and exploratory analysis |
| `sales_data_analysis.sql` | SQL business queries |
| `sales_data_analysis.pbix` | Power BI dashboard |
| `sales_data_analysis.xlsx` | Dataset |
| `sales_data_analysis.png` | Dashboard screenshot |

## Dataset

Columns: `OrderID`, `Date`, `CustomerID`, `Product`, `Quantity`, `UnitPrice`, `ShippingAddress`, `PaymentMethod`, `OrderStatus`, `TrackingNumber`, `ItemsInCart`, `CouponCode`, `ReferralSource`, `TotalPrice`

## Data Cleaning

- Checked missing values and duplicates
- Filled missing `CouponCode` with `NoCoupon`
- Converted `Date` to datetime
- Removed extra spaces from text columns
- Validated ID formats and numeric ranges
- Verified `TotalPrice = Quantity × UnitPrice`

## Analysis

- Monthly and daily sales trends
- Customer and product performance
- Payment method, order status, and referral source analysis
- Correlation analysis and outlier detection (IQR method)

## SQL Queries

- Total orders, revenue, quantity, customers, and products
- High-value and high-quantity orders
- Top and low-performing products
- Top 10 customers by revenue
- Revenue by payment method, order status, referral source, and coupon

## Dashboard Summary

| Metric | Value |
|--------|-------|
| Total Orders | 1,200 |
| Total Customers | 1,189 |
| Total Quantity Sold | 3,535 |
| Total Revenue | 1.26M |
| Average Order Value | 1,053.97 |
| Average Unit Price | 356.41 |

## Key Insights

- Chair, Printer, and Laptop earn the most revenue.
- June is the best month (about 171K revenue, 147 orders).
- Sales drop sharply after June.
- Revenue is spread evenly across referral sources and payment methods.
- 250 orders were cancelled and 247 were returned.
