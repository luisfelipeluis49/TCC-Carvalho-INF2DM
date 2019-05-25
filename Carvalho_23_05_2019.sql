--início 
CREATE DATABASE CARVALHO --criação do banco Carvalho

USE CARVALHO --Usando o banco carvalho

CREATE TABLE Login_Senha -- criou a tabela Login_senha
( -- definir os "campos" da tabela
	login_C varchar(20) not null Primary Key, -- campo login_C armazena o login do cliente; chave primária 
	senha_C varchar(30) not null --nesse campo armazena a senha do cliente
	
);
GO -- executa a ação acima, caso dê erro, parte para a próxima
CREATE TABLE Cliente_G -- Criou  a tabela Cliente genérico
( -- add campos na tabela 
	id_Cli smallint Primary Key not null IDENTITY, --id do cliente; primary key
	nome varchar(50) not null, --Nome que o cliente quer ser chamado 
	temperatura char(6) null, -- frequência de negócios do cliente 
	tipo_Cli char(2) not null default 'PF' check(tipo_Cli = 'PF' OR tipo_Cli = 'PJ'), -- especifica se o cliente é Pessoa física(pf), ou pessoa jurídica(pj)
	login_C varchar(20) null, --login do cliente 
	CONSTRAINT FK_login_C FOREIGN KEY (login_C) references Login_Senha(login_C) -- faz o login_C uma foreign key, relacionando com login_C da tabela Login_Senha 
);
GO -- executa a proxima ação, se a anterior der erro
CREATE TABLE Cliente_PJ -- cria a tabela Cliente pessoa jurídica 
(
	id_Cli smallint not null, -- id do cliente 
	CONSTRAINT FK_id_Cli_1 FOREIGN KEY (id_Cli) references Cliente_G(id_Cli), -- id_cli é chave extrangeira da tabela Cliente_g, campo id_cli
	CNPJ char(14) not null UNIQUE, -- guarda o CNPJ do cliente pj
	razaoSocial varchar(50) not null, --Nome cadastrado no O.I 
	nome_Fan varchar(50) null,--Nome Comercial
	quant_func int not null, --quantidade de funcionários da empresa 
	temperatura char(6) null, -- freqência de negócios do clinte PJ
);
GO -- executa a próxima se a anterior der erro 
CREATE TABLE Cliente_PF --Cria a tabela do cliene pessoa física 
( -- add campos 
	id_Cli smallint not null, -- id do cliente 
	CONSTRAINT FK_id_Cli_2 FOREIGN KEY (id_Cli) references Cliente_G(id_Cli), -- id_cli é chave extrangeira da tabela Cliente_G
	CPF char(11) not null, -- CPF do cliente pessoa física 
	nomeCompleto varchar(50) not null, --Nome Completo do Cliente
	gênero char(15) null, --gênero do cliente pessoa física 
	dt_Nasc date not null, -- data de nascimento pessoa física 
	estado_Civ char(10) not null, --estado civíl do cliente
	dependentes tinyint not null, -- numero de dependentes do cliente 
	pets char(1) default 'N' check(pets = 'N' OR pets = 'S'), -- numero de pets do cliente 
	temperatura char(6) null, -- frequência de negócios do cliente 
);
GO -- se der erro parte pro proximo comando  
CREATE TABLE CONTATO --Cria tabela contato
( --add campos à tabela 
	TipoContato varchar(20) not null , -- tipo de contato do cliente 
	DesContato varchar(50) not null, --descrição do contato do cliente.EX:. o email, o nº de telefone, etc. 
	ObsContato varchar(100) null, -- uma observação qualquer a respeito do contato 
	StatusContato char(1) not null check (StatusContato = 'A' or StatusContato = 'I'), -- Se o contat é ativo ou inativo
	id_Cli smallint not null, --id do cliente para identificar o dono do número 
	CONSTRAINT FK_id_Cli_3 FOREIGN KEY (id_Cli) references Cliente_G(id_Cli)  --chave extrangeira, traz o id_cli da tebela Cliente_G, campo id_Cli
);
GO -- se der erro executa a próxima ação
CREATE TABLE ENDERECO -- Cria a tabela Endereço
( -- pra começar a add os campos da tabela 
	id_Cli smallint not null, --id do cliente pra identificar de quem é o endereço
	logradouro varchar(30) not null, -- logradouro do cliente 
	CEP char(8) not null, -- CEP do cliente 
	numero int not null check (NUMERO > 0), -- numero residencial/comercial do cliente  
	complemento varchar(30) null, -- complemento do cliente 
	bairro varchar(30) not null, --bairro do cliente 
	cidade varchar(30) not null, -- cidade do cliente 
	estado char(2) not null, --estado do cliente 
	CONSTRAINT FK_id_Cli_4 FOREIGN KEY (id_Cli) references Cliente_G(id_Cli) -- Chave extrangeira id_cli, da tabela Cliente_g, campo id_cli
);
GO -- executa o próximo comando 
CREATE TABLE Imovel -- cria tabela imóvel 
( --campos 
	IPTU decimal not null, -- Iptu do imóvel 
	IPTU_Doc int not null, -- numero do documento IPTU
	id_Imov smallint not null Primary Key IDENTITY, -- identidade do imovel
	metro_2 decimal null, --Preço do Metro Quadrado
	finalidade char(2) not null, -- se é comercial ou residencial
	metragem decimal not null, -- metragem do imóvel 
	logradouro varchar(30) not null, -- logradouro do imóvel 
	CEP char(8) not null,-- CEP do imóvel 
	numero smallint null check (numero > 0), --numero do imóvel 
	complemento varchar(30) null, -- complemento do imóvel 
	bairro varchar(30) not null, --bairro do imóvel 
	cidade varchar(30) not null, -- cidade do imóvel 
	estado char(2) not null, --estado do imóvel 
	id_Cli smallint not null, -- id cli, para saber a qual cliente pertence o imóvel 
	CONSTRAINT FK_id_Cli_5 FOREIGN KEY (id_Cli) references Cliente_G(id_Cli) -- chave extrangeira, puxa o id_cli da tebela cliente_G, campo id_cli
);
GO -- executar a proxima ação 
CREATE TABLE Categoria_Imovel -- cria a tabela categoria_imóvel
(
	cod_Cat smallint Primary Key IDENTITY not null, -- codigo da categoria separa as categorias do imóvel por códigos 
	nome_Cat char(30) not null -- nomeia as categorias codificadas acima 
);
GO -- executa o próximo comando 
CREATE TABLE Item -- Cria a tabela item 
( -- adiciona os campos dessa tabela  
	id_Item smallint Primary Key IDENTITY not null, -- identidade do imóvel 
	descri char(30) not null, --descrição do imóvel 
	cod_Cat smallint, -- código da categoria 
	CONSTRAINT FK_cod_Cat FOREIGN KEY (cod_Cat) references Categoria_Imovel(cod_Cat) --chave extrangeira, usa o cod_Cat da tabela Categoria_imovel
);
GO -- executa a próxima ação 
CREATE TABLE Item_Imov -- cria a tabela de intens do imóvel
( -- add os campos
	id_Imov smallint, --identidade do imovel que se refere 
	id_Item smallint, -- identidade ddo item que se refere 
	quant tinyint not null, -- quantidade de itens 
	obs varchar(50) null, -- observações sobre os itens 
	CONSTRAINT FK_id_Imov_6 FOREIGN KEY (id_Imov) references Imovel(id_Imov), -- chave extrangeira, chama o id_imov da tabela Imovel
	CONSTRAINT FK_id_Item FOREIGN KEY (id_Item) references Item(id_Item) -- chave extrangeira, chama o id_item da tabela Item 
);
GO --  executa o próximo comando 
CREATE TABLE Login_Senha_F -- cria a tabela
(-- add os campos
	login_F varchar(20) not null Primary Key check (login_F >= 6), --login do funcionário
	senha_F varchar(30) not null check (senha_F >= 8) -- senha do funcionário
);
GO -- executa o proximo comando 
CREATE TABLE Funcionario -- cria a tabela fumcionário
( -- add os campos 
	id_Func smallint Primary Key not null, --identidade do funcionário 
	nome_func varchar(40) not null, -- nome do funcionário 
	genero char(1) not null default 'M' check(genero = 'M' OR genero = 'F'), -- gênero do funcionário
	dt_Nasc date not null, -- Data de nacsimento do funcionário
	CPF char(11) not null, -- CPF do funcionário
	nivel_Acesso char(3) not null default 'A' check(nivel_Acesso = 'ADM' OR nivel_Acesso = 'COR' or nivel_Acesso = 'ATZ'), -- até onde o funcionário pde entrar no sistema 
	email varchar(50) not null, -- email do funcionário 
	login_F varchar(20) null, -- login do funcionário 
	CONSTRAINT FK_login_F FOREIGN KEY (login_F) references Login_Senha_F(login_F) -- chave extrangeira, chama o login_f da tabela loguin_Senha_f
);

GO -- executa o próximo comando
CREATE TABLE ENDERECO_Func -- cria a tabela Endereço do funcionário
( -- add campos 
	logradouro varchar(30) not null, --logradouro do funcionário 
	CEP char(8) not null, -- CEP dos funcionários 
	numero smallint not null check (numero > 0), -- numero da residência do funcionários 
	complemento varchar(30) null, -- complemento funcionário 
	bairro varchar(30) not null, -- bairro do funcionário 
	cidade varchar(30) not null,-- cidade do funcionário  
	estado char(2) not null, -- estado do funcionário 
	id_Func smallint not null, -- identidade do funcionário 
	CONSTRAINT FK_id_Func_1 FOREIGN KEY (id_Func) references Funcionario(id_Func) -- chave extrangeira, chama id_func da tabela funcionario 
);
GO -- executa o próximo comando 
CREATE TABLE CONTATO_Func -- cria a tabela 
(-- add campos 
	TipoContato varchar(20) not null, -- tipo de contato com o funcionário 
	DesContato varchar(50) not null, -- descrição do contato com o funcionário 
	ObsContato varchar(100) null, --observações do contato do funcionário 
	StatusContato char(1) not null check (StatusContato = 'A' or StatusContato = 'I'), -- status do contato, se é ativo ou inativo 
	id_Func smallint not null, -- identidade do funcionário 
	CONSTRAINT FK_id_Func_2 FOREIGN KEY (id_Func) references Funcionario(id_Func) -- chave extrangeira, chama o id_func da tabela funcionario
);
GO -- executa o próximo comando 
CREATE TABLE Operacao -- cria a tabela
( -- add os campos 
	id_Opr int not null Primary Key, -- identidade da operação 
	tipo_Opr char(8) not null, --tipo da operação; EX: aluguel, venda, compra 
	data_Opr date not null default Getdate(), -- data da operação 
	valorEntrada_Opr decimal not null, -- valor da entrada do pagamento 
	valorParcela_Opr decimal not null, -- valor da parcela(?ou nº de parcelas?)
	valorTotal_Opr decimal not null, -- valor total da operação 
	id_Cli smallint not null, -- identidade do cliente a executar a operação 
	CONSTRAINT FK_id_Cli_7 FOREIGN KEY (id_Cli) references Cliente_G(id_Cli), --chave extrangeira, chamando o id_cli da tabela cliente_G
	id_Imov smallint not null, -- identidade do imóvel
	CONSTRAINT FK_id_Imov_5 FOREIGN KEY (id_Imov) references Imovel(id_Imov), -- chave extrangeira, chamando o id_imóvel da tabela imovel 
	id_Func smallint not null, -- identidade do funcionário 
	CONSTRAINT FK_id_Func_4 FOREIGN KEY (id_Func) references Funcionario(id_Func) -- chave extrangeira, chamando o id_func da tabela funcionario
);
 --fim 
--DROP DATABASE CARVALHO--
