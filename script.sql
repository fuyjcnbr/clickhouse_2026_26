

----------------------------------postgres

select current_user
--postgres


create database test_db


-- change db to test_db in editor


create schema schema1


create table schema1.table1 (
	f1 text
)

insert into schema1.table1 select 'lala';
insert into schema1.table1 select 'gaga';

select *
from schema1.table1

--lala
--gaga



----------------------------------clickhouse

select *
from postgresql('test-postgres-host:5432', 'test_db', 'table1', 'postgres', 'postgres', 'schema1')
limit 30

--lala
--gaga


create table postgres_table1 (
	f1 String
)
engine = PostgreSQL('test-postgres-host:5432', 'test_db', 'table1', 'postgres', 'postgres', 'schema1')


select *
from postgres_table1
limit 30

--lala
--gaga


create database db1_postgres
engine = PostgreSQL('test-postgres-host:5432', 'test_db', 'postgres', 'postgres', 'schema1')

show tables from db1_postgres

--table1


select *
from db1_postgres.table1
limit 30

--lala
--gaga





