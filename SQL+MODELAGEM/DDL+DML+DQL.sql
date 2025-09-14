-- ===========================================
-- CRIAÇÃO DO BANCO E TABELAS
-- ===========================================

CREATE DATABASE VelozCar;
USE VelozCar;

CREATE TABLE Cliente (
    id_cliente INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    cpf CHAR(11) NOT NULL UNIQUE,
    endereco VARCHAR(200),
    telefone VARCHAR(20),
    email VARCHAR(100) UNIQUE,
    data_cadastro DATE NOT NULL
);

CREATE TABLE Funcionario (
    id_funcionario INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    cpf CHAR(11) NOT NULL UNIQUE,
    cargo VARCHAR(50),
    telefone VARCHAR(20),
    email VARCHAR(100) UNIQUE,
    data_admissao DATE NOT NULL
);

CREATE TABLE Veiculo (
    id_veiculo INT PRIMARY KEY AUTO_INCREMENT,
    placa CHAR(7) NOT NULL UNIQUE,
    modelo VARCHAR(100) NOT NULL,
    cor VARCHAR(30),
    ano_fabricacao YEAR NOT NULL,
    valor_diaria DECIMAL(10,2) NOT NULL,
    status ENUM('disponível', 'alugado', 'manutenção') NOT NULL
);

CREATE TABLE Aluguel (
    id_aluguel INT PRIMARY KEY AUTO_INCREMENT,
    id_cliente INT NOT NULL,
    id_funcionario INT NOT NULL,
    id_veiculo INT NOT NULL,
    data_inicio DATE NOT NULL,
    data_fim DATE NOT NULL,
    valor_total DECIMAL(10,2) NOT NULL,
    status ENUM('ativo', 'finalizado', 'atrasado') NOT NULL,
    FOREIGN KEY (id_cliente) REFERENCES Cliente(id_cliente),
    FOREIGN KEY (id_funcionario) REFERENCES Funcionario(id_funcionario),
    FOREIGN KEY (id_veiculo) REFERENCES Veiculo(id_veiculo)
);

CREATE TABLE Pagamento (
    id_pagamento INT PRIMARY KEY AUTO_INCREMENT,
    id_aluguel INT NOT NULL UNIQUE,
    valor DECIMAL(10,2) NOT NULL,
    data_pagamento DATE NOT NULL,
    metodo ENUM('cartão', 'pix', 'boleto') NOT NULL,
    status ENUM('pendente', 'concluído', 'cancelado') NOT NULL,
    FOREIGN KEY (id_aluguel) REFERENCES Aluguel(id_aluguel)
);

CREATE TABLE Manutencao (
    id_manutencao INT PRIMARY KEY AUTO_INCREMENT,
    id_veiculo INT NOT NULL,
    descricao VARCHAR(255) NOT NULL,
    custo DECIMAL(10,2) NOT NULL,
    data_manutencao DATE NOT NULL,
    responsavel VARCHAR(100),
    status ENUM('concluída', 'em andamento') NOT NULL,
    FOREIGN KEY (id_veiculo) REFERENCES Veiculo(id_veiculo)
);

-- ===========================================
-- INSERÇÃO DE REGISTROS
-- ===========================================

INSERT INTO Cliente (nome, cpf, endereco, telefone, email, data_cadastro) VALUES
('Marcos Silva', '12345678901', 'Rua A, 100', '11999990001', 'marcos@email.com', '2023-01-15'),
('Ana Souza', '12345678902', 'Rua B, 200', '11999990002', 'ana@email.com', '2023-02-10'),
('Carlos Pereira', '12345678903', 'Rua C, 300', '11999990003', 'carlos@email.com', '2023-03-05'),
('Beatriz Lima', '12345678904', 'Rua D, 400', '11999990004', 'bia@email.com', '2023-03-25'),
('Fernanda Costa', '12345678905', 'Rua E, 500', '11999990005', 'fernanda@email.com', '2023-04-15'),
('Pedro Alves', '12345678906', 'Rua F, 600', '11999990006', 'pedro@email.com', '2023-05-01'),
('Juliana Dias', '12345678907', 'Rua G, 700', '11999990007', 'juliana@email.com', '2023-05-18'),
('Rafael Torres', '12345678908', 'Rua H, 800', '11999990008', 'rafael@email.com', '2023-06-10');

INSERT INTO Funcionario (nome, cpf, cargo, telefone, email, data_admissao) VALUES
('João Mendes', '22345678901', 'Atendente', '11988880001', 'joao@velozcar.com', '2022-01-10'),
('Maria Oliveira', '22345678902', 'Gerente', '11988880002', 'maria@velozcar.com', '2021-12-01'),
('Lucas Rocha', '22345678903', 'Atendente', '11988880003', 'lucas@velozcar.com', '2022-03-12'),
('Patrícia Gomes', '22345678904', 'Supervisor', '11988880004', 'patricia@velozcar.com', '2022-06-18'),
('Felipe Nunes', '22345678905', 'Mecânico', '11988880005', 'felipe@velozcar.com', '2022-08-30'),
('Carolina Ramos', '22345678906', 'Atendente', '11988880006', 'carolina@velozcar.com', '2023-02-20'),
('Thiago Martins', '22345678907', 'Supervisor', '11988880007', 'thiago@velozcar.com', '2023-03-14'),
('Larissa Pires', '22345678908', 'Mecânica', '11988880008', 'larissa@velozcar.com', '2023-05-01');

INSERT INTO Veiculo (placa, modelo, cor, ano_fabricacao, valor_diaria, status) VALUES
('ABC1D23', 'HB20', 'Preto', 2020, 150.00, 'disponível'),
('DEF4G56', 'Onix', 'Branco', 2021, 140.00, 'disponível'),
('GHI7J89', 'Corolla', 'Prata', 2019, 220.00, 'alugado'),
('JKL0M12', 'Civic', 'Azul', 2022, 250.00, 'disponível'),
('MNO3P45', 'Gol', 'Vermelho', 2018, 120.00, 'manutenção'),
('PQR6S78', 'Argo', 'Cinza', 2020, 130.00, 'disponível'),
('STU9V01', 'Compass', 'Preto', 2021, 300.00, 'disponível'),
('VWX2Y34', 'Ka', 'Branco', 2019, 110.00, 'alugado');

INSERT INTO Aluguel (id_cliente, id_funcionario, id_veiculo, data_inicio, data_fim, valor_total, status) VALUES
(1, 1, 3, '2023-06-01', '2023-06-07', 1540.00, 'finalizado'),
(2, 2, 8, '2023-06-05', '2023-06-10', 550.00, 'finalizado'),
(3, 3, 1, '2023-06-15', '2023-06-20', 750.00, 'finalizado'),
(4, 1, 2, '2023-07-01', '2023-07-05', 560.00, 'finalizado'),
(5, 6, 7, '2023-07-10', '2023-07-15', 1500.00, 'finalizado'),
(6, 4, 4, '2023-08-01', '2023-08-08', 2000.00, 'finalizado'),
(7, 2, 6, '2023-08-15', '2023-08-18', 390.00, 'finalizado'),
(8, 3, 5, '2023-08-20', '2023-08-25', 600.00, 'atrasado');

INSERT INTO Pagamento (id_aluguel, valor, data_pagamento, metodo, status) VALUES
(1, 1540.00, '2023-06-07', 'cartão', 'concluído'),
(2, 550.00, '2023-06-10', 'pix', 'concluído'),
(3, 750.00, '2023-06-20', 'boleto', 'concluído'),
(4, 560.00, '2023-07-05', 'cartão', 'concluído'),
(5, 1500.00, '2023-07-15', 'pix', 'concluído'),
(6, 2000.00, '2023-08-08', 'boleto', 'concluído'),
(7, 390.00, '2023-08-18', 'cartão', 'concluído'),
(8, 600.00, '2023-08-25', 'pix', 'pendente');

INSERT INTO Manutencao (id_veiculo, descricao, custo, data_manutencao, responsavel, status) VALUES
(5, 'Troca de óleo e filtros', 300.00, '2023-07-01', 'Felipe Nunes', 'concluída'),
(5, 'Revisão de freios', 500.00, '2023-08-10', 'Larissa Pires', 'concluída'),
(3, 'Troca de pneus', 1200.00, '2023-05-15', 'Felipe Nunes', 'concluída'),
(8, 'Troca de bateria', 400.00, '2023-07-20', 'Larissa Pires', 'concluída'),
(2, 'Alinhamento e balanceamento', 200.00, '2023-06-30', 'Thiago Martins', 'concluída'),
(6, 'Troca de correia dentada', 800.00, '2023-08-05', 'Felipe Nunes', 'em andamento'),
(1, 'Revisão elétrica', 600.00, '2023-08-12', 'Larissa Pires', 'concluída'),
(4, 'Troca de amortecedores', 1500.00, '2023-08-18', 'Thiago Martins', 'em andamento');

-- ===========================================
-- ATUALIZAÇÕES DE EXEMPLO
-- ===========================================

-- Cliente mudou de endereço
UPDATE Cliente SET endereco = 'Rua Nova, 123' WHERE id_cliente = 1;

-- Veículo saiu da manutenção e voltou a ficar disponível
UPDATE Veiculo SET status = 'disponível' WHERE id_veiculo = 5;

-- ===========================================
-- CONSULTAS DQL
-- ===========================================

-- Quantidade de clientes cadastrados por mês
SELECT MONTH(data_cadastro) AS mes, COUNT(*) AS total_clientes
FROM Cliente
GROUP BY MONTH(data_cadastro);

-- Salário médio por cargo dos funcionários (simulação usando COUNT)
SELECT cargo, COUNT(*) AS qtd_funcionarios
FROM Funcionario
GROUP BY cargo;

-- Valor médio da diária por ano de fabricação
SELECT ano_fabricacao, AVG(valor_diaria) AS diaria_media
FROM Veiculo
GROUP BY ano_fabricacao;

-- Receita total de aluguéis por status
SELECT status, SUM(valor_total) AS receita_total
FROM Aluguel
GROUP BY status;

-- Total de pagamentos por método
SELECT metodo, SUM(valor) AS total_pago
FROM Pagamento
GROUP BY metodo;

-- Custo total de manutenção por veículo
SELECT id_veiculo, SUM(custo) AS custo_total
FROM Manutencao
GROUP BY id_veiculo;

-- ===========================================
-- CONSULTAS COM JOIN
-- ===========================================

-- Clientes e seus aluguéis
SELECT c.nome AS cliente, a.id_aluguel, a.status, a.valor_total
FROM Cliente c
INNER JOIN Aluguel a ON c.id_cliente = a.id_cliente;

-- Veículos com suas manutenções
SELECT v.modelo, v.placa, m.descricao, m.custo, m.status
FROM Veiculo v
LEFT JOIN Manutencao m ON v.id_veiculo = m.id_veiculo;
