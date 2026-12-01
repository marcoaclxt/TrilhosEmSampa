-- Arquivo de apoio, caso você queira criar tabelas como as aqui criadas para a API funcionar.
-- Você precisa executar os comandos no banco de dados para criar as tabelas,
-- ter este arquivo aqui não significa que a tabela em seu BD estará como abaixo!

/*
comandos para mysql server
*/

CREATE DATABASE trilhosEmSampa;

USE trilhosEmSampa;

CREATE TABLE linha (
	id INT PRIMARY KEY,
	nome VARCHAR(50) NOT NULL,
	cor VARCHAR(45) NOT NULL UNIQUE
);


CREATE TABLE estacao (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(80) NOT NULL UNIQUE,
    fk_linha INT NOT NULL,

    CONSTRAINT fk_estacao_linha
        FOREIGN KEY (fk_linha) REFERENCES linha(id)
);

CREATE TABLE usuario (
	id INT PRIMARY KEY AUTO_INCREMENT,
	nome VARCHAR(50) NOT NULL,
	email VARCHAR(50) NOT NULL,
	senha VARCHAR(50) NOT NULL,
	
	linhaFavorita VARCHAR(45) NOT NULL,
	estacaoFavorita VARCHAR(45) NOT NULL,
	frotaFavorita VARCHAR(45) NOT NULL,
	frequenciaMetro VARCHAR(45) NOT NULL,

	fk_linha INT NOT NULL,
	FOREIGN KEY (fk_linha) REFERENCES linha(id)
);

CREATE TABLE questionario (
	id INT PRIMARY KEY AUTO_INCREMENT,
    pontos INT NOT NULL,
    dt_questionario DATETIME DEFAULT CURRENT_TIMESTAMP NOT NULL,
    
    fk_usuario INT NOT NULL,
    FOREIGN KEY (fk_usuario) REFERENCES usuario(id)
);

CREATE TABLE relato(
	id INT PRIMARY KEY AUTO_INCREMENT,
    mensagem VARCHAR(1200) NOT NULL,
    horario DATETIME DEFAULT CURRENT_TIMESTAMP NOT NULL,
    
    fk_usuario INT NOT NULL,
    FOREIGN KEY (fk_usuario) REFERENCES usuario(id)
);

INSERT INTO relato(mensagem, fk_usuario) VALUES
("Linha verde parada!", 1);

SELECT r.mensagem, DATE_FORMAT(r.horario, '%d/%m/%Y %H:%i:%s') as horario, u.nome as autorNome FROM relato r
JOIN usuario u ON r.fk_usuario = u.id;

select * from questionario;
SELECT 
    nome, 
    pontos AS maior_pontuacao, 
    dt_questionario
FROM (
    SELECT 
        u.nome, 
        q.pontos, 
        q.dt_questionario,
        ROW_NUMBER() OVER (
            PARTITION BY u.id 
            ORDER BY q.pontos DESC, q.dt_questionario DESC
        ) AS rn
    FROM questionario q
    JOIN usuario u ON u.id = q.fk_usuario
) AS ranking
WHERE rn = 1
ORDER BY maior_pontuacao DESC;
-- getUsersQtd
SELECT 
	COUNT(id) 
from usuario;

-- getLinhaFavorita
SELECT
    linha.nome,
    COUNT(*) AS quantidade,
    linha.cor
FROM usuario
JOIN linha ON usuario.fk_linha = linha.id
GROUP BY linha.nome, linha.cor
ORDER BY quantidade DESC;

select * from usuario;



-- Os IDs correspondem aos números das linhas.
INSERT INTO linha (id, nome, cor) VALUES
(1, 'Linha 1 - Azul', '#0455A1'),
(2, 'Linha 2 - Verde', '#007E5E'),
(3, 'Linha 3 - Vermelha', '#EE372F'),
(4, 'Linha 4 - Amarela', '#FFF000'),
(5, 'Linha 5 - Lilás', '#9B3894'),
(15, 'Linha 15 - Prata', '#858D90');


-- Linha 1 - Azul
-- Inclui Luz, Sé, Paraíso, Ana Rosa e Santa Cruz.
INSERT INTO estacao (nome, fk_linha) VALUES
('Tucuruvi', 1),
('Parada Inglesa', 1),
('Jardim São Paulo - Ayrton Senna', 1),
('Santana', 1),
('Carandiru', 1),
('Portuguesa - Tietê', 1),
('Armênia', 1),
('Tiradentes', 1),
('Luz', 1),
('São Bento', 1),
('Sé', 1),
('Japão - Liberdade', 1),
('São Joaquim', 1),
('Vergueiro', 1),
('Paraíso', 1),
('Ana Rosa', 1),
('Vila Mariana', 1),
('Santa Cruz', 1),
('Praça da Árvore', 1),
('Saúde', 1),
('São Judas', 1),
('Conceição', 1),
('Jabaquara', 1);

-- Linha 2 - Verde
-- Paraíso e Ana Rosa já estão vinculadas à Linha 1.
INSERT INTO estacao (nome, fk_linha) VALUES
('Vila Madalena', 2),
('Sumaré', 2),
('Clínicas', 2),
('Consolação', 2),
('Trianon - MASP', 2),
('Brigadeiro', 2),
('Chácara Klabin', 2),
('Santos - Imigrantes', 2),
('Alto do Ipiranga', 2),
('Sacomã', 2),
('Tamanduateí', 2),
('Vila Prudente', 2);

-- Linha 3 - Vermelha
-- Sé já está vinculada à Linha 1.
INSERT INTO estacao (nome, fk_linha) VALUES
('Palmeiras - Barra Funda', 3),
('Marechal Deodoro', 3),
('Santa Cecília', 3),
('República', 3),
('Anhangabaú', 3),
('Pedro II', 3),
('Brás', 3),
('Bresser - Mooca', 3),
('Belém', 3),
('Tatuapé', 3),
('Carrão', 3),
('Penha', 3),
('Vila Matilde', 3),
('Guilhermina - Esperança', 3),
('Patriarca - Vila Ré', 3),
('Artur Alvim', 3),
('Corinthians - Itaquera', 3);

-- Linha 4 - Amarela
-- Luz pertence à Linha 1 e República à Linha 3.
INSERT INTO estacao (nome, fk_linha) VALUES
('Higienópolis - Mackenzie', 4),
('Paulista', 4),
('Oscar Freire', 4),
('Fradique Coutinho', 4),
('Faria Lima', 4),
('Pinheiros', 4),
('Butantã', 4),
('São Paulo - Morumbi', 4),
('Vila Sônia', 4);

-- Linha 5 - Lilás
-- Santa Cruz pertence à Linha 1 e Chácara Klabin à Linha 2.
INSERT INTO estacao (nome, fk_linha) VALUES
('Capão Redondo', 5),
('Campo Limpo', 5),
('Vila das Belezas', 5),
('Giovanni Gronchi', 5),
('Santo Amaro', 5),
('Largo Treze', 5),
('Adolfo Pinheiro', 5),
('Alto da Boa Vista', 5),
('Borba Gato', 5),
('Brooklin', 5),
('Campo Belo', 5),
('Eucaliptos', 5),
('Moema', 5),
('AACD - Servidor', 5),
('Hospital São Paulo', 5);

-- Linha 15 - Prata
INSERT INTO estacao (nome, fk_linha) VALUES
('Oratório', 15),
('São Lucas', 15),
('Camilo Haddad', 15),
('Vila Tolstói', 15),
('Vila União', 15),
('Jardim Planalto', 15),
('Sapopemba', 15),
('Fazenda da Juta', 15),
('São Mateus', 15),
('Jardim Colonial', 15);

SELECT
            linha.nome,
            COUNT(*) AS quantidade,
            linha.cor as cor
FROM usuario
JOIN linha ON usuario.fk_linha = linha.id
        GROUP BY linha.nome, linha.cor
        ORDER BY quantidade DESC;
        
select * from usuario;

select e.nome, count(e.id) from usuario u join estacao e on u.estacaoFavorita = e.id group by e.nome;

select f.nome, count(f.id) from usuario u join frota f on u.frotaFavorita = f.id group by f.nome;



CREATE USER 'trilhos'@'%' identified BY 'trilhos';

GRANT ALL PRIVILEGES ON *.* TO 'trilhos'@'%';

FLUSH PRIVILEGES;

DROP USER 'trilhos'@'%';
