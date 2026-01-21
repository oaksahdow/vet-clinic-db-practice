-- queries.sql
-- Exemplos de consultas para a clínica veterinária

USE clinicavet;

-- 1. Listar todos os animais com seus donos
SELECT a.name AS animal, s.name AS especie, o.full_name AS dono
FROM animals a
JOIN species s ON a.species_id = s.ID
JOIN owners o ON a.owner_id = o.ID;

-- 2. Contar quantos animais cada dono tem
SELECT o.full_name, COUNT(a.ID) AS total_animais
FROM owners o
LEFT JOIN animals a ON o.ID = a.owner_id
GROUP BY o.ID
ORDER BY total_animais DESC;

-- 3. Encontrar animais que escaparam mais de 3 vezes
SELECT name, escape_attempts
FROM animals
WHERE escape_attempts > 3;

-- 4. Listar veterinários e suas especializações
SELECT v.name AS veterinario, GROUP_CONCAT(s.name SEPARATOR ', ') AS especializacoes
FROM vets v
JOIN specializations sp ON v.ID = sp.vets_id
JOIN species s ON sp.species_id = s.ID
GROUP BY v.ID;

-- 5. Visitas por veterinário no último mês
SELECT v.name AS veterinario, COUNT(*) AS total_visitas
FROM visits vs
JOIN vets v ON vs.vets_id = v.ID
WHERE vs.visit_date >= DATE_SUB(CURDATE(), INTERVAL 1 MONTH)
GROUP BY v.ID;
