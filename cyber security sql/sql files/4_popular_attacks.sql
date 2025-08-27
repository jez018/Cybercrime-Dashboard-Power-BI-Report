select 
    attack_type,
    count(attack_type) as attack_type_count
from cyber_threat
group by attack_type
order by attack_type_count desc;

/*
[
  {
    "attack_type": "DDoS",
    "attack_type_count": "531"
  },
  {
    "attack_type": "Phishing",
    "attack_type_count": "529"
  },
  {
    "attack_type": "SQL Injection",
    "attack_type_count": "503"
  },
  {
    "attack_type": "Ransomware",
    "attack_type_count": "493"
  },
  {
    "attack_type": "Malware",
    "attack_type_count": "485"
  },
  {
    "attack_type": "Man-in-the-Middle",
    "attack_type_count": "459"
  }
]
*/