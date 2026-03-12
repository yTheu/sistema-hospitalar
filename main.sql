-- Script de destruição
#DROP DATABASE IF EXISTS hospital_db;
#CREATE DATABASE hospital_db;
#USE hospital_db;

-- DDL
CREATE TABLE especialidade (
    idespecialidade INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(50) NOT NULL,
    descricao VARCHAR(200) NOT NULL
);

CREATE TABLE paciente (
    id INT PRIMARY KEY AUTO_INCREMENT,
    cpf VARCHAR(14) NOT NULL UNIQUE,
    nome VARCHAR(50) NOT NULL,
    data_nascimento DATE NOT NULL,
    tipo_sanguineo VARCHAR(3) NOT NULL,
    endereco VARCHAR(150) NOT NULL
);

CREATE TABLE medico (
    id INT PRIMARY KEY AUTO_INCREMENT,
    crm INT NOT NULL UNIQUE,
    id_especialidade INT,
    cpf VARCHAR(14) NOT NULL UNIQUE,
    nome VARCHAR(50) NOT NULL,
    tipo_sanguineo VARCHAR(3) NOT NULL,
    endereco VARCHAR(150) NOT NULL,
    FOREIGN KEY (id_especialidade) REFERENCES especialidade(idespecialidade)
);

CREATE TABLE consulta (
    idconsulta INT PRIMARY KEY AUTO_INCREMENT,
    idmedico INT,
    idpaciente INT,
    data_consulta DATE NOT NULL,
    hora_consulta TIME NOT NULL,
    motivo VARCHAR(200) NOT NULL,
    diagnostico VARCHAR(200) NOT NULL,
    classificacao VARCHAR(100) NOT NULL,
    FOREIGN KEY (idmedico) REFERENCES medico(id) ON DELETE CASCADE,
    FOREIGN KEY (idpaciente) REFERENCES paciente(id) ON DELETE CASCADE
);

CREATE TABLE prontuario (
    id_prontuario INT PRIMARY KEY AUTO_INCREMENT,
    id_medico INT,
    id_paciente INT,
    data_criacao DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_medico) REFERENCES medico(id) ON DELETE CASCADE,
    FOREIGN KEY (id_paciente) REFERENCES paciente(id) ON DELETE CASCADE
);

CREATE TABLE exames (
    id_exame INT PRIMARY KEY AUTO_INCREMENT,
    nome_exame VARCHAR(50) NOT NULL,
    data_exame DATE NOT NULL,
    resultado VARCHAR(100) NOT NULL,
    id_paciente INT,
    id_medico INT,
    id_prontuario INT,
    FOREIGN KEY (id_paciente) REFERENCES paciente(id) ON DELETE CASCADE,
    FOREIGN KEY (id_medico) REFERENCES medico(id) ON DELETE CASCADE,
    FOREIGN KEY (id_prontuario) REFERENCES prontuario(id_prontuario) ON DELETE CASCADE
);

CREATE TABLE medicamento (
    idmedicamento INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(50) NOT NULL,
    fabricante VARCHAR(100) NOT NULL,
    dosagem VARCHAR(50) NOT NULL,
    data_validade DATE NOT NULL
);

CREATE TABLE internacao (
    idinternacao INT PRIMARY KEY AUTO_INCREMENT,
    idpaciente INT,
    idmedico INT,
    data_entrada DATE NOT NULL,
    data_alta DATE,
    quarto VARCHAR(20) NOT NULL,
    descricao VARCHAR(100) NOT NULL,
    motivo VARCHAR(100) NOT NULL,
    idmedicacao INT,
    FOREIGN KEY (idpaciente) REFERENCES paciente(id) ON DELETE CASCADE,
    FOREIGN KEY (idmedico) REFERENCES medico(id) ON DELETE CASCADE,
    FOREIGN KEY (idmedicacao) REFERENCES medicamento(idmedicamento)
);

-- Alteração 
ALTER TABLE paciente ADD COLUMN email VARCHAR(100);
ALTER TABLE medico ADD COLUMN telefone VARCHAR(20);
ALTER TABLE medicamento MODIFY COLUMN dosagem VARCHAR(100);
ALTER TABLE internacao ADD COLUMN status_internacao VARCHAR(20) DEFAULT 'Ativo';
ALTER TABLE consulta ADD INDEX idx_data (data_consulta);
ALTER TABLE especialidade ADD COLUMN carga_horaria INT;
ALTER TABLE paciente MODIFY COLUMN endereco VARCHAR(255);
ALTER TABLE medico ADD COLUMN data_admissao DATE;
ALTER TABLE medicamento ADD COLUMN preco DECIMAL(10,2);
ALTER TABLE exames ADD COLUMN laboratorio VARCHAR(100);

-- Inserção
INSERT INTO especialidade (nome, descricao) VALUES 
('Clinica Geral', 'Geral'), ('Cardiologia', 'Coração'), ('Ortopedia', 'Ossos'), ('Pediatria', 'Crianças'), ('Ginecologia', 'Mulheres'), ('Neurologia', 'Cérebro'), ('Dermatologia', 'Pele'), ('Urologia', 'Rins'), ('Oftalmologia', 'Olhos'), ('Psiquiatria', 'Mente');

INSERT INTO paciente (cpf, nome, data_nascimento, tipo_sanguineo, endereco) VALUES 
('72093828014','Carlos Gama','2002-12-11','O-','Rua A'), ('02331608091','Julio Cocielo','2006-01-10','O+','Rua B'), ('70740573047','Maria Gomes','2007-03-08','AB-','Rua C'), ('11507401086','Ana Silva','1993-11-28','AB+','Rua D'), ('81971273015','Renato Cariani','1976-07-04','A-','Rua E'), ('12345678901','Joao Silva','1985-05-20','B+','Rua F'), ('98765432100','Mariana Souza','1990-08-15','O-','Rua G'), ('45612378944','Pedro Alvares','2000-01-01','A+','Rua H'), ('32165498711','Beatriz Reis','1995-03-12','B-','Rua I'), ('15975345688','Lucas Mendes','1988-10-30','O+','Rua J');

INSERT INTO medico (crm, id_especialidade, cpf, nome, tipo_sanguineo, endereco) VALUES 
(34300, 1, '51282478986', 'Ives Ramon', 'O+', 'Bonfim'), (13916, 3, '11277472936', 'Ricardo Sampaio', 'A-', 'Bonfim'), (17816, 3, '00047428996', 'Silvio Silva', 'AB+', 'Campo Formoso'), (7856, 5, '01255684216', 'Orlindo Carvalho', 'B+', 'Antonio Goncalves'), (11111, 2, '22222222222', 'Dr. Coracao', 'O-', 'Salvador'), (22222, 4, '33333333333', 'Dra. Crianca', 'A+', 'Juazeiro'), (33333, 6, '44444444444', 'Dr. Neuro', 'B-', 'Petrolina'), (44444, 7, '55555555555', 'Dra. Pele', 'AB-', 'Bonfim'), (55555, 8, '66666666666', 'Dr. Uro', 'O+', 'Jacobina'), (66666, 9, '77777777777', 'Dr. Visao', 'A-', 'Bonfim');

INSERT INTO consulta (idmedico, idpaciente, data_consulta, hora_consulta, motivo, diagnostico, classificacao) VALUES 
(1, 1, '2025-09-01', '08:00', 'Dor', 'Gripe', 'Rotina'), (2, 2, '2025-09-02', '09:00', 'Febre', 'Virose', 'Urgente'), (3, 3, '2025-09-03', '10:00', 'Checkup', 'OK', 'Rotina'), (4, 4, '2025-09-04', '11:00', 'Exame', 'OK', 'Rotina'), (5, 5, '2025-09-05', '14:00', 'Dor', 'Arritmia', 'Urgente'), (6, 6, '2025-09-06', '15:00', 'Checkup', 'OK', 'Rotina'), (7, 7, '2025-09-07', '16:00', 'Dor', 'Cefaleia', 'Urgente'), (8, 8, '2025-09-08', '08:00', 'Pele', 'Alergia', 'Pouco Urgente'), (9, 9, '2025-09-09', '09:00', 'Visao', 'Miopia', 'Rotina'), (10, 10, '2025-09-10', '10:00', 'Stress', 'Ansiedade', 'Urgente');

INSERT INTO prontuario (id_medico, id_paciente) VALUES (1,1), (2,2), (3,3), (4,4), (5,5), (6,6), (7,7), (8,8), (9,9), (10,10);

INSERT INTO exames (nome_exame, data_exame, resultado, id_paciente, id_medico, id_prontuario) VALUES 
('Sangue', '2025-01-01', 'OK', 1, 1, 1), ('RX', '2025-01-02', 'Fratura', 2, 2, 2), ('COVID', '2025-01-03', 'Negativo', 3, 3, 3), ('Urina', '2025-01-04', 'Infeccao', 4, 4, 4), ('ECG', '2025-01-05', 'Alterado', 5, 5, 5), ('Glicemia', '2025-01-06', '90', 6, 6, 6), ('TC', '2025-01-07', 'OK', 7, 7, 7), ('Biopsia', '2025-01-08', 'OK', 8, 8, 8), ('Olho', '2025-01-09', 'OK', 9, 9, 9), ('Hemograma', '2025-01-10', 'Anemia', 10, 10, 10);

INSERT INTO medicamento (nome, fabricante, dosagem, data_validade) VALUES 
('Dipirona', 'EMS', '500mg', '2027-12-31'), ('Paracetamol', 'Medley', '750mg', '2026-05-20'), ('Amoxicilina', 'Euro', '500mg', '2026-01-15'), ('Omeprazol', 'Neo', '20mg', '2028-03-10'), ('Losartana', 'Sandoz', '50mg', '2027-08-22'), ('Simvastatina', 'Bayer', '20mg', '2026-11-05'), ('Metformina', 'Merck', '850mg', '2027-04-18'), ('Ibuprofeno', 'Pfizer', '600mg', '2026-09-30'), ('Aspirina', 'Bayer', '100mg', '2028-01-01'), ('Dexametasona', 'Ache', '4mg', '2026-02-28');

INSERT INTO internacao (idpaciente, idmedico, data_entrada, data_alta, quarto, descricao, motivo, idmedicacao) VALUES 
(1,1,'2025-01-10','2025-01-12','101','Obs','Dor',1), (2,2,'2025-02-01','2025-02-05','202','Cirurgia','Fratura',2), (3,3,'2025-03-01','2025-03-02','103','Febre','Infeccao',3), (4,4,'2025-04-10','2025-04-15','404','Recup','Checkup',4), (5,5,'2025-05-20','2025-05-22','505','Cardiaco','Arritmia',5), (6,6,'2025-06-01','2025-06-03','106','Ped','Virose',6), (7,7,'2025-07-05','2025-07-10','707','Neuro','Exames',7), (8,8,'2025-08-12','2025-08-14','808','Pele','Tratamento',8), (9,9,'2025-09-15','2025-09-16','909','Pos','Catarata',9), (10,10,'2025-10-20','2025-10-25','110','Crise','Ansiedade',10);

--Update e Delte
UPDATE paciente SET endereco = 'Rua Nova' WHERE id = 1;
UPDATE medico SET telefone = '74-999' WHERE id = 1;
UPDATE medicamento SET preco = 10.0 WHERE idmedicamento = 1;
UPDATE internacao SET status_internacao = 'F' WHERE idinternacao = 1;
UPDATE consulta SET classificacao = 'E' WHERE idconsulta = 5;
DELETE FROM exames WHERE data_exame < '2024-01-01';
UPDATE paciente SET email = 'a@a.com' WHERE id = 3;
UPDATE medico SET data_admissao = '2020-01-01' WHERE id = 2;
UPDATE especialidade SET carga_horaria = 40 WHERE idespecialidade > 0;
UPDATE internacao SET data_alta = '2025-01-01' WHERE data_alta IS NULL;


-- consultas
-- 1. Consultas por médico
SELECT m.nome, COUNT(c.idconsulta) FROM medico m JOIN consulta c ON m.id = c.idmedico GROUP BY m.nome;
-- 2. Pacientes internados
SELECT p.nome, i.data_entrada FROM paciente p JOIN internacao i ON p.id = i.idpaciente;
-- 3. Permanência média por especialidade
SELECT e.nome, AVG(DATEDIFF(i.data_alta, i.data_entrada)) FROM internacao i JOIN medico m ON i.idmedico = m.id JOIN especialidade e ON m.id_especialidade = e.idespecialidade GROUP BY e.nome;
-- 4. Consultas e Exames (Union)
SELECT p.nome, 'C' AS T FROM paciente p JOIN consulta c ON p.id = c.idpaciente UNION SELECT p.nome, 'E' FROM paciente p JOIN exames e ON p.id = e.id_paciente;
-- 5. Medicamentos por internação
SELECT i.idinternacao, med.nome FROM internacao i JOIN medicamento med ON i.idmedicacao = med.idmedicamento;
-- 6. Especialidades dos médicos
SELECT m.nome, e.nome FROM medico m JOIN especialidade e ON m.id_especialidade = e.idespecialidade;
-- 7. Consultas agendadas
SELECT p.nome, c.data_consulta FROM paciente p JOIN consulta c ON p.id = c.idpaciente;
-- 8. Exames por médico
SELECT m.nome, COUNT(e.id_exame) FROM medico m JOIN exames e ON m.id = e.id_medico GROUP BY m.nome;
-- 9. Uso de Dipirona
SELECT p.nome FROM paciente p JOIN internacao i ON p.id = i.idpaciente JOIN medicamento m ON i.idmedicacao = m.idmedicamento WHERE m.nome = 'Dipirona';
-- 10. Consultas Urgentes
SELECT p.nome, c.motivo FROM consulta c JOIN paciente p ON c.idpaciente = p.id WHERE c.classificacao = 'Urgente';
-- 11. Pacientes por sangue
SELECT tipo_sanguineo, COUNT(*) FROM paciente GROUP BY tipo_sanguineo;
-- 12. Prontuários por médico
SELECT m.nome, COUNT(pr.id_prontuario) FROM medico m JOIN prontuario pr ON m.id = pr.id_medico GROUP BY m.nome;
-- 13. Exames em prontuários
SELECT pr.id_prontuario, ex.nome_exame FROM prontuario pr JOIN exames ex ON pr.id_prontuario = ex.id_prontuario;
-- 14. Médicos de Bonfim
SELECT nome FROM medico WHERE endereco LIKE '%Bonfim%';
-- 15. Validade 2026
SELECT nome FROM medicamento WHERE data_validade LIKE '2026%';
-- 16. Internações por quarto
SELECT quarto, COUNT(*) FROM internacao GROUP BY quarto;
-- 17. Pacientes sem internação
SELECT p.nome FROM paciente p LEFT JOIN internacao i ON p.id = i.idpaciente WHERE i.idinternacao IS NULL;
-- 18. Especialidades sem consulta
SELECT e.nome FROM especialidade e LEFT JOIN medico m ON e.idespecialidade = m.id_especialidade LEFT JOIN consulta c ON m.id = c.idmedico WHERE c.idconsulta IS NULL;
-- 19. Idade dos pacientes
SELECT nome, FLOOR(DATEDIFF(CURDATE(), data_nascimento)/365) FROM paciente;
-- 20. Relatório geral
SELECT p.nome, m.nome, e.nome, c.data_consulta FROM consulta c JOIN paciente p ON c.idpaciente = p.id JOIN medico m ON c.idmedico = m.id JOIN especialidade e ON m.id_especialidade = e.idespecialidade;


