# Chocolate Sales Performance Dashboard

A two-page Power BI dashboard that shows where a chocolate company’s sales come from: by country, product, salesperson and month.

**Author:** Abdulaahi Yusuf Mohamud
**Tools:** Power BI, Power Query, Excel

## Dashboard

### Page 1: Shipping overview
![alt text](<images/Shipping overview.png>)

### Page 2: Revenue analysis
![alt text](<images/Revenue analysis.png>)
## Questions it answers

- How many boxes are shipped to each country, and by each salesperson?
- How much money is made every month?
- Which countries, products and salespeople bring in the most sales?

## Data

The source is a sample chocolate sales workbook (`sample-chocolate-sales-data-1.xlsx`), so the figures do not describe a real company. It has one table, `data`, with 4,998 orders from 2 January 2023 to 30 September 2024.

| Column | Type | Meaning |
|---|---|---|
| Sales Person | Text | Who made the sale (25 people) |
| Product | Text | Chocolate product (22 products) |
| Country | Text | Market (6 countries) |
| Date | Date | Order date |
| Amount | Decimal | Sales value |
| Boxes | Whole number | Boxes in the order |
| Order Status | Text | Delivered, Shipped, Placed or Cancelled |

## Data preparation

Power Query loads the `data` sheet, promotes the first row to headers and sets a type for each column (see `data/power_query.m`). The loaded table has no missing values and no duplicate rows.

## Report contents

| Page | Visuals |
|---|---|
| 1 | Column chart (boxes by country), bar chart (boxes by salesperson), total cards, product and date slicers |
| 2 | Line chart (sales over time), donut chart (sales by country), salesperson table, bar chart (sales by product), total cards, date slicer |

## Key findings

- Total sales are **27,990,857** from **1,988,952 boxes**.
- The **UK** is the largest market (7,657,974), followed by the **USA** (6,277,894).
- **Brien Boise** leads the salespeople (2,170,955), then **Madelene Upcott** (2,025,711).
- **Orange Choco** is the top product by sales (1,861,963) and by boxes (238,897).
- January to September 2024 sales (11,899,310) were about 3% lower than the same months of 2023 (12,286,211).

## Limitation

The totals above include every order status. Cancelled orders account for 1,359,036 (about 5% of the total), and delivered orders for 23,060,066 (about 82%). A next version should add an Order Status slicer or exclude cancelled orders.

## How to open it

1. Download `chocolate-sales-dashboard.pbix`.
2. Open it in Power BI Desktop. The data is already stored in the file.
3. To refresh, point the query to your own copy of the source workbook. `data/chocolate_sales.csv` holds the same rows, exported from the model.
