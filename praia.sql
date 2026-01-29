CREATE DATABASE ModelPraia;
USE ModelPraia;

CREATE TABLE Cliente (
    idCliente INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    nomeCliente VARCHAR(50) NOT NULL,
    cpf CHAR(11) UNIQUE NOT NULL
);

CREATE TABLE Funcionario (
    idFuncionario INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    nomeFuncionario VARCHAR(50) NOT NULL,
    cpf CHAR(11) UNIQUE NOT NULL,
    celular CHAR(11) NOT NULL
);

CREATE TABLE Equipamento (
    idEquipamento INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    nomeEquipamento VARCHAR(50) UNIQUE NOT NULL,
    qtd INT NOT NULL,
    valorHora DECIMAL(5,2) NOT NULL
);


CREATE TABLE Aluguel (
    idAluguel INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    idCliente INT NOT NULL,
    idEquipamento INT NOT NULL,
    idFuncionario INT NOT NULL,
    dataHoraRetirada DATETIME NOT NULL,
    dataHoraDevolucao DATETIME,
    valorAPagar DECIMAL(10,2),
    valorPago DECIMAL(10,2),
    pago BIT DEFAULT 0,
    formaPagamento VARCHAR(50),
    qtVezes INT,
    CONSTRAINT fk_Aluguel_Cliente FOREIGN KEY (idCliente) REFERENCES Cliente(idCliente),
    CONSTRAINT fk_Aluguel_Equipamento FOREIGN KEY (idEquipamento) REFERENCES Equipamento(idEquipamento),
    CONSTRAINT fk_Aluguel_Funcionario FOREIGN KEY (idFuncionario) REFERENCES Funcionario(idFuncionario)
);






/*  1) Utilizando o comando ALTER TABLE, adicionar à tabela cliente já criada os seguintes atributos: 
email, cidade, estado, endereço (lembre-se que trata-se de atributo composto)  */
ALTER TABLE Cliente
ADD email VARCHAR(50),
ADD cidade VARCHAR(50),
ADD estado CHAR(2),
ADD tipoLogradouro VARCHAR(20),
ADD nomeLogradouro VARCHAR(50),
ADD numero VARCHAR(10),
ADD complemento VARCHAR(50);







/* 2) Apagar da Tabela Aluguel o atributo idEquipamento, pois criaremos uma outra tabela para conter tal atributo. Use o comando para dropar colunas para fazer isso.  */
/*  REMOVENDO CHAVE ESTRANGEIRA */
ALTER TABLE Aluguel
DROP FOREIGN KEY fk_Aluguel_Equipamento;

/* 2.1)REMOVENDO COLUNA DO ID */ 
ALTER TABLE Aluguel
DROP COLUMN idEquipamento;







/* 3) Criar a tabela associativa AluguelEquipamento com os seguintes atributos:
idAluguemEquipamento PK
idAluguel FK
idEquipamento FK
valorUnitario 
valorItem
quantidade  */ 

CREATE TABLE AluguelEquipamento (
    idAluguelEquipamento INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    idAluguel INT NOT NULL,
    idEquipamento INT NOT NULL,
    valorUnitario DECIMAL(10,2) NOT NULL,
    valorItem DECIMAL(10,2),
    qtd INT DEFAULT 1,
    CONSTRAINT fk_AluguelEquipamento_Aluguel FOREIGN KEY (idAluguel) REFERENCES Aluguel(idAluguel),
    CONSTRAINT fk_AluguelEquipamento_Equipamento FOREIGN KEY (idEquipamento) REFERENCES Equipamento(idEquipamento)
);








/* 4) Inserir 20 clientes segundo o seguinte critério:
Donald, email uol, Santos SP, mora em casa 
Margarida, email uol, São Vicente SP,
Patinhas, email uol, Florianópolis SC, mora em casa 
Huguinho, email gmail, Santos SP,
Luizinho, email gmail, Praia Grande SP,
Zezinho, email gmail, São Vicente SP, mora em casa 
Pardal, email uol, Santos SP, mora em casa 
Zé Carioca, Rio de Janeiro RJ, mora em casa 
Mickey, email hotmail, Recife PE,
Minie,  email gmail, Recife PE,
Pateta,  email gmail, 
Branca de Neve, email hotmail, São Joaquim SC, 
Aladin, email gmail, Belém PA,
Cinderela, email hotmail, Goiania GO, mora em casa 
Mulan , email gmail, Rio das Ostras RJ,
Moana , email gmail, Parati RJ,
Asnésio, email uol, Belo Horizonte MG, 
Maga Patalógica, email gmail, Cubatão SP,
Capitão Boeing, email uol, Manaus AM, mora em casa
Pão Duro Mac Money, email ig, Osasco SP */
INSERT INTO Cliente (nomeCliente, email, cidade, estado, tipoLogradouro, nomeLogradouro, numero, complemento, cpf)
VALUES 
('Donald', 'donald@uol.com', 'Santos', 'SP', 'Rua', 'das Flores', '100', 'casa', '11111111111'),
('Margarida', 'margarida@uol.com', 'São Vicente', 'SP', 'Rua', 'das Laranjeiras', '200', NULL, '22222222222'),
('Patinhas', 'patinhas@uol.com', 'Florianópolis', 'SC', 'Rua', 'das Palmeiras', '50', 'casa', '33333333333'),
('Huguinho', 'huguinho@gmail.com', 'Santos', 'SP', 'Rua', 'das Hortências', '120', NULL, '44444444444'),
('Luizinho', 'luizinho@gmail.com', 'Praia Grande', 'SP', 'Avenida', 'Atlântica', '300', NULL, '55555555555'),
('Zezinho', 'zezinho@gmail.com', 'São Vicente', 'SP', 'Rua', 'das Acácias', '75', 'casa', '66666666666'),
('Pardal', 'pardal@uol.com', 'Santos', 'SP', 'Rua', 'das Azaléias', '22', 'casa', '77777777777'),
('Zé Carioca', 'zecarioca@gmail.com', 'Rio de Janeiro', 'RJ', 'Rua', 'das Orquídeas', '10', 'casa', '88888888888'),
('Mickey', 'mickey@hotmail.com', 'Recife', 'PE', 'Rua', 'dos Girassóis', '12', NULL, '99999999999'),
('Minie', 'minie@gmail.com', 'Recife', 'PE', 'Rua', 'das Violetas', '15', NULL, '12312312312'),
('Pateta', 'pateta@gmail.com', 'Fortaleza', 'CE', 'Rua', 'das Margaridas', '101', NULL, '32132132132'),
('Branca de Neve', 'brancadeneve@hotmail.com', 'São Joaquim', 'SC', 'Rua', 'das Rosas', '18', NULL, '45645645645'),
('Aladin', 'aladin@gmail.com', 'Belém', 'PA', 'Rua', 'das Palmeiras', '200', NULL, '65465465465'),
('Cinderela', 'cinderela@hotmail.com', 'Goiania', 'GO', 'Rua', 'das Camélias', '88', 'casa', '78978978978'),
('Mulan', 'mulan@gmail.com', 'Rio das Ostras', 'RJ', 'Rua', 'das Flores', '77', NULL, '98798798798'),
('Moana', 'moana@gmail.com', 'Parati', 'RJ', 'Rua', 'das Dunas', '33', NULL, '14714714714'),
('Asnésio', 'asnesio@uol.com', 'Belo Horizonte', 'MG', 'Rua', 'das Acácias', '5', NULL, '25825825825'),
('Maga Patalógica', 'maga@gmail.com', 'Cubatão', 'SP', 'Rua', 'das Palmeiras', '12', NULL, '36936936936'),
('Capitão Boeing', 'capitao@uol.com', 'Manaus', 'AM', 'Rua', 'dos Pássaros', '1', 'casa', '15915915915'),
('Pão Duro Mac Money', 'paoduro@ig.com', 'Osasco', 'SP', 'Rua', 'dos Pinheiros', '55', NULL, '75375375375');





/*  5)Inserir 03 funcionários com dados aleatórios, mas com os seguintes nomes:
Cebolinha,
Cascão, 
Chico Bento */
INSERT INTO Funcionario (nomeFuncionario, cpf, celular)
VALUES
('Cebolinha', '12345678901', '13987654321'),
('Cascão', '23456789012', '13976543210'),
('Chico Bento', '34567890123', '13965432109');






/*  6)Inserir os seguintes equipamentos:
Cadeira 02 posições - 50 unidades - R$2,00
Cadeira 04 posições - 100 unidades - R$3,50
Guarda Sol P - 40 unidades - R$2,00
Guarda Sol G - 60 unidades - R$3,00
Mesinha - 30 unidades - R$1,50 */
INSERT INTO Equipamento (nomeEquipamento, qtd, valorHora)
VALUES
('Cadeira 02 posições', 50, 2.00),
('Cadeira 04 posições', 100, 3.50),
('Guarda Sol P', 40, 2.00),
('Guarda Sol G', 60, 3.00),
('Mesinha', 30, 1.50);







-- 7)Inserir o aluguel de 1 cadeiras 2 posições para o Pateta feita pelo Cebolinha, em 08/12/24. Fazer o update da quantidade retirando uma do estoque. 
INSERT INTO Aluguel (idCliente, idFuncionario, dataHoraRetirada)
VALUES (
    (SELECT idCliente FROM Cliente WHERE nomeCliente = 'Pateta'),
    (SELECT idFuncionario FROM Funcionario WHERE nomeFuncionario = 'Cebolinha'),
    '2024-12-08 15:00:00'
);

SET @idAluguel := LAST_INSERT_ID();


INSERT INTO AluguelEquipamento (idAluguel, idEquipamento, valorUnitario, qtd)
VALUES (
    @idAluguel,
    (SELECT idEquipamento FROM Equipamento WHERE nomeEquipamento = 'Cadeira 02 posições'),
    (SELECT valorHora FROM Equipamento WHERE nomeEquipamento = 'Cadeira 02 posições'),
    1
);

UPDATE Equipamento
SET qtd = qtd - 1
WHERE nomeEquipamento = 'Cadeira 02 posições';





-- 8)Inserir o aluguel de 2 cadeiras 4 posições e um guarda sol G para o Mickey feita pelo Chico Bento, em dez 10/12/24. Fazer o update da quantidade retirando do estoque. 
INSERT INTO Aluguel (idCliente, idFuncionario, dataHoraRetirada)
VALUES (
    (SELECT idCliente FROM Cliente WHERE nomeCliente = 'Mickey'),
    (SELECT idFuncionario FROM Funcionario WHERE nomeFuncionario = 'Chico Bento'),
    '2024-12-10 11:00:00'
);

SET @idAluguel := LAST_INSERT_ID();

INSERT INTO AluguelEquipamento (idAluguel, idEquipamento, valorUnitario, qtd)
VALUES
(@idAluguel,
 (SELECT idEquipamento FROM Equipamento WHERE nomeEquipamento = 'Cadeira 04 posições'),
 (SELECT valorHora FROM Equipamento WHERE nomeEquipamento = 'Cadeira 04 posições'),
 2
),
(@idAluguel,
 (SELECT idEquipamento FROM Equipamento WHERE nomeEquipamento = 'Guarda Sol G'),
 (SELECT valorHora FROM Equipamento WHERE nomeEquipamento = 'Guarda Sol G'),
 1
);

UPDATE Equipamento
SET qtd = qtd - 2
WHERE nomeEquipamento = 'Cadeira 04 posições';

UPDATE Equipamento
SET qtd = qtd - 1
WHERE nomeEquipamento = 'Guarda Sol G';







-- 9)Inserir o aluguel de 1 guarda sol P para 3 pessoas quaisquer feita pelo Cebolinha, em 27/12/24. Fazer o update da quantidade retirando do estoque. 
INSERT INTO Aluguel (idCliente, idFuncionario, dataHoraRetirada)
VALUES (
    (SELECT idCliente FROM Cliente WHERE nomeCliente = 'Donald'),
    (SELECT idFuncionario FROM Funcionario WHERE nomeFuncionario = 'Cebolinha'),
    '2024-12-27 10:00:00'
);

SET @idAluguel := LAST_INSERT_ID();

INSERT INTO AluguelEquipamento (idAluguel, idEquipamento, valorUnitario, qtd)
VALUES (
    @idAluguel,
    (SELECT idEquipamento FROM Equipamento WHERE nomeEquipamento = 'Guarda Sol P'),
    (SELECT valorHora FROM Equipamento WHERE nomeEquipamento = 'Guarda Sol P'),
    1
);

UPDATE Equipamento
SET qtd = qtd - 1
WHERE nomeEquipamento = 'Guarda Sol P';


INSERT INTO Aluguel (idCliente, idFuncionario, dataHoraRetirada)
VALUES (
    (SELECT idCliente FROM Cliente WHERE nomeCliente = 'Margarida'),
    (SELECT idFuncionario FROM Funcionario WHERE nomeFuncionario = 'Cebolinha'),
    '2024-12-27 10:00:00'
);

SET @idAluguel := LAST_INSERT_ID();

INSERT INTO AluguelEquipamento (idAluguel, idEquipamento, valorUnitario, qtd)
VALUES (
    @idAluguel,
    (SELECT idEquipamento FROM Equipamento WHERE nomeEquipamento = 'Guarda Sol P'),
    (SELECT valorHora FROM Equipamento WHERE nomeEquipamento = 'Guarda Sol P'),
    1
);

UPDATE Equipamento
SET qtd = qtd - 1
WHERE nomeEquipamento = 'Guarda Sol P';



INSERT INTO Aluguel (idCliente, idFuncionario, dataHoraRetirada)
VALUES (
    (SELECT idCliente FROM Cliente WHERE nomeCliente = 'Patinhas'),
    (SELECT idFuncionario FROM Funcionario WHERE nomeFuncionario = 'Cebolinha'),
    '2024-12-27 10:00:00'
);

SET @idAluguel := LAST_INSERT_ID();

INSERT INTO AluguelEquipamento (idAluguel, idEquipamento, valorUnitario, qtd)
VALUES (
    @idAluguel,
    (SELECT idEquipamento FROM Equipamento WHERE nomeEquipamento = 'Guarda Sol P'),
    (SELECT valorHora FROM Equipamento WHERE nomeEquipamento = 'Guarda Sol P'),
    1
);

UPDATE Equipamento
SET qtd = qtd - 1
WHERE nomeEquipamento = 'Guarda Sol P';


-- 10)Inserir o aluguel de 2 cadeiras 4 posições e um guarda sol G para 6 pessoas aleatórias feitas pelo Chico Bento, em dez 28/12/24. Fazer o update da quantidade retirando do estoque.
INSERT INTO Aluguel (idCliente, idFuncionario, dataHoraRetirada)
VALUES (
    (SELECT idCliente FROM Cliente WHERE nomeCliente='Donald'),
    (SELECT idFuncionario FROM Funcionario WHERE nomeFuncionario='Chico Bento'),
    '2024-12-28 15:00:00'
);
SET @idAluguel := LAST_INSERT_ID();

INSERT INTO AluguelEquipamento (idAluguel, idEquipamento, valorUnitario, qtd)
VALUES
(@idAluguel, (SELECT idEquipamento FROM Equipamento WHERE nomeEquipamento='Cadeira 04 posições'), (SELECT valorHora FROM Equipamento WHERE nomeEquipamento='Cadeira 04 posições'), 2),
(@idAluguel, (SELECT idEquipamento FROM Equipamento WHERE nomeEquipamento='Guarda Sol G'), (SELECT valorHora FROM Equipamento WHERE nomeEquipamento='Guarda Sol G'), 1);

UPDATE Equipamento SET qtd = qtd - 2 WHERE nomeEquipamento='Cadeira 04 posições';
UPDATE Equipamento SET qtd = qtd - 1 WHERE nomeEquipamento='Guarda Sol G';



INSERT INTO Aluguel (idCliente, idFuncionario, dataHoraRetirada)
VALUES (
    (SELECT idCliente FROM Cliente WHERE nomeCliente='Margarida'),
    (SELECT idFuncionario FROM Funcionario WHERE nomeFuncionario='Chico Bento'),
    '2024-12-28 15:00:00'
);
SET @idAluguel := LAST_INSERT_ID();

INSERT INTO AluguelEquipamento (idAluguel, idEquipamento, valorUnitario, qtd)
VALUES
(@idAluguel, (SELECT idEquipamento FROM Equipamento WHERE nomeEquipamento='Cadeira 04 posições'), (SELECT valorHora FROM Equipamento WHERE nomeEquipamento='Cadeira 04 posições'), 2),
(@idAluguel, (SELECT idEquipamento FROM Equipamento WHERE nomeEquipamento='Guarda Sol G'), (SELECT valorHora FROM Equipamento WHERE nomeEquipamento='Guarda Sol G'), 1);

UPDATE Equipamento SET qtd = qtd - 2 WHERE nomeEquipamento='Cadeira 04 posições';
UPDATE Equipamento SET qtd = qtd - 1 WHERE nomeEquipamento='Guarda Sol G';



INSERT INTO Aluguel (idCliente, idFuncionario, dataHoraRetirada)
VALUES (
    (SELECT idCliente FROM Cliente WHERE nomeCliente='Patinhas'),
    (SELECT idFuncionario FROM Funcionario WHERE nomeFuncionario='Chico Bento'),
    '2024-12-28 15:00:00'
);
SET @idAluguel := LAST_INSERT_ID();

INSERT INTO AluguelEquipamento (idAluguel, idEquipamento, valorUnitario, qtd)
VALUES
(@idAluguel, (SELECT idEquipamento FROM Equipamento WHERE nomeEquipamento='Cadeira 04 posições'), (SELECT valorHora FROM Equipamento WHERE nomeEquipamento='Cadeira 04 posições'), 2),
(@idAluguel, (SELECT idEquipamento FROM Equipamento WHERE nomeEquipamento='Guarda Sol G'), (SELECT valorHora FROM Equipamento WHERE nomeEquipamento='Guarda Sol G'), 1);

UPDATE Equipamento SET qtd = qtd - 2 WHERE nomeEquipamento='Cadeira 04 posições';
UPDATE Equipamento SET qtd = qtd - 1 WHERE nomeEquipamento='Guarda Sol G';



INSERT INTO Aluguel (idCliente, idFuncionario, dataHoraRetirada)
VALUES (
    (SELECT idCliente FROM Cliente WHERE nomeCliente='Huguinho'),
    (SELECT idFuncionario FROM Funcionario WHERE nomeFuncionario='Chico Bento'),
    '2024-12-28 15:00:00'
);
SET @idAluguel := LAST_INSERT_ID();

INSERT INTO AluguelEquipamento (idAluguel, idEquipamento, valorUnitario, qtd)
VALUES
(@idAluguel, (SELECT idEquipamento FROM Equipamento WHERE nomeEquipamento='Cadeira 04 posições'), (SELECT valorHora FROM Equipamento WHERE nomeEquipamento='Cadeira 04 posições'), 2),
(@idAluguel, (SELECT idEquipamento FROM Equipamento WHERE nomeEquipamento='Guarda Sol G'), (SELECT valorHora FROM Equipamento WHERE nomeEquipamento='Guarda Sol G'), 1);

UPDATE Equipamento SET qtd = qtd - 2 WHERE nomeEquipamento='Cadeira 04 posições';
UPDATE Equipamento SET qtd = qtd - 1 WHERE nomeEquipamento='Guarda Sol G';



INSERT INTO Aluguel (idCliente, idFuncionario, dataHoraRetirada)
VALUES (
    (SELECT idCliente FROM Cliente WHERE nomeCliente='Luizinho'),
    (SELECT idFuncionario FROM Funcionario WHERE nomeFuncionario='Chico Bento'),
    '2024-12-28 15:00:00'
);
SET @idAluguel := LAST_INSERT_ID();

INSERT INTO AluguelEquipamento (idAluguel, idEquipamento, valorUnitario, qtd)
VALUES
(@idAluguel, (SELECT idEquipamento FROM Equipamento WHERE nomeEquipamento='Cadeira 04 posições'), (SELECT valorHora FROM Equipamento WHERE nomeEquipamento='Cadeira 04 posições'), 2),
(@idAluguel, (SELECT idEquipamento FROM Equipamento WHERE nomeEquipamento='Guarda Sol G'), (SELECT valorHora FROM Equipamento WHERE nomeEquipamento='Guarda Sol G'), 1);

UPDATE Equipamento SET qtd = qtd - 2 WHERE nomeEquipamento='Cadeira 04 posições';
UPDATE Equipamento SET qtd = qtd - 1 WHERE nomeEquipamento='Guarda Sol G';



INSERT INTO Aluguel (idCliente, idFuncionario, dataHoraRetirada)
VALUES (
    (SELECT idCliente FROM Cliente WHERE nomeCliente='Zezinho'),
    (SELECT idFuncionario FROM Funcionario WHERE nomeFuncionario='Chico Bento'),
    '2024-12-28 15:00:00'
);
SET @idAluguel := LAST_INSERT_ID();

INSERT INTO AluguelEquipamento (idAluguel, idEquipamento, valorUnitario, qtd)
VALUES
(@idAluguel, (SELECT idEquipamento FROM Equipamento WHERE nomeEquipamento='Cadeira 04 posições'), (SELECT valorHora FROM Equipamento WHERE nomeEquipamento='Cadeira 04 posições'), 2),
(@idAluguel, (SELECT idEquipamento FROM Equipamento WHERE nomeEquipamento='Guarda Sol G'), (SELECT valorHora FROM Equipamento WHERE nomeEquipamento='Guarda Sol G'), 1);

UPDATE Equipamento SET qtd = qtd - 2 WHERE nomeEquipamento='Cadeira 04 posições';
UPDATE Equipamento SET qtd = qtd - 1 WHERE nomeEquipamento='Guarda Sol G';




-- 11)Listar o nome e os contatos de todos os clientes da barraca em ordem alfabética. 
SELECT nomeCliente, email
FROM Cliente
ORDER BY nomeCliente;





-- 12)Listar o nome e o contato telefônico de todos os funcionários da barraca em ordem alfabética. 
SELECT nomeFuncionario, celular
FROM Funcionario
ORDER BY nomeFuncionario;




-- 13)Listar todos os dados dos aluguéis realizados em ordem de data da mais antiga para a mais nova. 
SELECT *
FROM Aluguel
ORDER BY dataHoraRetirada;




-- 14)Listar nome, cidade e estado de todos os clientes da baixada santista em ordem alfabética por nome. 
SELECT nomeCliente, cidade, estado
FROM Cliente
WHERE cidade IN ('Santos', 'São Vicente', 'Praia Grande')
ORDER BY nomeCliente;




-- 15)Listar todos os produtos e a quantidade de estoque do produto que tem mais itens para o que tem menos. 
SELECT nomeEquipamento, qtd
FROM Equipamento
ORDER BY qtd DESC;




-- 16)Listar o nome, a cidade e o estado de todos os clientes que moram em casa em ordem alfabética. 
SELECT nomeCliente, cidade, estado
FROM Cliente
WHERE complemento = 'casa'
ORDER BY nomeCliente;




-- 17)Listar o nome de todos os clientes e o estado daqueles que não vivem no estado de SP. 
SELECT nomeCliente, estado
FROM Cliente
WHERE estado <> 'SP';




-- 18)Listar o nome de todos os clientes que começam com a letra A. 
SELECT nomeCliente
FROM Cliente
WHERE nomeCliente LIKE 'A%';




-- 19)Listar todos os dados dos clientes que começam com a letra M e vivam no estado de PE. 
SELECT * FROM Cliente
WHERE nomeCliente LIKE 'M%' AND estado = 'PE';




-- 20)Listar apenas as cadeiras e a quantidade que possui em estoque em ordem de quantidade, da que mais possui itens para a que menos possui. 
SELECT nomeEquipamento, qtd
FROM Equipamento
WHERE nomeEquipamento LIKE 'Cadeira%'
ORDER BY qtd DESC;




-- 21)Listar todos os dados dos alugueis que ocorreram entre 25/12 e 31/12 de 2024 em ordem de data da mais antiga para a mais nova.
SELECT *FROM aluguel
WHERE dataHoraRetirada BETWEEN '2024-12-25 00:00:00' AND '2024-12-31 23:59:59'
ORDER BY dataHoraRetirada;


/* PARTE 3 */

/* 1.Criar um aluguel de equipamento para o mês de novembro (qualquer data e hora), qualquer equipamento, qualquer funcionário e qualquer cliente, mas cujo pagamento não tenha sido feito (ficou em aberto).*/
INSERT INTO Aluguel (idCliente, idFuncionario, dataHoraRetirada, pago)
VALUES (5, 1, '2024-11-15 14:00:00', 0);
INSERT INTO AluguelEquipamento (idAluguel, idEquipamento, valorUnitario, valorItem, qtd)
VALUES (5, 1, 2.00, 2.00, 1);


/*2.Listar nome de todos os funcionários, cpf e os aluguéis feitos por ele (apenas a data e que equipamento alugou).*/
SELECT 
    f.nomeFuncionario AS Funcionario,
    f.cpf AS CPF,
    a.dataHoraRetirada AS Data_Aluguel,
    e.nomeEquipamento AS Equipamento
FROM Funcionario f
INNER JOIN Aluguel a 
    ON f.idFuncionario = a.idFuncionario
INNER JOIN AluguelEquipamento ae 
    ON a.idAluguel = ae.idAluguel
INNER JOIN Equipamento e
    ON ae.idEquipamento = e.idEquipamento
ORDER BY f.nomeFuncionario, a.dataHoraRetirada;



/*3.Listar nome do cliente, cpf, datas que ele esteve na praia, quem atendeu este cliente, tudo isto, ordenado por data, da mais nova para a mais antiga, apenas no mês de DEZ24.*/
SELECT 
    c.nomeCliente AS Cliente,
    c.cpf AS CPF,
    a.dataHoraRetirada AS Data_Visita,
    f.nomeFuncionario AS AtendidoPor
FROM Aluguel a
INNER JOIN Cliente c 
    ON a.idCliente = c.idCliente
INNER JOIN Funcionario f
    ON a.idFuncionario = f.idFuncionario
WHERE a.dataHoraRetirada BETWEEN '2024-12-01' AND '2024-12-31 23:59:59'
ORDER BY a.dataHoraRetirada DESC;

/*4*/
 
SELECT
    E.nomeEquipamento,
    COUNT(*) AS vezes_alugado,         -- número de registros de aluguel desse equipamento
    SUM(AE.qtd) AS quantidade_total   -- quantidade total de unidades alugadas
FROM AluguelEquipamento AE
JOIN Equipamento E ON AE.idEquipamento = E.idEquipamento
GROUP BY E.idEquipamento, E.nomeEquipamento
HAVING COUNT(*) > 0
ORDER BY vezes_alugado DESC, quantidade_total DESC;
 
 
/*5*/
-- 5.a Receita recebida (pagamentos efetivos) entre 2024-12-25 e 2025-01-01
SELECT
    SUM(A.valorPago) AS receita_recebida
FROM Aluguel A
WHERE A.dataHoraRetirada BETWEEN '2024-12-25 00:00:00' AND '2025-01-01 23:59:59'
  AND A.pago = 1;
 
-- 5.b Faturamento gerado (soma dos itens dos aluguéis nesse período), independente do pago
SELECT
    SUM(AE.valorItem) AS faturamento_gerado
FROM Aluguel A
JOIN AluguelEquipamento AE ON A.idAluguel = AE.idAluguel
WHERE A.dataHoraRetirada BETWEEN '2024-12-25 00:00:00' AND '2025-01-01 23:59:59';
 
 
/*6*/
UPDATE Equipamento
SET valorHora = ROUND(valorHora * 1.10, 2);
 
 
/*7*/
SELECT
    metodo,
    COUNT(DISTINCT idCliente) AS qtd_clientes
FROM (
    SELECT
        idCliente,
        CASE
            WHEN pago = 0 THEN 'Não Pago'
            WHEN formaPagamento IS NULL OR formaPagamento = '' THEN 'Não Informado'
            ELSE formaPagamento
        END AS metodo
    FROM Aluguel
) t
GROUP BY metodo
ORDER BY qtd_clientes DESC;
 
 
/*8*/
-- 8.a Faturamento gerado por dia em dezembro de 2024 (soma dos itens)
SELECT
    DATE(A.dataHoraRetirada) AS dia,
    SUM(AE.valorItem) AS faturamento_do_dia
FROM Aluguel A
JOIN AluguelEquipamento AE ON A.idAluguel = AE.idAluguel
WHERE A.dataHoraRetirada BETWEEN '2024-12-01 00:00:00' AND '2024-12-31 23:59:59'
GROUP BY DATE(A.dataHoraRetirada)
ORDER BY DATE(A.dataHoraRetirada);
 
-- 8.b Receita recebida por dia em dezembro de 2024 (valorPago, apenas aluguéis marcados como pagos)
SELECT
    DATE(A.dataHoraRetirada) AS dia,
    SUM(A.valorPago) AS receita_recebida_no_dia
FROM Aluguel A
WHERE A.dataHoraRetirada BETWEEN '2024-12-01 00:00:00' AND '2024-12-31 23:59:59'
  AND A.pago = 1
GROUP BY DATE(A.dataHoraRetirada)
ORDER BY DATE(A.dataHoraRetirada);
 
 
/*9*/
DELETE FROM aluguelequipamento
WHERE idAluguel = 5;
 
DELETE FROM aluguel
WHERE idAluguel = 5;
 
/*10*/
SELECT
    E.idEquipamento,
    E.nomeEquipamento,
    COALESCE(SUM(AE.qtd), 0) AS total_qtd_dezembro_2024
FROM Equipamento E
LEFT JOIN AluguelEquipamento AE ON E.idEquipamento = AE.idEquipamento
LEFT JOIN Aluguel A ON AE.idAluguel = A.idAluguel
    AND A.dataHoraRetirada BETWEEN '2024-12-01 00:00:00' AND '2024-12-31 23:59:59'
GROUP BY E.idEquipamento, E.nomeEquipamento
HAVING total_qtd_dezembro_2024 > 0 AND total_qtd_dezembro_2024 < 5
ORDER BY total_qtd_dezembro_2024 ASC;


