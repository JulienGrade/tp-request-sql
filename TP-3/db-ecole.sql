CREATE TABLE classe (
                        id INT AUTO_INCREMENT PRIMARY KEY,
                        libelle VARCHAR(50) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE eleve (
                       id INT AUTO_INCREMENT PRIMARY KEY,
                       nom VARCHAR(100) NOT NULL,
                       date_naissance DATE,
                       id_classe INT,
                       FOREIGN KEY (id_classe) REFERENCES classe(id),
                       INDEX(id_classe)
) ENGINE=InnoDB;

CREATE TABLE matiere (
                         id INT AUTO_INCREMENT PRIMARY KEY,
                         nom VARCHAR(80) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE note (
                      id INT AUTO_INCREMENT PRIMARY KEY,
                      id_eleve INT NOT NULL,
                      id_matiere INT NOT NULL,
                      valeur DECIMAL(4,2) NOT NULL CHECK (valeur BETWEEN 0 AND 20),
                      date_eval DATE NOT NULL,
                      FOREIGN KEY (id_eleve) REFERENCES eleve(id),
                      FOREIGN KEY (id_matiere) REFERENCES matiere(id),
                      INDEX(id_eleve), INDEX(id_matiere)
) ENGINE=InnoDB;

INSERT INTO classe (libelle) VALUES ('3A'),('3B');

INSERT INTO eleve (nom,date_naissance,id_classe) VALUES
                                                     ('Alice','2012-05-10',1),('Bilal','2011-11-03',1),
                                                     ('Chloé','2012-01-22',2),('Diego','2011-07-30',2);

INSERT INTO matiere (nom) VALUES ('Maths'),('Français'),('Histoire');

INSERT INTO note (id_eleve,id_matiere,valeur,date_eval) VALUES
                                                            (1,1,15.5,'2025-02-01'),(1,2,13.0,'2025-02-10'),(1,3,12.0,'2025-03-05'),
                                                            (2,1,9.5,'2025-02-01'),(2,2,11.0,'2025-02-10'),
                                                            (3,1,17.0,'2025-02-01'),(3,3,14.0,'2025-03-05'),
                                                            (4,2,8.5,'2025-02-10'),(4,1,10.0,'2025-02-01');
