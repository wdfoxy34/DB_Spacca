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