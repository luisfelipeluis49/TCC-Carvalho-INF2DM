/*
	Informática 2D
	Imobiliária 
	Equipe 01
	Luís Santana 15
	Paulo Bertanha 19
*/
CREATE DATABASE CARVALHO

GO

USE CARVALHO

GO

CREATE TABLE TERMOMETRO_ACOES
(

	temperatura int not null Primary Key,
	acao_A bit not null,
	acao_B bit not null,
	acao_C bit not null,
	acao_D bit not null,
	acao_E bit not null,
	acao_F bit not null

);
Go 
CREATE TABLE LOGIN_SENHA_C
(

	login_C varchar(20) not null Primary Key,
	senha_C varchar(30) not null

);
GO
CREATE TABLE CLIENTE_G
(

	id_Cli int Primary Key not null IDENTITY,
	nome varchar(50) not null, 
	temperatura int null,
	CONSTRAINT FK_temperatura_CLIENTE_G FOREIGN KEY (temperatura) references Termometro_Acoes(temperatura),
	tipo_Pessoa char(2) not null default 'PF' check(tipo_Pessoa = 'PF' OR tipo_Pessoa = 'PJ'),
	tipo_Cli char(2) not null default 'CC' check(tipo_Cli = 'CC' OR tipo_Cli = 'CI'),
	login_C varchar(20) null,
	CONSTRAINT FK_login_C FOREIGN KEY (login_C) references Login_Senha_C(login_C)

);
GO
CREATE TABLE CLIENTE_PJ
(

	id_Cli int not null,
	CONSTRAINT FK_id_Cli_CLIENTE_PJ FOREIGN KEY (id_Cli) references Cliente_G(id_Cli),
	CNPJ char(14) not null UNIQUE,
	razaoSocial varchar(50) not null,
	quant_func int not null

);
GO
CREATE TABLE CLIENTE_PF
(

	id_Cli int not null,
	CONSTRAINT FK_id_Cli_CLIENTE_PF FOREIGN KEY (id_Cli) references Cliente_G(id_Cli),
	CPF char(11) not null UNIQUE, 
	gênero char(15) null,
	dt_Nasc date not null,
	estado_Civ char(10) not null,
	dependentes tinyint not null,
	pets char(1) default 'N' check(pets = 'N' OR pets = 'S')

);

GO

CREATE TABLE CONTATO

(

	TipoContato varchar(20) not null,
	DesContato varchar(50) not null,
	ObsContato varchar(100) null,
	StatusContato char(1) not null check (StatusContato = 'A' or StatusContato = 'I'),
	id_Cli int not null,
	CONSTRAINT FK_id_Cli_CONTATO FOREIGN KEY (id_Cli) references Cliente_G(id_Cli)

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
	CONSTRAINT FK_id_Cli_ENDERECO FOREIGN KEY (id_Cli) references Cliente_G(id_Cli)

);

GO

CREATE TABLE IMOVEL

(

	id_Imov int not null Primary Key IDENTITY,
	IPTU decimal not null,
	IPTU_Doc int not null,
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
	ponto_Ref varchar(30) null,
	id_Cli int not null,
	CONSTRAINT FK_id_Cli_IMOVEL FOREIGN KEY (id_Cli) references Cliente_G(id_Cli),
	foto_Imov varbinary null

);

GO

CREATE TABLE IMG_IMOV

(
	
	id_Imov int not null,
	CONSTRAINT FK_id_Imov_IMG_IMOV FOREIGN KEY (id_Imov) references Imovel(id_Imov),
	img_Imov_01 varbinary null,
	img_Imov_02 varbinary null,
	img_Imov_03 varbinary null,
	img_Imov_04 varbinary null,
	img_Imov_05 varbinary null,
	img_Imov_06 varbinary null,
	img_Imov_07 varbinary null,
	img_Imov_08 varbinary null,
	img_Imov_09 varbinary null,
	img_Imov_10 varbinary null
);

GO

CREATE TABLE FAVORITOS

(

	id_Cli int not null,
	CONSTRAINT FK_id_Cli_FAVORITOS FOREIGN KEY (id_Cli) references Cliente_G(id_Cli),
	id_Imov int not null,
	CONSTRAINT FK_id_Imov_FAVORITOS FOREIGN KEY (id_Imov) references Imovel(id_Imov)

);

GO

CREATE TABLE CATEGORIA_IMOV

(

	cod_Cat int Primary Key IDENTITY not null,
	nome_Cat char(30) not null

);

GO

CREATE TABLE ITEM

(

	id_Item int Primary Key IDENTITY not null,
	descri char(30) not null,
	cod_Cat int,
	CONSTRAINT FK_cod_Cat_ITEM FOREIGN KEY (cod_Cat) references Categoria_Imov(cod_Cat)

);

GO

CREATE TABLE ITEM_IMOV  

(

	id_Imov int,
	id_Item int,
	quant tinyint not null,
	obs varchar(50) null,
	CONSTRAINT FK_id_Imov_ITEM_IMOV FOREIGN KEY (id_Imov) references Imovel(id_Imov),
	CONSTRAINT FK_id_Item_ITEM_IMOV FOREIGN KEY (id_Item) references Item(id_Item)

);

GO

CREATE TABLE LOGIN_SENHA_F

(

	login_F varchar(20) not null Primary Key,
	senha_F varchar(30) not null,
	nivel_Acesso char(3) not null

);
GO
CREATE TABLE FUNCIONARIO

(

	id_Func int Primary Key not null,
	nome_func varchar(40) not null,
	genero char(1) not null default 'M' check(genero = 'M' OR genero = 'F'),
	dt_Nasc date not null,
	CPF char(11) not null,
	email varchar(50) not null,
	login_F varchar(20) null,
	CONSTRAINT FK_login_F FOREIGN KEY (login_F) references Login_Senha_F(login_F),
	foto_Func varbinary null

);

GO

CREATE TABLE ENDERECO_FUNC

(

	logradouro varchar(30) not null,
	CEP char(8) not null,
	numero int not null check (numero > 0),
	complemento varchar(30) null,
	bairro varchar(30) not null,
	cidade varchar(30) not null,
	estado char(2) not null,
	id_Func int not null,
	CONSTRAINT FK_id_Func_ENDERECO_FUNC FOREIGN KEY (id_Func) references Funcionario(id_Func)

);

GO

CREATE TABLE CONTATO_FUNC

(

	TipoContato varchar(20) not null,
	DesContato varchar(50) not null,
	ObsContato varchar(100) null,
	StatusContato char(1) not null check (StatusContato = 'A' or StatusContato = 'I'),
	id_Func int not null,
	CONSTRAINT FK_id_Func_CONTATO_FUNC FOREIGN KEY (id_Func) references Funcionario(id_Func)

);

GO

CREATE TABLE OPERACAO

(

	id_Opr int not null Primary Key IDENTITY,
	tipo_Opr char(8) not null,
	data_Opr date not null default Getdate(),
	id_Imov int not null,
	CONSTRAINT FK_id_Imov_OPERACAO FOREIGN KEY (id_Imov) references Imovel(id_Imov),
	id_Func int not null,
	CONSTRAINT FK_id_Func_OPERACAO FOREIGN KEY (id_Func) references Funcionario(id_Func)

);

GO

CREATE TABLE DETALHE_OPR

(

	id_Opr int not null,
	CONSTRAINT FK_id_Opr_DETALHE_OPR FOREIGN KEY (id_Opr) references Operacao(id_Opr),
	id_Cli int not null,
	CONSTRAINT FK_id_Cli_DETALHE_OPR FOREIGN KEY (id_Cli) references Cliente_G(id_Cli),
	sit_Cli_Opr bit not null,
	valorEntrada_Opr decimal not null,
	valorParcela_Opr decimal not null,
	valorTotal_Opr decimal not null,

);

GO

CREATE TABLE RODIZIO

(

	senha_Rodizio int not null Primary Key,
	id_Opr int not null,
	CONSTRAINT FK_id_Opr_RODIZIO FOREIGN KEY (id_Opr) references Operacao(id_Opr),
	id_Func int not null,
	CONSTRAINT FK_id_Func_RODIZIO FOREIGN KEY (id_Func) references Funcionario(id_Func)

);

CREATE TABLE CARTORIO

(

	id_Cart int not null Primary Key IDENTITY,
	nome_Cart varchar(60),
	logradouro varchar(30) not null,
	CEP char(8) not null,
	numero int not null check (NUMERO > 0),
	complemento varchar(30) null,
	bairro varchar(30) not null,
	cidade varchar(30) not null,
	estado char(2) not null

);

GO



CREATE TABLE CONTRATOS

(

	num_Cont int not null Primary Key,
	tipo_Cont char(8) not null,
	id_Opr int not null,
	data_Ass smalldatetime not null,
	CONSTRAINT FK_id_Opr_CONTRATOS FOREIGN KEY (id_Opr) REFERENCES OPERACAO(id_Opr),
	id_Cart int not null,
	CONSTRAINT FK_id_Cart FOREIGN KEY (id_Cart) REFERENCES CARTORIO(id_Cart)

);



--DROP DATABASE CARVALHO

