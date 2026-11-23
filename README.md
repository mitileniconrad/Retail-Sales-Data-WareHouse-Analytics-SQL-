# Retail Data Warehouse & Analytics

A SQL data warehouse and dashboard that turns raw retail sales into clear business answers.

**Author:** Conrad Mitileni

---

A multi-branch retail business gets answers about products, customers, branches, suppliers and staff performance, without digging through transactional data.

---

## Business Problem

A multi-branch retail store records its sales in a transactional database but cannot easily answer questions such as:

- Which products are the most popular and most profitable per branch?
- Who are the top customers?
- How do sales change from month to month?

This project builds a SQL data warehouse, a reporting API and a dashboard so stakeholders can answer these questions themselves.

## Business Questions

The database must answer these 10 questions:

1. Which products are the most popular per branch?
2. Who are the top 10 customers by total spend?
3. Which product categories drive the most revenue and margin?
4. Which branch generates the most revenue, and which the least?
5. What are the best and worst selling products by quantity sold?
6. What are the total sales across the year per branch?
7. Which suppliers provide the products that sell best and worst?
8. Which customers haven't bought anything in 30–90 days?
9. How do sales change every month?
10. Which employees perform best, measured by total income generated?

## Tech Stack

| Layer | Technology |
|---|---|
| Database | Azure SQL Database |
| API | ASP.NET |
| Front-end | HTML, CSS, JavaScript |

## Architecture

**Browser** → **ASP.NET API** → **Azure SQL**

- The **database** holds the tables, constraints and the queries behind each report.
- The **API** runs the report queries and handles adding new data.
- The **front-end** is a dashboard with four pages: Overview, SQL Reports, People & Data, and Browse Tables.
- **Security:** the browser never connects to the database directly. Database credentials stay in the API's server settings and are never placed in browser code.

## Data Model

The warehouse has eight tables (PK = primary key, FK = foreign key).

| Table | Purpose | Columns |
|---|---|---|
| `Branches` | Each store location | Branch_ID (PK), Branch_Name, Location |
| `Employees` | Staff who handle sales | Employee_ID (PK), Branch_ID (FK), Full_Name, Job_Title, Hire_Date |
| `Customer` | People who buy from the stores | Customer_ID (PK), First_Name, Last_Name, Email, City, Joined_Date |
| `Suppliers` | Companies that supply products | Supplier_ID (PK), Supplier_name, Supplier_Email |
| `Categories` | Groups that products belong to | Category_ID (PK), Category_name |
| `Products` | Items for sale, with cost and list price | Product_ID (PK), Supplier_ID (FK), Category_ID (FK), Product_Name, Cost_Price, List_Price |
| `Sales` | One row for each transaction | Sale_ID (PK), Customer_ID (FK), Branch_ID (FK), Employee_ID (FK), Sale_Date, Total_Amount |
| `Sale_Items` | The products inside each sale | Sale_Item_ID (PK), Sale_ID (FK), Product_ID (FK), Quantity, Unit_Price |

## Key Dashboard Metrics

- **Total revenue:** sum of `Total_Amount` across all sales
- **Total profit and margin:** revenue minus cost of products sold, also shown as a percentage of revenue
- **Sales made and average sale:** number of sales, and total revenue divided by that number
- **Customer activity:** total customers, customers who have never bought, and customers with no purchase in 30–90 days
- **Revenue over time:** monthly revenue with a running total
- **Revenue and margin:** broken down by branch and by product category
- **Top performers:** top customers by spend, and best-selling employees by revenue in each branch

## How Each Question Is Answered

| # | Business question | SQL approach |
|---|---|---|
| 1 | Most popular products per branch | Join `Sales`, `Sale_Items`, `Products`, `Branches`; sum `Quantity`; rank with `RANK() ... PARTITION BY Branch_ID` |
| 2 | Top 10 customers by spend | Group `Sales` by customer, sum `Total_Amount`, sort descending, keep the top 10 |
| 3 | Categories by revenue and margin | Join `Sale_Items`, `Products`, `Categories`; sum revenue and `(Unit_Price - Cost_Price) x Quantity` for profit |
| 4 | Highest and lowest branch revenue | Group `Sales` by branch, sum `Total_Amount`, rank branches |
| 5 | Best and worst products by quantity | Group `Sale_Items` by product, sum `Quantity`, sort both ways |
| 6 | Yearly sales per branch | Group `Sales` by `Branch_ID` and `YEAR(Sale_Date)` |
| 7 | Suppliers of best and worst sellers | Take product totals from Q5 and join to `Suppliers` through `Products` |
| 8 | Customers inactive for 30–90 days | Find each customer's latest `Sale_Date`; use `DATEDIFF` to keep those 30–90 days ago |
| 9 | Monthly change in sales | Group by year and month; compare with the previous month using `LAG()` |
| 10 | Best-performing employees | Group `Sales` by `Employee_ID`, sum `Total_Amount`, rank overall and within branch |

## Data Quality & Validation

- Every table has a primary key; IDs are checked for clashes before inserting new rows.
- Foreign keys ensure every sale points to an existing customer, branch and employee, and every sale item to an existing sale and product.
- Required columns are `NOT NULL`, so incomplete rows cannot be saved.
- For each sale, `Sale_Items` lines are summed and compared against `Total_Amount`.
- Row counts are checked after each load, and dates are validated so a sale is never dated before the customer joined.
- Test data is kept separate so it never overwrites real records.

## Project Phases

| Phase | What happens | Result |
|---|---|---|
| 1. Planning | Define the business problem, the 10 questions and the ERD | Planning document |
| 2. Database build | Create tables and constraints in Azure SQL and load the data | SQL create and insert scripts |
| 3. Reporting queries | Write and test SQL for each of the 10 questions | Tested queries or views |
| 4. API | Build ASP.NET endpoints for reports and for adding data | Working API |
| 5. Dashboard | Build the HTML/CSS/JS site and connect it to the API | Dashboard site |
| 6. Testing and review | Check dashboard figures against SQL results; review with stakeholders | Signed-off dashboard |

## Assumptions & Risks

- **Profit** is selling price minus product cost, so it depends on `Cost_Price` being accurate.
- **Price changes:** `Unit_Price` is stored on each sale item so past sales keep the price paid at the time.
- **Clashing IDs:** adding data by hand can reuse an existing ID. Checking first, or using identity columns, avoids this.
- **Performance:** reports may slow as data grows. Indexes on foreign keys and `Sale_Date` will help.

## Author

Conrad Mitileni
