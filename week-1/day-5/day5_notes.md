# Week 1, Day 5 — Python for Data — Pandas Basics

**Lesson URL:** `https://cynarissolutions.com/candidate/learn/lesson/372`  
**Branch:** `feature/week-1-day-5`  
**Commit Message:** `feat: python-pandas week-1-day-5 complete`

## Deliverables Included
- `sales_raw_day5.csv` — 20-row sales line-item extract exported from `sample_sales.db` (includes missing values in `customer_name`, `customer_email`, `segment`, `discount_pct`, and `notes`).
- `analysis_day5.ipynb` — Complete Jupyter notebook covering:
  1. Loading `sales_raw_day5.csv` with `pd.read_csv()`
  2. Exploring with `.head()`, `.info()`, `.describe()`, and `.value_counts()`
  3. Filtering rows, selecting columns with `.loc` and `.iloc`, and handling missing values
  4. Grouping and aggregating revenue & units by region, category, and segment with `.groupby()`
  5. Exporting cleaned records to `sales_cleaned_day5.csv`
- `sales_cleaned_day5.csv` — Verified cleaned dataset output (19 non-cancelled rows with derived `gross_revenue` and `net_revenue` columns and missing values imputed).

## How to Run the Notebook
```bash
pip install pandas jupyter
jupyter notebook week-1/day-5/analysis_day5.ipynb
```

## Viva Questions & Answers

1. **What is a Pandas DataFrame and how does it differ from a Python list?**  
   A **DataFrame** is a 2D labeled tabular data structure (rows + named, typed columns) built on NumPy arrays for fast vectorized operations, filtering, joins, and grouping. A Python `list` is a 1D sequence without column labels, schema alignment, or built-in vectorized analytics.
2. **How does `.groupby()` work?**  
   It follows the **split–apply–combine** pattern: split the DataFrame into groups by key column(s), apply an aggregation/transformation (`sum`, `mean`, `count`, `agg`) to each group, and combine the results into a new DataFrame/Series.
3. **What is the difference between `.loc` and `.iloc`?**  
   `.loc` selects rows and columns by **labels** (and includes both endpoints in slices). `.iloc` selects strictly by **0-based integer positions** (and excludes the stop index, like standard Python slicing).

## Ready-to-Paste PR Description

```markdown
## Summary
Completed Week 1 Day 5 Python for Data — Pandas Basics tasks.

## Deliverables
- `week-1/day-5/analysis_day5.ipynb`: Jupyter notebook covering CSV loading, `.head()/.info()/.describe()/.value_counts()`, `.loc/.iloc` selection & filtering, missing-value handling, `.groupby()` aggregations, and CSV export
- `week-1/day-5/sales_raw_day5.csv`: Raw dataset extracted from `sample_sales.db` (20 rows)
- `week-1/day-5/sales_cleaned_day5.csv`: Cleaned dataset (19 non-cancelled rows with imputed nulls and revenue columns)
- `week-1/day-5/day5_notes.md`: Setup guide, Viva Q&A, and PR checklist

## Verification
- Verified notebook JSON structure and Python syntax (`ast.parse`) across all code cells.
- Verified `sales_raw_day5.csv` and `sales_cleaned_day5.csv` generation directly from `sample_sales.db` (note: `pandas` is not pre-installed in the local environment, so cell execution outputs are saved once run in Jupyter/Colab).
```
