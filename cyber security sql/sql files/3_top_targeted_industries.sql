select 
    target_industry,
    count(target_industry) as targeted_industries_count
from cyber_threat
group by target_industry
order by targeted_industries_count desc;

/*
[
  {
    "target_industry": "IT",
    "targeted_industries_count": "478"
  },
  {
    "target_industry": "Banking",
    "targeted_industries_count": "445"
  },
  {
    "target_industry": "Healthcare",
    "targeted_industries_count": "429"
  },
  {
    "target_industry": "Retail",
    "targeted_industries_count": "423"
  },
  {
    "target_industry": "Education",
    "targeted_industries_count": "419"
  },
  {
    "target_industry": "Telecommunications",
    "targeted_industries_count": "403"
  },
  {
    "target_industry": "Government",
    "targeted_industries_count": "403"
  }
]
*/