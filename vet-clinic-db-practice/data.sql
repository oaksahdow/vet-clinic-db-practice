-- data.sql
-- Dados de exemplo para a clínica veterinária

USE clinicavet;

-- Inserir espécies
INSERT INTO species (name) VALUES
('Cão'), ('Gato'), ('Pássaro'), ('Réptil'), ('Roedor');

-- Inserir proprietários
INSERT INTO owners (full_name, age) VALUES
('Maria Silva', 35),
('João Santos', 28),
('Ana Oliveira', 42),
('Carlos Mendes', 31),
('Beatriz Lima', 26);

-- Inserir animais
INSERT INTO animals (name, escape_attempts, neutered, weight_kg, species_id, owner_id) VALUES
('Rex', 2, TRUE, 15.5, 1, 1),
('Mimi', 1, TRUE, 4.2, 2, 2),
('Piu Piu', 5, FALSE, 0.3, 3, 3),
('Cascudo', 0, FALSE, 8.7, 4, 4),
('Floquinho', 3, TRUE, 0.5, 5, 5);

-- Inserir veterinários
INSERT INTO vets (name, age) VALUES
('Dr. Roberto Alves', 45),
('Dra. Carla Souza', 38),
('Dr. Marcelo Lima', 50);

-- Inserir especializações
INSERT INTO specializations (vets_id, species_id) VALUES
(1, 1), -- Dr. Roberto especializado em Cães
(1, 2), -- Dr. Roberto também em Gatos
(2, 3), -- Dra. Carla em Pássaros
(2, 5), -- Dra. Carla em Roedores
(3, 4); -- Dr. Marcelo em Répteis

-- Inserir visitas
INSERT INTO visits (vets_id, animals_id, visit_date) VALUES
(1, 1, '2024-01-15'),
(1, 2, '2024-01-20'),
(2, 3, '2024-01-25'),
(3, 4, '2024-02-01'),
(2, 5, '2024-02-05');
