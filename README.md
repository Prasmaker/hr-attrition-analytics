# IBM HR Attrition Analytics

Analysis of employee attrition using the IBM HR Analytics dataset.  
Tools used: **SQL Server** | **Power BI**

---

## Dashboard Preview
![HR Attrition Dashboard](dashboard-preview.png)

---

## Key Insights

### 1. Sales Roles Drive the Highest Attrition
- The Sales department has the highest attrition rate at **20.6%**
- Sales Representatives specifically show an attrition rate as high as **39.8%**

### 2. Overtime is a Strong Attrition Predictor
- Employees working overtime had an attrition rate of **30%**
- Employees not working overtime had a significantly lower rate of **10%**

### 3. Marital Status Matters
- Single employees showed the highest attrition at **25.5%**
- Divorced employees at **12%** and Married employees at **10%** were comparatively stable

### 4. Lower Income Correlates with Higher Attrition
- Employees who left earned an average of **$4,787/month**
- Employees who stayed earned an average of **$6,832/month**

### 5. Younger Employees Leave More
- Attrition spiked at **27%** for employees under 30
- Rates dropped steadily across older age groups: 13% (30–40), 12% (41–50), 10% (50+)

### 6. Tenure Strongly Predicts Attrition
- Nearly **30%** of employees with 0–2 years at the company had left
- Attrition declined consistently as tenure increased

### 7. At-Risk Employee Flagging
- Using Overtime, Job Satisfaction, and Years at Company as risk factors,
  **39 employees** were flagged as high attrition risk

---

## SQL Queries
All analysis queries are available in [`HR_AnalyticsProject.sql`](HR_AnalyticsProject.sql)

---

## Dashboard
Full dashboard export available in [`HRAttritionDashboard.pdf`](HRAttritionDashboard.pdf)
