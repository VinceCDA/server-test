UPDATE employes
SET
    id_services = (
        SELECT id_services
        FROM services
        WHERE
            employes.service = services.label
    );

ALTER TABLE employes
ADD CONSTRAINT id_services FOREIGN KEY (id_services) REFERENCES services (id_services);