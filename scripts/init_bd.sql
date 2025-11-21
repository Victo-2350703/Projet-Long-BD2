/*Création de la BD*/

DROP DATABASE IF EXISTS pizzeria;
CREATE DATABASE pizzeria;
USE pizzeria;

DROP TABLE IF EXISTS croutes;
CREATE TABLE croutes (
id 	INT PRIMARY KEY AUTO_INCREMENT,
`type` VARCHAR(50) NOT NULL
);

DROP TABLE IF EXISTS sauces;
CREATE TABLE sauces(
id INT PRIMARY KEY AUTO_INCREMENT,
nom VARCHAR(50) NOT NULL
);

DROP TABLE IF EXISTS clients;
CREATE TABLE clients(
id INT PRIMARY KEY AUTO_INCREMENT,
nom VARCHAR(50) NOT NULL,
prenom VARCHAR(50) NOT NULL,
adresse VARCHAR(50) NOT NULL,
courriel VARCHAR(255) NOT NULL,
numero_telephone VARCHAR(255) NOT NULL
);

DROP TABLE IF EXISTS pizzas;
CREATE TABLE pizzas (
id 	INT PRIMARY KEY AUTO_INCREMENT,
id_croute INT NOT NULL,
id_sauce INT NOT NULL,
FOREIGN KEY (id_croute) REFERENCES croutes (id),
FOREIGN KEY (id_sauce) REFERENCES sauces (id)
);

DROP TABLE IF EXISTS garnitures;
CREATE TABLE garnitures(
id INT PRIMARY KEY AUTO_INCREMENT,
nom VARCHAR(50) NOT NULL
);

DROP TABLE IF EXISTS pizzas_garnitures;
CREATE TABLE pizzas_garnitures(
id_pizza INT NOT NULL,
id_garniture INT NOT NULL,
FOREIGN KEY (id_pizza) REFERENCES pizzas (id),
FOREIGN KEY (id_garniture) REFERENCES garnitures (id)
);

DROP TABLE IF EXISTS commandes;
CREATE TABLE commandes(
id 	INT PRIMARY KEY AUTO_INCREMENT,
date_commande DATE /*NOT NULL*/,
heure_commande TIME /*NOT NULL*/,
heure_livraison TIME,
id_pizza INT NOT NULL,
id_client INT NOT NULL,
FOREIGN KEY (id_pizza) REFERENCES pizzas (id),
FOREIGN KEY (id_client) REFERENCES clients (id)
);

DROP TABLE IF EXISTS commandes_en_attentes;
CREATE TABLE commandes_en_attentes(
id_commande INT NOT NULL,
FOREIGN KEY (id_commande) REFERENCES commandes (id)
);

/*Insertion dans la BD*/

INSERT INTO croutes (`type`) VALUES ("mince"),("classique"), ("épaisse");
INSERT INTO sauces (nom) VALUES ("Tomate"), ("Spaghetti"), ("Alfredo");
INSERT INTO clients (nom,prenom,adresse,courriel,numero_telephone) VALUES ("Laplante","Jean_Paul","52 Rue Lafleur","JPL@Bidon.ca","281-762-5260"),("Lavertue","Jean_Louis","12 Rue dupersie","JLL@Bidon.ca","234-728-3873"),
("gagnon","Martin","62 Rue Dupuis","ML@Bidon.ca","346-987-8263");
INSERT INTO pizzas (id_croute,id_sauce ) VALUES (1,2),(1,3),(1,1),(2,1),(2,2),(2,3),(3,1),(3,2),(3,3);
INSERT INTO garnitures (nom) VALUES("Pepperoni"), ("Champignons"), ("Oignons"), ("Poivrons"), ("Olives"), ("Anchois"), ("Bacon"), ("Poulet"), ("Maïs"), ("Fromage"), ("Piments forts");
INSERT INTO pizzas_garnitures (id_pizza,id_garniture) VALUES(1,2),(1,1),(1,4),(1,6),(2,3),(2,5),(2,6),(2,9),(3,4),(3,2),(4,7),(4,10),(5,7),(5,1),(6,5),(6,4),(6,3),(7,1),(7,8),(7,2),(7,5),(8,11),(8,4),(8,6),(8,7),(9,8);
INSERT INTO commandes (date_commande,heure_commande,heure_livraison,id_pizza,id_client) VALUES ('2025-11-14','12:54:00','13:15:00',1,1),('2025-11-14','13:00:00','13:30:00',9,2),('2025-11-14','15:00:00','15:30:00',7,3),('2025-11-14','17:00:00',NULL,6,3),('2025-11-14','17:17:00',NULL,5,1);



