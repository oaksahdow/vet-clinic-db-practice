-- schema.sql
-- Estrutura do banco de dados da clínica veterinária
-- Baseado no exemplo: https://github.com/thecodechaser/vet-clinic-database

CREATE DATABASE IF NOT EXISTS clinicavet;
USE clinicavet;

-- Tabela de espécies
CREATE TABLE species (
    ID INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100)
);

-- Tabela de proprietários
CREATE TABLE owners (
    ID INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100),
    age INT
);

-- Tabela de animais
CREATE TABLE animals (
    ID INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    escape_attempts INT DEFAULT 0,
    neutered BOOLEAN DEFAULT FALSE,
    weight_kg DECIMAL(5,2),
    species_id INT,
    owner_id INT,
    FOREIGN KEY (species_id) REFERENCES species(ID),
    FOREIGN KEY (owner_id) REFERENCES owners(ID)
);

-- Tabela de veterinários
CREATE TABLE vets (
    ID INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(300),
    age INT
);

-- Tabela de especializações (vets ↔ species) - relação N:N
CREATE TABLE specializations (
    vets_id INT,
    species_id INT,
    PRIMARY KEY (vets_id, species_id),
    FOREIGN KEY (vets_id) REFERENCES vets(ID),
    FOREIGN KEY (species_id) REFERENCES species(ID)
);

-- Tabela de visitas (vets ↔ animals) - relação N:N
CREATE TABLE visits (
    vets_id INT,
    animals_id INT,
    visit_date DATE DEFAULT CURRENT_DATE,
    PRIMARY KEY (vets_id, animals_id, visit_date),
    FOREIGN KEY (vets_id) REFERENCES vets(ID),
    FOREIGN KEY (animals_id) REFERENCES animals(ID)
);