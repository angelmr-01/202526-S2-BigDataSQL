-- postgres/init.sql
-- Se ejecuta solo la primera vez que se inicializa el volumen de Postgres.

-- Definimos el tipo enumerado para la tarifa
CREATE TYPE tariff_enum AS ENUM ('Std', 'ToU');

CREATE TABLE households (
    household_id VARCHAR(50) PRIMARY KEY,
    tariff_type tariff_enum,
    acorn_category VARCHAR(50),
    acorn_grouped VARCHAR(50),
    file VARCHAR(50)
);

COPY households(household_id, tariff_type, acorn_category, acorn_grouped, file)
FROM '/data_import/informations_households.csv'
DELIMITER ','
CSV HEADER;