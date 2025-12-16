USE app_entreprise;

CREATE TABLE IF NOT EXISTS employes (
    id_employes INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    prenom VARCHAR(20),
    nom VARCHAR(20),
    genre ENUM('f', 'm') NOT NULL,
    service VARCHAR(20),
    date_embauche DATE,
    salaire DECIMAL(10, 2)
) ENGINE = INNODB;