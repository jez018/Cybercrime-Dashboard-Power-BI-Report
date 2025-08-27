 # Cybercrime Power BI Dashboard README  

![Cybercrime Dashboard](images/incident_loss_page.png)
## Overview  
This Power BI report is designed to analyze and visualize **cybercrime trends** using SQL queries sourced from `Cybersecurity.sql`. The report highlights patterns, categories, and regional distributions of cybercrime incidents, enabling stakeholders to better understand threats and take preventive measures.  

The data originates from **SQL queries** executed against the `Cybersecurity.sql` file, which extracts and preprocesses crime-related data before visualization.  

---

## Report Pages and Goals  

### 1. Summary Page 

- **Goal:** Provide a high-level overview of global cybercrime trends.  
- **Content:** Total incidents, year-over-year growth, top categories of crimes.  
- **Achievement:** Offers a quick snapshot of the overall threat landscape.  

### 1. Geographic Analysis Page
![Cybercrime Dashboard](images/incident_loss_page.png) 
  
- **Goal:** Understand where cybercrime incidents are most prevalent.
- **Goal:** Provide a high-level overview of global cybercrime trends. 
- **Content:**Number of Affected Users by country, Attack type counts by country, incident density per country, etc.  
- **Achievement:** Identifies global hotspots for cybercrime activity.  

### 2. Incident Type Analysis Page
![Cybercrime Dashboard](images/defence_mechanism.png)
 
- **Goal:** Categorize cybercrime incidents to see what types are most common and the defence mechanisms.  
- **Content:** Breakdown of defence mechanism used and its effectiveness, phishing, malware, identity theft, incident resolution time and other categories.  
- **Achievement:** Provides clarity on which attack types are growing or declining and the effectiveness of methods used to mitigate them.  

### 3. Victim and Target Insights Page  
![Cybercrime Dashboard](images/financial_loss_impact.png) 
- **Goal:** Analyze who is being targeted the most financialy.  
- **Content:** financial loss per hour by security vulnerability type,financial loss per hour by year, financial loss per resoluton time by defence mechanisms used, etc.  
- **Achievement:** Helps identify; financial loss trend, preffered methods by attackers, how much is being lost hilst trying to resolve the issue, attacks tht costs the most and comparisons between resolution time and financial loss by year.  
 

---

## SQL Integration  

The dashboard is powered by **queries from `Cybersecurity.sql`**, which perform the following tasks:  

1. **Data Extraction** – Pulls raw cybercrime records from source tables.  
2. **Cleaning & Transformation** – Standardizes categories, removes duplicates, and aggregates by year/region/type.  
3. **Aggregation Queries** – Summarizes incidents by country, crime type, and year.  
4. **Export to Power BI** – Outputs cleaned datasets into tables linked directly with Power BI for visualization.  

### Example of some of the SQL Queries  

```sql
with defense_mech_counts as 
(
    select 
        defense_mechanism_used,
        count(defense_mechanism_used) as defense_mechanism_count
    from cyber_threat
    group by defense_mechanism_used
    order by defense_mechanism_used desc
),
incident_resolution_time_counts as (
    select 
        defense_mechanism_used,
        sum(incident_resolution_time) as incident_resolution_time_count
    from cyber_threat
    group by defense_mechanism_used
    order by incident_resolution_time_count desc 
),
defense_resolution_count as (
    select 
        defense_mech_counts.defense_mechanism_used as defense_mechanism_used,
        defense_mechanism_count,
        incident_resolution_time_count
    from defense_mech_counts
    left join incident_resolution_time_counts on defense_mech_counts.defense_mechanism_used = incident_resolution_time_counts.defense_mechanism_used
)

select
    defense_mechanism_used, 
    (incident_resolution_time_count/defense_mechanism_count) as defense_effect 
from 
    defense_resolution_count
order by defense_effect desc;
