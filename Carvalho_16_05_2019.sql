CREATE DATABASE CARVALHO

USE CARVALHO

CREATE TABLE Cliente_PJ
(
	id_Cli_PJ_C smallint Primary Key not null,
	CNPJ char(14) not null,
	razaoSocial varchar(50) not null,
	nome_Cli varchar(50) null,
	quant_func int not null,
	temperatura char(6) null,
	login_C varchar(20) null,
	CONSTRAINT FK_login_C FOREIGN KEY (login_C) references Login_C_Senha(login_C)
);

GO
CREATE TABLE Cliente_PF
(
	id_Cli_PF_C smallint Primary Key not null,
	CPF char(11) not null,
	razaoSocial varchar(50) not null,
	nomeFantasia varchar(50) null,
	quant_func int not null,
	temperatura char(6) null,
	login_C varchar(20) Foreign Key (Login_C_Senha)
);
GO
CREATE TABLE Cliente_Comprador
(
	id_Comp smallint not null Primary Key,
	id_Cli_PF_C smallint Foreign Key (Cliente_PF_C),
	id_Cli_PJ_C smallint Foreign Key (Cliente_PJ_C)
);
GO
CREATE TABLE Cliente_PJ_V
(
	id_Cli_PJ_V smallint Primary Key not null,
	CNPJ char(14) not null,
	razaoSocial varchar(50) not null,
	nomeFantasia varchar(50) null,
	quant_func int not null,
	login_C varchar(20) null Foreign Key (Login_C_Senha)
);
GO
CREATE TABLE Cliente_PF_V
(
	id_Cli_PF_V smallint Primary Key not null,
	CPF char(11) not null,
	razaoSocial varchar(50) not null,
	nome_Cli varchar(50) null,
	quant_func int not null,
	login_C varchar(20) null Foreign Key (Login_C_Senha)
);
GO
CREATE TABLE Cliente_Propietario
(
	id_Prop smallint not null Primary Key,
	id_Cli_PF_V smallint Foreign Key(Cliente_PF_V),
	id_Cli_PJ_V smallint Foreign Key(Cliente_PJ_V)
);
GO
CREATE TABLE Login_C_Senha
(
	login_C varchar(20) not null Primary Key,
	senha_C varchar(30) not null
);

GO
CREATE TABLE TELEFONE_PJ
(
	telefone_movel int not null primary key,
	telefone_movel2 int null,
	telefone_fixo int null,
	CNPJ char(11) Primary Key Foreign Key (Cliente_PJ_C)
);

CREATE TABLE TELEFONE_PF
(
	telefone_movel int not null primary key
	telefone_movel2 int null,
	telefone_fixo int null,
	CPF char(11) Primary Key Foreign Key (Cliente_PF_C)
);

CREATE TABLE ENDERECO_PJ
(
	CNPJ int Primary Key Foreign Key (Cliente_PJ_C),
	logradouro varchar(30) not null,
	CEP char(8) not null,
	numero int not null check (NUMERO > 0),
	complemento varchar(30) null,
	bairro varchar(30) not null,
	cidade varchar(30) not null,
	estado char(2) not null
);

CREATE TABLE ENDERECO_PF
(
	CPF char(11) Primary Key Foreign Key (Cliente_PF_C),
	logradouro varchar(30) not null,
	CEP char(8) not null,
	numero smallint not null check (numero > 0),
	complemento varchar(30) null,
	bairro varchar(30) not null,
	cidade varchar(30) not null,
	estado char(2) not null
);

CREATE TABLE Imov_Terre
(
	id_Imov_T int not null Primary Key,
	vegetacao_Pres varchar(250) not null
);
GO

CREATE TABLE Imov_Com_Res
(
	id_Imov_CR int not null Primary Key,
	area_cons smallint not null,
	quartos tinyint not null,
	banheiros tinyint not null,
	areas_Comuns tinyint not null,
	quintal tinyint null,
	varanda tinyint null,
	area_Lazer tinyint null
);
GO

CREATE TABLE Imovel
(
	id_Imov int not null Primary Key,
	metragem smallint not null,
	logradouro varchar(30) not null,
	CEP char(8) not null,
	numero smallint null check (numero > 0),
	complemento varchar(30) null,
	bairro varchar(30) not null,
	cidade varchar(30) not null,
	estado char(2) not null,
	id_Prop smallint not null Foreign Key(Cliente_Proprietario)
);
GO

CREATE TABLE Funcionario
(
	id_Func smallint Primary Key not null,
	nome_func varchar(40) not null,
	Genero char(1) not null default 'M' check(Genero = 'M' OR Genero 'F'),
	Dt_Nasc date not null,
	CPF char(11) not null,
	Cargo char(1) not null default 'A' check(Cargo = 'A' OR Genero 'C'),
	email varchar(50) not null,
	login_F varchar(20) null Foreign Key (Login_F_Senha)
);
GO

CREATE TABLE ENDERECO_Func
(
	CPF char(11) Primary Key Foreign Key (Funcionario) not null,
	logradouro varchar(30) not null,
	CEP char(8) not null,
	numero smallint not null check (numero > 0),
	complemento varchar(30) null,
	bairro varchar(30) not null,
	cidade varchar(30) not null,
	estado char(2) not null
);
GO

CREATE TABLE TELEFONE_Func
(
	telefone_movel int not null primary key,
	telefone_movel2 int null,
	telefone_fixo int null,
	CPF char(11) Primary Key Foreign Key (Funcionario) not null
);
GO

CREATE TABLE Login_F_Senha
(
	login_F varchar(20) not null Primary Key check (login_F >= 6),
	senha_F varchar(30) not null check (senha_F >= 8)
);
GO

CREATE TABLE Visitas
(
	id_vis int not null Primary Key,
	dia_hora smalldatetime not null,
	id_Comp smallint not null Foreign Key(Cliente_Comprador),
	id_Imov int not null Foreign Key(Imovel),
	id_Func smallint not null Foreign Key(Funcionario)
);
GO

CREATE TABLE Vendas
(
	id_venda int not null Primary Key,
	data_venda date not null default Getdate(),
	id_Comp smallint not null Foreign Key(Cliente_Comprador),
	id_Imov int not null Foreign Key(Imovel),
	id_Func smallint not null Foreign Key(Funcionario),
	id_Prop smallint not null Foreign Key(Cliente_Proprietario)
);

