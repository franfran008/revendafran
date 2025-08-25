
create table clientes (
    cliente_id serial primary key,
    nome varchar(100) not null,
    email varchar(100) not null unique,
    telefone varchar(20),
    data_cadastro date ,
    ativo boolean 
);


create table fornecedores (
    fornecedor_id serial primary key,
    razao_social varchar(150) not null,
    cnpj char(18) not null unique,
    telefone char(11),
    email varchar(100) not null,
    ativo boolean
);


create table produtos (
    produto_id serial primary key,
    nome varchar(100) not null,
    categoria varchar(50) not null,
    preco numeric(10,2) not null,
    estoque int not null,
    fornecedor_id int not null,
    foreign key (fornecedor_id) references fornecedores (fornecedor_id)
);

alter table produtos rename column produto to produto_id;

create table vendas (
    venda_id serial primary key,
    cliente_id int not null,
    data_venda timestamp,
    total numeric(10,2) not null,
    status varchar(20) not null,
);
alter table vendas add constraint funcionario_id foreign key(funcionario_id) references funcionarios (funcionario_id);
alter table vendas rename column funcionarios_id to funcionario_id;
alter table vendas add column funcionarios_id int not null;
alter table vendas add constraint cliente_id foreign key(cliente_id) references clientes (cliente_id);

create table itens_venda (
    venda_id int not null,
    produto_id int not null,
    quantidade int not null,
    preco_unitario numeric(10,2) not null,
    foreign key (venda_id) references vendas (venda_id),
    foreign key (produto_id) references produtos (produto_id)
);


create table funcionarios (
    funcionario_id serial primary key,
    nome varchar(100) not null,
    cargo varchar(50) not null,
    salario numeric(10,2) not null,
    data_admissao date not null,
    ativo boolean,
    venda_id int not null,
    foreign key (venda_id) references vendas (venda_id)
);

alter table funcionarios drop column venda_id;

CREATE VIEW vw_resumo_vendas AS
SELECT v.venda_id, c.nome AS cliente, v.data_venda, v.total, v.status
FROM vendas v
JOIN clientes c ON v.cliente_id = c.cliente_id;


CREATE VIEW vw_detalhes_venda AS
SELECT v.venda_id, c.nome AS cliente, p.nome AS produto, iv.quantidade, 
       iv.preco_unitario, (iv.quantidade * iv.preco_unitario) AS subtotal
FROM itens_venda iv
JOIN vendas v ON iv.venda_id = v.venda_id
JOIN clientes c ON v.cliente_id = c.cliente_id
JOIN produtos p ON iv.produto_id = p.produto_id;


INSERT INTO clientes (nome, email, telefone) VALUES
('João Silva','joao@email.com','11999990001'),
('Maria Souza','maria@email.com','11999990002'),
('Pedro Lima','pedro@email.com','11999990003'),
('Ana Costa','ana@email.com','11999990004'),
('Lucas Oliveira','lucas@email.com','11999990005'),
('Mariana Santos','mariana@email.com','11999990006'),
('Carlos Pereira','carlos@email.com','11999990007'),
('Fernanda Dias','fernanda@email.com','11999990008'),
('Rafael Almeida','rafael@email.com','11999990009'),
('Julia Rocha','julia@email.com','11999990010');


INSERT INTO fornecedores (razao_social, cnpj, telefone, email) VALUES
('TechDistribuidora','12.345.678/0001-99','1133330001','contato@techdist.com'),
('CompParts','98.765.432/0001-55','1133330002','vendas@compparts.com'),
('MaxHardware','22.111.333/0001-22','1133330003','atendimento@maxhw.com'),
('GlobalInfo','44.555.666/0001-33','1133330004','suporte@globalinfo.com'),
('HardTech','77.888.999/0001-11','1133330005','comercial@hardtech.com'),
('SuperComp','66.444.222/0001-77','1133330006','contato@supercomp.com'),
('Infotech','55.222.111/0001-44','1133330007','infotech@empresa.com'),
('PCDistribuidora','33.222.444/0001-88','1133330008','contato@pcdist.com'),
('SmartHardware','88.999.111/0001-22','1133330009','suporte@smarthw.com'),
('MegaInfo','99.111.333/0001-44','1133330010','mega@info.com');


INSERT INTO produtos (nome, categoria, preco, estoque, fornecedor_id) VALUES
('Placa de Vídeo RTX 3060','Placa de Vídeo',2500.00,10,1),
('Processador Ryzen 5 5600X','Processador',1200.00,15,2),
('Memória RAM 16GB DDR4','Memória',400.00,30,3),
('SSD 1TB NVMe','Armazenamento',600.00,20,4),
('Fonte 650W 80 Plus','Fonte',350.00,25,5),
('Placa-Mãe B450','Placa-Mãe',750.00,12,6),
('Gabinete Gamer RGB','Gabinete',500.00,18,7),
('Teclado Mecânico','Periférico',300.00,40,8),
('Mouse Gamer','Periférico',150.00,50,9),
('Monitor 27" 144Hz','Monitor',1800.00,8,10);


INSERT INTO vendas (cliente_id, total, status,funcionario_id) VALUES
(3, 3100.00,'PAGO',2),
(4, 1800.00,'PAGO',3),
(5, 750.00,'PENDENTE',4),
(6, 600.00,'PAGO',5),
(7, 1200.00,'CANCELADO',6),
(8, 400.00,'PAGO',7),
(9, 2500.00,'PAGO',8),
(10, 350.00,'PAGO',9),
(11, 500.00,'PENDENTE',10),
(12, 1950.00,'PAGO',11);


INSERT INTO itens_venda(venda_id,produto_id,quantidade,preco_unitario) VALUES
(43,1,1,2500.00),
(44,3,1,400.00),
(45,8,1,200.00),
(46,10,1,1800.00),
(47,6,1,750.00),
(48,4,1,600.00),
(49,2,1,1200.00),
(50,3,1,400.00),
(51,1,1,2500.00),
(52,5,1,350.00);


INSERT INTO funcionarios (nome, cargo, salario) VALUES
('Ricardo Melo','Vendedor',2500.00),
('Paula Nunes','Caixa',2000.00),
('Bruno Martins','Gerente',5000.00),
('Clara Gomes','Estoquista',1800.00),
('Diego Alves','TI',3500.00),
('Sofia Torres','RH',3000.00),
('André Barros','Marketing',2800.00),
('Larissa Mendes','Suporte',2200.00),
('Felipe Costa','Auxiliar',1700.00),
('Camila Duarte','Vendedora',2400.00);


SELECT * FROM vw_resumo_vendas;

SELECT * FROM vw_detalhes_venda;
