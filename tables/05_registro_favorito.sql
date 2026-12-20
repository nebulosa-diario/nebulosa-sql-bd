CREATE TABLE tb_registro_favorito (
	id UUID PRIMARY KEY,
	cod_registro UUID NOT NULL REFERENCES tb_registro(id) ON DELETE CASCADE,
	cod_usuario UUID NOT NULL REFERENCES tb_usuario(id) ON DELETE CASCADE,

	CONSTRAINT uq_registro_usuario_favorito UNIQUE (cod_registro, cod_usuario)
);
