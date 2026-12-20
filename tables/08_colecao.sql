CREATE TABLE IF NOT EXISTS Colecao (
	id UUID PRIMARY KEY,
	cod_tag UUID REFERENCES Tag(id) NOT NULL,
	cod_registro UUID REFERENCES Registro(id) NOT NULL,

	CONSTRAINT uq_tag_registro UNIQUE (cod_tag, cod_registro)
);