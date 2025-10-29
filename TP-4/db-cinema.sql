CREATE TABLE film (
                      id INT AUTO_INCREMENT PRIMARY KEY,
                      titre VARCHAR(150) NOT NULL,
                      annee INT,
                      duree_min INT,
                      genre VARCHAR(60)
) ENGINE=InnoDB;

CREATE TABLE salle (
                       id INT AUTO_INCREMENT PRIMARY KEY,
                       nom VARCHAR(80) NOT NULL,
                       capacite INT NOT NULL
) ENGINE=InnoDB;

CREATE TABLE seance (
                        id INT AUTO_INCREMENT PRIMARY KEY,
                        id_film INT NOT NULL,
                        id_salle INT NOT NULL,
                        date_heure DATETIME NOT NULL,
                        prix DECIMAL(5,2) NOT NULL,
                        FOREIGN KEY (id_film) REFERENCES film(id),
                        FOREIGN KEY (id_salle) REFERENCES salle(id),
                        INDEX(id_film), INDEX(id_salle), INDEX(date_heure)
) ENGINE=InnoDB;

CREATE TABLE billet (
                        id INT AUTO_INCREMENT PRIMARY KEY,
                        id_seance INT NOT NULL,
                        acheteur VARCHAR(120),
                        achete_le DATETIME NOT NULL,
                        FOREIGN KEY (id_seance) REFERENCES seance(id),
                        INDEX(id_seance)
) ENGINE=InnoDB;

INSERT INTO film (titre,annee,duree_min,genre) VALUES
                                                   ('Inception',2010,148,'SF'),
                                                   ('Parasite',2019,132,'Drame'),
                                                   ('Spirited Away',2001,125,'Animation'),
                                                   ('The Godfather',1972,175,'Crime');

INSERT INTO salle (nom,capacite) VALUES
                                     ('Alpha',120),('Beta',80),('Gamma',200);

INSERT INTO seance (id_film,id_salle,date_heure,prix) VALUES
                                                          (1,1,'2025-03-10 20:00:00',10.00),
                                                          (1,3,'2025-03-11 21:00:00',12.00),
                                                          (2,2,'2025-03-12 19:00:00',9.50),
                                                          (3,1,'2025-03-13 18:00:00',8.00),
                                                          (4,3,'2025-03-14 20:30:00',11.00);

INSERT INTO billet (id_seance,acheteur,achete_le) VALUES
                                                      (1,'alice@example.com','2025-03-05 10:00:00'),
                                                      (1,'bob@example.com','2025-03-06 11:20:00'),
                                                      (2,'carol@example.com','2025-03-09 09:15:00'),
                                                      (3,'david@example.com','2025-03-10 13:40:00'),
                                                      (3,'eva@example.com','2025-03-10 14:00:00'),
                                                      (5,'franck@example.com','2025-03-12 16:30:00');
