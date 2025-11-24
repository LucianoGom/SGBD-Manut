-- a linha que segue ira criar um banco de dados para inserir no java posteriormente.
create database infoxe;
-- a linha de baixo escolhe o banco de dados
use dbinfoxe; 
-- o bloco de instruçoes abaixo cria uma tabela
create table tbusuarios(
iduser int primary key,
usuario varchar(50)  null,
fone varchar(15),
login varchar(15) not null unique,
senha varchar(15) not null

);
ALTER TABLE tbusuarios ADD column perfil varchar (15);


select * from tbusuarios;
-- o comando abaixo descreve a tabela
describe tbusuarios;
-- a linha abaixo insere dados na tabela (CRUD)
-- create => insert
 

-- a linha abaixo modifica os dados da tabela (CRUD)
-- update => UPDATE
update tbusuarios set fone='081 3455-4022' where iduser=3;

insert into tbusuarios(iduser,usuario,fone,login,senha)
values(4,'defensoria1','081-99974-9082','dppe1','dppe1');
-- a linha abaixo apaga os dados da tabela (CRUD)
-- delete => DELETAR
delete from tbusuarios where iduser=4;
select * from tbusuarios;
select * from tbclientes;
-- Vamos criar um tabela para crientes- inserir os crientes
create table tbclientes(
idcli int primary key auto_increment,
nomecli varchar(50) not null,
endcli varchar(100),
fonecli varchar(50) not null,
emailcli varchar(50)
);
describe tbclientes;
select * from tbclientes;
select * from tbos;
describe tbos;


-- vamos criar clientes dentro dessa tabela para testar os dados
insert into tbclientes(nomecli,endcli,fonecli,emailcli)
values('Doutor Renato Ribeiro','Av. Marechal Teodoro Boa viagem','081-3326-4418','renatoRibeiro@yahool.com');
select * from tbclientes;
insert into tbclientes(tbusuariotbostbclientestbusuarionomecli,endcli,fonecli,emailcli)
values('Doutor Arnaldo Pessoa','Av. Mascarenhas de Morais-Boa viagem','081-3338-5528','Arnaldopessoa@hotmail.com');
delete from tbclientes where idcli=3;

use dbmanute;

create table tbos(
os int primary key auto_increment,
data_os timestamp default current_timestamp,
equipamento varchar(150) not null,
defeito varchar(150) not null,
servico varchar(150),
tecnico varchar(30),
valor decimal(10,2),
idcli int not null,
foreign key(idcli) references tbclientes(idcli) 
);
describe tbos;
-- vamos inserir dados nesses campos dessa tabela de os
insert into tbos(equipamento,defeito,servico,tecnico,valor,idcli)
values ('notebook','Não liga','troca da fonte','Ze',87.50,1);
select * from tbos;
--    Alteraçao da tbos adicionando dois campos, (tipo e situação), necessaria na pagina de OS.
-- A linha abaixo altera a tabela OS adicionando um campo em uma determinada posição.
alter table tbos add tipo varchar (15) not null after data_os;
alter table tbos add situacao varchar (620) not null after tipo;
describe tbos;
-- HOUVE A NECESSIDADE DE INCLUIR O NOME DO CLIENTE NA FOLHA DA OS, QUE SERÁ ENVIADO PARA ELES
alter table tbos add cliente varchar (150) not null after data_os;

use dbmanute;

select * from tbos; 
alter table tbos drop column situacao;
-- O código abaixo traz informações de 2 tabelas
select
O.os,equipamento,defeito,servico,valor,
C.nomecli,fonecli
from tbos as O
inner join tbclientes as C
on (O.idcli = C.idcli);
-- A linha abaico adiciona um campo a tabela. Será o perfil dos usuarios.
alter table tbusuarios add column perfil varchar (20) not null;
describe tbusuarios;
select * from tbusuarios;
-- se desejar excluir uma coluna devera utilizar o comando drop
alter table tbusuarios drop column perfil;
update tbusuarios set perfil='admin' where iduser=1;
update tbusuarios set perfil='admin' where iduser=2;
update tbusuarios set perfil='user' where iduser=3;

select * from tbClientes order by nomecli;
describe tbclientes;

-- Comando para executar algumas funções
select * from tbusuarios where nomecli like ?;
delete from tbclientes where idcli=?;
select * from tbos where os= " + num_os";
describe tbclientes;

-- Comando para troca dos nomes das variáveis apenas para pesquisa
select idcli as Id, nomecli as Nome, fonecli as Fone from tbclientes where nomecli like ?;

-- Os comandos que seguem fazem a seleção e união de duas tabelas simultaneas.
-- criando duas Variaveis:
-- OSER variável que possui campos desejados da tabela OS.
-- CLI Variável que possui campos desejados da tabela clientes.
select
OSER.os, data_os, tipo, situacao, equipamento, valor,
CLI.nomecli, fonecli
from tbos as OSER
inner join tbclientes as CLI
on ( CLI.idcli = OSER.idcli );
-- Obs: idcli do CLI é a chave primaria da tabela clientes
--      idcli do OSER é a chave estrangeira da tabela os

-- Voce pode no comando seguinte, apertar CTRL + Enter, para acessar os ajustes de formatos das variaveis
describe tbos;
select * from tbos;
select * from tbos where os=3;

-- O comando seguinte é utilizado para formatar padroes de datas e horas de variaveis, utilizando 
-- o campo que se deseje, nesse caso, é o (data_os).
select os, date_format(data_os, '%d/%m/%y - %H:%i'), tipo, situacao, equipamento, defeito, servico, tecnico,Stbos valor, idcli from tbos where os=1;


-- para saber o ultimo de numero de OS gerada.
select max(os) from tbos;

describe tbos;

alter table tbos add modelo varchar (150) not null after equipamento;
alter table tbos add sn varchar (150) not null after modelo;
alter table tbos add os varchar (15) not null ;
alter table tbos drop column sn;


create table tbos2(
os int,
data_os timestamp default current_timestamp,
equipamento varchar(150) not null,
defeito varchar(150) not null,
servico varchar(150),
tecnico varchar(30),
valor decimal(10,2),
idcli int not null,
foreign key(idcli) references tbclientes(idcli)
);

select * from tbusuarios;

describe tbos2;
select * from tbos2;
select * from tbos;

drop table tbos_Espelho;

create table tbclientes2(
idcli int primary key auto_increment,
nomecli varchar(50) not null,
endcli varchar(100),
fonecli varchar(50) not null,
emailcli varchar(50)
);
describe tbos2;
select * from tbclientes2;
 select * from tbclientes;
delete  from tbos2  where os=4;
select * from tbos;
select * from tbos2;
 delete from tbos2 where os=1;
use dbinfoxe;
alter table tbos2 add os int (15) not null ;
alter table tbos2 drop column os;

	insert into tbos2 
    (tipo, situacao, equipamento, modelo, sn, defeito, servico, tecnico, valor, idcli, cliente)
    select 
    tipo,
    situacao,
    equipamento,
    modelo,
    sn, 
    defeito,
    servico,
    tecnico,
    valor,
    idcli,
    cliente
    from tbos;
    
    --  CUIDADO, ISSO APAGA A TABELA CRIADA
    drop table tbos2;
    
    USE DBINFOXE;
    select * from tbos2;
    select * from tbos;
    describe tbos;
    select * from tbos2;
    
    CREATE TABLE `tbos2` (
  `os` int(15) NOT NULL AUTO_INCREMENT,
  `data_os` timestamp NOT NULL DEFAULT current_timestamp()   ,
  `cliente` varchar(150) NOT NULL,
  `tipo` varchar(45) NOT NULL,
  `situacao` varchar(400) NOT NULL,
  `equipamento` varchar(250) NOT NULL,
  `modelo` varchar(150) NOT NULL,
  `sn` varchar(150) NOT NULL,
  `defeito` varchar(400) NOT NULL,
  `servico` varchar(400) DEFAULT NULL,
  `tecnico` varchar(40) DEFAULT NULL,
  `valor` decimal(10,2) DEFAULT NULL,
  `idcli` int(11) NOT NULL,
  `tboscol` varchar(45) DEFAULT NULL,
  `tboscol1` varchar(45) DEFAULT NULL,
   PRIMARY KEY (`os`),
  KEY `idcli` (`idcli`),
  CONSTRAINT `tbos2_ibfk_1` FOREIGN KEY (`idcli`) REFERENCES `tbclientes` (`idcli`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=latin1;

-- Comandos modificados para chave estrangeira

CREATE TABLE `tbos2` (
  `os` int(15) NOT NULL AUTO_INCREMENT,
  `data_os` timestamp NOT NULL DEFAULT current_timestamp()  ,
  `cliente` varchar(150) NOT NULL,
  `tipo` varchar(45) NOT NULL,
  `situacao` varchar(400) NOT NULL,
  `equipamento` varchar(250) NOT NULL,
  `modelo` varchar(150) NOT NULL,
  `sn` varchar(150) NOT NULL,
  `defeito` varchar(400) NOT NULL,
  `servico` varchar(400) DEFAULT NULL,
  `tecnico` varchar(40) DEFAULT NULL,
  `valor` decimal(10,2) DEFAULT NULL,
  `idcli` int(11) NOT NULL,
  `tboscol` varchar(45) DEFAULT NULL,
  `tboscol1` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`os`),
   KEY  `os` (`os`),
   CONSTRAINT `tbos2_ibfk_1` FOREIGN KEY (`os`) REFERENCES `tbos` (`os`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=latin1

	-- O Comando abaixo (Thread) deverá executar a ação de copiar arquivos na tabela espelho,
    -- para backup, visualizar movimentações e demonstrar o andamento de vida do mesmo.
    -- TRIGGER
    
   
    select *from tbos;
    select * from tbos2;
    
    
    -- COMANDO TRIGGER CRIADO
 -- CREATE DEFINER = CURRENT_USER TRIGGER `dbinfoxe`.`tbos2_AFTER_INSERT` AFTER INSERT ON `tbos` FOR EACH ROW
--  INSERT INTO TBOS2 (OS, DATA_OS, CLIENTE, TIPO, SITUACAO,EQUIPAMENTO, MODELO, SN, DEFEITO, SERVICO, TECNICO,VALOR)
--  SELECT OS, DATA_OS, CLIENTE, TIPO, SITUACAO, EQUIPAMENTO, MODELO, SN, DEFEITO, TECNICO, VALOR
    
--   End



    
 CREATE TRIGGER TR_BACKUP1
  ON dbinfoxe.dbo.tbos2
 AFTER INSERT INTO tbos
 (OS, DATA_OS, CLIENTE, TIPO, SITUACAO,EQUIPAMENTO, MODELO, SN, DEFEITO, SERVICO, TECNICO,VALOR,idcli)
 SELECT OS, DATA_OS, CLIENTE, TIPO, SITUACAO, MODELO, SN, DEFEITO, TECNICO, VALOR, idcli
 BEGIN
 INSERT INTO TBOS2 (OS, DATA_OS, CLIENTE, TIPO, SITUACAO,EQUIPAMENTO, MODELO, SN, DEFEITO, SERVICO, TECNICO,VALOR, ACAO, MODIFICACAO)
 SELECT OS, DATA_OS, CLIENTE, TIPO, SITUACAO, EQUIPAMENTO, MODELO, SN, DEFEITO, TECNICO, VALOR, 'INSERT', GETDATE()
 END
 use infoxe;
 
 
 select infoxe;
 CREATE TRIGGER TR_BACKUP2
 AFTER INSERT 
 ON tbos
 for each row
 begin
 insert into tbos2 (os, data_os, cliente, tipo, situacao, equipamento, modelo, sn, defeito, servico, tecnico, valor, idcli, tboscol, tboscol1)
 SELECT os, data_os, cliente, tipo, situacao, equipamento, modelo, sn, defeito, servico, tecnico, valor, idcli, tboscol, tboscol1, 'INSERT', GETDATE()
 END
 

 
 
 --MERGER DESENVOLVE BACK-UO DE DADOS
 
 
 
 
 

 
 

    
    
    
    
    
    



