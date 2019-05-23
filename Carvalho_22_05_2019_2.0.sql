CREATE DATABASE CARVALHO

USE CARVALHO

CREATE TABLE Login_Senha
(
	login_C varchar(20) not null Primary Key,
	senha_C varchar(30) not null
);
GO
CREATE TABLE Cliente_G
(
	id_Cli smallint Primary Key not null IDENTITY,
	nome varchar(50) not null, --Nome que o cliente quer ser chamado
	temperatura char(6) null,
	tipo_Cli char(2) not null default 'PF' check(tipo_Cli = 'PF' OR tipo_Cli = 'PJ'),
	login_C varchar(20) null,
	CONSTRAINT FK_login_C FOREIGN KEY (login_C) references Login_Senha(login_C)
);
GO
CREATE TABLE Cliente_PJ
(
	id_Cli smallint not null,
	CONSTRAINT FK_id_Cli_1 FOREIGN KEY (id_Cli) references Cliente_G(id_Cli),
	CNPJ char(14) not null UNIQUE,
	razaoSocial varchar(50) not null, --Nome cadastrado no O.I
	nome_Fan varchar(50) null,--Nome Comercial
	quant_func int not null,
	temperatura char(6) null,
);
GO
CREATE TABLE Cliente_PF
(
	id_Cli smallint not null,
	CONSTRAINT FK_id_Cli_2 FOREIGN KEY (id_Cli) references Cliente_G(id_Cli),
	CPF char(11) not null,
	nomeCompleto varchar(50) not null, --Nome Completo do Cliente
	gênero char(15) null,
	dt_Nasc date not null,
	estado_Civ char(10) not null,
	dependentes tinyint not null,
	pets char(1) default 'N' check(pets = 'N' OR pets = 'S'),
	temperatura char(6) null,
);
GO
CREATE TABLE CONTATO
(
	TipoContato varchar(20) not null,
	DesContato varchar(50) not null,
	ObsContato varchar(100) null,
	StatusContato char(1) not null check (StatusContato = 'A' or StatusContato = 'I'),
	id_Cli smallint not null,
	CONSTRAINT FK_id_Cli_3 FOREIGN KEY (id_Cli) references Cliente_G(id_Cli)
);
GO
CREATE TABLE ENDERECO 
(
	id_Cli smallint not null,
	logradouro varchar(30) not null,
	CEP char(8) not null,
	numero int not null check (NUMERO > 0),
	complemento varchar(30) null,
	bairro varchar(30) not null,
	cidade varchar(30) not null,
	estado char(2) not null,
	CONSTRAINT FK_id_Cli_4 FOREIGN KEY (id_Cli) references Cliente_G(id_Cli)
);
--Modificação--
GO
CREATE TABLE Imovel
(
	IPTU decimal not null,
	IPTU_Doc int not null,
	id_Imov smallint not null Primary Key IDENTITY,
	metro_2 money null, --Pre�o do Metro Quadrado
	categoria char(2) not null,
	metragem float not null,
	logradouro varchar(30) not null,
	CEP char(8) not null,
	numero smallint null check (numero > 0),
	complemento varchar(30) null,
	bairro varchar(30) not null,
	cidade varchar(30) not null,
	estado char(2) not null,
	id_Cli smallint not null,
	CONSTRAINT FK_id_Cli_5 FOREIGN KEY (id_Cli) references Cliente_G(id_Cli)
);
GO
CREATE TABLE Categoria_Imovel
(
	cod_Cat smallint Primary Key IDENTITY not null,
	nome_Cat char(30) not null
);
GO
CREATE TABLE Item
(
	id_Item smallint Primary Key IDENTITY not null,
	descri char(30) not null,
	cod_Cat smallint,
	CONSTRAINT FK_cod_Cat FOREIGN KEY (cod_Cat) references Categoria_Imovel(cod_Cat)
);
GO
CREATE TABLE Item_Imov
(
	id_Imov smallint,
	id_Item smallint,
	quant tinyint not null,
	obs varchar(50) null,
	CONSTRAINT FK_id_Imov_6 FOREIGN KEY (id_Imov) references Imovel(id_Imov),
	CONSTRAINT FK_id_Item FOREIGN KEY (id_Item) references Item(id_Item)
);
--Fim da modificação--
GO
CREATE TABLE Login_Senha_F
(
	login_F varchar(20) not null Primary Key check (login_F >= 6),
	senha_F varchar(30) not null check (senha_F >= 8)
);
GO
CREATE TABLE Funcionario
(
	id_Func smallint Primary Key not null,
	nome_func varchar(40) not null,
	genero char(1) not null default 'M' check(genero = 'M' OR genero = 'F'),
	dt_Nasc date not null,
	CPF char(11) not null,
	cargo char(1) not null default 'A' check(cargo = 'A' OR cargo = 'C'),
	email varchar(50) not null,
	login_F varchar(20) null,
	CONSTRAINT FK_login_F FOREIGN KEY (login_F) references Login_Senha_F(login_F)
);
GO
CREATE TABLE ENDERECO_Func
(
	logradouro varchar(30) not null,
	CEP char(8) not null,
	numero smallint not null check (numero > 0),
	complemento varchar(30) null,
	bairro varchar(30) not null,
	cidade varchar(30) not null,
	estado char(2) not null,
	id_Func smallint not null,
	CONSTRAINT FK_id_Func_1 FOREIGN KEY (id_Func) references Funcionario(id_Func)
);
GO
CREATE TABLE TELEFONE_Func
(
	telefone_movel int not null,
	telefone_movel2 int null,
	telefone_fixo int null,
	id_Func smallint not null,
	CONSTRAINT FK_id_Func_2 FOREIGN KEY (id_Func) references Funcionario(id_Func)
);
GO
CREATE TABLE Visitas
(
	id_Vis int not null Primary Key,
	dia_hora smalldatetime not null,
	id_Cli smallint not null,
	CONSTRAINT FK_id_Cli_6 FOREIGN KEY (id_Cli) references Cliente_G(id_Cli),
	id_Imov int not null,
	CONSTRAINT FK_id_Imov_4 FOREIGN KEY (id_Imov) references Imovel(id_Imov),
	id_Func smallint not null,
	CONSTRAINT FK_id_Func_3 FOREIGN KEY (id_Func) references Funcionario(id_Func)
);
GO
CREATE TABLE Vendas
(
	id_Venda int not null Primary Key,
	data_Venda date not null default Getdate(),
	id_Cli smallint not null,
	CONSTRAINT FK_id_Cli_7 FOREIGN KEY (id_Cli) references Cliente_G(id_Cli),
	id_Imov int not null,
	CONSTRAINT FK_id_Imov_5 FOREIGN KEY (id_Imov) references Imovel(id_Imov),
	id_Func smallint not null,
	CONSTRAINT FK_id_Func_4 FOREIGN KEY (id_Func) references Funcionario(id_Func),
	id_Vis int null,
	CONSTRAINT FK_id_Vis FOREIGN KEY (id_Vis) references Visitas(id_Vis)
);
GO
CREATE TABLE TRANSACAO
(
	id_Trans int not null Primary Key,
	valor_total decimal not null,
	parcelas tinyint not null,
	entrada decimal not null,
	obs varchar (200),
	tipo_trans char(8),
	id_venda int not null,
	CONSTRAINT FK_id_Venda FOREIGN KEY (id_Venda) references Vendas(id_Venda)
);
--DROP DATABASE CARVALHO--
