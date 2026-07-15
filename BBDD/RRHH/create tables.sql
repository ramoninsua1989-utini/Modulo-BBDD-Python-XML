----------------------
--TABLA DEPARTAMENTOS
----------------------
create table departamentos (
id_departamento integer primary key,
nombre varchar (50) not null,
ubicacion varchar (50) not null
);

------------------
--TABLA EMPLEADOS
------------------
create table empleados (
id_empleado integer primary key,
nombre varchar (50) not null,
apellidos varchar (50) not null,
salario money not null,
comision integer,
fech_contrato date not null,
id_departamento integer, --FK
empleado_jefe_id integer, --FK
constraint fk01_empleados foreign key (id_departamento) references departamentos(id_departamento)
--la segunda FK (empleado_jefe_id) se tiene que crear alterando esta tabla a posteriori 
--no se puede definir al mismo tiempo que se crea esta tabla ya que es reflexiva
);

---------------------
--AÑADIR FOREIGN KEY
---------------------
alter table empleados 
add constraint fk02_empleados foreign key (empleado_jefe_id) references empleados(id_empleado)
;

--------------------------------
--MODIFICAR TIPO DE UNA COLUMNA
--------------------------------
alter table empleados
alter column comision type money
;

----------------------------------
--MODIFICAR NOMBRE DE UNA COLUMNA
----------------------------------
alter table empleados
rename column salario to salario_mensual
;