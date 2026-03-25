# 📌 Credit Card Fraud Detection & Risk Analysis

## 🔍 Problem Statement
Financial institutions face significant challenges in detecting fraudulent transactions due to highly imbalanced data and evolving fraud patterns.

**Project Goals:**
- Identify fraudulent transactions accurately
- Minimize false positives to reduce customer friction
- Provide a monitoring system for real-time risk insights

---

## 📊 Dataset
- **Source:** Credit Card Fraud Detection Dataset 
- **Total Transactions:** 284,807 
- **Fraud Cases:** 492 (~0.17%) 
- Highly imbalanced dataset representing real-world scenarios

---

## 🛠️ Tools & Technologies
- **Python:** Pandas, NumPy, Scikit-learn 
- **SQL:** Analytical queries for pattern detection 
- **Power BI:** Interactive dashboard for fraud monitoring 
- **Machine Learning:** Isolation Forest / XGBoost 

---

## ⚙️ Approach

### 1. Data Understanding & Preprocessing
- Explored transaction distribution and class imbalance 
- Scaled features and ensured data consistency 
- Analyzed fraud vs non-fraud behavioral patterns 

### 2. Exploratory Data Analysis
**Focus Areas:**
- Fraud distribution across transaction amounts 
- Time-based fraud trends 
- Behavioral anomalies in transactions 

### 3. SQL-Based Analysis
**Queries Developed To:**
- Identify fraud rate by transaction category 
- Detect unusual transaction spikes 
- Segment high-risk patterns 

### 4. Machine Learning Model
- **Models:** Isolation Forest / XGBoost 
- **Evaluation Metrics:** Precision, Recall, F1 Score 
- **Business Trade-off:** 
- High recall ensures fraud detection 
- High precision reduces false alerts 

---

## 📈 Key Insights
- Fraud transactions are extremely rare (~0.17%) but high impact 
- High-value transactions are not always fraudulent 
- Fraud tends to occur in specific time patterns, not uniformly 
- Behavioral patterns are stronger indicators than transaction value 

---

## 📊 Power BI Dashboard Features
- Fraud Overview (Total, Fraud Count, Fraud %) 
- Fraud Trends by Time 
- Fraud Distribution by Amount Category 
- High-Risk Transaction Monitoring 
- Interactive Filters (Amount Category, Time) 

---

## 💼 Business Impact
- Helps financial institutions proactively detect fraud 
- Reduces false positives → improves customer experience 
- Enables real-time monitoring for risk teams 
- Supports data-driven fraud prevention strategies 

---

## 🚀 Future Enhancements
- Deploy model using Streamlit for real-time predictions 
- Integrate real-time streaming data 
- Enhance model with deep learning techniques 
- Build automated alerting system 

---
