CREATE DATABASE IF NOT EXISTS restaurant_db
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE restaurant_db;

CREATE TABLE IF NOT EXISTS menus (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    description VARCHAR(255),
    prix DECIMAL(10, 2) NOT NULL,
    categorie VARCHAR(50) NOT NULL
);

CREATE TABLE IF NOT EXISTS clients (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL,
    telephone VARCHAR(30)
);

CREATE TABLE IF NOT EXISTS commandes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    numero_table INT NOT NULL,
    menu_id INT NOT NULL,
    quantite INT NOT NULL DEFAULT 1,
    statut VARCHAR(30) NOT NULL DEFAULT 'En attente',
    client_id INT NULL,
    date_commande TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_commandes_menu
        FOREIGN KEY (menu_id) REFERENCES menus(id)
        ON UPDATE CASCADE,
    CONSTRAINT fk_commandes_client
        FOREIGN KEY (client_id) REFERENCES clients(id)
        ON UPDATE CASCADE
        ON DELETE SET NULL
);

INSERT INTO menus (nom, description, prix, categorie) VALUES
    ('Tacos Poulet', 'Tacos au poulet avec frites', 35.00, 'Plat'),
    ('Pizza Margherita', 'Tomate, mozzarella et basilic', 45.00, 'Plat'),
    ('Salade César', 'Salade, poulet et sauce César', 38.00, 'Entrée'),
    ('Jus d''orange', 'Jus d''orange frais', 18.00, 'Boisson');
