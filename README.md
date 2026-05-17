# Activity 03 — Querying Data with SELECT

> **🛠️ Stack for this lesson** — SQLite via DB Browser for SQLite. (No Docker for this one.)
> 📥 Template: [/learn/w4/template/activity-03-querying-data-with-select](/learn/w4/template/activity-03-querying-data-with-select)

A two-table e-commerce dataset (20 customers, 50 orders) for practising INNER and LEFT JOINs, multi-condition filters, and aggregation. The 7 working queries cover the patterns; you write 3 new queries against real-feeling data.

**Time:** ~45 minutes · **Concept:** Concept 03 — Querying Data with SELECT

---

## What You'll Build

| # | TODO | Where |
|---|------|-------|
| 1 | Return every order over $100 with status `'completed'` plus the customer's name; order by amount descending. | `sqlite/queries.sql` |
| 2 | One row per customer with their order count — *include customers with zero orders*. | `sqlite/queries.sql` |
| 3 | Top 5 customers by total spend on completed orders, with name, email, and total. | `sqlite/queries.sql` |

## Run It

1. Install [DB Browser for SQLite](https://sqlitebrowser.org/) if you don't have it.
2. **File → New Database** → save as `ecommerce.db`.
3. **Execute SQL** tab → run `sqlite/schema.sql`, then `sample-data.sql`.
4. Open `sqlite/queries.sql`. Run queries 1–7 to see the patterns. Then write your TODOs at the bottom.

## Verify

- [ ] Working queries 1–7 all return rows without errors.
- [ ] TODO 1 results all have `amount > 100` and `status = 'completed'`, sorted descending by amount.
- [ ] TODO 2 returns exactly 20 rows (one per customer); customers with 0 orders show `0`, not NULL.
- [ ] TODO 3 returns 5 rows, all sums computed only over `status='completed'` orders.

## Stretch

- Find customers with **no** orders at all.
- Compute the average order value per customer.
- Build a monthly revenue report (group by year+month of `order_date`).

## 🪞 Reflect on Your Work

Answer in 2-3 sentences each, in this README under your TODO commits. Your tutor reads these as part of grading.

1. **What did you learn that you didn't know before?** Pick the most surprising thing — when Left join matters, why `COUNT(o.id)` differs from `COUNT(*)`, or how `GROUP BY` interacts with non-aggregated columns.
2. **How did you collaborate with AI?** If you used Claude / ChatGPT / Cursor / Copilot, what part of the work did *you* contribute — the prompt, the verification, the design decision, the bug-fix? If you didn't use AI, what was hardest to figure out alone?
3. **How do you know your code works?** Describe one specific thing you did to confirm — a row count, a manual spot-check against the seed data, a screenshot of the result.

### My Reflections

**1. What did you learn that you didn't know before?**
 I learned that LEFT JOIN is essential for including customers with zero orders, and that COUNT(o.id) returns 0 for NULL matches while COUNT(*) would count the row itself. I also learned how GROUP BY requires all non-aggregated columns to be in the GROUP BY clause.

**2. How did you collaborate with AI?**
 I used AI to write the SQL queries for the TODOs, but I contributed by running them in DB Browser for SQLite to verify they worked correctly. I checked the row counts and data to ensure the queries met the verification requirements before finalizing them.

**3. How do you know your code works?**
 I verified the queries by running them in DB Browser for SQLite and checking that the results matched the expected output from the verification checklist.

> AI is a great collaborator. Owning your thinking, verifying the output, and explaining your design choices is what *learning* looks like in this course.

## Submit

When the Verify checklist is green, head to **[/learn/w4/certification](/learn/w4/certification)** and submit your `queries.sql` link.

<!-- claude-template-fix: readme-v3 -->
