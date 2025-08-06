-- Arquivo: escola.sql
-- Script único para criar base de dados 'escola', tabelas, inserir dados e exemplos de consultas.
-- Importar no phpMyAdmin (SQL > carregar script) ou executar via cliente MySQL.

-- 1) Criar base de dados e usar
CREATE DATABASE IF NOT EXISTS escola
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;
USE escola;

-- 2) Criar tabela 'alunos'
CREATE TABLE IF NOT EXISTS alunos (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nome VARCHAR(100) NOT NULL,
  idade TINYINT UNSIGNED,
  turma VARCHAR(50)
) ENGINE=InnoDB;

-- 3) Inserir 3 registros na tabela 'alunos'
INSERT INTO alunos (nome, idade, turma) VALUES
  ('Ana Silva', 16, '3A'),
  ('Bruno Costa', 17, '3B'),
  ('Carlos Pereira', 15, '2C');

-- 4) Consulta que mostre todos os alunos
-- (Execute quando quiser ver os dados)
SELECT * FROM alunos;

-- 5) Atualizar a idade de um aluno (exemplo: Ana Silva para 17)
-- Recomenda-se usar id na cláusula WHERE para maior segurança.
UPDATE alunos
SET idade = 17
WHERE nome = 'Ana Silva';
-- OU (mais seguro):
-- UPDATE alunos SET idade = 17 WHERE id = 1;

-- 6) Deletar um aluno da tabela (exemplo: excluir Bruno Costa)
DELETE FROM alunos
WHERE nome = 'Bruno Costa';
-- OU (mais seguro):
-- DELETE FROM alunos WHERE id = 2;

-- 7) Usar LIKE para encontrar alunos com nome começando por "A"
SELECT * FROM alunos
WHERE nome LIKE 'A%';

-- 8) SELECT com ORDER BY idade DESC
SELECT * FROM alunos
ORDER BY idade DESC;

-- 9) Criar tabela 'professores' e relacionar com 'alunos'
-- Opção A: relacionamento muitos-alunos para um-professor (cada aluno tem professor_id)
CREATE TABLE IF NOT EXISTS professores (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nome VARCHAR(100) NOT NULL,
  disciplina VARCHAR(100)
) ENGINE=InnoDB;

ALTER TABLE alunos
  ADD COLUMN IF NOT EXISTS professor_id INT NULL;

-- Adiciona chave estrangeira (se já existir, a linha pode falhar — ignore se der erro)
-- Para evitar erro em importações repetidas, checamos se a constraint já existe não é trivial em SQL puro.
-- Muitas ferramentas aceitam executar a constraint diretamente. Se ocorrer erro, remova ou ajuste manualmente.
ALTER TABLE alunos
  ADD CONSTRAINT fk_aluno_professor
  FOREIGN KEY (professor_id) REFERENCES professores(id)
  ON DELETE SET NULL
  ON UPDATE CASCADE;

-- Inserir alguns professores e atribuir aos alunos
INSERT INTO professores (nome, disciplina) VALUES
  ('Mariana Souza', 'Matemática'),
  ('João Almeida', 'Física');

-- Atribuir professor aos alunos (ajuste ids conforme necessário)
UPDATE alunos SET professor_id = 1 WHERE nome = 'Ana Silva';
UPDATE alunos SET professor_id = 2 WHERE nome = 'Carlos Pereira';

-- Consulta com JOIN para ver aluno e professor
SELECT a.id, a.nome AS aluno, a.idade, a.turma, p.nome AS professor, p.disciplina
FROM alunos a
LEFT JOIN professores p ON a.professor_id = p.id;

-- Opção B: relacionamento muitos-para-muitos (se preferir)
-- (Cria tabela de ligação aluno_professor)
CREATE TABLE IF NOT EXISTS aluno_professor (
  aluno_id INT NOT NULL,
  professor_id INT NOT NULL,
  PRIMARY KEY (aluno_id, professor_id),
  FOREIGN KEY (aluno_id) REFERENCES alunos(id) ON DELETE CASCADE ON UPDATE CASCADE,
  FOREIGN KEY (professor_id) REFERENCES professores(id) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

-- Exemplo de vinculação many-to-many:
INSERT INTO aluno_professor (aluno_id, professor_id) VALUES (1, 1), (1, 2);

-- Consulta many-to-many: listar alunos com seus professores
SELECT a.id AS aluno_id, a.nome AS aluno, p.id AS professor_id, p.nome AS professor, p.disciplina
FROM alunos a
LEFT JOIN aluno_professor ap ON a.id = ap.aluno_id
LEFT JOIN professores p ON ap.professor_id = p.id;

-- FIM do script.
