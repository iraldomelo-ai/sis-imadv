-- Schema de Entidades Centrais
CREATE TABLE people (
    id UUID PRIMARY KEY,
    tipo VARCHAR(20), -- 'fisica' ou 'juridica'
    nome VARCHAR(255),
    documento VARCHAR(20), -- CPF/CNPJ
    contatos JSONB,
    status VARCHAR(50)
);

CREATE TABLE processes (
    id UUID PRIMARY KEY,
    numero_cnj VARCHAR(20) UNIQUE, -- Chave de negócio
    tribunal VARCHAR(100),
    status VARCHAR(50),
    last_external_sync TIMESTAMP,
    snapshot_hash VARCHAR(64)
);

CREATE TABLE movements (
    id UUID PRIMARY KEY,
    process_id UUID REFERENCES processes(id),
    external_id VARCHAR(100),
    descricao TEXT,
    data_ocorrencia TIMESTAMP
);