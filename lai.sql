CREATE DATABASE CARVALHO
GO
USE CARVALHO
GO
CREATE TABLE Termometro_Acoes
(
	temperatura int not null Primary Key,
	acao_A bit not null,
	acao_B bit not null,
	acao_C bit not null,
	acao_D bit not null,
	acao_E bit not null,
	acao_F bit not null
);
GO
CREATE TABLE Login_Senha
(
	login_C varchar(20) not null Primary Key,
	senha_C varchar(30) not null
);
GO
CREATE TABLE Cliente_G
(
	id_Cli int Primary Key not null IDENTITY,
	nome varchar(50) not null, 
	temperatura int null,
	CONSTRAINT FK_temperatura FOREIGN KEY (temperatura) references Termometro_Acoes(temperatura),
	tipo_Pessoa char(2) not null default 'PF' check(tipo_Pessoa = 'PF' OR tipo_Pessoa = 'PJ'),
	tipo_Cli char(2) not null default 'CC' check(tipo_Cli = 'CC' OR tipo_Cli = 'CI'),
	login_C varchar(20) null,
	CONSTRAINT FK_login_C FOREIGN KEY (login_C) references Login_Senha(login_C)
);
GO
CREATE TABLE Cliente_PJ
(
	id_Cli int not null,
	CONSTRAINT FK_id_Cli_1 FOREIGN KEY (id_Cli) references Cliente_G(id_Cli),
	CNPJ char(14) not null UNIQUE,
	razaoSocial varchar(50) not null,
	quant_func int not null,
	temperatura char(6) null,
	CONSTRAINT FK_Temperatura FOREIGN KEY (temperatura) references Termometro_Acoes(temperatura)
);
GO
CREATE TABLE Cliente_PF
(
	id_Cli int not null,
	CONSTRAINT FK_id_Cli_2 FOREIGN KEY (id_Cli) references Cliente_G(id_Cli),
	CPF char(11) not null UNIQUE, 
	gênero char(15) null,
	dt_Nasc date not null,
	estado_Civ char(10) not null,
	dependentes tinyint not null,
	pets char(1) default 'N' check(pets = 'N' OR pets = 'S'),
	temperatura char(6) null,
	CONSTRAINT FK_Temperatura_1 FOREIGN KEY (temperatura) references Termometro_Acoes(temperatura)
);
GO
CREATE TABLE CONTATO
(
	TipoContato varchar(20) not null,
	DesContato varchar(50) not null,
	ObsContato varchar(100) null,
	StatusContato char(1) not null check (StatusContato = 'A' or StatusContato = 'I'),
	id_Cli int not null,
	CONSTRAINT FK_id_Cli_3 FOREIGN KEY (id_Cli) references Cliente_G(id_Cli)
);
GO
CREATE TABLE ENDERECO 
(
	id_Cli int not null,
	logradouro varchar(30) not null,
	CEP char(8) not null,
	numero int not null check (NUMERO > 0),
	complemento varchar(30) null,
	bairro varchar(30) not null,
	cidade varchar(30) not null,
	estado char(2) not null,
	CONSTRAINT FK_id_Cli_4 FOREIGN KEY (id_Cli) references Cliente_G(id_Cli)
);
GO
CREATE TABLE Imovel
(
	IPTU decimal not null,
	IPTU_Doc int not null,
	id_Imov int not null Primary Key IDENTITY,
	metro_2 decimal null, 
	finalidade char(2) not null,
	metragem decimal not null,
	logradouro varchar(30) not null,
	CEP char(8) not null,
	numero int null check (numero > 0),
	complemento varchar(30) null,
	bairro varchar(30) not null,
	cidade varchar(30) not null,
	estado char(2) not null,
	id_Cli int not null,
	CONSTRAINT FK_id_Cli_5 FOREIGN KEY (id_Cli) references Cliente_G(id_Cli)
);
GO
CREATE TABLE Categoria_Imovel
(
	cod_Cat int Primary Key IDENTITY not null,
	nome_Cat char(30) not null
);
GO
CREATE TABLE Item
(
	id_Item int Primary Key IDENTITY not null,
	descri char(30) not null,
	cod_Cat int,
	CONSTRAINT FK_cod_Cat FOREIGN KEY (cod_Cat) references Categoria_Imovel(cod_Cat)
);
GO
CREATE TABLE Item_Imov
(
	id_Imov int,
	id_Item int,
	quant tinyint not null,
	obs varchar(50) null,
	CONSTRAINT FK_id_Imov_6 FOREIGN KEY (id_Imov) references Imovel(id_Imov),
	CONSTRAINT FK_id_Item FOREIGN KEY (id_Item) references Item(id_Item)
);
GO
CREATE TABLE Login_Senha_F
(
	login_F varchar(20) not null Primary Key check (login_F >= 6),
	senha_F varchar(30) not null check (senha_F >= 8),
	nivel_Acesso char(3) not null
);
GO
CREATE TABLE Funcionario
(
	id_Func int Primary Key not null,
	nome_func varchar(40) not null,
	genero char(1) not null default 'M' check(genero = 'M' OR genero = 'F'),
	dt_Nasc date not null,
	CPF char(11) not null,
	email varchar(50) not null,
	login_F varchar(20) null,
	CONSTRAINT FK_login_F FOREIGN KEY (login_F) references Login_Senha_F(login_F)
);
GO
CREATE TABLE ENDERECO_Func
(
	logradouro varchar(30) not null,
	CEP char(8) not null,
	numero int not null check (numero > 0),
	complemento varchar(30) null,
	bairro varchar(30) not null,
	cidade varchar(30) not null,
	estado char(2) not null,
	id_Func int not null,
	CONSTRAINT FK_id_Func_1 FOREIGN KEY (id_Func) references Funcionario(id_Func)
);
GO
CREATE TABLE CONTATO_Func
(
	TipoContato varchar(20) not null,
	DesContato varchar(50) not null,
	ObsContato varchar(100) null,
	StatusContato char(1) not null check (StatusContato = 'A' or StatusContato = 'I'),
	id_Func int not null,
	CONSTRAINT FK_id_Func_2 FOREIGN KEY (id_Func) references Funcionario(id_Func)
);
GO
CREATE TABLE Operacao
(
	id_Opr int not null Primary Key,
	tipo_Opr char(8) not null,
	data_Opr date not null default Getdate(),
	valorEntrada_Opr decimal not null,
	valorParcela_Opr decimal not null,
	valorTotal_Opr decimal not null,
	id_Cli int not null,
	CONSTRAINT FK_id_Cli_7 FOREIGN KEY (id_Cli) references Cliente_G(id_Cli),
	id_Imov int not null,
	CONSTRAINT FK_id_Imov_5 FOREIGN KEY (id_Imov) references Imovel(id_Imov),
	id_Func int not null,
	CONSTRAINT FK_id_Func_4 FOREIGN KEY (id_Func) references Funcionario(id_Func)
);
GO
CREATE TABLE Rodizio
(
	senha_Rodizio int not null Primary Key,
	id_Opr int not null,
	CONSTRAINT FK_id_Opr FOREIGN KEY (id_Opr) references Operacao(id_Opr),
	id_Func int not null,
	CONSTRAINT FK_id_Func_3 FOREIGN KEY (id_Func) references Funcionario(id_Func)
);
CREATE TABLE Cartorio
(
	id_Cart int not null Primary Key IDENTITY,
	nome_Cart varchar(60)

	
);
GO

CREATE TABLE Contratos
(
	num_Cont int not null Primary Key,
	id_Opr int not null,
	data_Ass smalldatetime not null,
);
--DROP DATABASE CARVALHO--