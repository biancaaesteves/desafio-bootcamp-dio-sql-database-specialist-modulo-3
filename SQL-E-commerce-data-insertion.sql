-- inserção de dados e queries

use ecommerce;

show tables;

-- idClient, Fname, Minit, Lname, CPF, Address

ALTER TABLE Clients
MODIFY Address VARCHAR(255);

insert into Clients (Fname, Minit, Lname, CPF, Address)
values
    ('Maria', 'M', 'Silva', 12346789, 'rua silva de prata 29, Carangola - Cidade das flores'),
    ('Matheus', 'O', 'Pimentel', 987654321, 'rua alameda 289, Centro - Cidade das flores'),
    ('Ricardo', 'F', 'Silva', 45678913, 'avenida alameda vinha 1009, Centro - Cidade das flores'),
    ('Julia', 'S', 'França', 789123456, 'rua laranjeiras 861, Centro - Cidade das flores'),
    ('Roberta', 'G', 'Assis', 98745631, 'avenidade koller 19, Centro - Cidade das flores'),
    ('Isabela', 'M', 'Cruz', 654789123, 'rua alameda das flores 28, Centro - Cidade das flores');
    
    -- idProduct, Pname, classification_kids boolean, category('Eletrônico','Vestimenta','Brinquedos','Alimentos','Móveis'), avaliação, size
    ALTER TABLE product
MODIFY Pname VARCHAR(40);

insert into product (Pname, classification_kids, category, avaliação, size) values
    ('Fone de ouvido', false, 'Eletrônico', '4', null),
    ('Barbie Elsa', true, 'Brinquedos', '3', null),
    ('Body Carters', true, 'Vestimenta', '5', null),
    ('Microfone Vedo - Youtuber', false, 'Eletrônico', '4', null),
    ('Sofá retrátil', false, 'Móveis', '3', '3x57x80'),
    ('Farinha de arroz', false, 'Alimentos', '2', null),
    ('Fire Stick Amazon', false, 'Eletrônico', '3', null);

    
select * from clients;

select * from product;

-- idOrder, idOrderClient, orderStatus, orderDescription, sendValue, paymentCash
INSERT INTO orders (idOrderClient, orderStatus, orderDescription, sendValue, paymentCash) VALUES
    (7, NULL, 'compra via aplicativo', NULL, 1),
    (8, NULL, 'compra via aplicativo', 50, 0),
    (9, 'Confirmado', NULL, NULL, 1),
    (10, NULL, 'compra via web site', 150, 0);


select * from orders;

-- idPOproduct, idPOorder, poQuantity, poStatus
select * from orders;

insert into productOrder (idPOproduct, idPOorder, poQuantity, poStatus) values
    (1, 1, 2, null),
    (2, 1, 1, null),
    (3, 2, 1, null);
