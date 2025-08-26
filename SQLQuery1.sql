CREATE DATABASE parque_diversao
USE parque_diversao

CREATE TABLE Clientes1(
id INT PRIMARY KEY IDENTITY(1,1),
nome VARCHAR(255) ,
idade INT,
)

INSERT INTO Clientes(nome,Idade)
VALUES('Nayara','14')

INSERT INTO Clientes(nome,Idade)
VALUES('Jeova','22')

INSERT INTO Clientes(nome,Idade)
VALUES('Alzenir','32')

INSERT INTO Clientes(nome,Idade)
VALUES('Maxwell','22')

SELECT * FROM Clientes

CREATE TABLE Funcionarios2(
id INT PRIMARY KEY IDENTITY(1,1),
nome VARCHAR(255) , 
salario INT NOT NULL, 
)

INSERT INTO Funcionarios(nome,salario)
VALUES('Ana Paula','2200'),
('Marcos Vinícius ','2500'),
('Fernanda Lima','2300'),
('João Pedro','210000'),
('Luana Martins','240000'),
('Rafael Oliveira','2000'),
('Diego Almeida','2600'),
('Bruna Ferreira','2500'),
('Eduardo Silva','2100'),
('Tatiane Rocha','2350')
SELECT*FROM Funcionarios

CREATE TABLE Comidas3(
id INT PRIMARY KEY IDENTITY(1,1),
nome VARCHAR(255) ,
preco INT NOT NULL,
id_funcionario INT,
FOREIGN KEY (id_funcionario) REFERENCES Funcionarios(id)
)

INSERT INTO Comidas(nome,preco)
VALUES('Pipoca ','600'),
('Algodão-Doce','500'),
('Cachorro-Quente','800'),
('Hambúrguer','1200'),
('Refrigerante','500'),
('Sorvete','700')

SELECT*FROM Comidas

CREATE TABLE Brinquedos4(
id INT PRIMARY KEY IDENTITY(1,1),
nome VARCHAR(255),
preco INT,
altura_minima INT,
id_funcionario INT,
FOREIGN KEY (id_funcionario) REFERENCES Funcionarios(id)
)

INSERT INTO Brinquedos(nome,altura_minima,preco)
VALUES('Montanha-Russa',' 140 ','1500'),
('Roda-Gigante','100',' 1000'),
('Carrinho de Bate-Bate','110','1200'),
('Barco Viking','130','1400'),
('Castelo do Terror','120','1300')

SELECT*FROM Brinquedos

CREATE TABLE comidas_ticket5(
id INT PRIMARY KEY IDENTITY(1,1),
id_cliente INT,
id_comida INT,
FOREIGN KEY (id_cliente) REFERENCES Clientes(id),
FOREIGN KEY (id_comida) REFERENCES Comidas(id)
)

CREATE TABLE brinquedos_ticket6(
id INT PRIMARY KEY IDENTITY(1,1),
id_cliente INT,
id_brinquedo INT,
FOREIGN KEY (id_cliente) REFERENCES Clientes(id),
FOREIGN KEY (id_brinquedo) REFERENCES Brinquedos(id)
)

SELECT * FROM comidas_ticket5