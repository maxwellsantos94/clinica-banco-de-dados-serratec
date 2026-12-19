create table paciente (
	id serial primary key,
	nome varchar(50) not null,
	cpf char(11) not null,
	telefone varchar(15) not null,
	data_nascimento date not null
	);


create table exame (
	id serial primary key,
	nome varchar(50) not null,
	valor numeric(10,2) not null check (valor>0)
	);

create table medico (
	id serial primary key,
	nome varchar(50) not null,
	crm varchar(13) not null,
	especialidade varchar(50) not null
	);

create table procedimento(
	id serial primary key,
	nome varchar (50) not null,
	descricao text,
	valor numeric(10,2) not null check (valor>0)
	);

create table consulta(
	id serial primary key,
	data date not null,
	id_medico int not null, 
		foreign key (id_medico) references medico(id),
	id_paciente int not null,
		foreign key (id_paciente) references paciente(id)
);


create table consulta_procedimento(
	id serial primary key,
	quantidade int not null check (quantidade>0),
	valor_unitario numeric(10,2) not null check (valor_unitario>0),
	percentual_desconto numeric (5,2) not null default 0 check (percentual_desconto between 0 and 100),
	valor_total numeric (10,2) not null check (valor_total>0),
	id_consulta int not null,
		foreign key (id_consulta) references consulta(id),
	id_procedimento int not null,
		foreign key (id_procedimento) references procedimento(id)
);

create table exame_realizado(
	id serial primary key,
	data date not null,
	id_paciente int not null,
		foreign key (id_paciente) references paciente(id),
	id_exame int not null,
		foreign key (id_exame) references exame(id)
);

INSERT INTO medico (nome, crm, especialidade) values --inserir dentro de medico
('Dr. Carlos Almeida',    'CRM/RJ 100234', 'Clínico Geral'),
('Dra. Fernanda Lopes',   'CRM/RJ 100587', 'Cardiologia'),
('Dr. Ricardo Menezes',   'CRM/RJ 101122', 'Ortopedia'),
('Dra. Juliana Prado',    'CRM/RJ 102345', 'Pediatria'),
('Dr. Henrique Teixeira', 'CRM/RJ 103890', 'Dermatologia');

INSERT INTO paciente (nome, cpf, telefone, data_nascimento) VALUES
('Ana Beatriz Souza', '11111111111', '24999110001', '1990-03-15'),
('Bruno Carvalho',    '22222222222', '24999110002', '1985-07-22'),
('Camila Ferreira',   '33333333333', '24999110003', '2001-11-05'),
('Daniel Ribeiro',    '44444444444', '24999110004', '1978-01-30'),
('Eduarda Martins',   '55555555555', '24999110005', '1995-09-12'),
('Felipe Nogueira',   '66666666666', '24999110006', '2010-05-18'),
('Gabriela Rocha',    '77777777777', '24999110007', '1968-12-02'),
('Heitor Barbosa',    '88888888888', '24999110008', '1999-04-27'),
('Isabela Cardoso',   '99999999999', '24999110009', '1982-08-09'),
('João Pedro Lima',   '10101010101', '24999110010', '2015-02-14');

INSERT INTO exame (nome, valor) VALUES
('Hemograma completo',  45.00),
('Glicemia em jejum',   20.00),
('Colesterol total',    30.00),
('Eletrocardiograma',   80.00),
('Raio-X de tórax',    120.00);

INSERT INTO procedimento (nome, descricao, valor) VALUES
('Aferição de pressão', 'Medição da pressão arterial do paciente',          25.00),
('Curativo simples',    'Limpeza e curativo de pequenas lesões',            40.00),
('Aplicação injetável', 'Aplicação de medicação intramuscular ou venosa',   35.00),
('Nebulização',         'Inalação de medicação para vias respiratórias',    60.00),
('Sutura simples',      'Sutura de ferimentos superficiais com anestesia', 150.00);

INSERT INTO consulta (data, id_medico, id_paciente) VALUES
('2026-11-03', 1, 1),
('2026-11-04', 2, 2),
('2026-11-05', 3, 3),
('2026-11-10', 4, 6),
('2026-11-12', 1, 4),
('2026-11-17', 2, 7),
('2026-11-19', 5, 5),
('2026-11-24', 3, 8),
('2026-12-01', 4, 10),
('2026-12-03', 1, 9);

INSERT INTO exame_realizado (id_paciente, id_exame, data) VALUES
(1, 1, '2026-11-05'),
(1, 2, '2026-11-05'),
(2, 4, '2026-11-06'),
(3, 5, '2026-11-07'),
(4, 3, '2026-11-14'),
(5, 1, '2026-11-20'),
(7, 4, '2026-11-18'),
(7, 3, '2026-11-18'),
(9, 2, '2026-12-05'),
(10, 1, '2026-12-04');

INSERT INTO consulta_procedimento
(id_consulta, id_procedimento, quantidade, valor_unitario, percentual_desconto, valor_total) VALUES
(1,  1, 1,  25.00,  0.00,  25.00),
(2,  2, 2,  40.00, 10.00,  72.00),
(3,  3, 1,  35.00,  0.00,  35.00),
(4,  4, 1,  60.00,  5.00,  57.00),
(5,  5, 1, 150.00, 10.00, 135.00),
(6,  1, 2,  25.00,  0.00,  50.00),
(7,  3, 3,  35.00, 20.00,  84.00),
(8,  2, 1,  40.00,  0.00,  40.00),
(9,  4, 2,  60.00, 10.00, 108.00),
(10, 5, 2, 150.00, 15.00, 255.00);

select * from paciente;
select * from medico;
select * from exame;
select * from consulta;
select * from procedimento;
select * from exame_realizado;
select * from consulta_procedimento; 


select
	p.nome "Nome do Paciente",
	c.data "Data da Consulta",
	m.nome as "Nome do medico",
	m.especialidade especialidade_do_medico
from consulta c
join medico m on m.id = c.id_medico
join paciente p on p.id = c.id_paciente
order by m.nome;
