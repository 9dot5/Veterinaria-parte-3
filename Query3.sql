SELECT animal.name1, client.name1, animal.species_name, animal.age
FROM animal
JOIN consult
    ON animal.name1 = consult.name1
    AND animal.VAT = consult.VAT_owner
JOIN person AS client
    ON animal.VAT = client.VAT
WHERE consult.peso > 30
  AND consult.date_timestamp = (
      SELECT MAX(c2.date_timestamp)
      FROM consult AS c2
      WHERE c2.name1 = consult.name1
        AND c2.VAT_owner = consult.VAT_owner
  );