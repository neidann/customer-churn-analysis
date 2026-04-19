# 📊 Customer Churn Analysis

🚀 *A data analysis project focused on identifying the key drivers of customer churn and providing actionable strategies to improve retention.*

---

## 📌 Overview

Customer churn is a major challenge for businesses, directly impacting revenue and growth.  
In this project, I analyzed customer behavior data to uncover patterns that explain **why customers leave** and how businesses can proactively reduce churn.

The analysis combines **SQL for data exploration** and **Power BI for visualization**, with a strong focus on turning data into **business insights**.

---

## 🎯 Business Problem

> **What factors influence customer churn, and how can the business reduce it?**

The goal is to:
- Identify high-risk customers  
- Understand behavioral patterns leading to churn  
- Provide actionable recommendations  

---

## 🛠️ Tools & Technologies

- **SQL** → Data cleaning & exploratory analysis  
- **Power BI** → Dashboard & visualization  
- **DAX** → Calculated measures & segmentation  

---

## 📂 Dataset

The dataset contains approximately **50,000 customer records**, including:

- Demographics (Age, Gender, Country)  
- Engagement metrics (Login Frequency, Session Duration, Pages per Session)  
- Transaction behavior (Purchases, Order Value)  
- Activity indicators (Cart Abandonment, Email Engagement)  
- Target variable: **Churned (1 = churned, 0 = retained)**  

> ⚠️ The dataset is not included in this repository due to size and privacy considerations.

---

## 📊 Dashboard

![Customer Churn Dashboard](dashboard/churn_dashboard.png)

---

## 🔍 Key Insights

### 🔥 1. Engagement is the strongest predictor of churn
- Low-engagement customers have a churn rate of **41.57%**
- Highly engaged users churn at only **20.64%**

👉 Customers with low engagement are **more than twice as likely to churn**

---

### 📉 2. Churned customers show consistently lower activity
Compared to retained users, churned customers:
- Log in less frequently  
- Spend less time per session  
- View fewer pages  

👉 Declining engagement is a clear early warning sign.

---

### ⏳ 3. Inactivity increases churn risk
Customers who interact less frequently with the platform are significantly more likely to churn, highlighting the importance of **recency-based monitoring**.

---

## 🎯 Recommendations

Based on the analysis:

### 1. Target low-engagement customers
- Identify users with low login frequency  
- Launch re-engagement campaigns (emails, push notifications)

---

### 2. Improve user engagement
- Personalize content and recommendations  
- Enhance user experience to increase session duration  

---

### 3. Monitor early churn signals
- Track engagement metrics continuously  
- Flag at-risk users before churn occurs  

---

## 📄 Project Report

📑 A detailed report with methodology, analysis, and insights:

👉 [View Full Report](report/customer_churn_report.pdf)

---

## 📁 Repository Structure
