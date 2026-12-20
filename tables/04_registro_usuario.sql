CREATE TABLE IF NOT EXISTS Registro_Usuario (
	id UUID PRIMARY KEY,
	cod_registro UUID REFERENCES Registro(id) NOT NULL,
	cod_usuario UUID REFERENCES Usuario(id) NOT NULL,

	CONSTRAINT uq_registro_usuario UNIQUE (cod_registro, cod_usuario)
);