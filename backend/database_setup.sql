-- Database Schema for Inovaif Application

-- 1. Independent Tables

CREATE TABLE IF NOT EXISTS aluna (
    id_aluna SERIAL PRIMARY KEY,
    mat_aluna VARCHAR(255) UNIQUE NOT NULL,
    nome_aluna VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL
);

CREATE TABLE IF NOT EXISTS professora (
    id_professora SERIAL PRIMARY KEY,
    mat_professora VARCHAR(255) UNIQUE NOT NULL,
    nome_professora VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    perfil_gestora BOOLEAN DEFAULT FALSE
);

CREATE TABLE IF NOT EXISTS area_conhecimento (
    id_area_conhecimento SERIAL PRIMARY KEY,
    area VARCHAR(255) NOT NULL,
    area_sigla VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS componente_curricular (
    id_componente_curricular SERIAL PRIMARY KEY,
    componente_curricular VARCHAR(255) NOT NULL
);

CREATE TABLE IF NOT EXISTS tipos_objetivos (
    id_tipo_objetivos SERIAL PRIMARY KEY,
    tipo_objetivos VARCHAR(255) NOT NULL
);

CREATE TABLE IF NOT EXISTS etapa (
    id_etapa SERIAL PRIMARY KEY,
    etapa VARCHAR(255) NOT NULL
);

-- 2. Tables with dependencies

CREATE TABLE IF NOT EXISTS objetivos_aprendizagem (
    id_objetivo_aprendizagem SERIAL PRIMARY KEY,
    objetivo_aprendizagem TEXT NOT NULL,
    id_area_conhecimento INTEGER REFERENCES area_conhecimento(id_area_conhecimento)
);

CREATE TABLE IF NOT EXISTS tipo_objAprend_etapa (
    id_tipoObj_objApren_etapa SERIAL PRIMARY KEY,
    id_tipo_objetivos INTEGER REFERENCES tipos_objetivos(id_tipo_objetivos),
    id_objetivo_aprendizagem INTEGER REFERENCES objetivos_aprendizagem(id_objetivo_aprendizagem),
    id_etapa INTEGER REFERENCES etapa(id_etapa),
    id_area_conhecimento INTEGER REFERENCES area_conhecimento(id_area_conhecimento)
);

CREATE TABLE IF NOT EXISTS encontro (
    id_encontro SERIAL PRIMARY KEY,
    titulo_encontro VARCHAR(255) NOT NULL,
    descricao_encontro TEXT,
    criterios_avaliacao TEXT,
    sala VARCHAR(100),
    num_vagas INTEGER,
    data_inicio DATE,
    hora_inicio TIME,
    hora_fim TIME,
    repete VARCHAR(50),
    disponivel_inscricao VARCHAR(3) DEFAULT 'Não', -- 'Sim' or 'Não'
    id_professora INTEGER REFERENCES professora(id_professora),
    id_area_conhecimento INTEGER REFERENCES area_conhecimento(id_area_conhecimento),
    id_componente_curricular INTEGER REFERENCES componente_curricular(id_componente_curricular),
    id_tipoObj_objApren_etapa INTEGER REFERENCES tipo_objAprend_etapa(id_tipoObj_objApren_etapa),
    data_cadastro TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS inscricao (
    id_inscricao SERIAL PRIMARY KEY,
    id_encontro INTEGER REFERENCES encontro(id_encontro) ON DELETE CASCADE,
    id_aluna INTEGER REFERENCES aluna(id_aluna) ON DELETE CASCADE,
    data_inscricao TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 3. Optional: Insert initial Seed Data (Examples)
-- You may want to populate tables like area_conhecimento, componente_curricular, etc. manually in pgAdmin.
