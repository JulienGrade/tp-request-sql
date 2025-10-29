CREATE TABLE client (
                        id INT AUTO_INCREMENT PRIMARY KEY,
                        nom VARCHAR(100) NOT NULL,
                        ville VARCHAR(80),
                        cree_le DATE NOT NULL
) ENGINE=InnoDB;

CREATE TABLE produit (
                         id INT AUTO_INCREMENT PRIMARY KEY,
                         libelle VARCHAR(150) NOT NULL,
                         categorie VARCHAR(80),
                         prix DECIMAL(8,2) NOT NULL CHECK (prix >= 0)
) ENGINE=InnoDB;

CREATE TABLE commande (
                          id INT AUTO_INCREMENT PRIMARY KEY,
                          id_client INT NOT NULL,
                          date_commande DATE NOT NULL,
                          statut ENUM('en_attente','expediee','annulee') NOT NULL,
                          FOREIGN KEY (id_client) REFERENCES client(id),
                          INDEX(id_client)
) ENGINE=InnoDB;

CREATE TABLE ligne_commande (
                                id INT AUTO_INCREMENT PRIMARY KEY,
                                id_commande INT NOT NULL,
                                id_produit INT NOT NULL,
                                quantite INT NOT NULL CHECK (quantite > 0),
                                prix_unitaire DECIMAL(8,2) NOT NULL,
                                FOREIGN KEY (id_commande) REFERENCES commande(id),
                                FOREIGN KEY (id_produit) REFERENCES produit(id),
                                INDEX(id_commande), INDEX(id_produit)
) ENGINE=InnoDB;

INSERT INTO client (nom,ville,cree_le) VALUES
                                           ('Alice','Paris','2024-01-10'),('Bob','Lyon','2024-03-20'),
                                           ('Camille','Marseille','2024-05-02'),('David','Lille','2024-07-11');

INSERT INTO produit (libelle,categorie,prix) VALUES
                                                 ('Sneakers X','Chaussures',89.90),('T-shirt Basic','Vêtements',14.90),
                                                 ('Jeans Slim','Vêtements',49.00),('Sac à dos','Accessoires',39.00),
                                                 ('Casquette','Accessoires',19.00),('Baskets Pro','Chaussures',129.00);

INSERT INTO commande (id_client,date_commande,statut) VALUES
                                                          (1,'2025-01-05','expediee'),
                                                          (1,'2025-02-14','expediee'),
                                                          (2,'2025-02-20','annulee'),
                                                          (3,'2025-03-02','en_attente'),
                                                          (4,'2025-03-15','expediee');

INSERT INTO ligne_commande (id_commande,id_produit,quantite,prix_unitaire) VALUES
                                                                               (1,1,1,89.90),(1,2,2,14.90),
                                                                               (2,3,1,49.00),(2,5,1,19.00),
                                                                               (3,6,1,129.00),
                                                                               (4,4,2,39.00),(4,2,1,14.90),
                                                                               (5,1,1,89.90),(5,3,1,49.00);
