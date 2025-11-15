-- Tabela base para Cliente (Generalização)
CREATE TABLE Cliente (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    email VARCHAR(255) NOT NULL UNIQUE,
    telefone VARCHAR(20),
    endereco_logradouro VARCHAR(255),
    endereco_numero VARCHAR(10),
    endereco_cidade VARCHAR(100),
    endereco_estado CHAR(2),
    endereco_cep CHAR(8)
);

-- Tabela de especialização para Cliente Pessoa Física (PF)
CREATE TABLE ClientePF (
    id_cliente INT PRIMARY KEY,
    cpf CHAR(11) NOT NULL UNIQUE,
    nome VARCHAR(255) NOT NULL,
    data_nascimento DATE,
    -- Chave estrangeira que referencia a tabela base Cliente
    FOREIGN KEY (id_cliente) REFERENCES Cliente(id_cliente) ON DELETE CASCADE
);

-- Tabela de especialização para Cliente Pessoa Jurídica (PJ)
CREATE TABLE ClientePJ (
    id_cliente INT PRIMARY KEY,
    cnpj CHAR(14) NOT NULL UNIQUE,
    razao_social VARCHAR(255) NOT NULL,
    nome_fantasia VARCHAR(255),
    -- Chave estrangeira que referencia a tabela base Cliente
    FOREIGN KEY (id_cliente) REFERENCES Cliente(id_cliente) ON DELETE CASCADE
);

-- Tabela para Formas de Pagamento (Requisito 2)
-- Relacionamento 1-N com Cliente
CREATE TABLE FormaPagamento (
    id_forma_pagamento INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    tipo_pagamento ENUM('Cartão de Crédito', 'Boleto', 'Pix') NOT NULL,
    descricao VARCHAR(100), -- Ex: "Visa final 4022" ou "Chave Pix (Email)"
    dados_pagamento_hash VARCHAR(255), -- Para armazenar de forma segura tokens ou chaves
    FOREIGN KEY (id_cliente) REFERENCES Cliente(id_cliente) ON DELETE CASCADE
);

-- Tabela Pedido (Necessária para o contexto)
CREATE TABLE Pedido (
    id_pedido INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    data_pedido DATETIME DEFAULT CURRENT_TIMESTAMP,
    valor_total DECIMAL(10, 2) NOT NULL,
    status_pedido ENUM('Aguardando Pagamento', 'Pago', 'Em Processamento', 'Enviado', 'Cancelado') NOT NULL,
    FOREIGN KEY (id_cliente) REFERENCES Cliente(id_cliente)
);

-- Tabela Entrega (Requisito 3)
-- Relacionamento 1-1 com Pedido
CREATE TABLE Entrega (
    id_entrega INT AUTO_INCREMENT PRIMARY KEY,
    id_pedido INT NOT NULL UNIQUE, -- Garante o 1-1
    status_entrega ENUM('Processando', 'Em Trânsito', 'Entregue', 'Falha na Entrega') NOT NULL,
    codigo_rastreio VARCHAR(50),
    data_envio DATETIME,
    data_previsao_entrega DATE,
    FOREIGN KEY (id_pedido) REFERENCES Pedido(id_pedido)
);

-- Tabelas de Produto e Itens do Pedido (Contexto)
CREATE TABLE Produto (
    id_produto INT AUTO_INCREMENT PRIMARY KEY,
    nome_produto VARCHAR(255) NOT NULL,
    descricao TEXT,
    preco_unitario DECIMAL(10, 2) NOT NULL,
    estoque INT DEFAULT 0
);

CREATE TABLE PedidoItem (
    id_pedido INT NOT NULL,
    id_produto INT NOT NULL,
    quantidade INT NOT NULL,
    preco_unitario DECIMAL(10, 2) NOT NULL, -- Preço no momento da compra
    PRIMARY KEY (id_pedido, id_produto),
    FOREIGN KEY (id_pedido) REFERENCES Pedido(id_pedido),
    FOREIGN KEY (id_produto) REFERENCES Produto(id_produto)
);
