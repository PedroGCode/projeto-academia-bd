-- ==========================================
-- INSTRUTORES (10)
-- ==========================================

INSERT INTO instrutor (nome, cpf, cref, email, telefone, especialidade) VALUES
('Carlos Henrique Silva','111.111.111-11','GO00001-G','carlos.silva@academia.com','62999990001','Musculação'),
('Mariana Costa Souza','222.222.222-22','GO00002-G','mariana.souza@academia.com','62999990002','Pilates'),
('João Pedro Santos','333.333.333-33','GO00003-G','joao.santos@academia.com','62999990003','Crossfit'),
('Fernanda Oliveira Lima','444.444.444-44','GO00004-G','fernanda.lima@academia.com','62999990004','Funcional'),
('Ricardo Gomes Rocha','555.555.555-55','GO00005-G','ricardo.rocha@academia.com','62999990005','Natação'),
('Patricia Alves Martins','666.666.666-66','GO00006-G','patricia.martins@academia.com','62999990006','Musculação'),
('Lucas Ferreira Costa','777.777.777-77','GO00007-G','lucas.costa@academia.com','62999990007','Yoga'),
('Juliana Ribeiro Melo','888.888.888-88','GO00008-G','juliana.melo@academia.com','62999990008','Spinning'),
('Eduardo Pereira Castro','999.999.999-99','GO00009-G','eduardo.castro@academia.com','62999990009','Muay Thai'),
('Camila Barbosa Nunes','101.101.101-10','GO00010-G','camila.nunes@academia.com','62999990010','Jiu-Jitsu');

-- ==========================================
-- ALUNOS (20)
-- ==========================================

INSERT INTO aluno
(nome, cpf, data_nascimento, email, telefone, endereco, data_cadastro)
VALUES
('Gabriel Silva Souza','100.000.000-01','2001-03-15','gabriel.souza@email.com','62981000001','Rua das Flores, 120','2026-01-05'),
('Ana Clara Lima','100.000.000-02','1998-07-20','ana.lima@email.com','62981000002','Av. Central, 55','2026-01-06'),
('Pedro Henrique Costa','100.000.000-03','1995-12-10','pedro.costa@email.com','62981000003','Rua Goiás, 88','2026-01-07'),
('Larissa Martins','100.000.000-04','2000-09-22','larissa.martins@email.com','62981000004','Rua 10, 300','2026-01-08'),
('Rafael Oliveira','100.000.000-05','1997-04-11','rafael.oliveira@email.com','62981000005','Av. Brasil, 210','2026-01-09'),
('Beatriz Rocha','100.000.000-06','2002-08-17','beatriz.rocha@email.com','62981000006','Rua Aroeira, 41','2026-01-10'),
('Matheus Almeida','100.000.000-07','1999-01-29','matheus.almeida@email.com','62981000007','Rua Palmeiras, 91','2026-01-11'),
('Julia Fernandes','100.000.000-08','2001-06-14','julia.fernandes@email.com','62981000008','Av. Independência, 75','2026-01-12'),
('Thiago Mendes','100.000.000-09','1996-05-03','thiago.mendes@email.com','62981000009','Rua Tocantins, 120','2026-01-13'),
('Amanda Carvalho','100.000.000-10','1998-10-18','amanda.carvalho@email.com','62981000010','Rua Bahia, 90','2026-01-14'),
('Felipe Rodrigues','100.000.000-11','1994-02-05','felipe.rodrigues@email.com','62981000011','Rua 5, 150','2026-01-15'),
('Isabela Santos','100.000.000-12','2000-11-28','isabela.santos@email.com','62981000012','Rua 7, 85','2026-01-16'),
('Gustavo Ribeiro','100.000.000-13','1997-09-09','gustavo.ribeiro@email.com','62981000013','Av. Goiás, 700','2026-01-17'),
('Marina Lopes','100.000.000-14','2001-12-01','marina.lopes@email.com','62981000014','Rua das Acácias, 15','2026-01-18'),
('Bruno Nascimento','100.000.000-15','1993-07-25','bruno.nascimento@email.com','62981000015','Rua do Comércio, 40','2026-01-19'),
('Carolina Dias','100.000.000-16','1999-04-08','carolina.dias@email.com','62981000016','Rua Primavera, 222','2026-01-20'),
('Vinicius Araújo','100.000.000-17','1995-06-30','vinicius.araujo@email.com','62981000017','Av. Anhanguera, 890','2026-01-21'),
('Natália Teixeira','100.000.000-18','2002-02-12','natalia.teixeira@email.com','62981000018','Rua 15, 67','2026-01-22'),
('Leonardo Barbosa','100.000.000-19','1998-08-05','leonardo.barbosa@email.com','62981000019','Rua C, 500','2026-01-23'),
('Paula Vieira','100.000.000-20','2000-05-19','paula.vieira@email.com','62981000020','Rua D, 320','2026-01-24');

-- ==========================================
-- MODALIDADES (10)
-- ==========================================

INSERT INTO modalidade (nome_modalidade, descricao) VALUES
('Musculação','Treinamento de força e hipertrofia'),
('Crossfit','Treino de alta intensidade'),
('Pilates','Fortalecimento e postura'),
('Natação','Condicionamento físico aquático'),
('Funcional','Treino funcional completo'),
('Yoga','Flexibilidade e equilíbrio'),
('Spinning','Ciclismo indoor'),
('Zumba','Dança e condicionamento'),
('Muay Thai','Arte marcial tailandesa'),
('Jiu-Jitsu','Arte marcial de solo');

-- ==========================================
-- EXERCÍCIOS (10)
-- ==========================================

INSERT INTO exercicio (nome_exercicio, grupo_muscular, descricao) VALUES
('Supino Reto','Peitoral','Exercício para desenvolvimento do peitoral'),
('Agachamento Livre','Pernas','Fortalecimento dos membros inferiores'),
('Puxada Frontal','Costas','Trabalho de dorsais'),
('Rosca Direta','Bíceps','Fortalecimento dos bíceps'),
('Tríceps Pulley','Tríceps','Desenvolvimento dos tríceps'),
('Leg Press 45°','Pernas','Treino de quadríceps e glúteos'),
('Desenvolvimento Militar','Ombros','Fortalecimento dos deltoides'),
('Remada Baixa','Costas','Desenvolvimento da musculatura dorsal'),
('Abdominal Crunch','Abdômen','Fortalecimento abdominal'),
('Panturrilha em Pé','Panturrilha','Desenvolvimento da panturrilha');
