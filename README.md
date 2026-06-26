# 💳 Payment Transactions Analysis — SQL Project

A end-to-end SQL analysis of a simulated fintech payment transactions dataset, inspired by real-world payment gateway workflows (similar to Razorpay, PhonePe, Paytm).

---

## 📌 Objective

Analyze payment transaction data to uncover:
- Transaction success/failure trends
- Payment method performance
- Merchant and user spending patterns
- Settlement time efficiency
- Potential fraud signals

---

## 🗂️ Dataset Schema

| Table | Description |
|---|---|
| `transactions` | Core payment records — amount, status, method, timestamps |
| `users` | User profile — name, city, signup date |
| `merchants` | Merchant info — name, category, city |

**Payment Methods:** UPI · CARD · NETBANKING · WALLET  
**Transaction Statuses:** SUCCESS · FAILED · PENDING · REFUNDED

---

## 🔍 Analysis Covered

### Basic
- Transaction volume & count by status
- Payment method breakdown with usage %
- Daily transaction trend

### Intermediate
- Failure rate by payment method (ops/fraud signal)
- Top merchants by successful volume
- Top users by spend
- Average settlement time per payment method

### Advanced (Window Functions)
- Running total of daily transaction volume
- User spend ranking with `RANK()`
- Month-over-month growth using `LAG()`
- Fraud detection — users with repeated failed transactions
- Payment method performance scorecard

---

## 🛠️ Tech Stack

- **SQL** — MySQL / PostgreSQL compatible
- **Concepts Used:** `JOIN`, `GROUP BY`, `HAVING`, `CASE WHEN`, `Window Functions` (`RANK`, `LAG`, `SUM OVER`), `CTEs`, `TIMESTAMPDIFF`, `NULLIF`

---

## 🚀 How to Run

1. Open MySQL Workbench, DBeaver, or any SQL client
2. Run `payment_transactions_analysis.sql` top to bottom
3. Each section is clearly labelled — run independently or all at once

---

## 📊 Key Insights (from sample data)

- **UPI** is the most used payment method (~40% of transactions)
- **WALLET** has the highest failure rate — a potential reliability flag
- **MakeMyTrip** leads in transaction volume among merchants
- Average settlement time is fastest for **UPI** (~24 hrs)
- Fraud signal: Users with 2+ failed transactions flagged for review

---

## 👤 Author

**Md Raza Khan**  
B.Tech Computer Science — NIST University, 2026  
[LinkedIn](https://www.linkedin.com/in/md-raza-khan-b5b72b2a1) · [Portfolio](https://razakhan.vercel.app/)
