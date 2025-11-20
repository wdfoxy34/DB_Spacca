USE DB_spacca;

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