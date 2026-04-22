
create database eventos_academicos;
use eventos_academicos;
create table Evento(
ID_evento int primary key auto_increment,
Nome_evento varchar(30) not null,
Data_inicio datetime,
Data_fim datetime,
Local_evento varchar(30),
Tipo_evento varchar(30) not null,
Organizador varchar(39) not null,
ID_orador int,
ID_participante int,
foreign key(ID_orador) REFERENCES Orador(ID_orador),
foreign key(ID_participante) REFERENCES Participante(ID_participante)
);
create table Participante (
ID_participante int primary key auto_increment,
Nome_participante varchar(30) not null,
Email varchar(288) not null,
BI varchar(100) not null,
Instituicao varchar(100) not null,
Tipo_participante enum('estudante','Professor','convidado') default 'estudante'
);
create table Inscricao(
ID_instricao int primary key auto_increment,
Data_inscricao datetime,
Valor_pagar decimal (10,2),
Estado enum('Pendente','confirmado') default 'Pendente',
ID_participante int,
ID_evento int,
foreign key(ID_participante) REFERENCES Participante(ID_participante),
foreign key(ID_evento) REFERENCES Evento(ID_evento)
);
create table Orador (
ID_orador int primary key,
Nome_orador varchar(100) not null,
Email varchar(100) not null,
Especialidade varchar(100),
Instituicao varchar(100) not null
);
create table Sessao(
ID_sessao int primary key auto_increment,
Descricao varchar (100) not null,
Data_hora datetime,
Duracao int,
ID_orador int,
foreign key(ID_orador) REFERENCES Orador(ID_orador)
);
create table CheckIn(
ID_checkIn int primary key auto_increment,
Data_hora datetime default current_timestamp,
Tipo enum('entrada','saida') default 'entrada',
ID_participante int,
foreign key(ID_participante) REFERENCES Participante(ID_participante)
);
create table Telefone(
ID_telefone int primary key auto_increment,
ID_orador int,
ID_participante int,
foreign key(ID_orador) REFERENCES Orador(ID_orador),
foreign key(ID_participante) REFERENCES Participante(ID_participante)
);
-- inserindo elementos
INSERT INTO Orador VALUES
(1,'Carlos Silva','carlos@gmail.com','Inteligência Artificial','Universidade
Agostinho Neto'),
(2,'Ana Costa','ana@gmail.com','Data Science','ISPTEC'),
(3,'João Pedro','joao@gmail.com','Cybersecurity','UAN'),
(4,'Maria Lopes','maria@gmail.com','Cloud Computing','UCAN'),
(5,'Pedro Manuel','pedro@gmail.com','Redes','IMETRO'),
(6,'Helena Dias','helena@gmail.com','Big Data','ISPTEC'),
(7,'Paulo Jorge','paulo@gmail.com','IoT','UAN'),
(8,'Sofia Mendes','sofia@gmail.com','Programação','UCAN'),
(9,'Rui Andrade','rui@gmail.com','DevOps','ISPTEC'),
(10,'Bruna Silva','bruna@gmail.com','Machine Learning','UAN');
INSERT INTO Participante (Nome_participante, Email, BI, Instituicao,
Tipo_participante) VALUES
('José Manuel','jose@gmail.com','123','UAN','estudante'),
('Mateus Lima','mateus@gmail.com','124','ISPTEC','estudante'),
('Cláudia Pinto','claudia@gmail.com','125','UCAN','Professor'),
('André Gomes','andre@gmail.com','126','IMETRO','convidado'),
('Paula Costa','paula@gmail.com','127','UAN','estudante'),
('Ricardo Dias','ricardo@gmail.com','128','ISPTEC','estudante'),
('Fernanda Lopes','fernanda@gmail.com','129','UCAN','Professor'),
('Luís Pedro','luis@gmail.com','130','IMETRO','convidado'),
('Marta Silva','marta@gmail.com','131','UAN','estudante'),
('Nelson Jorge','nelson@gmail.com','132','ISPTEC','estudante'),
('Carla Mendes','carla@gmail.com','133','UCAN','Professor'),
('Vítor Hugo','vitor@gmail.com','134','IMETRO','convidado'),
('Sandra Dias','sandra@gmail.com','135','UAN','estudante'),
('Gilberto Costa','gilberto@gmail.com','136','ISPTEC','estudante'),
('Patrícia Gomes','patricia@gmail.com','137','UCAN','Professor'),
('Daniel Lopes','daniel@gmail.com','138','IMETRO','convidado'),
('Elisa Pinto','elisa@gmail.com','139','UAN','estudante'),
('Bruno Silva','bruno@gmail.com','140','ISPTEC','estudante'),
('Rosa Andrade','rosa@gmail.com','141','UCAN','Professor'),
('Tomás Manuel','tomas@gmail.com','142','IMETRO','convidado');
INSERT INTO Evento (Nome_evento, Data_inicio, Data_fim, Local_evento,
Tipo_evento, Organizador, ID_orador)
VALUES
('Tech Summit','2026-05-01 09:00','2026-05-02
18:00','Luanda','Tecnologia','Empresa X',1),
('Data Conference','2026-06-10 09:00','2026-06-11
18:00','Benguela','Dados','Empresa Y',2),
('Cyber Forum','2026-07-05 09:00','2026-07-06
18:00','Huambo','Segurança','Empresa Z',3),
('Cloud Expo','2026-08-15 09:00','2026-08-16 18:00','Lubango','Cloud','Empresa
A',4),
('IoT Week','2026-09-20 09:00','2026-09-21 18:00','Malanje','IoT','Empresa B',7);
INSERT INTO Inscricao (Data_inscricao, Valor_pagar, Estado, ID_participante,
ID_evento) VALUES
('2026-04-01',10000,'confirmado',1,1),
('2026-04-01',10000,'confirmado',2,1),
('2026-04-02',10000,'Pendente',3,1),
('2026-04-02',12000,'confirmado',4,2),
('2026-04-03',12000,'confirmado',5,2),
('2026-04-03',12000,'Pendente',6,2),
('2026-04-04',15000,'confirmado',7,3),
('2026-04-04',15000,'confirmado',8,3),
('2026-04-05',15000,'Pendente',9,3),
('2026-04-05',20000,'confirmado',10,4),
('2026-04-06',20000,'confirmado',11,4),
('2026-04-06',20000,'Pendente',12,4),
('2026-04-07',18000,'confirmado',13,5),
('2026-04-07',18000,'confirmado',14,5),
('2026-04-08',18000,'Pendente',15,5),
('2026-04-08',10000,'confirmado',16,1),
('2026-04-09',10000,'confirmado',17,1),
('2026-04-09',12000,'confirmado',18,2),
('2026-04-10',12000,'Pendente',19,2),
('2026-04-10',15000,'confirmado',20,3),
('2026-04-11',15000,'confirmado',1,3),
('2026-04-11',20000,'confirmado',2,4),
('2026-04-12',20000,'Pendente',3,4),
('2026-04-12',18000,'confirmado',4,5),
('2026-04-13',18000,'confirmado',5,5),
('2026-04-13',10000,'confirmado',6,1),
('2026-04-14',12000,'confirmado',7,2),
('2026-04-14',15000,'Pendente',8,3),
('2026-04-15',20000,'confirmado',9,4),
('2026-04-15',18000,'confirmado',10,5);
-- consulta com Eventos ,Oradores , Nº de Participantes
SELECT
e.Nome_evento,
o.Nome_orador,
COUNT(i.ID_participante) AS Total_participantes
FROM Evento e
LEFT JOIN Orador o ON e.ID_orador = o.ID_orador
LEFT JOIN Inscricao i ON e.ID_evento = i.ID_evento
GROUP BY e.ID_evento;SELECT
e.Nome_evento,
o.Nome_orador,
COUNT(i.ID_participante) AS Total_participantes
FROM Evento e
LEFT JOIN Orador o ON e.ID_orador = o.ID_orador
LEFT JOIN Inscricao i ON e.ID_evento = i.ID_evento
GROUP BY e.ID_evento;
SELECT
p.Nome_participante,
COUNT(i.ID_evento) AS Total_eventos
FROM Participante p
JOIN Inscricao i ON p.ID_participante = i.ID_participante
GROUP BY p.ID_participante
HAVING COUNT(i.ID_evento) > 1;
-- correcao a tabela sessao nao adicionamos o atributo ID_evento
ALTER TABLE Sessao ADD ID_evento INT;
ALTER TABLE Sessao ADD FOREIGN KEY (ID_evento) REFERENCES
Evento(ID_evento);
SELECT
s.Descricao,
s.Data_hora,
s.Duracao
FROM Sessao s
WHERE s.ID_evento = 1
ORDER BY s.Data_hora;
-- calculando a receita por eventos
SELECT
e.Nome_evento,
SUM(i.Valor_pagar) AS Receita_total
FROM Evento e
JOIN Inscricao i ON e.ID_evento = i.ID_evento
WHERE i.Estado = 'confirmado'
GROUP BY e.ID_evento;
-- nao adicionamos oradores em mais cidades, mas, apresentamos a consulta para
filtra oradores em mais cidades
SELECT
o.Nome_orador,
COUNT(DISTINCT e.Local_evento) AS Cidades
FROM Orador o
JOIN Evento e ON o.ID_orador = e.ID_orador
GROUP BY o.ID_orador
HAVING COUNT(DISTINCT e.Local_evento) > 1;