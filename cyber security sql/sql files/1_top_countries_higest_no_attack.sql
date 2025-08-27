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

/*
[
  {
    "country": "UK",
    "total_loss_usd_mil": 16502.98999999999,
    "frequency_of_attack": "321"
  },
  {
    "country": "Brazil",
    "total_loss_usd_mil": 15782.62000000001,
    "frequency_of_attack": "310"
  },
  {
    "country": "India",
    "total_loss_usd_mil": 14566.119999999997,
    "frequency_of_attack": "308"
  },
  {
    "country": "France",
    "total_loss_usd_mil": 14972.280000000019,
    "frequency_of_attack": "305"
  },
  {
    "country": "Japan",
    "total_loss_usd_mil": 15197.34000000001,
    "frequency_of_attack": "305"
  },
  {
    "country": "Australia",
    "total_loss_usd_mil": 15402.999999999996,
    "frequency_of_attack": "297"
  },
  {
    "country": "Russia",
    "total_loss_usd_mil": 14734.73,
    "frequency_of_attack": "295"
  },
  {
    "country": "Germany",
    "total_loss_usd_mil": 15793.240000000002,
    "frequency_of_attack": "291"
  },
  {
    "country": "USA",
    "total_loss_usd_mil": 14812.12,
    "frequency_of_attack": "287"
  },
  {
    "country": "China",
    "total_loss_usd_mil": 13714.469999999988,
    "frequency_of_attack": "281"
  }
]
*/  

