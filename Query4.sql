SELECT cl.name1, cl.VAT, cl.address_street, cl.address_city, cl.address_zip
FROM person AS cl
JOIN client
    ON cl.VAT = client.VAT
WHERE NOT EXISTS (
    SELECT 1
    FROM animal
    WHERE animal.VAT = client.VAT
);