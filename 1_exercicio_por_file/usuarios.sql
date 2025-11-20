-- =========================
-- 3) USUÁRIOS (20 registros, variados por plano e com emails nulos/únicos)
-- =========================
INSERT INTO usuarios (nome, email, id_plano)
SELECT 'Ana Lima', 'ana@stream.com', p.id_plano FROM planos p WHERE p.nome='Premium';
INSERT INTO usuarios (nome, email, id_plano)
SELECT 'Bruno Souza', 'bruno@stream.com', p.id_plano FROM planos p WHERE p.nome='Standard';
INSERT INTO usuarios (nome, email, id_plano)
SELECT 'Carla Dias', 'carla@stream.com', p.id_plano FROM planos p WHERE p.nome='Básico';
INSERT INTO usuarios (nome, email, id_plano)
SELECT 'Diego Martins', 'diego@stream.com', p.id_plano FROM planos p WHERE p.nome='Mobile';
INSERT INTO usuarios (nome, email, id_plano)
SELECT 'Elisa Nogueira', 'elisa@stream.com', p.id_plano FROM planos p WHERE p.nome='Premium';
INSERT INTO usuarios (nome, email, id_plano)
SELECT 'Felipe Ramos', 'felipe@stream.com', p.id_plano FROM planos p WHERE p.nome='Família';
INSERT INTO usuarios (nome, email, id_plano)
SELECT 'Gabriela Rocha', 'gabriela@stream.com', p.id_plano FROM planos p WHERE p.nome='Standard';
INSERT INTO usuarios (nome, email, id_plano)
SELECT 'Henrique Alves', 'henrique@stream.com', p.id_plano FROM planos p WHERE p.nome='Standard';
INSERT INTO usuarios (nome, email, id_plano)
SELECT 'Isabela Castro', NULL, p.id_plano FROM planos p WHERE p.nome='Básico';
INSERT INTO usuarios (nome, email, id_plano)
SELECT 'João Pedro', 'joao@stream.com', p.id_plano FROM planos p WHERE p.nome='Básico';
INSERT INTO usuarios (nome, email, id_plano)
SELECT 'Karen Oliveira', 'karen@stream.com', p.id_plano FROM planos p WHERE p.nome='Mobile';
INSERT INTO usuarios (nome, email, id_plano)
SELECT 'Lucas Ferreira', 'lucas@stream.com', p.id_plano FROM planos p WHERE p.nome='Premium';
INSERT INTO usuarios (nome, email, id_plano)
SELECT 'Mariana Costa', 'mariana@stream.com', p.id_plano FROM planos p WHERE p.nome='Família';
INSERT INTO usuarios (nome, email, id_plano)
SELECT 'Nicolas Braga', 'nicolas@stream.com', p.id_plano FROM planos p WHERE p.nome='Standard';
INSERT INTO usuarios (nome, email, id_plano)
SELECT 'Olivia Teixeira', 'olivia@stream.com', p.id_plano FROM planos p WHERE p.nome='Básico';
INSERT INTO usuarios (nome, email, id_plano)
SELECT 'Paulo Henrique', 'paulo@stream.com', p.id_plano FROM planos p WHERE p.nome='Premium';
INSERT INTO usuarios (nome, email, id_plano)
SELECT 'Queila Barros', 'queila@stream.com', p.id_plano FROM planos p WHERE p.nome='Mobile';
INSERT INTO usuarios (nome, email, id_plano)
SELECT 'Rafael Gomes', 'rafael@stream.com', p.id_plano FROM planos p WHERE p.nome='Premium';
INSERT INTO usuarios (nome, email, id_plano)
SELECT 'Sofia Mendes', 'sofia@stream.com', p.id_plano FROM planos p WHERE p.nome='Família';
INSERT INTO usuarios (nome, email, id_plano)
SELECT 'Thiago Lima', 'thiago@stream.com', p.id_plano FROM planos p WHERE p.nome='Standard';
