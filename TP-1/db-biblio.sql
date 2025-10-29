CREATE TABLE auteur (
                        id INT AUTO_INCREMENT PRIMARY KEY,
                        nom VARCHAR(100) NOT NULL,
                        pays VARCHAR(60)
) ENGINE=InnoDB;

CREATE TABLE livre (
                       id INT AUTO_INCREMENT PRIMARY KEY,
                       titre VARCHAR(200) NOT NULL,
                       annee INT,
                       id_auteur INT NOT NULL,
                       genre VARCHAR(60),
                       prix DECIMAL(6,2),
                       INDEX (id_auteur),
                       FOREIGN KEY (id_auteur) REFERENCES auteur(id)
) ENGINE=InnoDB;

CREATE TABLE emprunteur (
                            id INT AUTO_INCREMENT PRIMARY KEY,
                            nom VARCHAR(100) NOT NULL,
                            email VARCHAR(120) UNIQUE
) ENGINE=InnoDB;

CREATE TABLE emprunt (
                         id INT AUTO_INCREMENT PRIMARY KEY,
                         id_livre INT NOT NULL,
                         id_emprunteur INT NOT NULL,
                         date_emprunt DATE NOT NULL,
                         date_retour DATE NULL,
                         FOREIGN KEY (id_livre) REFERENCES livre(id),
                         FOREIGN KEY (id_emprunteur) REFERENCES emprunteur(id),
                         INDEX (id_livre),
                         INDEX (id_emprunteur)
) ENGINE=InnoDB;

INSERT INTO auteur (nom,pays) VALUES
                                  ('J.K. Rowling','UK'),('George Orwell','UK'),('Haruki Murakami','JP'),
                                  ('Margaret Atwood','CA'),('Albert Camus','FR');

INSERT INTO livre (titre,annee,id_auteur,genre,prix) VALUES
                                                         ('Harry Potter 1',1997,1,'Fantasy',19.90),
                                                         ('Harry Potter 2',1998,1,'Fantasy',19.90),
                                                         ('1984',1949,2,'Dystopie',9.50),
                                                         ('Kafka on the Shore',2002,3,'Fiction',14.00),
                                                         ('The Handmaid''s Tale',1985,4,'Dystopie',12.00),
                                                         ('L''Étranger',1942,5,'Classique',8.00);

INSERT INTO emprunteur (nom,email) VALUES
                                       ('Alice','alice@example.com'),('Bob','bob@example.com'),
                                       ('Chloé','chloe@example.com'),('David','david@example.com');

INSERT INTO emprunt (id_livre,id_emprunteur,date_emprunt,date_retour) VALUES
                                                                          (1,1,'2025-01-10',NULL),
                                                                          (3,2,'2025-01-12','2025-01-25'),
                                                                          (6,3,'2025-02-01',NULL),
                                                                          (2,1,'2025-02-15','2025-03-01'),
                                                                          (4,4,'2025-03-10',NULL);
