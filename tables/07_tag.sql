CREATE TABLE tb_tag (
	id UUID PRIMARY KEY,
	cod_usuario UUID NOT NULL REFERENCES tb_usuario(id) ON DELETE CASCADE,
	nome VARCHAR(50) NOT NULL,
	url_banner VARCHAR(500),

	CONSTRAINT uq_usuario_nome UNIQUE (cod_usuario, nome)
);
