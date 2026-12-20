DROP TABLE IF EXISTS
    tb_emocao,
    tb_colecao,
    tb_tag,
    tb_anexo,
    tb_registro_favorito,
    tb_registro_usuario,
    tb_registro,
    tb_localizacao,
    tb_usuario
CASCADE;

DROP TYPE IF EXISTS emocao_estado;
DROP TYPE IF EXISTS anexo_tipo;


CREATE TYPE anexo_tipo AS ENUM (
	'IMAGEM',
	'VIDEO',
	'AUDIO'
);

CREATE TYPE emocao_estado AS ENUM (
	'PESSIMO',
	'TRISTE',
	'NEUTRO',
	'ALEGRE',
	'RADIANTE'
);

CREATE TABLE tb_usuario (
	id UUID PRIMARY KEY,
	username VARCHAR(64) UNIQUE NOT NULL,
	email VARCHAR(255) UNIQUE NOT NULL,
	nome VARCHAR(255) NOT NULL,
	senha_hash VARCHAR(255) NOT NULL,
	img_perfil VARCHAR(500)
);

CREATE TABLE tb_localizacao (
	id UUID PRIMARY KEY,
	cod_google VARCHAR(255),
	latitude NUMERIC(10,7) NOT NULL,
	longitude NUMERIC(10,7) NOT NULL,
	rotulo VARCHAR(255)
);

CREATE TABLE tb_registro (
	id UUID PRIMARY KEY,
	cod_usuario UUID NOT NULL REFERENCES tb_usuario(id) ON DELETE CASCADE,
	cod_localizacao UUID REFERENCES tb_localizacao(id),
	titulo TEXT,
	conteudo TEXT,
	momento_em TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tb_registro_usuario (
	id UUID PRIMARY KEY,
	cod_registro UUID NOT NULL REFERENCES tb_registro(id) ON DELETE CASCADE,
	cod_usuario UUID NOT NULL REFERENCES tb_usuario(id) ON DELETE CASCADE,

	CONSTRAINT uq_registro_usuario UNIQUE (cod_registro, cod_usuario)
);

CREATE TABLE tb_registro_favorito (
	id UUID PRIMARY KEY,
	cod_registro UUID NOT NULL REFERENCES tb_registro(id) ON DELETE CASCADE,
	cod_usuario UUID NOT NULL REFERENCES tb_usuario(id) ON DELETE CASCADE,

	CONSTRAINT uq_registro_usuario_favorito UNIQUE (cod_registro, cod_usuario)
);

CREATE TABLE tb_anexo (
	id UUID PRIMARY KEY,
	cod_registro UUID NOT NULL REFERENCES tb_registro(id) ON DELETE CASCADE,
	tipo anexo_tipo NOT NULL,
	legenda VARCHAR(255),
	url VARCHAR(500) NOT NULL,
	formato VARCHAR(255) NOT NULL,
	tamanho BIGINT NOT NULL,
	capturado_em TIMESTAMPTZ,
	latitude NUMERIC(10,7),
	longitude NUMERIC(10,7),
	regiao VARCHAR(150)
);

CREATE TABLE tb_tag (
	id UUID PRIMARY KEY,
	cod_usuario UUID NOT NULL REFERENCES tb_usuario(id) ON DELETE CASCADE,
	nome VARCHAR(50) NOT NULL,
	url_banner VARCHAR(500),

	CONSTRAINT uq_usuario_nome UNIQUE (cod_usuario, nome)
);

CREATE TABLE tb_colecao (
	id UUID PRIMARY KEY,
	cod_tag UUID NOT NULL REFERENCES tb_tag(id) ON DELETE CASCADE,
	cod_registro UUID NOT NULL REFERENCES tb_registro(id) ON DELETE CASCADE,

	CONSTRAINT uq_tag_registro UNIQUE (cod_tag, cod_registro)
);

CREATE TABLE tb_emocao (
	id UUID PRIMARY KEY,
	cod_registro UUID UNIQUE NOT NULL REFERENCES tb_registro(id) ON DELETE CASCADE,
	estado emocao_estado NOT NULL,
	data_hora TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);
