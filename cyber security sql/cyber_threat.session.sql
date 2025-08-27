CREATE TABLE cyber_threat
(
    country TEXT,
    year TEXT,
    attack_type TEXT,
    target_industry TEXT,
    financial_loss_usd FLOAT,
    number_of_affected_users INTEGER,
    attack_source TEXT,
    security_vulnerability_type TEXT,
    defense_mechanism_used TEXT,
    incident_resolution_time FLOAT
);

SELECT *
FROM cyber_threat
LIMIT 10;