
# SQL-Sales-Analysis

A comprehensive collection of T-SQL analytical reports, data manipulation (DML) maintenance scripts, and relational aggregations built using the Microsoft SQL Server sample database **AdventureWorks**.

**Technical Stack & Features**
* **Database Management System:** Microsoft SQL Server (T-SQL)
* **Dataset:** AdventureWorks
* **Core Techniques Demonstrated:**
  * **Complex Multi-Table Joins:** Linking product hierarchies, HR structures, and sales operations.
  * **Advanced Filtering & Grouping:** Utilizing `HAVING`, `IN`, and `NOT IN` predicates.
  * **Data Maintenance & DML Operations:** Safe record deletion and cross-database data synchronization (`INSERT INTO ... SELECT`).
  * **Null-Value Analysis:** Identifying unassociated records using `LEFT JOIN` anti-patterns.

**Query Catalog**
* **Q1: Top 5 Best-Selling Products** - Analyzes product sales volume and total revenue generation.
* **Q2: Category Unit Price Analysis** - Calculates average unit pricing specifically filtered for 'Bikes' and 'Components'.
* **Q3: Filtered Product Order Quantities** - Sums order quantities while excluding specific product categories.
* **Q4: Top Performing Sales Territories** - Ranks territories by total revenue (`TotalDue`).
* **Q5: Inactive Customer Identification** - Isolates customers who have never placed an order using a `LEFT JOIN` null check.
* **Q6: Territory Maintenance & Deletion** - Cleans up unassigned sales territories lacking associated sales personnel.
* **Q7: Cross-Database Data Recovery** - Synchronizes and re-inserts missing territory records from a source database backup.
* **Q8: High-Volume Customer Segmentation** - Filters customers who have placed over 20 orders using aggregate `HAVING` clauses.
* **Q9: Departmental Grouping Analysis** - Evaluates organizational structure by grouping and filtering departments by group name counts.
* **Q10: Filtered Employee Personnel Report** - Retrieves personnel hired post-2010 within operational department groups.

### Project Resources
* **[GitHub SQL Main Script (AdventureWorks Sales Analysis)](https://github.com/TalDruker/SQL-Sales-Analysis/blob/main/project_Tal_Druker.sql)** - View the core analytical queries, joins, and DML maintenance scripts.
* **[GitHub SQL Maintenance Script (AdventureWorks)](https://github.com/TalDruker/SQL-Sales-Analysis/blob/main/script_Tal_Druker.sql)** - Explore the supporting database maintenance, data recovery, and synchronization scripts.
