-- query 1 --
CREATE INDEX person_name
ON person(name1);

CREATE INDEX vet_consult
ON consult(VAT_vet);

-- query 2 --
CREATE INDEX unit_value
ON indicators(name1, reference_value);

-- first update --
UPDATE person
SET address_street = 'Rua dos cantores', address_city = 'Beja'
WHERE name1 = 'John Smith';

-- views --
CREATE OR REPLACE VIEW dim_date AS
SELECT DISTINCT
    date_timestamp AS data_time,
    DAY(date_timestamp) AS consult_date,
    MONTH(date_timestamp) AS consult_month,
    YEAR(date_timestamp) AS consult_year
FROM consult;

CREATE OR REPLACE VIEW dim_animal AS
SELECT name1 AS animal_name, VAT AS animal_vat, species_name AS species, age
FROM animal;

CREATE OR REPLACE VIEW facts_concults AS
SELECT
    c.name1 AS name,
    c.VAT_owner AS vat,
    c.date_timestamp AS data_time,
    COUNT(DISTINCT p.num) AS num_procedures,
    COUNT(DISTINCT pr.name_med, pr.lab, pr.dosage) AS num_medications
FROM consult AS c
LEFT JOIN performed AS p
    ON c.name1 = p.name1
    AND c.VAT_owner = p.VAT_owner
    AND c.date_timestamp = p.date_timestamp
LEFT JOIN prescription AS pr
    ON c.name1 = pr.name1
    AND c.VAT_owner = pr.VAT_owner
    AND c.date_timestamp = pr.date_timestamp
GROUP BY c.name1, c.VAT_owner, c.date_timestamp;
