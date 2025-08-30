CREATE DATABASE cinema
GO

USE cinema
GO

CREATE SCHEMA film
go

CREATE TABLE film.actor(
act_id int primary key identity,
act_fname varchar(20),
act_lname varchar(20),
act_dender varchar(1)
);
go

CREATE TABLE  film.director(
dir_id int primary key identity,
dir_fname varchar(20),
dir_lname varchar(20)
);
go

CREATE TABLE  film.movie(
mov_id int primary key identity,
mov_title varchar(50),
mov_year int,
mov_time int,
mov_lang int,
mov_dt_rel date,
mov_rel_country varchar(10)
);
go

CREATE TABLE  film.movie_direction(
dir_id int  identity ,
mov_id int ,
 primary key(dir_id,mov_id),
 FOREIGN key (dir_id) references director(dir_id),
 FOREIGN key (mov_id) references movie(mov_id)
);
go

CREATE TABLE  film.movie_cast(
act_id int  identity,
mov_id int ,
role varchar (30)
 primary key(act_id,mov_id)
 FOREIGN key (act_id) references actor(act_id),
 FOREIGN key (mov_id) references movie(mov_id)
);
go

CREATE TABLE  film.reviewer(
rev_id int primary key  identity,
rev_name varchar(50)
);
go
