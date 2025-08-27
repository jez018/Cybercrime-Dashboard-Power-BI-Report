## Introduction

Cybersecurity has become a critical concern in the digital age, with organizations and nations facing a growing number of cyber threats. From data breaches and ransomware to nation-state-sponsored attacks, the scale and complexity of these threats are increasing. This project was aimed at analyzing global cybersecurity incidents using SQL-based analytics. By examining a comprehensive dataset, I was able to uncover meaningful insights into attack frequency, financial loss, defense effectiveness, and industry targeting patterns.

## Background

With the ever-increasing reliance on digital infrastructure, cyber attacks are no longer isolated events but part of a wider pattern affecting industries and governments worldwide. The dataset used for this analysis included detailed records of cyber threats categorized by country, industry, attack type, source, and resolution time. Using SQL, I transformed this raw data into actionable intelligence to understand where attacks are happening, how much damage they cause, which industries are most vulnerable, and what defensive strategies work best.

### The questions the SQL queries answered were:

1. Which countries experienced the highest number of cyber attacks?
2. Which countries suffered the highest financial losses?
3. What are the top targeted industries?
4. What are the most popular attack types?
5. Which defense mechanisms were most effective in reducing resolution time?
6. What is the relationship between attack sources and target industries?

---

## Tools I Used

This cybersecurity project leveraged a combination of SQL and data management tools:

* **SQL:** Core language used to query and aggregate threat data.
* **PostgreSQL:** My database engine of choice for executing complex joins, aggregations, and CTEs.
* **Visual Studio Code:** My development environment, where I wrote and tested the SQL queries.
* **CSV Files:** Multiple `.csv` files served as structured inputs, including data on countries, industries, and attack patterns.

---

## The Analysis

### 1. Top Countries with the Highest Number of Cyber Attacks

Using aggregation by `country`, I identified the regions most frequently attacked. The UK, Brazil, and India topped the list.

'''sql
select *
from cyber_threat
limit 10;

select 
    country,
    sum(financial_loss_usd) as total_loss_usd_mil,
    count(attack_type) as frequency_of_attack
from cyber_threat
group by 
    country
order by frequency_of_attack desc; 
'''

---

### 2. Top Countries by Financial Loss

By summing up `financial_loss_usd`, I ranked countries based on total financial damage. The UK and Germany were among the most affected.

'''sql
select 
    country,
    sum(financial_loss_usd) as total_loss_usd_mil,
    count(attack_type) as frequency_of_attack
from cyber_threat
group by 
    country
order by total_loss_usd_mil desc; '''

---

### 3. Top Targeted Industries

Grouping by `target_industry` helped reveal which sectors are attacked the most. IT, Banking, and Healthcare were the top three.

> '''sql
select 
    target_industry,
    count(target_industry) as targeted_industries_count
from cyber_threat
group by target_industry
order by targeted_industries_count desc;
'''

---

### 4. Most Popular Attack Types

By counting `attack_type`, I uncovered that DDoS and Phishing are the most prevalent forms of cyber attacks, followed closely by SQL Injection and Ransomware.

> '''sql 
select 
    attack_type,
    count(attack_type) as attack_type_count
from cyber_threat
group by attack_type
order by attack_type_count desc;'''

---

### 5. Most Effective Defense Mechanisms

I created CTEs to compare `incident_resolution_time` and `defense_mechanism_used`, calculating the average resolution time per defense method. VPNs and AI-based Detection proved the most effective.

> '''sql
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
order by defense_effect desc;'''

---

### 6. Attack Sources by Industry

The analysis showed how different attack sources target different industries. For example, insiders were most common in Banking and Education, while Nation-State attacks heavily targeted Retail and Government sectors.

> '''sql
select attack_source,
    target_industry,
    count(attack_source) as attack_source_count
from cyber_threat
group by attack_source,
    target_industry
order by attack_source_count desc;'''

---

## What I Learned

This project helped me sharpen multiple analytical and technical skills:

* **Advanced SQL Techniques:** Employed multiple CTEs, joins, and aggregations.
* **Data Interpretation:** Learned to extract trends from large, structured data.
* **Cybersecurity Insights:** Gained practical understanding of global attack trends and organizational vulnerabilities.
* **Optimization:** Practiced transforming nested logic into efficient CTE chains.

---

## Conclusions

### **Key Insights**

1. **Geographic Vulnerability:** The UK, Brazil, and India face high attack volumes, while European countries like Germany see substantial financial impact.
2. **Industry Exposure:** IT and Banking are prime targets, highlighting the need for robust security in tech-dependent sectors.
3. **Attack Patterns:** DDoS and Phishing dominate due to their low cost and high disruption.
4. **Defense Strategy:** VPNs and AI-driven solutions notably reduce incident resolution times.
5. **Threat Actors:** The origins of attacks—whether Nation-State, Insider, or Unknown—strongly correlate with specific industry targets.

### **Final Thoughts**

This project significantly advanced my understanding of cyber threat data analytics. By using SQL to dissect complex datasets, I was able to draw actionable conclusions that could inform policy, improve defensive strategies, and predict future attack patterns. This is a solid foundation for continued exploration in cybersecurity intelligence and data science.
