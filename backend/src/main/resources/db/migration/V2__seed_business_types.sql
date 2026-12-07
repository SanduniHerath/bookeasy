-- Business types are lookup data, so they are added by a migration rather than through the API.
-- Courts are the MVP. SALON, CLINIC and VEHICLE_SERVICE will be added in later migrations.
INSERT INTO business_types (code, name) VALUES ('COURTS', 'Indoor sports courts');
