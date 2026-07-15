CREATE TABLE IF NOT EXISTS perfiles (
    id_perfil VARCHAR(255) PRIMARY KEY,
    fecha_creacion TIMESTAMP NOT NULL,
    ultimo_acceso TIMESTAMP NOT NULL
);

CREATE TABLE IF NOT EXISTS redirecciones (
    url_origen VARCHAR(255),
    url_corta VARCHAR(255) PRIMARY KEY
);

CREATE TABLE IF NOT EXISTS visitas (
    id_perfil VARCHAR(255),
    url_corta VARCHAR(255),
    id_visita VARCHAR(255) PRIMARY KEY,
    fecha_visita TIMESTAMP NOT NULL,

    CONSTRAINT fk_url_corta FOREIGN KEY (url_corta) REFERENCES redirecciones(url_corta),

    CONSTRAINT fk_perfil FOREIGN KEY (id_perfil) REFERENCES perfiles(id_perfil)
);



select * from redirecciones;

delete from red