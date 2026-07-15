-- ==========================================
-- TABLA: EQUIPOS
-- ==========================================

CREATE TABLE equipos (
    id_equipo SERIAL PRIMARY KEY,
    num_serie VARCHAR(50),
    marca VARCHAR(50),
    modelo VARCHAR(50),
    fecha_adq DATE NOT NULL,
    ubicacion VARCHAR(50) NOT NULL,
    caracteristicas VARCHAR(200)
);

-- ==========================================
-- TABLA: TECNICOS
-- ==========================================

CREATE TABLE tecnicos (
    id_tecnico SERIAL PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    apellidos VARCHAR(100) NOT NULL
);

-- ==========================================
-- TABLA: PROBLEMAS
-- ==========================================

CREATE TABLE problemas (
    id_problema SERIAL PRIMARY KEY,
    id_equipo INTEGER NOT NULL,
    fecha_prob DATE NOT NULL,
    descripcion VARCHAR(200),
    solucion VARCHAR(100),
    tiempo_inactividad INTERVAL,

    CONSTRAINT fk_problemas
        FOREIGN KEY (id_equipo)
        REFERENCES equipos(id_equipo)
);

-- ==========================================
-- TABLA: HISTORIAL
-- ==========================================

CREATE TABLE historial (
    id_historial SERIAL PRIMARY KEY,
    id_equipo INTEGER NOT NULL,
    id_tecnico INTEGER NOT NULL,
    fecha_mant DATE NOT NULL,
    tipo_mant VARCHAR(100) NOT NULL,
    observaciones VARCHAR(200),

    CONSTRAINT fk_historial_equipo
        FOREIGN KEY (id_equipo)
        REFERENCES equipos(id_equipo),

    CONSTRAINT fk_historial_tecnico
        FOREIGN KEY (id_tecnico)
        REFERENCES tecnicos(id_tecnico)
);

-- ==========================================
-- TABLA: HISTORIAL_PROBLEMAS
-- ==========================================

CREATE TABLE historial_problemas (
    id_historial INTEGER,
    id_problema INTEGER,

    CONSTRAINT pk_hist_prob
        PRIMARY KEY (id_historial, id_problema),

    CONSTRAINT fk1_hist_prob
        FOREIGN KEY (id_historial)
        REFERENCES historial(id_historial),

    CONSTRAINT fk2_hist_prob
        FOREIGN KEY (id_problema)
        REFERENCES problemas(id_problema)
);