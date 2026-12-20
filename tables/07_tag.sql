CREATE TABLE IF NOT EXISTS Tag (
	id UUID PRIMARY KEY,
	cod_usuario UUID REFERENCES Usuario(id) NOT NULL,
	nome VARCHAR(50) NOT NULL,
	url_banner VARCHAR(500),

	CONSTRAINT uq_usuario_nome UNIQUE (cod_usuario, nome)
);