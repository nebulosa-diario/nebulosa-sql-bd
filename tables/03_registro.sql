CREATE TABLE IF NOT EXISTS Registro (
	id UUID PRIMARY KEY,
	cod_usuario UUID REFERENCES Usuario(id) NOT NULL,
	cod_localizacao UUID REFERENCES Localizacao(id),
	titulo TEXT,
	conteudo TEXT,
	momento_em TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);