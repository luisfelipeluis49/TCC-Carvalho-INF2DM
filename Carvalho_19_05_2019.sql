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
	id_Cli smallint Primary Key not null,
	nome varchar(50) not null,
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
	CNPJ char(14) not null,
	razaoSocial varchar(50) not null,
	nome_Cli varchar(50) null,
	quant_func int not null,
	temperatura char(6) null,
);
GO
CREATE TABLE Cliente_PF
(
	id_Cli smallint not null,
	CONSTRAINT FK_id_Cli_2 FOREIGN KEY (id_Cli) references Cliente_G(id_Cli),
	CPF char(11) not null,
	nomeCompleto varchar(50) not null,
	gênero char(15) null,
	dt_Nasc date not null,
	estado_Civ char(10) not null,
	dependentes tinyint not null,
	pets char(1) default 'N' check(pets = 'N' OR pets = 'S'),
	temperatura char(6) null,
);
GO
CREATE TABLE TELEFONE
(
	telefone_movel int not null ,
	telefone_movel2 int null,
	telefone_fixo int null,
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
GO
CREATE TABLE Imovel
(
	iptu smallmoney not null,
	id_Imov int not null Primary Key,
	metro_2 money not null,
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
CREATE TABLE Imov_Terre
(
	vegetacao_Pres varchar(250) not null,
	id_Imov int not null,
	CONSTRAINT FK_id_Imov_1 FOREIGN KEY (id_Imov) references Imovel(id_Imov)
);
GO
CREATE TABLE Imov_ComRes
(
	vagas tinyint null,
	area_cons smallint not null,
	quartos tinyint not null,
	banheiros tinyint not null,
	areas_Comuns tinyint not null,
	quintal tinyint null,
	varanda tinyint null,
	area_Lazer tinyint null,
	id_Imov int not null,
	CONSTRAINT FK_id_Imov_2 FOREIGN KEY (id_Imov) references Imovel(id_Imov)
);
GO
CREATE TABLE Imov_Galpao
(
	vagas tinyint null,
	banheiros tinyint not null,
	pe_dir float not null,
	docas tinyint not null,
	escritorios tinyint not null,
	id_Imov int not null,
	CONSTRAINT FK_id_Imov_3 FOREIGN KEY (id_Imov) references Imovel(id_Imov)
);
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
	Genero char(1) not null default 'M' check(Genero = 'M' OR Genero = 'F'),
	Dt_Nasc date not null,
	CPF char(11) not null,
	Cargo char(1) not null default 'A' check(Cargo = 'A' OR Cargo = 'C'),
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
	valor_total money not null,
	parcelas tinyint not null,
	entrada money not null,
	obs varchar (200),
	tipo_trans char(8),
	id_venda int not null,
	CONSTRAINT FK_id_Venda FOREIGN KEY (id_Venda) references Vendas(id_Venda)
);
--DROP DATABASE CARVALHO--