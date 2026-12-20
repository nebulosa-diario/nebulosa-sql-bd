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