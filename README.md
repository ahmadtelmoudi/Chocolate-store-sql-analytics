# 🍫 Chocolate Store Analytics: Advanced SQL Financial & Customer Intelligence

## 📌 Project Overview
This project delivers a comprehensive, production-grade business intelligence and data engineering deep-dive into a high-volume chocolate retail database (1,000,000 transactions across 2023 and 2024). Utilizing advanced PostgreSQL window functions, Common Table Expressions (CTEs), and statistical percentiles, this analytical framework answers critical executive questions regarding financial sustainability, lifecycle customer behaviors, retention barriers, and product inventory optimization.

The complete analytical scope is driven by 4 modular, highly optimized SQL scripts designed to run dynamically within **VS Code** and **DBeaver**.

---

## 🎯 Executive Business Questions Answered
1. **Customer Value Distribution:** How is aggregate revenue distributed across customer value percentiles, and how can we optimize marketing spend per tier?
2. **Cohort Lifecycle Analysis:** How do distinct customer generations behave monthly from their initial acquisition point, and what does the Average Revenue Per Active User (ARPU) indicate?
3. **Recency-Based Churn Risk:** What percentage of our historical cohorts have officially lapsed or remained active using a strict 6-month transaction recency window?
4. **Macro Financial Growth & ABC Matrix:** What are our Month-over-Month (MoM) growth rates, moving averages, and which core products (80/20 rule) are driving 70% of the store's total net profit?

---

## 🛠️ Technical Architecture & Environment
* **Database Engine:** PostgreSQL (Structured Relational Schema)
* **Development IDE:** Visual Studio Code & DBeaver Enterprise Workspace
* **Core SQL Frameworks:** Window Functions (`LAG`, `SUM() OVER`, `ROW_NUMBER`), Continuous Percentiles (`PERCENTILE_CONT`), Complex Date Wrangling (`INTERVAL`, `TO_CHAR`), Multi-tier Layered CTE Chains.

---

## 📊 Analytical Deep-Dive & Modular Framework

### 1. Customer Segmentation via LTV Percentiles
This module aggregates individual transaction parameters to establish a customer's **Customer Lifetime Value (LTV)**. It applies statistical boundaries at the 25th and 75th percentiles to isolate value classes without hardcoded bias.

* **💻 Executable Script:** 

[`1_customer_segmentation.sql`](./Scripts/1_customer_segmentation.sql)
* **📊 Visual Output Reference:**

![Customer Segmentation](./images/Customer_segmentation_chart.png)
#### 📈 Key Findings & Metric Benchmarks:
* **High-Value Tiers (Top 25%):** Represents 12,500 VIP customers driving an elite average lifetime value of **$686.63** per customer, contributing heavily to total profits.
* **Mid-Value Tiers (50% Core):** Represents 25,001 stable performers with an average LTV of **$503.42**.
* **Low-Value Tiers (Bottom 25%):** Accounts for 12,499 customers with a restricted baseline LTV of **$345.40**.
* **Demographic Insight:** The average customer age across all segments remains strictly homogenous at ~44.0 years, signaling that product preference rather than age determines purchasing volumes.

#### 💡 Strategic Business Actions:
* **VIP Protection Program:** Deploy dedicated premium membership benefits to the 12,500 High-Value customers. In a luxury chocolate sector, a 1% churn in this category drastically deflates the gross margin.
* **Value-Up Cross-Selling:** Target the Mid-Value tier (25,011 users) with volume-discount bundles (e.g., premium corporate chocolate sets) to shift them over the $596.37 (75th percentile) boundary line.

---

### 2. Customer Cohort & Monthly Retention Tracking
This framework establishes a dynamic time-series tracker. It maps each customer to their "Birth Month" (first transaction date) and tracks their purchasing longevity over subsequent cycles using a generated `cohort_index`.

* **💻 Executable Script:** 

[`2_cohort_analysis.sql`](./Scripts/2_cohort_analysis.sql)
* **📊 Visual Output Reference:**

![Cohort Retention Heatmap](./images/Cohort_retention_heatmap.png)

#### 📈 Key Findings & Metric Benchmarks:
* **Baseline Cohort Acquisition:** Cohort volumes are highly dense, averaging ~40,000 orders monthly throughout the 24-month horizon.
* **Average Revenue Per Active User (ARPU):** While aggregate monthly transaction volumes remain structurally sound, individual active user spend shows a subtle contraction during post-holiday periods (e.g., February cycles).
* **Operational Stability:** The operational pipeline processes high-concurrency order distributions seamlessly, proving the database's indexed integrity.

#### 💡 Strategic Business Actions:
* **Intervene at Critical Lifecycle Drops:** Identify months with lower purchasing behavior to introduce targeted seasonal marketing promotions, preventing customer inactivity early in the lifecycle.
* **Predictive Re-engagement:** Use ARPU variances to automate promotional email flows when a cohort's average spend dips below defined corporate thresholds.

---

### 3. Customer Churn & Recency Analysis
A strict compliance query utilizing window ranking and date mathematics. This module isolates each customer's absolute last purchase date and flags them as **'Churned'** if no transaction occurred within 6 Months relative to the dataset's maximum date window.

* **💻 Executable Script:** 

[`3_retention_churn_analysis.sql`](./Scripts/3_retention_churn_analysis.sql)
* **📊 Visual Output Reference:**

![Customer Lifecycle Status](./images/Retention_churn_percentage_chart.png)

#### 📈 Key Findings & Metric Benchmarks:
* **High Transaction Frequency:** The chocolate customer base displays exceptionally high behavioral momentum. Over 56% of all historical accounts recorded verified purchases within the final quarter (Q4 2024), demonstrating intense customer engagement.
* **Preemptive Churn Triggers:** Customers entering a dormant state (>180 days without orders) represent an isolated, high-risk group that joined predominantly in early 2023.

#### 💡 Strategic Business Actions:
* **Automated Win-Back Playbooks:** Do not waste marketing capital on low-value lapsed accounts. Filter the churn query to target users with a historical `total_revenue_ltv > $596.37` for high-ROI win-back advertising campaigns.
* **Real-time Account Health Scoring:** Implement this script as an active data pipeline to trigger instant push notifications or promotional SMS alerts the moment a user hits 120 days of continuous inactivity.

---

### 4. Executive Financial Intelligence & ABC Product Matrix
The pinnacle executive dashboard script split into two high-level modules: 
1. **Time-Series Macro Analysis:** Computes Month-over-Month (MoM) revenue growth rates and applies a 3-month rolling moving average (`ROWS BETWEEN 2 PRECEDING AND CURRENT ROW`) to smooth seasonality.
2. **ABC Product Inventory Classification:** Applies the **Pareto Principle** (80/20 rule) to categorize all 202 items based on running cumulative profit contribution shares.

* **💻 Executable Script:** 

[`4_executive_intelligence_dash.sql`](./Scripts/4_executive_intelligence_dash.sql)

* **📊 Visual Output Reference:**

![Executive Financial Trends](./images/Executive_financial_trend.png)

#### 📈 Key Findings & Metric Benchmarks:
* **Macro Stability:** Monthly store revenue is highly resilient, consistently fluctuating in a secure bracket between **$968K** and **$1.09M** per month.
* **Month Growth Corrections:** February performance registers a standard structural drop (~11.5%) due to calendar limitations, which highlights how fast it corrects in March with a sharp bounce-back of **+11.94%** in gross revenue.
* **ABC Classification Thresholds:**
  * **Class A (Core Profit Drivers):** Top items generating up to 70% of cumulative store profit.
  * **Class B (Stable Performers):** Mid-tier items generating the next 20% (70% to 90%).
  * **Class C (Tail Items):** Low-margin or slow-moving items generating the final 10% of net profits.

#### 💡 Strategic Business Actions:
* **Supply Chain Optimization:** Ensure **Class A** products never face out-of-stock scenarios. Their shelf availability must be prioritized at 100% efficiency since they represent the financial foundation of the company.
* **Class C Streamlining / Rationalization:** Review products under **Class C**. If a chocolate product has low profit margins and a low turnover rate, it should either be repackaged or completely discontinued to free up warehouse capacity.

---

## 🚀 Strategic Consolidated Recommendations

1. **Institutionalize the VIP Loyalty Framework:** Concentrate retention budgets on safeguarding the 25% top-tier customers who generate a disproportionate amount of business revenue.
2. **Deploy Predictive Warehouse Alerts:** Tie the **ABC Product Inventory Matrix** directly into supply chain protocols to automate raw material acquisitions for Class A brands.
3. **Execute Value-Tiered Win-Back Campaigns:** Transition from broad marketing spend to automated, targeted SQL-driven win-back plays focused solely on high-value dormant profiles.

---
---
---
---
**Data Engineering & Analytical Insights by Ahmad Telmoudi | Charts Powered by Gemini AI**