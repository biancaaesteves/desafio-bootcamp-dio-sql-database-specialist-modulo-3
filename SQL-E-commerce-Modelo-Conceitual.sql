-- criação do banco de dados para o cenário de e-commerce
-- drop database ecommerce;
create database ecommerce;
use ecommerce;

-- criar tabela cliente 
create table clients(
	idClient int auto_increment primary key,
    Fname varchar(10),
    Minit char(3),
    Lname varchar(20),
    CPF char(11) not null,
    Address varchar(45),
    constraint unique_cpf_client unique (CPF)
);

alter table clients auto_increment=1;

-- desc clients;

-- criar tabela produto

-- size = dimensão do produto
create table product(
	idProduct int auto_increment primary key,
    Pname varchar(10) not null,
    classification_kids bool default false,
    category enum('Eletrônico','Vestimenta','Brinquedos','Alimentos','Móveis') not null,
    avaliação float default 0,
    size varchar(10)
);
alter table product auto_increment=1;

-- para ser continuado no desafio: termine de implementar a tabela e crie a conexão com as tabelas necessárias
-- além disso, reflita essa modificação no diagrama de esquema relacional
-- criar constraints relacionadas ao pagamento
create table payments(
idPayment int,
idPayment_Client int,
typePayment enum('Boleto','Cartão','Dois cartões'),
limitAvailable float,
primary key (idPayment_Client, idPayment),
constraint fk_client_payment foreign key (idPayment_Client) references clients(idClient)
);

-- criar tabela pedido
create table orders(
	idOrder int auto_increment primary key,
    idOrderClient int, 
    orderStatus ENUM('Cancelado', 'Confirmado','Em Processamento', 'Enviado', 'Entregue') default 'Em processamento',
    orderDescription varchar(255),
    sendValue float default 10,
    paymentCash boolean default false,
    constraint fk_orders_client foreign key (idOrderClient) references clients(idClient)
		on update cascade
);
alter table orders auto_increment=1;

desc orders;

-- criar tabela estoque
create table productstorage(
	idProdStorage int auto_increment primary key,
    storagelocation varchar(255),
    quantity int default 0
);
alter table productstorage auto_increment=1;

-- criar tabela pessoa
create table person (
    idPerson int auto_increment primary key,
    tipoPessoa ENUM('PF', 'PJ') not null,
    CPF char(11) unique,
    CNPJ char(14) unique,
    -- garante que PF tem CPF e PJ tem CNPJ
    constraint chk_tipo_pessoa
    check (
        (tipoPessoa = 'PF' and CPF is not null and CNPJ is null)
        or
        (tipoPessoa = 'PJ' and CNPJ is not null and CPF is null)
    )
);
alter table person auto_increment=1;
desc person;

-- criar tabela fornecedor
create table supplier(
	idSupplier int auto_increment primary key,
    idSupplierPerson int not null,
    socialName varchar(45) not null,
    contact char(11) not null,
	constraint fk_id_person foreign key (idSupplierPerson) references person(idPerson),
    constraint uq_supplier_person unique (idSupplierPerson)
);
alter table supplier auto_increment=1;
desc supplier;

-- criar tabela vendedor
create table seller (
    idSeller int auto_increment primary key,
    idSellerPerson int not null,
    socialName varchar(45) not null,
    AbsName varchar(255),
    location varchar(255),
    contact char(11) not null,

    constraint fk_seller_person
        foreign key (idSellerPerson) references person(idPerson),

    constraint uq_seller_person
        unique (idSellerPerson)
);
alter table seller auto_increment=1;

-- Produtos_vendedor (terceiro) (N-M)
create table productSeller(
	idPSeller int,
    idPproduct int,
    prodQuantity int default 1,
    primary key (idPSeller,idPproduct),
    constraint fk_product_seller foreign key (idPSeller) references seller (idSeller),
    constraint fk_product_product foreign key (idPproduct) references product(idProduct)
);
alter table productSeller auto_increment=1;

desc productSeller;

-- Produto - pedido (N-M)
create table productOrder(
    idPOproduct int,
    idPOorder int,
    poQuantity int default 1,
    poStatus enum('Disponivel', 'Sem estoque') default 'Disponivel',
    primary key (idPOproduct, idPOorder),
    constraint fk_productorder_seller foreign key (idPOproduct) references product(idProduct),
    constraint fk_productorder_product foreign key (idPOorder) references orders(idOrder)
);

-- Produto - estoque (localização) (N-M)
create table storageLocation(
    idLproduct int,
    idLstorage int,
    location varchar(255) not null,
    primary key (idLproduct, idLstorage),
    constraint fk_storage_location_product foreign key (idLproduct) references product(idProduct),
    constraint fk_storage_location_storage foreign key (idLstorage) references productStorage(idProdStorage)
);

create table productSupplier(
    idPsSupplier int,
    idPsProduct int,
    quantity int not null,
    primary key (idPsSupplier, idPsProduct),
    constraint fk_product_supplier_supplier foreign key (idPsSupplier) references supplier(idSupplier),
    constraint fk_product_supplier_product foreign key (idPsProduct) references product(idProduct)
);

desc productSupplier;

show tables;

show databases;
use information_schema;
show tables;
desc referential_constraints;


select * from referential_constraints where constraint_schema = 'ecommerce';
