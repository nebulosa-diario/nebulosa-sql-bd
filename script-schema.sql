CREATE TYPE TIPOS AS ENUM (
	'imagem',
	'video',
	'audio'
);

CREATE TYPE ESTADOS AS ENUM (
	'pessimo',
	'triste',
	'neutro',
	'alegre',
	'radiante'
);

CREATE TABLE IF NOT EXISTS Usuario (
	id UUID PRIMARY KEY,
	username VARCHAR(64) UNIQUE NOT NULL,
	email VARCHAR(255) UNIQUE NOT NULL,
	nome VARCHAR(255) NOT NULL,
	senha_hash VARCHAR(255) NOT NULL,
	img_perfil VARCHAR(500)
);

CREATE TABLE IF NOT EXISTS Localizacao (
	id UUID PRIMARY KEY,
	cod_google VARCHAR(255),
	latitude NUMERIC(10,7) NOT NULL,
	longitude NUMERIC(10,7) NOT NULL,
	rotulo VARCHAR(255)
);

CREATE TABLE IF NOT EXISTS Registro (
	id UUID PRIMARY KEY,
	cod_usuario UUID REFERENCES Usuario(id) NOT NULL,
	cod_localizacao UUID REFERENCES Localizacao(id),
	titulo TEXT,
	conteudo TEXT,
	momento_em TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS Registro_Usuario (
	id UUID PRIMARY KEY,
	cod_registro UUID REFERENCES Registro(id) NOT NULL,
	cod_usuario UUID REFERENCES Usuario(id) NOT NULL,

	CONSTRAINT uq_registro_usuario UNIQUE (cod_registro, cod_usuario)
);

CREATE TABLE IF NOT EXISTS Registro_Favorito (
	id UUID PRIMARY KEY,
	cod_registro UUID REFERENCES Registro(id) NOT NULL,
	cod_usuario UUID REFERENCES Usuario(id) NOT NULL,

	CONSTRAINT uq_registro_usuario_favorito UNIQUE (cod_registro, cod_usuario)
);

CREATE TABLE IF NOT EXISTS Anexo (
	id UUID PRIMARY KEY,
	cod_registro UUID REFERENCES Registro(id) NOT NULL,
	tipo TIPOS NOT NULL,
	legenda VARCHAR(255),
	url VARCHAR(500) NOT NULL,
	formato VARCHAR(255) NOT NULL,
	tamanho BIGINT NOT NULL,
	capturado_em TIMESTAMPTZ,
	latitude NUMERIC(10,7),
	longitude NUMERIC(10,7),
	regiao VARCHAR(150)
);

CREATE TABLE IF NOT EXISTS Tag (
	id UUID PRIMARY KEY,
	cod_usuario UUID REFERENCES Usuario(id) NOT NULL,
	nome VARCHAR(50) NOT NULL,
	url_banner VARCHAR(500),

	CONSTRAINT uq_usuario_nome UNIQUE (cod_usuario, nome)
);

CREATE TABLE IF NOT EXISTS Colecao (
	id UUID PRIMARY KEY,
	cod_tag UUID REFERENCES Tag(id) NOT NULL,
	cod_registro UUID REFERENCES Registro(id) NOT NULL,

	CONSTRAINT uq_tag_registro UNIQUE (cod_tag, cod_registro)
);

CREATE TABLE IF NOT EXISTS Emocao (
	id UUID PRIMARY KEY,
	cod_registro UUID REFERENCES Registro(id) UNIQUE NOT NULL,
	estado ESTADOS NOT NULL,
	data_hora TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);