CREATE TABLE vehicule (
    id_vehicule INT NOT NULL AUTO_INCREMENT,
    marque VARCHAR(30) NOT NULL,
    modele VARCHAR(30) NOT NULL,
    couleur VARCHAR(30) NOT NULL,
    immatriculation VARCHAR(9) NOT NULL,
    PRIMARY KEY (id_vehicule)
) ENGINE = InnoDB DEFAULT CHARSET = latin1;

CREATE TABLE conducteur (
    id_conducteur INT NOT NULL AUTO_INCREMENT,
    prenom VARCHAR(30) NOT NULL,
    nom VARCHAR(30) NOT NULL,
    PRIMARY KEY (id_conducteur)
) ENGINE = InnoDB DEFAULT CHARSET = latin1;

CREATE TABLE vehicule_conducteur (
    id_vehicule_conducteur INT NOT NULL AUTO_INCREMENT,
    id_vehicule INT NOT NULL,
    id_conducteur INT NOT NULL,
    PRIMARY KEY (id_vehicule_conducteur),
    FOREIGN KEY (id_vehicule) REFERENCES vehicule (id_vehicule),
    FOREIGN KEY (id_conducteur) REFERENCES conducteur (id_conducteur)
) ENGINE = InnoDB DEFAULT CHARSET = latin1;