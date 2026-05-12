drop database if exists sssistemas_sitio;
create database sssistemas_sitio;
use sssistemas_sitio;

drop table encerra_caixa;

DELETE  FROM CONTROLEESTOQUE WHERE dataCadastro='2024-12-13' AND caixa='FILIAL';
SET GLOBAL max_allowed_packet = 64 * 1024 * 1024;  -- 64MB

delete from mov;
delete from vendas;
delete from itens_vendas;
delete from pagamentos;
delete from formapgto;
delete from vendas_pgto;
delete from pagamentos;
delete from atualiza_serv;
delete from controleEstoque;


alter table controleEstoque add column cv varchar(30) after id_transf; 


delete from vendas;
delete from itens_vendas;
delete from formapgto;
delete from vendas_pgto;
delete from pagamentos;
delete from atualiza_serv;
delete from subst_produto;
delete from controleEstoque;

select iv.caixa,iv.id_vendas,iv.produto,iv.quantidade,iv.peso,iv.precoCompra,iv.precoVenda,
iv.desconto,iv.ativo,iv.hora from itens_vendas iv
left join vendas v on iv.id_vendas = v.id
where v.caixa ='MATRIZ' and v.dataCadastro='2024-09-30';

select  from itens_vendas iv
left join vendas v on iv.id_vendas = v.id
where v.caixa ='MATRIZ' and v.dataCadastro='2024-09-30';

drop table caixas;
create table caixas
(
id int primary key auto_increment,
nome varchar(50)not null,
ativo int not null,
id_caixa_pai int,
ordem int
);

create table caixas
(
id int primary key auto_increment,
nome varchar(50)not null,
ativo int not null,
id_caixa_pai int,
ordem int
);

create table conexao
(
id int primary key auto_increment,
nome varchar(100)not null,
ip varchar(100)not null,
ativo int not null
);



-- Pais
INSERT INTO caixas (nome, ativo, id_caixa_pai, ordem) VALUES ('MATRIZ', 1, NULL, 1);
INSERT INTO caixas (nome, ativo, id_caixa_pai, ordem) VALUES ('FILIAL', 1, NULL, 2);
INSERT INTO caixas (nome, ativo, id_caixa_pai, ordem) VALUES ('MATRIZ 2', 1, 1, 1);
-- Filhos da FILIAL (assumindo id = 2)
INSERT INTO caixas (nome, ativo, id_caixa_pai, ordem) VALUES ('FILIAL 2', 1, 2, 3);
INSERT INTO caixas (nome, ativo, id_caixa_pai, ordem) VALUES ('ZE DELIVERY', 1, 2, 4);


create table subst_produto
(
id int primary key auto_increment,
caixa varchar(30),
dataCadastro date,
hora time,
cv varchar(30),
produto_ant varchar(100),
qtd_ant int,
preco_venda_ant double,
produto_atual varchar(100),
qtd_atual int,
preco_atual double,
usuario varchar(50),
total_venda double,
a_receber double,
troco double
);

create table motivo
(
id int primary key auto_increment,
tipo varchar(5)not null,
descricao varchar(255)not null,
ativo int not null
);

alter table estorno add column cv varchar(30) after motivo; 


create table atualiza_serv
(
id int primary key auto_increment,
dtCad date not null,
hora time not null,
usuario varchar(50),
caixa varchar(30),
modulo varchar(50)
);



create table encerra_caixa
(
id int primary key auto_increment,
dtCad date not null,
hora time not null,
obs varchar(100),
usuario varchar(50),
caixa varchar(100)not null,
status varchar(30)not null
);

alter table controleestoque add column id_transf int after obs;

ALTER TABLE itens_vendas MODIFY produto varchar(70);
ALTER TABLE itens_vendas_temp MODIFY produto varchar(70);
ALTER TABLE controleEstoque MODIFY produto varchar(70);
ALTER TABLE produto MODIFY descricao varchar(70);

ALTER TABLE USUARIO ADD COLUMN AC INT AFTER DA;
ALTER TABLE `controleEstoque` DEFAULT CHARACTER SET utf8 COLLATE utf8_unicode_ci;

create table configPack
(
id int primary key auto_increment,
id_produto int not null,
descricao varchar(200) not null,
quantidade int not null
);

create table movZe
(
id int primary key auto_increment,
dtCad date not null,
ze varchar(20) not null,
forma varchar(50) not null,
valor double not null
);

create table import_asaas
(
id int primary key auto_increment,
dtCad date not null,
hora time not null,
id_cliente integer,
nome varchar(80),
login varchar(40),
vencimento date,
valor double,
dataPagamento date
);


create table categoriaZe
(
id int primary key auto_increment,
dtCad date not null,
ze varchar(20),
categoria varchar(50),
forma varchar(50),
dinheiro double,
cartao double
);

create table finalizaZe
(
id int primary key auto_increment,
dtCad date not null,
nomeArquivo varchar(100)
);
create table freteZe
(
id int primary key auto_increment,
dtCad date not null,
pedido varchar(50),
frete double
);
create table descontoZe
(
id int primary key auto_increment,
dtCad date not null,
pedido varchar(50),
desconto double
);
create table import_ze_delivery
(
id int primary key auto_increment,
dtCad date not null,
hora varchar(30) not null,
numero_pedido varchar(50) not null,
ze varchar(20)not null,
produto varchar(70)not null,
quantidade int not null,
preco_real double,
preco_unit double,
desconto double ,
frete double ,
markup double,
preco_rest  double,
preco_neg double ,
nomeArquivo varchar(100)
);

CREATE INDEX index_data_historico
ON hist_import_ze_delivery (dtCad);

create table hist_import_ze_delivery
(
id int primary key auto_increment,
dtCad date not null,
hora varchar(30) not null,
numero_pedido varchar(50) not null,
ze varchar(20)not null,
produto varchar(70)not null,
quantidade int not null,
preco_real double,
preco_unit double,
desconto double ,
frete double ,
markup double,
preco_rest  double,
preco_neg double ,
nomeArquivo varchar(100)
);
























create table historico_import_ze_delivery
(
id int primary key auto_increment,
dtCad date not null,
hora varchar(30) not null,
numero_pedido varchar(50) not null,
ze varchar(20)not null,
produto varchar(70)not null,
quantidade int not null,
preco_real double not null,
preco_unit double not null,
desconto double,
frete double ,
markup double,
preco_rest  double,
preco_neg double 
);


create table encerra_ze
(
id int primary key auto_increment,
ze varchar(30)not null,
dtCad date not null
);





create table encerra
(
id int primary key auto_increment,
dtCad date not null,
hora time not null,
id_usu int not null,
caixa varchar(20)not null
);

create table config
(
id int primary key auto_increment,
dtCad date not null,
hora time not null,
id_usu int not null,
caixa varchar(20)not null
);


create table parametros
(
id int primary key auto_increment,
tipo varchar(3)not null,
descricao varchar(35)not null,
ativo int not null
);

create table usuario
(
id int primary key auto_increment,
nome varchar(50)not null,
login varchar(20)not null,
senha varchar(255)not null,
caixa varchar(20)not null,
ativo int not null,
ce int not null,
fm int not null,
r int not null,
md int not null,
cc int not null,
ev int not null,
cu int not null,
cf int not null,
nivel int not null,
rmd int not null,
rvpl int not null,
rfm int not null,
rg int not null,
abCaixa int not null
);
alter table usuario add column rmd int not null after nivel;
alter table usuario add column rvpl int not null after rmd;
alter table usuario add column rfm int not null after rvpl;
alter table usuario add column rg int not null after rfm;

 alter table vendas add column sel int after valorPago;
 alter table mov add column sel int after origem;


insert into usuario values(null,'LUIS','LUIS','1203','FILIAL',1,1,1,1,1,1,1,1,1,30,1,1,1,1,1);




create table porcoes
(
id int primary key auto_increment,
dataCadastro date not null,
hora time not null,
caixa varchar(20)not null,
numero integer not null,
cv integer not null,
produto varchar(50)not null,
situacao varchar(10)not null
);

create table cancelados
(
id int primary key auto_increment,
nome varchar(100),
ativo int,
codigo int,
codigoGrupo int 
);


create table configtick
(
id int primary key auto_increment,
id_produto int not null,
sigla varchar(4)not null,
nIni int not null,
obs varchar(40)not null
);

create table configtick_data
(
id int primary key auto_increment,
dtCad date not null,
caixa varchar(20)
);

create table contador
(
id int(11) primary key auto_increment,
caixa varchar(20)not null,
id_conf int not null,
cont int
);




create or replace view vw_fiadoDebito as
 select r.ativo,c.nome,vg.sel,r.id,r.dataCadastro,i.peso,i.produto as descricao,i.desconto 
 * i.quantidade as desconto,i.quantidade,i.precoVenda,vg.vlpago as parcial,
    IF(i.peso > 0 ,i.peso * i.precoVenda,i.quantidade * i.precoVenda) -  
	IF(i.peso > 0 ,i.peso * i.desconto,i.quantidade * i.desconto)as total from vendas r
    inner join itens_vendas i on r.id=i.id_vendas inner join cliente c on r.id_cliente=c.id
    inner join vendas_pgto vg on vg.id_venda=r.id;


select id,dataCadastro,peso,descricao,desconto,quantidade,precoVenda,sum(parcial)as parcial,sum(total)as total,
sum(total)-sum(parcial) as debito from vw_fiadoDebito group by id,dataCadastro,peso,descricao,desconto,quantidade,precoVenda;

create or replace view vw_fiadoPago
as
select c.ativo,p.id_cliente,p.dataCadastro,p.hora,c.nome,p.caixa,u.login,
(case when forma='DINHEIRO' THEN valor else 0 end)as dinheiro,
(case when forma='CCREDITO' THEN valor else 0 end)as cc,
(case when forma='CDEBITO' THEN valor else 0 end)as cd,
(case when forma='DESCONTO' THEN valor else 0 end)as desconto
from pagamentos p  inner join cliente c on p.id_cliente=c.id
left join usuario u on u.id=p.id_usuario;

select dataCadastro,hora,nome,caixa,sum(dinheiro),sum(cc),sum(cd) from

vw_fiadoPago group by dataCadastro,hora,nome,caixa;

 GRANT ALL ON *.* TO 'root'@'%' IDENTIFIED BY '1234' WITH GRANT OPTION; 

create or replace view vwfiadoEmAberto
as
select c1.nome,
	  (select sum(f.valor) from formapgto f inner join vendas v on f.id_vendas=v.id inner join cliente c on v.id_cliente
	  =c.id where c.id=c1.id and f.forma='FIADO' and v.ativo=1)as total,
	  
	  (select sum(p.valor) from pagamentos p inner join cliente c on p.id_cliente
	  =c.id where c.id=c1.id and p.forma='DINHEIRO' and p.ativo=1)as parcial,
	  
	  (select sum(f.valor) from formapgto f inner join vendas v on f.id_vendas=v.id inner join cliente c on v.id_cliente
	  =c.id where c.id=c1.id and f.forma='FIADO' and v.ativo=1)
	  -
     (select sum(p.valor) from pagamentos p inner join cliente c on p.id_cliente
	  =c.id where c.id=c1.id and p.forma='DINHEIRO' and p.ativo=1)as debito
	  
	  from cliente c1;

insert into usuario values(null,'LUIS','LUIS','123','MATRIZ',1,1,1,1,1,1,1,1,1,30);

 select sum(IF(r.peso > 0 ,r.peso * r.desconto,r.quantidade * r.desconto)) AS desconto,
 r.produto,r.precoCompra as precoCompra,r.precoVenda as precoVenda,
SUM(r.peso) as peso,SUM(r.quantidade) as quantidade,
sum(IF(r.peso > 0 ,r.peso * r.precoCompra,r.quantidade * r.precoCompra))as ttcp
,sum(IF(r.peso > 0 ,r.peso * r.precoVenda,r.quantidade * r.precoVenda))as ttvd,
sum(IF(r.peso > 0 ,r.peso * r.precoVenda,r.quantidade * r.precoVenda)) 
- sum(IF(r.peso > 0 ,r.peso * r.desconto,r.quantidade * r.desconto)) 
- sum(IF(r.peso > 0 ,r.peso * r.precoCompra,r.quantidade * r.precoCompra))as lucro,

(sum(IF(r.peso > 0 ,r.peso * r.precoVenda,r.quantidade * r.precoVenda)) 
- sum(IF(r.peso > 0 ,r.peso * r.desconto,r.quantidade * r.desconto)) 
- sum(IF(r.peso > 0 ,r.peso * r.precoCompra,r.quantidade * r.precoCompra)))/
sum(IF(r.peso > 0 ,r.peso * r.precoVenda,r.quantidade * r.precoVenda))*100 as marg

from itens_vendas r  group by produto; 
        

insert into parametros values(null,'CMD','TRANSF.RECURSO',1);
create table categoria
(
id int primary key auto_increment,
tipo varchar(4)not null,
descricao varchar(30)not null,
qtdImpressao int not null,
ativo int not null
);
create table produto
(
id int primary key auto_increment,
id_categoria int not null,
descricao varchar(35)not null,
ativo int not null,
precoCompra double not null,
precoVenda double not null,
sel int default 0
);
 alter table produto add column vendaspor varchar(10) after ativo;

create table mov
(
id int primary key auto_increment,
caixa varchar(20),
dataCadastro date  not null,
hora time not null,
cd char(1)not null,
mov varchar(5)not null,
descricao varchar(35)not null,
credito double not null,
debito double not null,
ativo int not null,
id_usuario int not null,
categoria varchar(35) not null,
origem varchar(35) not null
);



create table configBalde
(
id int primary key auto_increment,
produto varchar(35) not null,
descricao varchar(35)not null,
quantidade int not null,
ativo int not null
);
create table controleEstoque
(
id int primary key auto_increment,
caixa varchar(15)not null,
dataCadastro date not null,
hora time not null,
descricao varchar(30)not null,
produto varchar(35)not null,
creditoQtd int not null,
debitoQtd int not null,
creditoPeso double not null,
debitoPeso double not null,
cd int not null,
id_usuario int not null,
ativo int not null,
obs varchar(100)
);

create table vendas
(
id int primary key auto_increment,
caixa varchar(15)not null,
dataCadastro date not null,
hora time not null,
id_usuario int not null,
id_cliente int,
mesa int,
nome_mesa varchar(20),
total double not null,
ativo int not null,
motivo varchar(50),
teveDesconto int,
pg int,
valorPago double,
index(caixa)
);
"Conta";"Data_Mov";"Nr_Doc";"Historico";"Valor";"Deb_Cred"
create table extrato
(
id int primary key auto_increment,
sel int default 0,
conta varchar(20)not null,
id_usuario int not null,
hora time not null,
dtImp date not null,
dtMov date not null,
descr varchar(50)not null,
credito double not null,
debito double not null,
cd char(1)not null,
an char(1),
categoria varchar(35)
);



create table teste
(
vl int,
vl2 int
);
alter table teste add column ativo int after vl2;

create table pgto
(
id int primary key auto_increment,
cv int,
dataVenda date,
dataPgto date,
id_pgto 

insert into teste(vl) values(10);
insert into teste(vl) values(3);
insert into teste(vl) values(4);

select p.idPg,v.hora,v.dataCadastro,vp.id_venda,i.produto,i.precoVenda,
vp.fiado,vp.parcial
from vend_pgto vp inner join  vendas v on vp.id_venda=v.id
inner join itens_vendas i on vp.id_venda=i.id_vendas
inner join pagamentos p on p.idPg=vp.id_pgto;

create table vend_pgto
(
id int primary key auto_increment,
id_venda int not null,
id_pgto int not null,
fiado double,
parcial double
);

create table vendas_pg
(
id int primary key auto_increment,
caixa varchar(15)not null,
id_venda int not null,
id_pg int not null
);


create table mov_vendas
(
id int primary key auto_increment,
caixa varchar(15)not null,
dataCadastro date not null,
hora time not null,
descricao varchar(30)not null,
id_vendas int,
id_cliente int not null,
id_usuario int not null,
credito double,
debito double,
cd int not null,
ativo int not null,
pg int,
index(id_cliente)
);



create table mov_vendas
(
id int primary key auto_increment,
id_vendas int,
total double,
pg int not null
);


SELECT id, descricao,credito, debito, saldo
FROM (SELECT id, descricao,credito, debito,@debito_credito := cd AS tipo,
@saldo := IF(@debito_credito = 1, @saldo + credito, @saldo - debito) AS saldo
FROM mov_vendas , (SELECT @debito_credito := 0, @saldo := 0) as vars group by id ORDER BY id) AS extrato;


select v.hora, v.id_usuario, v.descontoGeral, v.total, v.pg,
(CASE when (f.forma = 'DINHEIRO') then f.valor else 0 end   
) as dinheiro,
(CASE when (f.forma = 'CCREDITO') then f.valor else 0 end ) as cc
  from vendas v inner join formaPgto f on v.id = f.id_vendas
where  v.ativo=1 order by v.id desc;

create table mesa
(
id int primary key auto_increment,
dataCadastro date not null,
mesa integer not null,
nome varchar(35),
sit varchar(10)
);

create table itens_vendas_tempMesa
(
id int primary key auto_increment,
mesa integer not null,
nome varchar(35),
caixa varchar(20)not null,
produto varchar(30) not null,
quantidade int not null,
peso double,
precoCompra double not null,
precoVenda double not null,
desconto double,
qtdImpressao int not null
);
create table transmissao
(
id int(11) primary key auto_increment,
dataCadastro date not null,
hora time not null,
id_usuario int not null
);

create table formaPgto
(
id int primary key auto_increment,
id_vendas int not null,
caixa varchar(20)not null,
forma varchar(20)not null,
valor double not null
);

create table itens_vendas_temp
(
id int primary key auto_increment,
caixa varchar(20)not null,
produto varchar(30) not null,
quantidade int not null,
peso double,
precoCompra double not null,
precoVenda double not null,
desconto double,
qtdImpressao int not null
);
create table contador
(
id int(11) primary key auto_increment,
cont int
);

insert into contador values(null,1);

create table itens_vendas
(
id int primary key auto_increment,
caixa varchar(20)not null,
id_vendas int not null,
produto varchar(30) not null,
quantidade int not null,
peso double,
precoCompra double not null,
precoVenda double not null,
desconto double,
ativo int not null
);

alter table itens_vendas add column hora time after ativo;
alter table itens_vendas_temp add column hora time after qtdImpressao;
alter table itens_vendas_tempMesa add column hora time after qtdImpressao;


create table cliente
(
id int primary key auto_increment,
nome varchar(40)not null,
endereco varchar(100),
telefones varchar(30),
dataNasc date,
ativo int not null,
func varchar(5)not null
);


create or replace view vw_produtos
as
select dataCadastro,produto,caixa,ativo,descricao,
(CASE when (descricao = 'AVARIA') then sum(debitoQtd) else 0 end) as A,
(CASE when (descricao = 'CONS. PROPRIO') then sum(debitoQtd) else 0 end) as C,
(CASE when (descricao = 'INCLUIR PRODUTO') then sum(creditoQtd) else 0 end) as I,
(CASE when (descricao = 'ESTORNO DE VENDAS') then sum(creditoQtd) else 0 end) as E,
(CASE when (descricao = 'FALTA DE ESTOQUE') then sum(debitoQtd) else 0 end) as F,
(CASE when (descricao = 'SOBRA DE ESTOQUE') then sum(creditoQtd) else 0 end) as S,
(CASE when (descricao = 'TRANSFERENCIA') then sum(creditoQtd) else 0 end) as TC,
(CASE when (descricao = 'TRANSFERENCIA') then sum(debitoQtd) else 0 end) as TD,
(CASE when (descricao = 'VENDAS') then sum(debitoQtd) else 0 end) as Vendas,
(CASE when (descricao = 'ESTORNO: AVARIA') then sum(creditoQtd) else 0 end) as EA,
(CASE when (descricao = 'ESTORNO: CONS. PROPRIO') then sum(creditoQtd) else 0 end) as EC,  
(CASE when (descricao = 'ESTORNO: FALTA DE ESTOQUE') then sum(creditoQtd) else 0 end) as EF,
(CASE when (descricao = 'ESTORNO: SOBRA DE ESTOQUE') then sum(debitoQtd) else 0 end) as ES,
(CASE when (descricao = 'ESTORNO: TRANSFERENCIA') then sum(creditoQtd) else 0 end) as etc,
(CASE when (descricao = 'ESTORNO: TRANSFERENCIA') then sum(debitoQtd) else 0 end) as etd
from controleEstoque group by dataCadastro,produto,caixa,descricao;
  
select produto,caixa,sum(A)as A,sum(C)as C,sum(I)as I,sum(E)as E,sum(F)as F,sum(S)as S,sum(TC)as tc,sum(TD)as td
sum(Vendas)as Vendas,sum(EA)as EA,sum(EC)as EC,sum(EF)as EF,sum(ES)as es,sum(etc)as etc,sum(etd)as etd from vw_produtos group by produt
  
 
   

insert into parametros values(null,'CMD','PGTO FUNCIONARIOS',1);
insert into parametros values(null,'CMD','TRANSF.RECURSOS',1);

create or replace view vw_fiadoAberto
as
select c.nome,(SELECT COALESCE(sum(f.valor),0) from vendas v inner join formapgto f on v.id=f.id_vendas
WHERE v.id_cliente=c.id and f.forma='FIADO' AND V.ATIVO=1)as total,
(SELECT COALESCE(sum(P.valor),0) from pagamentos p
WHERE p.id_cliente=c.id and p.ATIVO=1)as parcial,

(SELECT COALESCE(sum(f.valor),0) from vendas v inner join formapgto f on v.id=f.id_vendas
WHERE v.id_cliente=c.id and f.forma='FIADO' AND V.ATIVO=1)-
(SELECT COALESCE(sum(P.valor),0) from pagamentos p
WHERE p.id_cliente=c.id and p.ATIVO=1)as devedor
from cliente c;


create table pagamentos
(
id int primary key auto_increment,
caixa varchar(20)not null,
dataCadastro date not null,
hora time not null,
id_cliente int not null,
id_usuario int not null,
forma varchar(10)not null,
valor double not null,
ativo int not null
);
create table transfProduto
(
id int primary key auto_increment,
id_est int not null,
dataCadastro date not null,
caixaDe varchar(15)not null,
caixaPara varchar(15)not null,
produto varchar(50)not null,
quantidade int not null,
hora time not null,
id_usuario int not null
);

delete from teste;
insert into teste values(0,10,0);
insert into teste values(0,3,0);
insert into teste values(0,15,0);

create table vendas_pgto
(
id int primary key auto_increment,
caixa varchar(20)not null,
id_venda int not null,
id_pgto int,
fiado double,
vlPago double,
dataVenda date,
dataPgto date,
sel int 
);

drop table demo_extracto;

create TABLE demo_extracto
(id int(11) PRIMARY key AUTO_INCREMENT,
sald decimal(18,2) not null default 0,
obs varchar(30),
entra decimal(18,2) not null default 0,
sai decimal(18,2) not null default 0,
debito_credito TINYINT not null default 0 COMMENT '1 para debito(Sai) 0 para credito(Entra)');


INSERT INTO `demo_extracto` (`sald`,`obs`, `entra`, `debito_credito`) VALUES ('0','Entro Dinheiro', '1200', '0');
INSERT INTO `demo_extracto` (`sald`,`obs`, `entra`, `debito_credito`) VALUES ('1200','Entro mais Dinheiro', '4500', '0');
INSERT INTO `demo_extracto` (`sald`,`obs`, `entra`, `sai`, `debito_credito`) VALUES ('5700','Sai Dinheiro', '0', '2800', '1');
INSERT INTO `demo_extracto` (`sald`,`obs`, `entra`, `debito_credito`) VALUES ('4100','Entro mais', '1230', '0');
INSERT INTO `demo_extracto` (`sald`,`obs`, `entra`, `sai`, `debito_credito`) VALUES ('5330','Saiu', '0', '150', '1');
INSERT INTO `demo_extracto` (`sald`,`obs`, `entra`, `sai`, `debito_credito`) VALUES ('5180','Saiu mais', '0', '1235', '1');


SELECT id, obs,f_numero_format(sald,2) as sald, f_numero_format(entra,2) as credito, f_numero_format(sai,2) as debito,  f_numero_format(saldo, 2) as saldo
FROM (
    SELECT
        id,
        sald,
        obs,
        entra,
        sai,
		@debito_credito := debito_credito AS tipo,
        @saldo := IF(@debito_credito = 0, @saldo +  entra + sald - sai, @saldo - sai + sald) AS saldo
    FROM demo_extracto, (SELECT @debito_credito := 0, @saldo := 0) as vars
    ORDER BY id
) AS extrato;

















create table funcionario
(
id int primary key auto_increment,
nome varchar(40)not null unique,
endereco varchar(100),
telefones varchar(30),
dataNasc date,
ativo int not null
);

select ((precoVenda - precoCompra)/precoCompra)*100 as marg from itens_vendas;

create table controleFuncionario
(
id int primary key auto_increment,
id_mov int not null,
dataCadastro date  not null,
hora time not null,
cd int not null,
funcionario varchar(40)not null,
credito double not null,
debito double not null,
ativo int not null,
id_usuario int not null
);

insert into pagamentos values(null,1,'MATRIZ',NOW(),NOW(),1,1,'DINHEIRO',50,1);
insert into pagamentos values(null,1,'MATRIZ',NOW(),NOW(),1,1,'CCREDITO',50,1);


SELECT id_cliente,dataCadastro,
		(case when forma='DINHEIRO' then valor else 0 end)as dinheiro,
		(case when forma='CCREDITO' then valor else 0 end)as ccredito,
		(case when forma='CDEBITO' then valor else 0 end)as cdebito,
		(case when forma='DESCONTO' then valor else 0 end)as desconto
from pagamentos;


create table extrato
(
id int primary key auto_increment,
id_mov int not null,
dataCadastro date not null,
origem varchar(20)not null,
credito double not null,
debito double not null
);


insert into teste values('2017-11-12','MOV.DIVERSOS',1000,500);
insert into teste values('2017-11-11','MOV.DIVERSOS',400,200);


SELECT origem,SUM(credito) AS Entradas,SUM(debito) AS Saidas,dataCadastro
	  ,((SELECT  COALESCE(SUM(credito) - SUM(debito),0)
	           FROM mov m1
		      where m1.dataCadastro < m.dataCadastro)+SUM(credito) - SUM(debito)) AS Saldo,
      (SELECT  COALESCE(SUM(credito) - SUM(debito),0)
	           FROM mov m1
		      where m1.dataCadastro < m.dataCadastro) Saldo_Anterior 
		 
FROM mov m

WHERE dataCadastro >= '2017-11-01' and dataCadastro<='2017-11-17' and descricao<>'TRANSF.RECURSO'
GROUP BY origem

union all

SELECT CONCAT('VENDAS ',caixa)as caixa,SUM(total) AS Entradas
      ,0 AS Saidas
	  ,dataCadastro
	  ,((SELECT  COALESCE(SUM(total),0)
	           FROM vendas v1
		      where v1.dataCadastro < v.dataCadastro)+SUM(total)) AS Saldo,
      (SELECT  COALESCE(SUM(total),0)
	           FROM vendas v1
		      where v1.dataCadastro < v.dataCadastro) Saldo_Anterior 
		 
FROM vendas v

WHERE dataCadastro >= '2017-11-01' and dataCadastro<='2017-11-17'
GROUP BY caixa;











      




