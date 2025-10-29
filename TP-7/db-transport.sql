CREATE TABLE ligne (
                       id INT AUTO_INCREMENT PRIMARY KEY,
                       code VARCHAR(10) UNIQUE NOT NULL,
                       nom VARCHAR(100) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE arret (
                       id INT AUTO_INCREMENT PRIMARY KEY,
                       nom VARCHAR(120) NOT NULL,
                       quartier VARCHAR(80)
) ENGINE=InnoDB;

CREATE TABLE desserte (
                          id_ligne INT NOT NULL,
                          id_arret INT NOT NULL,
                          rang INT NOT NULL,
                          PRIMARY KEY (id_ligne,id_arret),
                          FOREIGN KEY (id_ligne) REFERENCES ligne(id),
                          FOREIGN KEY (id_arret) REFERENCES arret(id),
                          INDEX(rang)
) ENGINE=InnoDB;

CREATE TABLE passage (
                         id INT AUTO_INCREMENT PRIMARY KEY,
                         id_ligne INT NOT NULL,
                         id_arret INT NOT NULL,
                         passage_time TIME NOT NULL,
                         sens ENUM('aller','retour') NOT NULL,
                         FOREIGN KEY (id_ligne) REFERENCES ligne(id),
                         FOREIGN KEY (id_arret) REFERENCES arret(id),
                         INDEX(id_ligne),INDEX(id_arret),INDEX(passage_time)
) ENGINE=InnoDB;

INSERT INTO ligne (code,nom) VALUES
                                 ('L1','Centre - Gare'),('L2','Université - Hôpital');

INSERT INTO arret (nom,quartier) VALUES
                                     ('Gare','Centre'),('République','Centre'),('Université','Nord'),('Hôpital','Est'),('Stade','Ouest');

INSERT INTO desserte (id_ligne,id_arret,rang) VALUES
                                                  (1,1,1),(1,2,2),(1,5,3),
                                                  (2,3,1),(2,2,2),(2,4,3);

-- Passages (simplifiés)
INSERT INTO passage (id_ligne,id_arret,passage_time,sens) VALUES
                                                              (1,1,'08:00:00','aller'),(1,2,'08:05:00','aller'),(1,5,'08:15:00','aller'),
                                                              (1,5,'08:30:00','retour'),(1,2,'08:40:00','retour'),(1,1,'08:45:00','retour'),
                                                              (2,3,'08:10:00','aller'),(2,2,'08:20:00','aller'),(2,4,'08:30:00','aller');
