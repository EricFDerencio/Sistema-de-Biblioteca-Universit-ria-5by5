CREATE DATABASE ERIC_BibliotecaUni5by5
USE ERIC_BibliotecaUni5by5

CREATE TABLE AUTOR(
	Codigo INT IDENTITY(1,1) NOT NULL,
	Nome VARCHAR(100) NOT NULL,
	Nacionalidade VARCHAR(100) NULL,

	CONSTRAINT pk_autor PRIMARY KEY(Codigo)
);

CREATE TABLE Editora(
	Codigo INT IDENTITY(1,1) NOT NULL,
	RazaoSocial VARCHAR(100) NOT NULL,
	NomeFantasia VARCHAR(100) NOT NULL,
	CNPJ CHAR(14) NOT NULL,
	DataFundacao Date,

	CONSTRAINT pk_editora PRIMARY KEY(Codigo)
);

CREATE TABLE Livro(
	ISBN CHAR(13) NOT NULL,
	Titulo VARCHAR(100) NOT NULL,
	CodigoEditora INT NULL,
	AnoPublicacao DATE NULL,
	QuantidadeDisponivel INT,

	CONSTRAINT pk_livro PRIMARY KEY(ISBN),
	CONSTRAINT fk_livro_editora FOREIGN KEY(CodigoEditora) REFERENCES Editora(Codigo),
	CONSTRAINT chk_livro_quantidade CHECK (QuantidadeDisponivel>=0)
);

CREATE TABLE LivroAutor(
	ISBN CHAR(13) NOT NULL,
	CodigoAutor INT NOT NULL,

	CONSTRAINT pk_livroAutor PRIMARY KEY(ISBN,CodigoAutor),
	CONSTRAINT fk_livroAutor_Livro FOREIGN KEY (ISBN) REFERENCES Livro(ISBN),
	CONSTRAINT fk_livroAutor_Autor FOREIGN KEY (CodigoAutor) REFERENCES Autor(Codigo)
);

CREATE TABLE Usuario(
	Identificador INT IDENTITY(1,1) NOT NULL,
	Nome  VARCHAR(100) NOT NULL,
	Email VARCHAR(100) NOT NULL,
	Telefone char(11) NULL,
	DataCadastro DATE DEFAULT GETDATE(),

	CONSTRAINT pk_usuario PRIMARY KEY(Identificador)
);

CREATE TABLE Emprestimo(
	Codigo INT IDENTITY(1,1) NOT NULL,
	IdentificadorUsuario INT NOT NULL,
	ISBN CHAR(13) NOT NULL,
	DataEmprestimo DATE DEFAULT GETDATE(),
	DataPrevistaDevolucao DATE DEFAULT DATEADD(DAY,7,GETDATE()),
	DataRealDevolucao DATE DEFAULT NULL,
	StatusEmprestimo VARCHAR(9) DEFAULT 'ativo',

	CONSTRAINT pk_emprestimo PRIMARY KEY (Codigo),
	CONSTRAINT fk_emprestimo_usuario FOREIGN KEY (IdentificadorUsuario) REFERENCES Usuario(Identificador),
	CONSTRAINT fk_emprestimo_livro FOREIGN KEY (ISBN) REFERENCES Livro(ISBN),
	CONSTRAINT chk_emprestimo_status CHECK (StatusEmprestimo IN ('ativo', 'devolvido', 'atrasado')),
);