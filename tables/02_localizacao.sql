CREATE TABLE tb_localizacao (
	id UUID PRIMARY KEY,
	cod_google VARCHAR(255),
	latitude NUMERIC(10,7) NOT NULL,
	longitude NUMERIC(10,7) NOT NULL,
	rotulo VARCHAR(255)
);
