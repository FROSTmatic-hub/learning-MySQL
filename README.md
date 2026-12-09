# Learning MySQL

A hands-on, ongoing repository for learning SQL with MySQL. It combines short Markdown notes with runnable SQL examples and practice exercises, following the topics as they were studied. The work currently covers database and table basics, inserting data, CRUD operations, string functions, refining query results, and aggregate functions.

> **Status:** In progress. The material reflects the topics and exercises completed so far; later SQL topics and additional practice will be added over time.

Repository: [FROSTmatic-hub/learning-MySQL](https://github.com/FROSTmatic-hub/learning-MySQL)

## What this repository demonstrates

- A growing set of topic-by-topic MySQL notes, with syntax examples and explanations.
- SQL practice using small, familiar datasets such as books, movies, plants, games, sales, and course results.
- Core database workflows: creating and selecting databases, defining tables, inserting rows, querying, updating, and deleting data.
- Query patterns for filtering, sorting, transforming, and summarizing data.
- An iterative learning process: the repository is organized into numbered sections and includes both explanations and practice scripts.

## Learning roadmap so far

| Section | Topics covered | Materials |
| --- | --- | --- |
| [1. Introduction](1.%20Introduction/) | What a database is; SQL and MySQL and how they differ | Introductory notes |
| [2. Creating Databases & Tables](2.%20Creating%20Databases%20%26%20Tables/) | Listing, creating, selecting, and dropping databases; creating, inspecting, and dropping tables | Notes and database/table practice scripts |
| [3. Inserting Data](3.%20Inserting%20Data/) | `INSERT`, checking inserted rows, multi-row inserts, `NULL`/`NOT NULL`, defaults, primary keys, and `AUTO_INCREMENT` | Notes, an illustrative image, and bookstore, clinic, and pet-shelter exercises |
| [4. CRUD Basics](4.%20CRUD%20Basics/) | CRUD concepts, `SELECT`, `WHERE`, `UPDATE`, and `DELETE` | Notes and movie, garden-shop, and combined CRUD practice |
| [5. String Functions](5.%20String%20Functions/) | `CONCAT`, `CONCAT_WS`, `SUBSTRING`/`SUBSTR`, `REPLACE`, `REVERSE`, `CHAR_LENGTH`, `UPPER`/`LOWER`, `INSERT`, and `TRIM` | Function notes and book-title/author exercises |
| [6. Refining Selections](6.%20Refining%20Selections/) | `DISTINCT`, `ORDER BY`, `LIMIT`, and `LIKE` with `%` and `_` wildcards | Notes and a video-game collection exercise |
| [7. Aggregate Functions](7.%20Aggregate%20Functions/) | `COUNT`, `MIN`, `MAX`, `SUM`, `AVG`, and grouping results with `GROUP BY` | Notes and sales/course-results exercises |

## Repository layout

```text
learning-MySQL/
├── 1. Introduction/
│   └── introductory Markdown notes
├── 2. Creating Databases & Tables/
│   ├── notes/
│   └── practice/
├── 3. Inserting Data/
│   ├── notes/
│   ├── practice/
│   └── images/
├── 4. CRUD Basics/
│   ├── notes/
│   └── practice/
├── 5. String Functions/
│   ├── notes/
│   └── practice/
├── 6. Refining Selections/
│   ├── notes/
│   └── practice/
└── 7. Aggregate Functions/
    ├── notes/
    └── practice/
```

Each numbered section groups material by subject. Most sections from database creation onward split explanatory `notes/` from executable `practice/` SQL files. The introduction currently contains two Markdown notes directly in its folder.

## Getting started

1. Install or connect to a MySQL server and open a MySQL client, such as MySQL Workbench or the MySQL command-line client.
2. Clone or download this repository and open it in your editor.
3. Start with the notes in `1. Introduction/`, then continue through the numbered folders.
4. Open a `.sql` file in a MySQL client or SQL editor and run the statements in order. Read the comments first: practice files generally describe the task and often include the attempted queries and observations together.

The SQL examples are intended for MySQL. Many practice scripts create their own sample database or table, while some exercises assume an existing table described in the comments (for example, a `books` table). Check the setup at the top of each file and select the appropriate database before running it.

## Topics and example queries

### Creating and inspecting a database

```sql
CREATE DATABASE bookstore;
USE bookstore;
SELECT DATABASE();
SHOW TABLES;
```

### Defining a table and inserting rows

```sql
CREATE TABLE books (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(50) NOT NULL,
    author VARCHAR(50) NOT NULL,
    category VARCHAR(50),
    price INT DEFAULT 0
);

INSERT INTO books (title, author, category)
VALUES ('Kite Runner', 'Khalid', 'Fiction');
```

### Filtering and ordering results

```sql
SELECT title, rating
FROM movies
WHERE rating >= 8
ORDER BY rating DESC
LIMIT 5;
```

### Summarizing rows by group

```sql
SELECT category,
       COUNT(*) AS sale_count,
       SUM(quantity_sold) AS total_quantity,
       AVG(unit_price) AS average_unit_price
FROM sales
GROUP BY category;
```

These examples illustrate patterns documented or practiced in the repository; the table names and sample data must exist in the selected MySQL database before you run them.

## Notes on running the practice files

- Execute statements in order when later queries depend on tables or rows created earlier in the file.
- Many exercises create databases and tables with fixed names. If you have already run a script, rerunning it may report that an object exists. Inspect the script and your current database state before deciding how to proceed.
- Some files include intentional invalid statements to demonstrate constraint errors such as omitting a required value. Such a statement may stop a script partway through depending on your client.
- Statements such as `DROP DATABASE`, `DROP TABLE`, and broad `DELETE` or `UPDATE` queries can remove or change data. Review the target and condition before running them, and use a disposable practice database.
- These are learning notes and exercises, not a packaged application. There is no application build or automated test suite configured at this stage.

## Current scope and next steps

The repository is intentionally a work in progress. The current material reaches aggregate functions and `GROUP BY`; additional topics, exercises, corrections, and examples can be added as learning continues. The numbered structure leaves room to extend the roadmap without changing the purpose of the project: keep a practical, personal record of learning MySQL.

## Tools

- **Database:** MySQL
- **Languages/formats:** SQL and Markdown
- **Editor currently used:** Visual Studio Code

