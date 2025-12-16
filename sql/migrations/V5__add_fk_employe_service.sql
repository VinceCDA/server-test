USE app_entreprise;
#ALTER TABLE employes DROP COLUMN service;
ALTER TABLE employes ADD id_services INT NOT NULL DEFAULT 0;