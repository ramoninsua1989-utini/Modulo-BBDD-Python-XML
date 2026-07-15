-------------------------------
--INSERCIONES EN DEPARTAMENTOS
-------------------------------
INSERT INTO departamentos (id_departamento, nombre, ubicacion) VALUES
(1, 'Informática', 'Edificio A'),
(2, 'Recursos Humanos', 'Edificio B'),
(3, 'Contabilidad', 'Edificio C'),
(4, 'Ventas', 'Edificio D'),
(5, 'Marketing', 'Edificio E');

---------------------------
--INSERCIONES EN EMPLEADOS
---------------------------
INSERT INTO empleados (
    id_empleado,
    nombre,
    apellidos,
    salario,
    comision,
    fech_contrato,
    id_departamento,
    empleado_jefe_id
) VALUES
(1, 'Carlos', 'García López', 5000.00, NULL, '2020-01-10', NULL, NULL),
(2, 'María', 'Sánchez Ruiz', 3500.00, NULL, '2020-02-15', 1, 1),
(3, 'Juan', 'Martín Pérez', 3400.00, NULL, '2020-03-12', 2, 1),
(4, 'Ana', 'López Gómez', 3300.00, NULL, '2020-04-20', 3, 1),
(5, 'Luis', 'Fernández Díaz', 3200.00, NULL, '2020-05-18', 4, 1),
(6, 'Pedro', 'Ramírez Soto', 2200.00, 200, '2021-01-10', 1, 2),
(7, 'Lucía', 'Torres Gil', 2100.00, 150, '2021-02-14', 1, 2),
(8, 'Miguel', 'Navarro Ruiz', 2000.00, 100, '2021-03-11', 1, 2),
(9, 'Sara', 'Ortega Molina', 2050.00, 120, '2021-04-09', 1, 2),
(10, 'Elena', 'Vega Castro', 1900.00, NULL, '2021-05-21', 2, 3),
(11, 'Javier', 'Moreno Ruiz', 1950.00, NULL, '2021-06-15', 2, 3),
(12, 'Paula', 'Reyes Blanco', 1850.00, NULL, '2021-07-10', 2, 3),
(13, 'David', 'Méndez Ríos', 2300.00, NULL, '2021-08-01', 3, 4),
(14, 'Cristina', 'Suárez Pardo', 2250.00, NULL, '2021-09-12', 3, 4),
(15, 'Rubén', 'Lara Peña', 2200.00, NULL, '2021-10-18', 3, 4),
(16, 'Sergio', 'Iglesias Mora', 2100.00, 300, '2022-01-05', 4, 5),
(17, 'Natalia', 'Cano Vega', 2050.00, 250, '2022-02-14', 4, 5),
(18, 'Andrés', 'Paredes Gil', 2000.00, 200, '2022-03-22', 4, 5),
(19, 'Laura', 'Domínguez León', 2150.00, 180, '2022-04-10', 5, 5),
(20, 'Diego', 'Herrera Núñez', 2100.00, 160, '2022-05-18', 5, 5);

