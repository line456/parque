CREATE DATABASE Tabela;
USE Tabela;

CREATE TABLE Clientes(
id INT PRIMARY KEY IDENTITY(1,1),
nome VARCHAR (255),
idade INT 
);

INSERT INTO Clientes (nome, idade)
VALUES('Aline', 17);

SELECT* FROM Clientes;

CREATE TABLE Brinquedos(
id INT PRIMARY KEY IDENTITY(1,1),
nome VARCHAR(255),
altura_minima INT,
preco FLOAT  
);

INSERT INTO Brinquedos (nome,altura_minima, preco)
VALUES ('Montanha-Russa' ,140 ,15.00),
('Roda-Gigante',100 , 10.00),
('Carrinho de Bate-Bate' , 110 ,12.00),
('Barco Viking ' , 130 ,14.00),
('Castelo do Terror ',120,  13.00);

SELECT* FROM Brinquedos;

CREATE TABLE Comidas(
id INT PRIMARY KEY IDENTITY(1,1),
nome VARCHAR (255),
preco INT 
);

INSERT INTO Comidas(nome,preco)
VALUES('Pipoca',6.00),
('Algodão-Doce', 5.00),
('Cachorro-Quente',8.00),
('Hambúrguer',12.00),
('Refrigerante',5.00),
('Sorvete', 7.00);

SELECT* FROM Comidas;

CREATE TABLE Funcionarios(
id INT PRIMARY KEY IDENTITY (1,1),
nome VARCHAR (255),
salario DECIMAL (20,0) 
);
INSERT INTO Funcionarios(nome,salario)
VALUES ('Ana Paula',2200),
('Marcos Vinícius', 2500),
('Fernanda Lima',2300),
('João Pedro', 2100),
('Luana Martins', 2400),
('Rafael Oliveira', 2200),
('Carla Souza', 2300),
('Diego Almeida' , 2600),
('Bruna Ferreira' , 2500),
('Eduardo Silva' , 2100),
('Tatiane Rocha', 2350);
 SELECT * FROM Funcionarios;

 CREATE TABLE clientes_brinquedos(
 id INT PRIMARY KEY IDENTITY (1,1),
 id_cliente INT,
 id_brinquedo INT,
 FOREIGN KEY (id_cliente) REFERENCES Clientes(id),
 FOREIGN KEY (id_brinquedo) REFERENCES Brinquedos(id)
 );
  SELECT * FROM clientes_brinquedos;

 CREATE TABLE cliente_comida(
 id INT PRIMARY KEY IDENTITY (1,1),
 id_comida INT,
 id_cliente INT,
 FOREIGN KEY (id_comida) REFERENCES Comidas(id),
 FOREIGN KEY (id_cliente) REFERENCES Clientes(id)
 );
 SELECT * FROM cliente_comida;

 CREATE TABLE funcionario_brinquedo(
 id INT PRIMARY KEY IDENTITY (1,1),
 id_funcionario INT,
 id_brinquedo INT,
 FOREIGN KEY (id_funcionario) REFERENCES Funcionarios(id),
 FOREIGN KEY (id_brinquedo) REFERENCES Brinquedos(id)
 );
 SELECT * FROM funcionario_brinquedo;
