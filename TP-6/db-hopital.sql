CREATE TABLE medecin (
                         id INT AUTO_INCREMENT PRIMARY KEY,
                         nom VARCHAR(100) NOT NULL,
                         specialite VARCHAR(80) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE patient (
                         id INT AUTO_INCREMENT PRIMARY KEY,
                         nom VARCHAR(100) NOT NULL,
                         date_naissance DATE NOT NULL
) ENGINE=InnoDB;

CREATE TABLE rendezvous (
                            id INT AUTO_INCREMENT PRIMARY KEY,
                            id_medecin INT NOT NULL,
                            id_patient INT NOT NULL,
                            date_heure DATETIME NOT NULL,
                            motif VARCHAR(200),
                            FOREIGN KEY (id_medecin) REFERENCES medecin(id),
                            FOREIGN KEY (id_patient) REFERENCES patient(id),
                            INDEX(id_medecin), INDEX(id_patient), INDEX(date_heure)
) ENGINE=InnoDB;

CREATE TABLE ordonnance (
                            id INT AUTO_INCREMENT PRIMARY KEY,
                            id_rdv INT NOT NULL,
                            date_delivrance DATE NOT NULL,
                            commentaire VARCHAR(255),
                            FOREIGN KEY (id_rdv) REFERENCES rendezvous(id),
                            INDEX(id_rdv)
) ENGINE=InnoDB;

INSERT INTO medecin (nom,specialite) VALUES
                                         ('Dr Martin','Cardiologie'),('Dr Dubois','Dermatologie'),
                                         ('Dr Leroy','Pédiatrie');

INSERT INTO patient (nom,date_naissance) VALUES
                                             ('Alice','1990-04-12'),('Bob','1985-07-01'),('Chloé','2018-10-20');

INSERT INTO rendezvous (id_medecin,id_patient,date_heure,motif) VALUES
                                                                    (1,1,'2025-03-01 09:00:00','Contrôle cardiaque'),
                                                                    (1,2,'2025-03-01 09:30:00','Douleur thoracique'),
                                                                    (2,1,'2025-03-02 14:00:00','Eruption cutanée'),
                                                                    (3,3,'2025-03-03 10:00:00','Vaccination');

INSERT INTO ordonnance (id_rdv,date_delivrance,commentaire) VALUES
                                                                (1,'2025-03-01','Traitement A'),
                                                                (2,'2025-03-01','Examen complémentaire'),
                                                                (4,'2025-03-03','Paracétamol');
