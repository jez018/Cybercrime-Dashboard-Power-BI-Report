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

/*
We can see here that to calculate the effectiveness of the defense mechanism in contributing to faster
resolution time by preventing or limiting the scope (since they cant directly stop the attack because they arent the incident response mechanism but can help reduce burden) 
we divide the incident_resolution_time with the defence_mechanism_count.
*/

/*
[
  {
    "defense_mechanism_used": "VPN",
    "defense_effect": 36.86437908496732
  },
  {
    "defense_mechanism_used": "AI-based Detection",
    "defense_effect": 36.61234991423671
  },
  {
    "defense_mechanism_used": "Encryption",
    "defense_effect": 36.589527027027025
  },
  {
    "defense_mechanism_used": "Antivirus",
    "defense_effect": 36.57324840764331
  },
  {
    "defense_mechanism_used": "Firewall",
    "defense_effect": 35.71452991452991
  }
]
*/