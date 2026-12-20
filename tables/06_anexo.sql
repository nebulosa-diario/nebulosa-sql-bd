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
