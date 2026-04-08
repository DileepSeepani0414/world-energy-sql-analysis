# 🌍 World Energy Consumption Analysis using SQL

## 📌 Overview

This project performs an in-depth analysis of global energy consumption, production, emissions, GDP, and population data using SQL. The goal is to uncover trends, identify key contributors to emissions, and understand the relationship between economic growth, population dynamics, and environmental impact.

---

## 🎯 Objectives

* Analyze country-wise energy consumption and production patterns
* Identify top contributors to global carbon emissions
* Evaluate the relationship between GDP, population, and emissions
* Perform year-over-year trend analysis
* Measure efficiency using emission-to-GDP ratios

---

## 🛠️ Tech Stack

* **Database:** MySQL
* **Language:** SQL
* **Tools:** MySQL Workbench, Excel
* **Concepts Used:**

  * Joins (INNER, LEFT, RIGHT)
  * Aggregations
  * Subqueries
  * Common Table Expressions (CTEs)
  * Window Functions (LAG, DENSE_RANK)

---

## 🗂️ Database Schema

The project is built on a relational database consisting of the following tables:

* **Country** – Country names and codes
* **Consumption** – Energy consumption by country/year/type
* **Production** – Energy production data
* **Emission_3** – Carbon emissions and per capita emissions
* **GDP_3** – Economic indicators (GDP)
* **Population** – Population statistics

---

## 📊 Key Analyses

### 🔹 Emission Analysis

* Total emissions per country (latest year)
* Emissions contribution by energy type

### 🔹 Trend Analysis

* Year-over-year global emission growth
* Population vs emission growth trends

### 🔹 Economic Analysis

* GDP vs energy consumption trends
* Top economies by energy usage

### 🔹 Efficiency Metrics

* Emission-to-GDP ratio by country
* Comparative efficiency across nations

---

## 📈 Key Insights

* A small number of countries contribute the majority of global emissions
* Fossil fuels (coal, petroleum) are the primary emission sources
* Strong correlation exists between GDP and energy consumption
* Emissions have shown a consistent upward trend over recent years
* Population growth alone does not fully explain emission increases

---

## ⚠️ Challenges

* Handling missing and inconsistent data
* Designing accurate joins across multiple tables
* Managing complex calculations using window functions
* Ensuring correct aggregation levels

---

## 🧠 Learnings

* Gained hands-on experience with real-world relational datasets
* Strengthened SQL skills (CTEs, window functions, advanced joins)
* Improved analytical thinking and problem-solving
* Understood the importance of data validation and cleaning

---

## 📁 Project Structure

```
world-energy-sql-analysis/
│
├── README.md
├── dataset/
├── sql/
├── docs/
└── results/
```

---

## 🚀 How to Run

1. Execute `schema.sql` to create database and tables
2. Import dataset (CSV files) into respective tables
3. Run `analysis_queries.sql` for insights

---

## 📌 Sample Business Questions Solved

* Which countries contribute most to global emissions?
* How have emissions changed over time?
* What is the relationship between GDP and energy consumption?
* Which countries are more emission-efficient?

---
