# 🎁 Giftora — E-Commerce Customer Behaviour & Purchase Journey Analysis

![SQL](https://shields.io)
![Power BI](https://shields.io)
![Python](https://shields.io)

## 📌 Business Context & Problem Statement
**Giftora** is an Indian direct-to-consumer (D2C) online gifting platform offering curated hampers, personalized gifts, flowers, and celebration boxes. Despite healthy top-of-funnel traffic, the product and growth teams needed visibility into where shoppers drop off during the purchase journey, which acquisition channels drive high-intent buyers, and how post-purchase operations impact repeat retention.

### 🎯 Core Business Questions Answered
1. How many visitors actually make a purchase?
2. At which stage of the funnel do customers leave?
3. Which traffic sources bring more purchasing customers?
4. Which products and gift categories perform best?
5. How much gross and net revenue does the business generate?
6. Do customers return and purchase again?
7. Are payment failures or refunds affecting the customer experience?
8. What improvements should the product team prioritise?

---

## 🗂️ Dataset & Relational Schema (9 Tables)
The analysis spans **30,000 customers**, **80,000 sessions**, **369,051 clickstream events**, **16,196 orders**, **39,879 payment attempts**, and **825 refunds** modeled into a clean **Star Schema**:

* **`customers`** — Customer profiles and signup details (`30,000` rows)
* **`sessions`** — Session-level traffic sources and timestamps (`80,000` rows)
* **`events`** — Granular funnel clickstream (`session_start` → `view_product` → `add_to_cart` → `begin_checkout` → `purchase`) (`369,051` rows)
* **`orders` & `order_items`** — Order totals, discounts, and SKU-level quantities (`16,196` orders)
* **`products`** — Catalog across 7 gifting categories (`Flowers and Add-ons`, `Anniversary Gifts`, `Personalised Gifts`, `Corporate Gifts`, `Gourmet Hampers`, `Wellness Kits`, `Birthday Hampers`)
* **`payment_attempts`** — Gateway logs across UPI, Credit Card, Debit Card, Net Banking, and Wallets (`39,879` rows)
* **`refunds` & `product_reviews`** — Post-purchase refund reasons (`825` rows) and 1–5 star ratings (`4,682` rows)

---

## 📊 Power BI Dashboard Overview

### Page 1: Executive Revenue & Product Performance
Tracks **₹5.65 Cr Gross Revenue**, **₹5.43 Cr Net Revenue**, **₹3,491 AOV**, monthly festive seasonality (peaking in October–November), top gift categories, and repeat vs. one-time buyer revenue splits.

![Page 1 — Executive Overview](images/page1_executive_overview.png)

### Page 2: Purchase Funnel & Acquisition Analysis
Visualizes the end-to-end conversion funnel (**20.25% session conversion**), isolates the **40.40% cart abandonment** and **45.40% checkout drop-off** leaks, and compares channel efficiency across Organic, Social Media, Paid Search, Direct, Email, and Referral.

![Page 2 — Funnel & Acquisition](images/page2_funnel_acquisition.png)

### Page 3: Payments, Refunds & Operations
Diagnoses the **59.39% payment gateway failure rate** across payment methods, breaks down **₹22.16L in refund leakage** by root cause, tracks monthly refund spikes, and monitors category-level customer ratings (**4.02 ★** average).

![Page 3 — Payments & Operations](images/page3_payments_operations.png)

---

## 🔍 Key Analytical Insights

| Metric / Area | Key Finding | Business Implication |
| :--- | :--- | :--- |
| **Conversion Rate** | **20.25%** session conversion (`16,196` orders / `80,000` sessions) and **44.77%** visitor conversion. | Strong product-market fit once shoppers engage, but major leaks occur mid-funnel. |
| **Funnel Leaks** | **40.40%** drop-off between `add_to_cart` and `begin_checkout`; **45.40%** drop-off at checkout. | Hidden shipping fees, delivery date uncertainty, and checkout friction stall high-intent carts. |
| **Channel Performance** | **Organic** drives the highest order volume (`3,723` orders), while **Email** converts highest (**20.68%**). | Email retention campaigns outperform paid acquisition in conversion efficiency. |
| **Category Leaders** | **Flowers and Add-ons** leads revenue (**₹1.15 Cr** across `3,946` units), followed by **Anniversary Gifts** (**₹93.16L**). | High-margin add-ons and celebration hampers anchor platform GMV. |
| **Repeat Retention** | **24.76%** of buyers place 2+ orders, generating **₹7,689 LTV** (**2.2x** the **₹3,483 LTV** of one-time buyers). | Turning one-time occasion shoppers into repeat buyers is the highest-leverage growth driver. |
| **Payment Crisis** | **59.39%** payment failure rate (`23,683` failed attempts out of `39,879`), averaging **2.46 attempts per order**. | Uniform failure rates across UPI, Cards, and Net Banking point to gateway routing timeouts. |
| **Refund Leakage** | **76.12%** of refunds (`₹16.92L` of `₹22.16L`) stem from *Damaged Product* (`26.67%`), *Late Delivery* (`24.85%`), and *Wrong Item* (`24.61%`). | Three-quarters of refund losses are preventable fulfillment and packaging issues. |

---

## 🚀 Prioritized Product & Growth Roadmap

| Priority | Initiative | Data Evidence | Recommended Action | Projected Impact |
| :--- | :--- | :--- | :--- | :--- |
| **P1 (Critical)** | **Smart Payment Routing & Retry UX** | **59.39%** payment failure rate (`23,683` failed attempts). | Implement dynamic gateway routing, UPI intent auto-fallback, and one-click retry modals on failed transactions. | Cutting failure rates by 50% could recover **~3,500+ orders** (**~₹1.22 Cr** GMV). |
| **P2 (High)** | **Cart-to-Checkout Friction Removal** | **40.40%** cart abandonment (`20,106` lost sessions). | Display pincode delivery timelines & shipping fees upfront on product pages; enable guest checkout & WhatsApp cart nudges. | A 10% lift in cart progression adds **~2,000+ checkouts**. |
| **P3 (High)** | **Fulfillment & Packaging QA** | **76.12%** of refunds are damaged, late, or wrong items. | Upgrade fragile hamper packaging, enforce pre-dispatch barcode scan checks, and tighten courier SLAs for occasion dates. | Reduces preventable refund leakage (**₹16.92L** addressable pool). |
| **P4 (Medium)** | **Occasion Reminder Retention Engine** | Repeat buyers spend **2.2x more** (`₹7,689` vs. `₹3,483` LTV). | Capture recipient birthday/anniversary dates at checkout and trigger automated Email/WhatsApp reminders. | Converting 5% of one-time buyers adds **₹20L+** in net revenue. |

---

## 📁 Repository Structure

```text
Giftora-Ecommerce-Funnel-Analysis/
├── README.md                         # Project documentation & executive summary
├── Giftora_Dashboard.pbix            # Interactive 3-page Power BI report
├── sql/
│   └── giftora_analysis.sql          # Complete MySQL analysis script (Q1–Q8)
└── images/
    ├── page1_executive_overview.png  # Dashboard Page 1 screenshot
    ├── page2_funnel_acquisition.png  # Dashboard Page 2 screenshot
    └── page3_payments_operations.png # Dashboard Page 3 screenshot
```

---

## 🛠️ How to Reproduce
1. **SQL Analysis:** Import the 9 CSV tables into MySQL (`CREATE DATABASE giftora;`) and execute `sql/giftora_analysis.sql` to reproduce all funnel, cohort, and operational metrics.
2. **Power BI Dashboard:** Open `Giftora_Dashboard.pbix` in Power BI Desktop to explore interactive slicers across date ranges, gift categories, traffic channels, payment methods, and refund reasons.
