-- Grupo:
-- Gabriel Fernando Pereira Anselmo - RA: 1990581;
-- Miguel da Silva Andrade - RA: 1999118;
-- Nadine Schimidt - RA: 1999412
-- Thiago Siqueira Catharino - RA: 2002273;

-- Banco
CREATE DATABASE IF NOT EXISTS streaming_app;
USE streaming_app;

-- 1) Planos (tabela de domínio)
CREATE TABLE planos (
  id_plano   INT AUTO_INCREMENT PRIMARY KEY,
  nome       VARCHAR(60)  NOT NULL UNIQUE,   -- Ex.: 'Básico', 'Premium', 'Família'
  preco_mensal DECIMAL(8,2) NOT NULL CHECK (preco_mensal >= 0),
  telas      TINYINT UNSIGNED NOT NULL DEFAULT 1,
  qualidade  ENUM('SD','HD','FULLHD','4K') NOT NULL DEFAULT 'HD',
  ativo      TINYINT(1) NOT NULL DEFAULT 1
);

-- 2) Categorias (tabela de domínio)
CREATE TABLE categorias (
  id_categoria INT AUTO_INCREMENT PRIMARY KEY,
  nome         VARCHAR(80) NOT NULL UNIQUE   -- Ex.: 'Drama', 'Comédia', 'Documentário'
);

-- 3) Usuários
CREATE TABLE usuarios (
  id_usuario INT AUTO_INCREMENT PRIMARY KEY,
  nome       VARCHAR(120) NOT NULL,
  email      VARCHAR(160) UNIQUE,
  id_plano   INT NOT NULL,
  criado_em  TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_usuarios_planos
    FOREIGN KEY (id_plano) REFERENCES planos(id_plano)
    ON UPDATE CASCADE
    ON DELETE RESTRICT
);

-- 4) Conteúdos
CREATE TABLE conteudos (
  id_conteudo  INT AUTO_INCREMENT PRIMARY KEY,
  titulo       VARCHAR(200) NOT NULL,
  id_categoria INT NOT NULL,
  duracao_min  INT NOT NULL CHECK (duracao_min > 0),
  lancamento_ano SMALLINT,
  ativo        TINYINT(1) NOT NULL DEFAULT 1,
  CONSTRAINT fk_conteudos_categorias
    FOREIGN KEY (id_categoria) REFERENCES categorias(id_categoria)
    ON UPDATE CASCADE
    ON DELETE RESTRICT
);

-- 5) Assistidos (histórico de consumo)
CREATE TABLE assistidos (
  id_usuario   INT NOT NULL,
  id_conteudo  INT NOT NULL,
  data         DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  progresso_min INT NOT NULL CHECK (progresso_min >= 0),
  PRIMARY KEY (id_usuario, id_conteudo, data), -- Permite múltiplas sessões por conteúdo
  CONSTRAINT fk_assistidos_usuarios
    FOREIGN KEY (id_usuario)  REFERENCES usuarios(id_usuario)
    ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT fk_assistidos_conteudos
    FOREIGN KEY (id_conteudo) REFERENCES conteudos(id_conteudo)
    ON UPDATE CASCADE ON DELETE CASCADE
);

-- Índices úteis (desempenho)
CREATE INDEX idx_assistidos_usuario_data   ON assistidos(id_usuario, data);
CREATE INDEX idx_assistidos_conteudo_data  ON assistidos(id_conteudo, data);
CREATE INDEX idx_conteudos_categoria       ON conteudos(id_categoria);
CREATE INDEX idx_usuarios_plano            ON usuarios(id_plano);

-- ============================================================
-- DADOS DE TESTE PARA streaming_app
-- Cobre múltiplos cenários: planos, categorias, usuários,
-- conteúdos (ativos/inativos) e histórico de assistidos
-- com sessões completas, parciais, repetidas e em diferentes datas.
-- ============================================================

-- =========================
-- 1) PLANOS (5 registros)
-- =========================
INSERT INTO planos (nome, preco_mensal, telas, qualidade, ativo) VALUES
('Mobile',   14.90, 1, 'SD',      1),
('Básico',   24.90, 1, 'HD',      1),
('Standard', 39.90, 2, 'FULLHD',  1),
('Premium',  59.90, 4, '4K',      1),
('Família',  69.90, 4, '4K',      1);

-- =========================
-- 2) CATEGORIAS (8 registros)
-- =========================
INSERT INTO categorias (nome) VALUES
('Drama'),
('Comédia'),
('Documentário'),
('Ação'),
('Ficção'),
('Infantil'),
('Esporte'),
('Música');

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

-- =========================
-- 4) CONTEÚDOS (25 títulos, ativos e inativos, múltiplas categorias)
-- =========================
-- DRAMA
INSERT INTO conteudos (titulo, id_categoria, duracao_min, lancamento_ano, ativo)
SELECT 'Corações Partidos', c.id_categoria, 110, 2022, 1 FROM categorias c WHERE c.nome='Drama';
INSERT INTO conteudos (titulo, id_categoria, duracao_min, lancamento_ano, ativo)
SELECT 'O Último Inverno', c.id_categoria, 95,  2020, 1 FROM categorias c WHERE c.nome='Drama';

-- COMÉDIA
INSERT INTO conteudos (titulo, id_categoria, duracao_min, lancamento_ano, ativo)
SELECT 'Risos em Família', c.id_categoria, 105, 2019, 1 FROM categorias c WHERE c.nome='Comédia';
INSERT INTO conteudos (titulo, id_categoria, duracao_min, lancamento_ano, ativo)
SELECT 'Improviso Total',   c.id_categoria, 88,  2024, 1 FROM categorias c WHERE c.nome='Comédia';

-- DOCUMENTÁRIO
INSERT INTO conteudos (titulo, id_categoria, duracao_min, lancamento_ano, ativo)
SELECT 'Planeta Azul', c.id_categoria, 52, 2021, 1 FROM categorias c WHERE c.nome='Documentário';
INSERT INTO conteudos (titulo, id_categoria, duracao_min, lancamento_ano, ativo)
SELECT 'Cidades Invisíveis', c.id_categoria, 60, 2023, 1 FROM categorias c WHERE c.nome='Documentário';

-- AÇÃO
INSERT INTO conteudos (titulo, id_categoria, duracao_min, lancamento_ano, ativo)
SELECT 'Missão Relâmpago', c.id_categoria, 118, 2024, 1 FROM categorias c WHERE c.nome='Ação';
INSERT INTO conteudos (titulo, id_categoria, duracao_min, lancamento_ano, ativo)
SELECT 'Operação Zero',    c.id_categoria, 101, 2021, 1 FROM categorias c WHERE c.nome='Ação';

-- FICÇÃO
INSERT INTO conteudos (titulo, id_categoria, duracao_min, lancamento_ano, ativo)
SELECT 'Órbita Perdida',  c.id_categoria, 124, 2022, 1 FROM categorias c WHERE c.nome='Ficção';
INSERT INTO conteudos (titulo, id_categoria, duracao_min, lancamento_ano, ativo)
SELECT 'Horizonte Sintético', c.id_categoria, 130, 2020, 0 FROM categorias c WHERE c.nome='Ficção'; -- inativo

-- INFANTIL
INSERT INTO conteudos (titulo, id_categoria, duracao_min, lancamento_ano, ativo)
SELECT 'Aventuras do Tico', c.id_categoria, 75, 2022, 1 FROM categorias c WHERE c.nome='Infantil';
INSERT INTO conteudos (titulo, id_categoria, duracao_min, lancamento_ano, ativo)
SELECT 'Brincadeiras na Nuvem', c.id_categoria, 68, 2021, 1 FROM categorias c WHERE c.nome='Infantil';

-- ESPORTE
INSERT INTO conteudos (titulo, id_categoria, duracao_min, lancamento_ano, ativo)
SELECT 'Final Histórica 2019', c.id_categoria, 140, 2019, 1 FROM categorias c WHERE c.nome='Esporte';
INSERT INTO conteudos (titulo, id_categoria, duracao_min, lancamento_ano, ativo)
SELECT 'Maratona das Cidades', c.id_categoria, 95,  2023, 1 FROM categorias c WHERE c.nome='Esporte';

-- MÚSICA
INSERT INTO conteudos (titulo, id_categoria, duracao_min, lancamento_ano, ativo)
SELECT 'Concerto ao Luar', c.id_categoria, 90, 2020, 1 FROM categorias c WHERE c.nome='Música';
INSERT INTO conteudos (titulo, id_categoria, duracao_min, lancamento_ano, ativo)
SELECT 'Festival do Som',  c.id_categoria, 85, 2024, 1 FROM categorias c WHERE c.nome='Música';

-- MAIS TÍTULOS diversos para densidade:
INSERT INTO conteudos (titulo, id_categoria, duracao_min, lancamento_ano, ativo)
SELECT 'Noite Silenciosa', c.id_categoria, 102, 2018, 1 FROM categorias c WHERE c.nome='Drama';
INSERT INTO conteudos (titulo, id_categoria, duracao_min, lancamento_ano, ativo)
SELECT 'Piadas Internas', c.id_categoria, 77, 2022, 1 FROM categorias c WHERE c.nome='Comédia';
INSERT INTO conteudos (titulo, id_categoria, duracao_min, lancamento_ano, ativo)
SELECT 'Natureza Secreta', c.id_categoria, 54, 2024, 1 FROM categorias c WHERE c.nome='Documentário';
INSERT INTO conteudos (titulo, id_categoria, duracao_min, lancamento_ano, ativo)
SELECT 'Corrida Contra o Tempo', c.id_categoria, 112, 2024, 1 FROM categorias c WHERE c.nome='Ação';
INSERT INTO conteudos (titulo, id_categoria, duracao_min, lancamento_ano, ativo)
SELECT 'Universos Paralelos', c.id_categoria, 121, 2017, 1 FROM categorias c WHERE c.nome='Ficção';
INSERT INTO conteudos (titulo, id_categoria, duracao_min, lancamento_ano, ativo)
SELECT 'Brincando no Parque', c.id_categoria, 63, 2023, 1 FROM categorias c WHERE c.nome='Infantil';
INSERT INTO conteudos (titulo, id_categoria, duracao_min, lancamento_ano, ativo)
SELECT 'Liga dos Campeões - Final', c.id_categoria, 150, 2022, 1 FROM categorias c WHERE c.nome='Esporte';
INSERT INTO conteudos (titulo, id_categoria, duracao_min, lancamento_ano, ativo)
SELECT 'Turnê Mundial ao Vivo', c.id_categoria, 110, 2021, 1 FROM categorias c WHERE c.nome='Música';

-- Mais alguns para enriquecer:
INSERT INTO conteudos (titulo, id_categoria, duracao_min, lancamento_ano, ativo)
SELECT 'Drama Urbano', c.id_categoria, 99, 2023, 1 FROM categorias c WHERE c.nome='Drama';
INSERT INTO conteudos (titulo, id_categoria, duracao_min, lancamento_ano, ativo)
SELECT 'Comédia de Erros', c.id_categoria, 83, 2016, 1 FROM categorias c WHERE c.nome='Comédia';
INSERT INTO conteudos (titulo, id_categoria, duracao_min, lancamento_ano, ativo)
SELECT 'Doc: A Vida no Gelo', c.id_categoria, 58, 2015, 1 FROM categorias c WHERE c.nome='Documentário';

-- =========================
-- 5) ASSISTIDOS
--    Vários cenários: sessões completas/parciais, repetidas, últimos 7 dias e histórico
-- =========================
-- Helper comments:
-- NOW() - INTERVAL X DAY → datas recentes
-- progresso_min >= duracao_min → concluído

-- Ana (Premium) assiste vários conteúdos completos e parciais
INSERT INTO assistidos (id_usuario, id_conteudo, data, progresso_min)
SELECT u.id_usuario, c.id_conteudo, NOW() - INTERVAL 1 DAY, c.duracao_min
FROM usuarios u, conteudos c
WHERE u.nome='Ana Lima' AND c.titulo='Corações Partidos';

INSERT INTO assistidos (id_usuario, id_conteudo, data, progresso_min)
SELECT u.id_usuario, c.id_conteudo, NOW() - INTERVAL 2 DAY, 45
FROM usuarios u, conteudos c
WHERE u.nome='Ana Lima' AND c.titulo='Planeta Azul';

-- Sessões repetidas no mesmo conteúdo (diferentes timestamps)
INSERT INTO assistidos (id_usuario, id_conteudo, data, progresso_min)
SELECT u.id_usuario, c.id_conteudo, NOW() - INTERVAL 10 DAY, 70
FROM usuarios u, conteudos c
WHERE u.nome='Ana Lima' AND c.titulo='Missão Relâmpago';
INSERT INTO assistidos (id_usuario, id_conteudo, data, progresso_min)
SELECT u.id_usuario, c.id_conteudo, NOW() - INTERVAL 9 DAY, 118
FROM usuarios u, conteudos c
WHERE u.nome='Ana Lima' AND c.titulo='Missão Relâmpago';

-- Bruno (Standard) assiste incompleto e depois completa
INSERT INTO assistidos (id_usuario, id_conteudo, data, progresso_min)
SELECT u.id_usuario, c.id_conteudo, NOW() - INTERVAL 15 DAY, 30
FROM usuarios u, conteudos c
WHERE u.nome='Bruno Souza' AND c.titulo='Risos em Família';
INSERT INTO assistidos (id_usuario, id_conteudo, data, progresso_min)
SELECT u.id_usuario, c.id_conteudo, NOW() - INTERVAL 1 DAY, c.duracao_min
FROM usuarios u, conteudos c
WHERE u.nome='Bruno Souza' AND c.titulo='Risos em Família';

-- Carla (Básico) consome infantil e música
INSERT INTO assistidos (id_usuario, id_conteudo, data, progresso_min)
SELECT u.id_usuario, c.id_conteudo, NOW() - INTERVAL 3 DAY, c.duracao_min
FROM usuarios u, conteudos c
WHERE u.nome='Carla Dias' AND c.titulo='Aventuras do Tico';
INSERT INTO assistidos (id_usuario, id_conteudo, data, progresso_min)
SELECT u.id_usuario, c.id_conteudo, NOW() - INTERVAL 30 DAY, 50
FROM usuarios u, conteudos c
WHERE u.nome='Carla Dias' AND c.titulo='Concerto ao Luar';

-- Diego (Mobile) vê documentários (parcial)
INSERT INTO assistidos (id_usuario, id_conteudo, data, progresso_min)
SELECT u.id_usuario, c.id_conteudo, NOW() - INTERVAL 6 DAY, 40
FROM usuarios u, conteudos c
WHERE u.nome='Diego Martins' AND c.titulo='Cidades Invisíveis';

-- Elisa (Premium) binge de Ação e Ficção
INSERT INTO assistidos (id_usuario, id_conteudo, data, progresso_min)
SELECT u.id_usuario, c.id_conteudo, NOW(), c.duracao_min
FROM usuarios u, conteudos c
WHERE u.nome='Elisa Nogueira' AND c.titulo='Operação Zero';
INSERT INTO assistidos (id_usuario, id_conteudo, data, progresso_min)
SELECT u.id_usuario, c.id_conteudo, NOW(), 60
FROM usuarios u, conteudos c
WHERE u.nome='Elisa Nogueira' AND c.titulo='Órbita Perdida';

-- Felipe (Família) completa conteúdos infantis e esportes
INSERT INTO assistidos (id_usuario, id_conteudo, data, progresso_min)
SELECT u.id_usuario, c.id_conteudo, NOW() - INTERVAL 1 DAY, c.duracao_min
FROM usuarios u, conteudos c
WHERE u.nome='Felipe Ramos' AND c.titulo='Brincando no Parque';
INSERT INTO assistidos (id_usuario, id_conteudo, data, progresso_min)
SELECT u.id_usuario, c.id_conteudo, NOW() - INTERVAL 5 DAY, c.duracao_min
FROM usuarios u, conteudos c
WHERE u.nome='Felipe Ramos' AND c.titulo='Liga dos Campeões - Final';

-- Gabriela (Standard) maratona de Música (parcial e completa)
INSERT INTO assistidos (id_usuario, id_conteudo, data, progresso_min)
SELECT u.id_usuario, c.id_conteudo, NOW() - INTERVAL 14 DAY, 30
FROM usuarios u, conteudos c
WHERE u.nome='Gabriela Rocha' AND c.titulo='Festival do Som';
INSERT INTO assistidos (id_usuario, id_conteudo, data, progresso_min)
SELECT u.id_usuario, c.id_conteudo, NOW() - INTERVAL 2 DAY, 110
FROM usuarios u, conteudos c
WHERE u.nome='Gabriela Rocha' AND c.titulo='Turnê Mundial ao Vivo';

-- Henrique (Standard) e Isabela (Básico) — sem histórico para Isabela (teste LEFT JOIN)
INSERT INTO assistidos (id_usuario, id_conteudo, data, progresso_min)
SELECT u.id_usuario, c.id_conteudo, NOW() - INTERVAL 20 DAY, 100
FROM usuarios u, conteudos c
WHERE u.nome='Henrique Alves' AND c.titulo='Corrida Contra o Tempo';
-- Isabela: nenhum INSERT (usuária sem consumo)

-- João (Básico) — conteúdo inativo no histórico (ainda pode existir em assistidos)
INSERT INTO assistidos (id_usuario, id_conteudo, data, progresso_min)
SELECT u.id_usuario, c.id_conteudo, NOW() - INTERVAL 60 DAY, 60
FROM usuarios u, conteudos c
WHERE u.nome='João Pedro' AND c.titulo='Horizonte Sintético'; -- inativo

-- Karen (Mobile) — consumo leve, últimos 7 dias
INSERT INTO assistidos (id_usuario, id_conteudo, data, progresso_min)
SELECT u.id_usuario, c.id_conteudo, NOW() - INTERVAL 2 DAY, 20
FROM usuarios u, conteudos c
WHERE u.nome='Karen Oliveira' AND c.titulo='Piadas Internas';

-- Lucas (Premium) — vários conteúdos, mistura categorias
INSERT INTO assistidos (id_usuario, id_conteudo, data, progresso_min)
SELECT u.id_usuario, c.id_conteudo, NOW(), c.duracao_min
FROM usuarios u, conteudos c
WHERE u.nome='Lucas Ferreira' AND c.titulo='Planeta Azul';
INSERT INTO assistidos (id_usuario, id_conteudo, data, progresso_min)
SELECT u.id_usuario, c.id_conteudo, NOW(), 85
FROM usuarios u, conteudos c
WHERE u.nome='Lucas Ferreira' AND c.titulo='Comédia de Erros';
INSERT INTO assistidos (id_usuario, id_conteudo, data, progresso_min)
SELECT u.id_usuario, c.id_conteudo, NOW() - INTERVAL 1 DAY, 121
FROM usuarios u, conteudos c
WHERE u.nome='Lucas Ferreira' AND c.titulo='Universos Paralelos';

-- Mariana (Família) — Esporte/documentário
INSERT INTO assistidos (id_usuario, id_conteudo, data, progresso_min)
SELECT u.id_usuario, c.id_conteudo, NOW() - INTERVAL 3 DAY, 95
FROM usuarios u, conteudos c
WHERE u.nome='Mariana Costa' AND c.titulo='Maratona das Cidades';
INSERT INTO assistidos (id_usuario, id_conteudo, data, progresso_min)
SELECT u.id_usuario, c.id_conteudo, NOW() - INTERVAL 32 DAY, 54
FROM usuarios u, conteudos c
WHERE u.nome='Mariana Costa' AND c.titulo='Natureza Secreta';

-- Nicolas (Standard) — várias sessões curtas
INSERT INTO assistidos (id_usuario, id_conteudo, data, progresso_min)
SELECT u.id_usuario, c.id_conteudo, NOW() - INTERVAL 1 DAY, 20
FROM usuarios u, conteudos c
WHERE u.nome='Nicolas Braga' AND c.titulo='Risos em Família';
INSERT INTO assistidos (id_usuario, id_conteudo, data, progresso_min)
SELECT u.id_usuario, c.id_conteudo, NOW() - INTERVAL 2 DAY, 25
FROM usuarios u, conteudos c
WHERE u.nome='Nicolas Braga' AND c.titulo='Risos em Família';

-- Olivia (Básico) — infantil completo
INSERT INTO assistidos (id_usuario, id_conteudo, data, progresso_min)
SELECT u.id_usuario, c.id_conteudo, NOW(), 75
FROM usuarios u, conteudos c
WHERE u.nome='Olivia Teixeira' AND c.titulo='Aventuras do Tico';

-- Paulo (Premium) — picos de consumo (últimos 7 e 60 dias)
INSERT INTO assistidos (id_usuario, id_conteudo, data, progresso_min)
SELECT u.id_usuario, c.id_conteudo, NOW(), 118
FROM usuarios u, conteudos c
WHERE u.nome='Paulo Henrique' AND c.titulo='Missão Relâmpago';
INSERT INTO assistidos (id_usuario, id_conteudo, data, progresso_min)
SELECT u.id_usuario, c.id_conteudo, NOW() - INTERVAL 60 DAY, 30
FROM usuarios u, conteudos c
WHERE u.nome='Paulo Henrique' AND c.titulo='Doc: A Vida no Gelo';

-- Queila (Mobile) — música/documentário parcial
INSERT INTO assistidos (id_usuario, id_conteudo, data, progresso_min)
SELECT u.id_usuario, c.id_conteudo, NOW(), 45
FROM usuarios u, conteudos c
WHERE u.nome='Queila Barros' AND c.titulo='Concerto ao Luar';
INSERT INTO assistidos (id_usuario, id_conteudo, data, progresso_min)
SELECT u.id_usuario, c.id_conteudo, NOW() - INTERVAL 8 DAY, 25
FROM usuarios u, conteudos c
WHERE u.nome='Queila Barros' AND c.titulo='Planeta Azul';

-- Rafael (Premium) — muitos completos (bom para HAVING >= 5 no período)
INSERT INTO assistidos (id_usuario, id_conteudo, data, progresso_min)
SELECT u.id_usuario, c.id_conteudo, NOW(), c.duracao_min
FROM usuarios u, conteudos c
WHERE u.nome='Rafael Gomes' AND c.titulo IN ('Risos em Família', 'Improviso Total');
INSERT INTO assistidos (id_usuario, id_conteudo, data, progresso_min)
SELECT u.id_usuario, c.id_conteudo, NOW(), c.duracao_min
FROM usuarios u, conteudos c
WHERE u.nome='Rafael Gomes' AND c.titulo IN ('Missão Relâmpago', 'Operação Zero');
INSERT INTO assistidos (id_usuario, id_conteudo, data, progresso_min)
SELECT u.id_usuario, c.id_conteudo, NOW(), c.duracao_min
FROM usuarios u, conteudos c
WHERE u.nome='Rafael Gomes' AND c.titulo IN ('Planeta Azul');

-- Sofia (Família) — consumo de categorias variadas
INSERT INTO assistidos (id_usuario, id_conteudo, data, progresso_min)
SELECT u.id_usuario, c.id_conteudo, NOW() - INTERVAL 4 DAY, 52
FROM usuarios u, conteudos c
WHERE u.nome='Sofia Mendes' AND c.titulo='Planeta Azul';
INSERT INTO assistidos (id_usuario, id_conteudo, data, progresso_min)
SELECT u.id_usuario, c.id_conteudo, NOW() - INTERVAL 4 DAY, 102
FROM usuarios u, conteudos c
WHERE u.nome='Sofia Mendes' AND c.titulo='Noite Silenciosa';

-- Thiago (Standard) — esporte/música completos e parciais
INSERT INTO assistidos (id_usuario, id_conteudo, data, progresso_min)
SELECT u.id_usuario, c.id_conteudo, NOW(), 150
FROM usuarios u, conteudos c
WHERE u.nome='Thiago Lima' AND c.titulo='Liga dos Campeões - Final';
INSERT INTO assistidos (id_usuario, id_conteudo, data, progresso_min)
SELECT u.id_usuario, c.id_conteudo, NOW(), 60
FROM usuarios u, conteudos c
WHERE u.nome='Thiago Lima' AND c.titulo='Festival do Som';

-- Casos adicionais para robustez (diferentes anos/categorias)
INSERT INTO assistidos (id_usuario, id_conteudo, data, progresso_min)
SELECT (SELECT id_usuario FROM usuarios WHERE nome='Ana Lima'),
       (SELECT id_conteudo FROM conteudos WHERE titulo='Universos Paralelos'),
       NOW() - INTERVAL 200 DAY, 60;

INSERT INTO assistidos (id_usuario, id_conteudo, data, progresso_min)
SELECT (SELECT id_usuario FROM usuarios WHERE nome='Lucas Ferreira'),
       (SELECT id_conteudo FROM conteudos WHERE titulo='Natureza Secreta'),
       NOW() - INTERVAL 12 DAY, 40;

-- Usuário sem nenhuma visualização: Isabela Castro (mantido sem inserts)
-- Usuário com apenas sessões parciais: Diego Martins, Karen Oliveira, Queila Barros
-- Usuário com muitos completos em 7 dias: Rafael Gomes

-- **** EXERCÍCIOS ****
-- 01)
SELECT 
	t.titulo,
    c.nome AS categoria
FROM conteudos t
INNER JOIN categorias c 
		ON t.id_categoria = c.id_categoria
ORDER BY
    c.nome ASC,
    t.titulo ASC;
    
-- 02)
SELECT
    u.id_usuario,
    u.nome,
    u.email
FROM usuarios u
INNER JOIN planos p 
		ON u.id_plano = p.id_plano
WHERE p.nome = 'Premium';

-- 03)
SELECT
    u.nome AS nome_usuario,
    c.titulo,
    a.progresso_min,
    a.data
FROM assistidos a
INNER JOIN usuarios u 
		ON u.id_usuario = a.id_usuario
INNER JOIN conteudos c 
		ON c.id_conteudo = a.id_conteudo
ORDER BY
    nome_usuario ASC,
    a.data DESC;

-- 04)
SELECT
    u.nome AS nome_usuario,
    p.nome AS plano,
    c.titulo,
    a.progresso_min,
    c.duracao_min,
    cat.nome AS categoria
FROM assistidos a
INNER JOIN usuarios u 
		ON u.id_usuario = a.id_usuario
INNER JOIN conteudos c 
		ON c.id_conteudo = a.id_conteudo
INNER JOIN categorias cat 
		ON cat.id_categoria = c.id_categoria
INNER JOIN planos p 
		ON p.id_plano = u.id_plano
WHERE a.progresso_min >= c.duracao_min
ORDER BY u.nome ASC, 
		 c.titulo ASC;

-- 05)         
SELECT 
	cat.nome AS categoria,
    SUM(a.progresso_min) AS total_progresso
FROM assistidos a
INNER JOIN conteudos c
		ON c.id_conteudo = a.id_conteudo
INNER JOIN categorias cat
		ON cat.id_categoria = c.id_categoria
GROUP BY cat.nome
ORDER BY total_progresso DESC;

-- 06)
SELECT
	u.nome AS usuario,
	COUNT(DISTINCT a.id_conteudo) AS qtd_conteudos
FROM assistidos a
INNER JOIN usuarios u
		ON u.id_usuario = a.id_usuario
WHERE a.data >= NOW() - INTERVAL 7 DAY
GROUP BY u.id_usuario, u.nome
HAVING COUNT(DISTINCT id_conteudo) >= 5
ORDER BY qtd_conteudos DESC;         

-- 07)
SET @id_usuario = 2;

SELECT
	c.id_conteudo,
    c.titulo
FROM conteudos c
WHERE c.ativo = 1 
  AND c.id_conteudo NOT IN (
		SELECT a.id_conteudo
        FROM assistidos a
        WHERE a.id_usuario = @id_usuario
)
ORDER BY c.titulo;

-- 08)
-- A.
SELECT
    c.id_conteudo,
    c.titulo,
    (
        SELECT COUNT(DISTINCT a.id_usuario)
        FROM assistidos a
        WHERE a.id_conteudo = c.id_conteudo
        GROUP BY a.id_conteudo
        HAVING MAX(a.progresso_min) >= c.duracao_min
    ) AS usuarios_concluidores
FROM conteudos c
ORDER BY usuarios_concluidores DESC;

-- B.
SELECT
    c.id_conteudo,
    c.titulo,
    COUNT(DISTINCT a.id_usuario) AS usuarios_concluidos
FROM conteudos c
LEFT JOIN assistidos a
       ON a.id_conteudo = c.id_conteudo
GROUP BY c.id_conteudo, c.titulo, c.duracao_min
HAVING MAX(a.progresso_min) >= c.duracao_min
ORDER BY usuarios_concluidos DESC;