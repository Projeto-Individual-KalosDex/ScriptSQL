CREATE DATABASE kalosdex;
USE kalosdex;
 
CREATE TABLE usuario (
    idUsuario INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(45),
    email VARCHAR(45) UNIQUE,
    senha VARCHAR(45)
);

CREATE TABLE questionario (
    idQuestionario INT PRIMARY KEY AUTO_INCREMENT,
    nomeTreinador VARCHAR(45),
    pokemonFavorito VARCHAR(45),
    inicialEscolhido VARCHAR(10),
    fkUsuario INT UNIQUE,
    CONSTRAINT fkQuestionarioUsuario FOREIGN KEY (fkUsuario) REFERENCES usuario(idUsuario)
);

CREATE TABLE time (
    idTime INT PRIMARY KEY AUTO_INCREMENT,
    pokemon VARCHAR(45),
    slotTime INT,
    tipo1 VARCHAR(20) NOT NULL,
    tipo2 VARCHAR(20),
    fkQuestionario INT, CONSTRAINT fkQuestionarioTime FOREIGN KEY (fkQuestionario) REFERENCES questionario(idQuestionario)
);