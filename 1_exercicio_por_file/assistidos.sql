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