CREATE TABLE tb_colecao (
	id UUID PRIMARY KEY,
	cod_tag UUID NOT NULL REFERENCES tb_tag(id) ON DELETE CASCADE,
	cod_registro UUID NOT NULL REFERENCES tb_registro(id) ON DELETE CASCADE,

	CONSTRAINT uq_tag_registro UNIQUE (cod_tag, cod_registro)
);
