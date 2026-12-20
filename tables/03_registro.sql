CREATE TABLE tb_registro (
	id UUID PRIMARY KEY,
	cod_usuario UUID NOT NULL REFERENCES tb_usuario(id) ON DELETE CASCADE,
	cod_localizacao UUID REFERENCES tb_localizacao(id),
	titulo TEXT,
	conteudo TEXT,
	momento_em TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);
