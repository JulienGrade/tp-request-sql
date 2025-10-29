CREATE TABLE utilisateur (
                             id INT AUTO_INCREMENT PRIMARY KEY,
                             pseudo VARCHAR(50) UNIQUE NOT NULL,
                             ville VARCHAR(80)
) ENGINE=InnoDB;

CREATE TABLE post (
                      id INT AUTO_INCREMENT PRIMARY KEY,
                      id_user INT NOT NULL,
                      contenu TEXT NOT NULL,
                      cree_le DATETIME NOT NULL,
                      FOREIGN KEY (id_user) REFERENCES utilisateur(id),
                      INDEX(id_user), INDEX(cree_le)
) ENGINE=InnoDB;

CREATE TABLE reaction (
                          id INT AUTO_INCREMENT PRIMARY KEY,
                          id_post INT NOT NULL,
                          id_user INT NOT NULL,
                          type ENUM('like','love','haha','wow','angry') NOT NULL,
                          cree_le DATETIME NOT NULL,
                          FOREIGN KEY (id_post) REFERENCES post(id),
                          FOREIGN KEY (id_user) REFERENCES utilisateur(id),
                          INDEX(id_post), INDEX(id_user)
) ENGINE=InnoDB;

CREATE TABLE amitie (
                        id_user1 INT NOT NULL,
                        id_user2 INT NOT NULL,
                        depuis DATE NOT NULL,
                        PRIMARY KEY (id_user1,id_user2),
                        FOREIGN KEY (id_user1) REFERENCES utilisateur(id),
                        FOREIGN KEY (id_user2) REFERENCES utilisateur(id)
) ENGINE=InnoDB;

INSERT INTO utilisateur (pseudo,ville) VALUES
                                           ('alice','Paris'),('bob','Lyon'),('chloe','Lille'),('diego','Lyon');

INSERT INTO post (id_user,contenu,cree_le) VALUES
                                               (1,'Hello world!','2025-03-01 09:00:00'),
                                               (2,'I love SQL','2025-03-01 10:00:00'),
                                               (3,'Café time','2025-03-02 08:30:00'),
                                               (1,'Reading books','2025-03-03 21:00:00');

INSERT INTO reaction (id_post,id_user,type,cree_le) VALUES
                                                        (1,2,'like','2025-03-01 09:10:00'),
                                                        (1,3,'love','2025-03-01 09:20:00'),
                                                        (2,1,'wow','2025-03-01 10:05:00'),
                                                        (3,1,'like','2025-03-02 09:00:00'),
                                                        (4,2,'angry','2025-03-03 21:10:00');

INSERT INTO amitie (id_user1,id_user2,depuis) VALUES
                                                  (1,2,'2024-12-01'),(1,3,'2025-01-15'),
                                                  (2,4,'2025-02-01');
