create database ecommerce;

use ecommerce;

-- criar tabela cliente
create table clients(
	idClient int auto_increment primary key,
    clientType enum('PF','PJ') not null,
    Address varchar(30)
);

create table clientPF(
	idClient int primary key,
    Fname varchar(10),
    Minit char(3),
    Lname varchar(20),
    CPF char(11) not null unique,
    constraint fk_client_pf foreign key (idClient) references clients(idClient)
);

create table clientPJ(
	idClient int primary key,
    socialName varchar(255) not null,
    CNPJ char(14) not null unique,
    constraint fk_client_pj foreign key (idClient) references clients(idClient)
);

-- criar tabela produto
create table product(
	idProduct int auto_increment primary key,
    Pname varchar(10),
    classification_kids bool default false,
    category enum('Eletrônico', 'Vestimenta', 'Brinquedos', 'Alimentos', 'Móveis') not null,
    avaliacao float default 0,
    size varchar(10)
);

-- para ser continuado no desafio: termine de implementar a tabela e crie a conexão com as tabelas necessárias
-- além disso, reflita essa modificação no diagrama de esquema relacional
-- criar constraints relacionadas ao pagamento
create table payments (
	idPayment int auto_increment primary key,
	idClient int not null,
    typePayment enum('Boleto', 'Cartão', 'Pix') not null,
    constraint fk_payment_client foreign key (idClient) references clients(idClient)
);

-- criar tabela pedido
create table orders (
	idOrder int auto_increment primary key,
    idOrderClient int,
    orderStatus enum('Cancelado', 'Confirmado', 'Em processamento') default 'Em processamento',
    orderDescription varchar(255),
    sendValue float default 10,
    constraint fk_order_client foreign key (idOrderClient) references clients(idClient)
);

-- criar tabela estoque
create table productStorage (
	idProductStorage int auto_increment primary key,
    storageLocation varchar(255),
    quantity int default 0
);

-- criar tabela fornecedor
create table supplier (
	idSupplier int auto_increment primary key,
    socialName varchar(255) not null,
    CNPJ char(15) not null,
    contact char(11) not null,
    constraint unique_supplier unique (CNPJ)
);

-- criar tabela vendedor
create table seller (
	idSeller int auto_increment primary key,
    socialName varchar(255) not null,
    abstName varchar(255),
    CNPJ char(15),
    CPF char(9),
    location varchar(255),
    contact char(11) not null,
    constraint unique_cnpj_seller unique (CNPJ),
    constraint unique_cpf_seller unique (CPF)
);

create table productSeller (
	idPseller int,
    idPproduct int,
    prodQuantity int default 1,
    primary key (idPseller, idPproduct),
    constraint fk_product_seller foreign key (idPseller) references seller(idSeller),
	constraint fk_product_product foreign key (idPproduct) references product(idProduct)
);

create table productOrder (
	idPOproduct int,
    idPOorder int,
    poQuantity int default 1,
    poStatus enum('Disponível', 'Sem estoque') default 'Disponível',
    primary key (idPOproduct, idPOorder),
    constraint fk_productorder_seller foreign key (idPOproduct) references product(idProduct),
    constraint fk_productorder_product foreign key (idPOorder) references orders(idOrder)
);

create table storageLocation (
	idLproduct int,
    idLstorage int,
    location varchar(255) not null,
    primary key (idLproduct, idLstorage),
    constraint fk_storage_location_product foreign key (idLproduct) references product(idProduct),
    constraint fk_storage_location_storage foreign key (idLstorage) references productStorage(idProductStorage)
);

create table delivery(
	idDelivery int auto_increment primary key,
    idOrder int,
    deliveryStatus enum('Enviado','Em transporte','Entregue') default 'Enviado',
    trackingCode varchar(50),
    constraint fk_delivery_order foreign key (idOrder) references orders(idOrder)
);

-- CLIENTES PF
insert into clients (clientType, Address) values 
('PF','Rua A, 123'),
('PF','Rua B, 456'),
('PF','Rua C, 789'),
('PF','Rua D, 321'),
('PF','Rua E, 654');

insert into clientPF values
(1,'Jefferson','A','Garcia','11111111111'),
(2,'Maria','B','Silva','22222222222'),
(3,'Carlos','C','Souza','33333333333'),
(4,'Ana','D','Oliveira','44444444444'),
(5,'Lucas','E','Pereira','55555555555');

-- CLIENTES PJ
insert into clients (clientType, Address) values 
('PJ','Av Central, 1000'),
('PJ','Av Brasil, 2000'),
('PJ','Av Paulista, 3000'),
('PJ','Av Atlântica, 4000'),
('PJ','Av Industrial, 5000');

insert into clientPJ values
(6,'Tech Solutions LTDA','11111111000101'),
(7,'Comercial Alpha SA','22222222000102'),
(8,'Distribuidora Beta ME','33333333000103'),
(9,'Construtora Gama LTDA','44444444000104'),
(10,'Mercado Delta SA','55555555000105');

insert into payments (idClient,typePayment) values
(1,'Pix'),
(1,'Cartão'),
(2,'Boleto'),
(3,'Pix'),
(4,'Cartão'),
(5,'Pix'),
(6,'Boleto'),
(7,'Cartão'),
(8,'Pix'),
(9,'Boleto'),
(10,'Cartão');

insert into product (Pname, classification_kids, category, avaliacao, size) values
('Notebook', false, 'Eletrônico', 4500, null),
('Camisa', false, 'Vestimenta', 120, 'M'),
('Boneca', true, 'Brinquedos', 80, null),
('Chocolate', false, 'Alimentos', 15, null),
('Sofá', false, 'Móveis', 2000, 'Grande'),
('TV', false, 'Eletrônico', 3500, null),
('Calça', false, 'Vestimenta', 150, 'G'),
('Carrinho', true, 'Brinquedos', 60, null),
('Mesa', false, 'Móveis', 900, 'Média'),
('Fone', false, 'Eletrônico', 300, null);

insert into productStorage (storageLocation, quantity) values
('Galpão A',50),
('Galpão B',30),
('Galpão C',100),
('Galpão D',20),
('Galpão E',15);

insert into storageLocation values
(1,1,'Prateleira 1'),
(2,2,'Prateleira 2'),
(3,3,'Prateleira 3'),
(4,3,'Prateleira 4'),
(5,4,'Prateleira 5'),
(6,1,'Prateleira 6'),
(7,2,'Prateleira 7'),
(8,3,'Prateleira 8'),
(9,4,'Prateleira 9'),
(10,5,'Prateleira 10');

insert into supplier (socialName, CNPJ, contact) values
('Fornecedor Tech','10101010000101','11999999999'),
('Fornecedor Moda','20202020000102','11888888888'),
('Fornecedor Kids','30303030000103','11777777777'),
('Fornecedor Food','40404040000104','11666666666'),
('Fornecedor Moveis','50505050000105','11555555555');

insert into seller (socialName, abstName, CNPJ, CPF, location, contact) values
('Loja Tech','Tech','10101010000101',null,'SP','11911111111'),
('Loja Moda','Moda','20202020000102',null,'RJ','11922222222'),
('Loja Kids','Kids','30303030000103',null,'MG','11933333333'),
('Loja Food','Food','40404040000104',null,'BA','11944444444'),
('Loja Moveis','Moveis','50505050000105',null,'RS','11955555555');

insert into productSeller values
(1,1,10),
(2,2,20),
(3,3,30),
(4,4,40),
(5,5,5),
(1,6,8),
(2,7,15),
(3,8,25),
(4,9,12),
(5,10,7);

insert into orders (idOrderClient, orderStatus, orderDescription, sendValue) values
(1,'Confirmado','Compra notebook',20),
(2,'Em processamento','Compra camisa',15),
(3,'Confirmado','Compra boneca',10),
(4,'Cancelado','Compra sofá',30),
(5,'Confirmado','Compra TV',25),
(6,'Confirmado','Compra chocolate',10),
(7,'Em processamento','Compra calça',15),
(8,'Confirmado','Compra carrinho',10),
(9,'Confirmado','Compra mesa',20),
(10,'Em processamento','Compra fone',12);

insert into productOrder values
(1,1,1,'Disponível'),
(2,2,2,'Disponível'),
(3,3,1,'Disponível'),
(5,4,1,'Sem estoque'),
(6,5,1,'Disponível'),
(4,6,10,'Disponível'),
(7,7,2,'Disponível'),
(8,8,1,'Disponível'),
(9,9,1,'Disponível'),
(10,10,2,'Disponível');

insert into delivery (idOrder, deliveryStatus, trackingCode) values
(1,'Entregue','BR123'),
(2,'Em transporte','BR124'),
(3,'Entregue','BR125'),
(4,'Enviado','BR126'),
(5,'Entregue','BR127'),
(6,'Em transporte','BR128'),
(7,'Enviado','BR129'),
(8,'Entregue','BR130'),
(9,'Entregue','BR131'),
(10,'Em transporte','BR132');

-- Pergunta: Quais pedidos estão confirmados?
select * from orders where orderStatus = 'Confirmado';

-- Pergunta: Algum vendedor também é fornecedor?
select s.socialName from seller s
	inner join supplier sup on s.CNPJ = sup.CNPJ;

-- Relação produtos x fornecedores
select p.Pname, s.socialName from product p
	join productSeller ps on p.idProduct = ps.idPproduct
	join seller s on ps.idPseller = s.idSeller;
    
-- Quantidade de pedidos por cliente
select c.idClient, count(o.idOrder) as total_pedidos from clients c
	left join orders o on c.idClient = o.idOrderClient
	group by c.idClient;