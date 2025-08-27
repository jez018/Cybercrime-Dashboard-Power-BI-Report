
select attack_source,
    target_industry,
    count(attack_source) as attack_source_count
from cyber_threat
group by attack_source,
    target_industry
order by attack_source_count desc;

/*
[
  {
    "attack_source": "Unknown",
    "target_industry": "IT",
    "attack_source_count": "149"
  },
  {
    "attack_source": "Insider",
    "target_industry": "Banking",
    "attack_source_count": "126"
  },
  {
    "attack_source": "Insider",
    "target_industry": "Education",
    "attack_source_count": "126"
  },
  {
    "attack_source": "Nation-state",
    "target_industry": "Retail",
    "attack_source_count": "125"
  },
  {
    "attack_source": "Nation-state",
    "target_industry": "Education",
    "attack_source_count": "125"
  },
  {
    "attack_source": "Nation-state",
    "target_industry": "Banking",
    "attack_source_count": "122"
  },
  {
    "attack_source": "Unknown",
    "target_industry": "Healthcare",
    "attack_source_count": "121"
  },
  {
    "attack_source": "Hacker Group",
    "target_industry": "IT",
    "attack_source_count": "111"
  },
  {
    "attack_source": "Nation-state",
    "target_industry": "IT",
    "attack_source_count": "110"
  },
  {
    "attack_source": "Nation-state",
    "target_industry": "Telecommunications",
    "attack_source_count": "110"
  },
  {
    "attack_source": "Insider",
    "target_industry": "IT",
    "attack_source_count": "108"
  },
  {
    "attack_source": "Unknown",
    "target_industry": "Retail",
    "attack_source_count": "108"
  },
  {
    "attack_source": "Unknown",
    "target_industry": "Government",
    "attack_source_count": "106"
  },
  {
    "attack_source": "Hacker Group",
    "target_industry": "Healthcare",
    "attack_source_count": "104"
  },
  {
    "attack_source": "Unknown",
    "target_industry": "Banking",
    "attack_source_count": "103"
  },
  {
    "attack_source": "Insider",
    "target_industry": "Telecommunications",
    "attack_source_count": "103"
  },
  {
    "attack_source": "Insider",
    "target_industry": "Healthcare",
    "attack_source_count": "103"
  },
  {
    "attack_source": "Hacker Group",
    "target_industry": "Government",
    "attack_source_count": "101"
  },
  {
    "attack_source": "Nation-state",
    "target_industry": "Government",
    "attack_source_count": "101"
  },
  {
    "attack_source": "Nation-state",
    "target_industry": "Healthcare",
    "attack_source_count": "101"
  },
  {
    "attack_source": "Hacker Group",
    "target_industry": "Retail",
    "attack_source_count": "99"
  },
  {
    "attack_source": "Hacker Group",
    "target_industry": "Telecommunications",
    "attack_source_count": "97"
  },
  {
    "attack_source": "Insider",
    "target_industry": "Government",
    "attack_source_count": "95"
  },
  {
    "attack_source": "Hacker Group",
    "target_industry": "Banking",
    "attack_source_count": "94"
  },
  {
    "attack_source": "Unknown",
    "target_industry": "Telecommunications",
    "attack_source_count": "93"
  },
  {
    "attack_source": "Insider",
    "target_industry": "Retail",
    "attack_source_count": "91"
  },
  {
    "attack_source": "Unknown",
    "target_industry": "Education",
    "attack_source_count": "88"
  },
  {
    "attack_source": "Hacker Group",
    "target_industry": "Education",
    "attack_source_count": "80"
  }
]
*/