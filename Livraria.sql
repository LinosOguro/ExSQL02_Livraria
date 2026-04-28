create database Livraria
go
use Livraria

drop table if exists livro
create table livro(
	codigo integer not null identity(100001, 100),
	nome varchar(200) not null,
	lingua varchar(10) not null default('PT-BR'),
	ano integer not null check(ano > '1990')

	primary key (codigo)
)

drop table if exists autor
create table autor(
	id_autor integer not null identity(2351, 1),
	nome varchar(100) not null unique,
	data_nasc date not null,
	pais_nasc varchar(50) check(pais_nasc = 'Brazil' or pais_nasc = 'Estados Unidos' or pais_nasc = 'Inglaterra' or pais_nasc = 'Alemanha'),
	biografia varchar(255) not null

	primary key(id_autor)
)

drop table if exists livro_autor
create table livro_autor(
	livroCodigo integer not null,
	autorId_autor integer not null

	primary key (livroCodigo, autorId_autor)

	foreign key (livroCodigo) references livro (codigo),
	foreign key (autorId_autor) references autor(id_autor)
)

drop table if exists editora
create table editora(
	id_editora integer not null identity(491, 16),
	nome varchar(70) not null unique,
	telefone varchar(11) not null,
	constraint chk_telefone check (len(telefone) = 10),

	logradouro_endereco varchar(200) not null,
	numero_endereco integer not null check(numero_endereco > 0),
	cep_endereco char(8) not null,
	constraint chk_cep_endereco check (len(cep_endereco) = 8),

	complemento varchar(255) not null

	primary key (id_editora)
)

drop table if exists edicao
create table edicao(
	isbn char(13) not null unique,
	constraint chk_isbn_len check (len(isbn) = 13),

	preco decimal(4,2) not null check(preco < 0),
	ano integer not null check(ano > '1993'),
	numero_paginas integer not null check(numero_paginas < 15),
	qtd_estoque integer not null

	primary key (isbn)
)

drop table if exists editora_edicao_livro
create table editora_edicao_livro(
	editoraId_editora integer not null,
	edicao_isbn char(13) not null,
	livro_codigo integer not null

	primary key (editoraId_editora, edicao_isbn, livro_codigo)

	foreign key (editoraId_editora) references editora (id_editora),
	foreign key (edicao_isbn) references edicao (isbn),
	foreign key (livro_codigo) references livro (codigo)
)

