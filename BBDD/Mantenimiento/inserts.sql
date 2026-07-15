-- ==========================================
-- INSERTS: TECNICOS
-- ==========================================

INSERT INTO tecnicos (nombre, apellidos) VALUES
('Juan', 'Pérez García'),
('María', 'López Fernández'),
('Carlos', 'Martín Sánchez'),
('Ana', 'Rodríguez Gómez'),
('David', 'Fernández Castro');

-- ==========================================
-- INSERTS: EQUIPOS
-- ==========================================

INSERT INTO equipos (num_serie, marca, modelo, fecha_adq, ubicacion, caracteristicas) VALUES
('SN001', 'Dell', 'OptiPlex 7090', '2022-01-15', 'Oficina 101', 'Intel i5, 16GB RAM, SSD 512GB'),
('SN002', 'HP', 'ProBook 450 G8', '2022-02-10', 'Oficina 102', 'Intel i7, 16GB RAM, SSD 512GB'),
('SN003', 'Lenovo', 'ThinkCentre M70', '2022-03-08', 'Recepción', 'Intel i5, 8GB RAM, SSD 256GB'),
('SN004', 'Acer', 'Veriton X', '2022-04-12', 'Contabilidad', 'AMD Ryzen 5, 16GB RAM'),
('SN005', 'Asus', 'ExpertCenter D5', '2022-05-20', 'Gerencia', 'Intel i7, 32GB RAM'),
('SN006', 'Dell', 'Latitude 5520', '2022-06-18', 'Laboratorio', 'Portátil, Intel i5, SSD 512GB'),
('SN007', 'HP', 'EliteDesk 800', '2022-07-22', 'Sala de reuniones', 'Intel i7, 16GB RAM'),
('SN008', 'Lenovo', 'ThinkPad E15', '2022-08-14', 'Recursos Humanos', 'Portátil, Ryzen 7, 16GB RAM'),
('SN009', 'Acer', 'Aspire TC', '2022-09-05', 'Almacén', 'Intel i3, 8GB RAM'),
('SN010', 'Asus', 'Mini PC PN64', '2022-10-01', 'Soporte Técnico', 'Intel i5, SSD 256GB'),
('SN011', 'Dell', 'OptiPlex 5000', '2023-01-10', 'Oficina 103', 'Intel i5, 16GB RAM'),
('SN012', 'HP', 'ProDesk 400', '2023-02-17', 'Oficina 104', 'Intel i3, 8GB RAM'),
('SN013', 'Lenovo', 'ThinkStation P340', '2023-03-21', 'Diseño', 'Intel Xeon, 32GB RAM'),
('SN014', 'Acer', 'TravelMate P2', '2023-04-30', 'Ventas', 'Portátil, Intel i5'),
('SN015', 'Asus', 'VivoBook 15', '2023-05-15', 'Marketing', 'Portátil, Ryzen 5'),
('SN016', 'Dell', 'Precision 3560', '2023-06-19', 'Ingeniería', 'Intel i7, 32GB RAM'),
('SN017', 'HP', 'Z2 G5', '2023-07-25', 'Producción', 'Intel Xeon, 16GB RAM'),
('SN018', 'Lenovo', 'IdeaCentre 5', '2023-08-12', 'Administración', 'Ryzen 5, SSD 512GB'),
('SN019', 'Acer', 'Nitro N50', '2023-09-08', 'Desarrollo', 'Intel i7, 16GB RAM, RTX 3060'),
('SN020', 'Asus', 'ROG Strix G15', '2023-10-02', 'Departamento IT', 'Portátil, Ryzen 7, 32GB RAM');

-- ==========================================
-- INSERTS: PROBLEMAS
-- ==========================================

INSERT INTO problemas (
    id_equipo,
    fecha_prob,
    descripcion,
    solucion,
    tiempo_inactividad
) VALUES
(1, '2024-01-12', 'El equipo no enciende.', 'Se reemplazó la fuente de alimentación.', INTERVAL '2 days'),
(2, '2024-01-20', 'Pantalla azul al iniciar.', 'Se reinstaló el sistema operativo.', INTERVAL '5 hours'),
(3, '2024-02-03', 'Disco duro con errores.', 'Se sustituyó el SSD.', INTERVAL '1 day'),
(4, '2024-02-15', 'Sobrecalentamiento del procesador.', 'Limpieza interna y cambio de pasta térmica.', INTERVAL '4 hours'),
(5, '2024-03-01', 'El teclado dejó de funcionar.', 'Se reemplazó el teclado.', INTERVAL '2 hours'),
(6, '2024-03-10', 'No detecta la red.', 'Se cambió la tarjeta de red.', INTERVAL '6 hours'),
(7, '2024-03-18', 'Memoria RAM defectuosa.', 'Se reemplazó el módulo de memoria.', INTERVAL '3 hours'),
(8, '2024-04-05', 'Batería con baja autonomía.', 'Se instaló una batería nueva.', INTERVAL '1 hour'),
(9, '2024-04-14', 'Ventilador averiado.', 'Se sustituyó el ventilador.', INTERVAL '5 hours'),
(10, '2024-04-25', 'Sistema muy lento.', 'Se eliminó software innecesario y se optimizó.', INTERVAL '2 hours'),
(11, '2024-05-08', 'Puerto USB dañado.', 'Se reemplazó el panel frontal.', INTERVAL '3 hours'),
(12, '2024-05-20', 'No imprime documentos.', 'Se reinstalaron los controladores.', INTERVAL '2 hours'),
(13, '2024-06-02', 'Error al arrancar Windows.', 'Se reparó el inicio del sistema.', INTERVAL '7 hours'),
(14, '2024-06-18', 'Pantalla con píxeles muertos.', 'Se reemplazó el monitor.', INTERVAL '1 day'),
(15, '2024-07-01', 'Ruido excesivo del ventilador.', 'Se realizó limpieza y lubricación.', INTERVAL '3 hours'),
(16, '2024-07-16', 'Actualización fallida del sistema.', 'Se restauró una copia de seguridad.', INTERVAL '6 hours'),
(17, '2024-08-04', 'Problemas con el audio.', 'Se actualizaron los controladores.', INTERVAL '2 hours'),
(18, '2024-08-22', 'Equipo reinicia inesperadamente.', 'Se reemplazó la fuente de alimentación.', INTERVAL '8 hours'),
(19, '2024-09-09', 'Conexión Wi-Fi inestable.', 'Se cambió el adaptador inalámbrico.', INTERVAL '4 hours'),
(20, '2024-09-27', 'Pantalla completamente negra.', 'Se sustituyó la tarjeta gráfica.', INTERVAL '2 days');
-- ==========================================
-- INSERTS: HISTORIAL
-- ==========================================

INSERT INTO historial (
    id_equipo,
    id_tecnico,
    fecha_mant,
    tipo_mant,
    observaciones
) VALUES
(1, 1, '2024-01-14', 'Correctivo', 'Se cambió la fuente de alimentación y se realizaron pruebas.'),
(2, 2, '2024-01-21', 'Correctivo', 'Se reinstaló el sistema operativo correctamente.'),
(3, 3, '2024-02-04', 'Correctivo', 'Se sustituyó el disco SSD.'),
(4, 4, '2024-02-16', 'Preventivo', 'Limpieza interna y cambio de pasta térmica.'),
(5, 5, '2024-03-02', 'Correctivo', 'Se reemplazó el teclado.'),
(6, 1, '2024-03-11', 'Correctivo', 'Cambio de tarjeta de red.'),
(7, 2, '2024-03-19', 'Correctivo', 'Se instaló un nuevo módulo de memoria RAM.'),
(8, 3, '2024-04-06', 'Correctivo', 'Sustitución de batería.'),
(9, 4, '2024-04-15', 'Preventivo', 'Cambio del ventilador y limpieza.'),
(10, 5, '2024-04-26', 'Preventivo', 'Optimización del sistema operativo.'),
(11, 1, '2024-05-09', 'Correctivo', 'Reemplazo del panel USB frontal.'),
(12, 2, '2024-05-21', 'Correctivo', 'Reinstalación de controladores de impresión.'),
(13, 3, '2024-06-03', 'Correctivo', 'Reparación del arranque del sistema.'),
(14, 4, '2024-06-19', 'Correctivo', 'Sustitución del monitor.'),
(15, 5, '2024-07-02', 'Preventivo', 'Limpieza y mantenimiento del sistema de refrigeración.'),
(16, 1, '2024-07-17', 'Correctivo', 'Restauración del sistema desde copia de seguridad.'),
(17, 2, '2024-08-05', 'Correctivo', 'Actualización de controladores de audio.'),
(18, 3, '2024-08-23', 'Correctivo', 'Cambio de la fuente de alimentación.'),
(19, 4, '2024-09-10', 'Correctivo', 'Reemplazo del adaptador Wi-Fi.'),
(20, 5, '2024-09-28', 'Correctivo', 'Sustitución de la tarjeta gráfica.');

-- ==========================================
-- INSERTS: HISTORIAL_PROBLEMAS
-- ==========================================

INSERT INTO historial_problemas (
    id_historial,
    id_problema
) VALUES
(1,1),
(2,2),
(3,3),
(4,4),
(5,5),
(6,6),
(7,7),
(8,8),
(9,9),
(10,10),
(11,11),
(12,12),
(13,13),
(14,14),
(15,15),
(16,16),
(17,17),
(18,18),
(19,19),
(20,20);