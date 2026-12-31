# Learning MySQL

A personal collection of SQL notes and practice exercises created while learning MySQL. The repository follows the topics in order, from database fundamentals to relationships and window functions, with examples and exercises to put each concept into practice.

## What’s inside

The folders are numbered to follow the learning path. Most topics include a `notes/` folder for explanations and a `practice/` folder for SQL exercises.

| Section | Topics |
| --- | --- |
| [1. Introduction](1.%20Introduction/) | Databases, SQL, and MySQL |
| [2. Creating Databases & Tables](2.%20Creating%20Databases%20%26%20Tables/) | Creating, selecting, inspecting, and deleting databases and tables |
| [3. Inserting Data](3.%20Inserting%20Data/) | Inserting one or multiple rows, `NULL`, defaults, primary keys, and `AUTO_INCREMENT` |
| [4. CRUD Basics](4.%20CRUD%20Basics/) | `SELECT`, `WHERE`, `UPDATE`, and `DELETE` |
| [5. String Functions](5.%20String%20Functions/) | `CONCAT`, `SUBSTRING`, `REPLACE`, `REVERSE`, `CHAR_LENGTH`, `UPPER`, `LOWER`, `INSERT`, and `TRIM` |
| [6. Refining Selections](6.%20Refining%20Selections/) | `DISTINCT`, `ORDER BY`, `LIMIT`, and pattern matching with `LIKE` |
| [7. Aggregate Functions](7.%20Aggregate%20Functions/) | `COUNT`, `MIN`, `MAX`, `SUM`, `AVG`, and `GROUP BY` |
| [8. More Data Types](8.%20More%20Data%20Types/) | Text and number types, dates and times, date functions, and automatic timestamps |
| [9. Comparison & Logical Operators](9.%20Comparison%20%26%20Logical%20Operators/) | Comparison operators, `AND`, `OR`, `BETWEEN`, `IN`, `NOT LIKE`, `CASE`, and checking for `NULL` |
| [10. Constraints & Alter Tables](10.%20Constraints%20%26%20Alter%20Tables/) | `UNIQUE`, `CHECK`, named constraints, and changing tables with `ALTER TABLE` |
| [11. One-to-Many & Join Operations](11.%20One-to-Many%20%26%20Join%20Operations/) | Table relationships, `INNER JOIN`, `LEFT JOIN`, `RIGHT JOIN`, joins with grouping, foreign keys, and `ON DELETE CASCADE` |
| [12. Many-to-Many Relationship](12.%20Many-to-Many%20Relationship/) | Many-to-many relationships, plus views, `HAVING`, and `WITH ROLLUP` in the extra functions and clauses folder |
| [13. Window Functions](13.%20Windows%20Functions/) | `OVER`, `PARTITION BY`, window ordering, `RANK`, `ROW_NUMBER`, `DENSE_RANK`, `NTILE`, `LEAD`, and `LAG` |

## Example

The practice files use small sample datasets to work through common SQL patterns. For example, aggregate functions can summarize sales by category:

```sql
SELECT category,
       COUNT(*) AS sale_count,
       SUM(quantity_sold) AS total_quantity,
       AVG(unit_price) AS average_unit_price
FROM sales
GROUP BY category;
```

## Using the files

Open a topic’s Markdown notes to review the syntax and examples, then try the corresponding `.sql` practice files. Run SQL statements in order when later queries depend on tables or data created earlier in the file. Some exercises assume a sample table described in the comments, while others create their own tables.

These exercises are intended for MySQL. Several scripts create or remove databases and tables, so review the statements and use a practice database when running them.

## Tools

- **Database:** MySQL
- **Used:** MySQL CommandLine Client and MySQL Workbench
- **File types:** SQL and Markdown
