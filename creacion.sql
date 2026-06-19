CREATE SCHEMA app_pronosticos;  

SET search_path TO app_pronosticos;

CREATE TABLE usuario (
    email VARCHAR(32) NOT NULL CHECK (email LIKE '%@%.%'),
    nombre VARCHAR(32) NOT NULL,
    nacionalidad VARCHAR(32) NOT NULL CHECK (nacionalidad IN (
        'Argentina',
        'Uruguay',
        'Chile',
        'Brasil',
        'Ecuador',
        'Colombia',
        'Venezuela',
        'Perú',
        'Bolivia',
        'Paraguay'
    )),
    aciertos INT DEFAULT 0,
    ingresos INT DEFAULT 0,
    PRIMARY KEY (email)
);

CREATE TABLE torneo (
    id_torneo SERIAL PRIMARY KEY,
    nombre_torneo VARCHAR(32) NOT NULL,
    temporada INT NOT NULL CHECK (temporada > 1899 AND temporada < 2030)
);

CREATE TABLE partido (
    fecha DATE NOT NULL,
    equipo_local VARCHAR(32) NOT NULL,
    equipo_visitante VARCHAR(32) NOT NULL,
    goles_local INT NOT NULL CHECK (goles_local >= 0),
    goles_visitante INT NOT NULL CHECK (goles_visitante >= 0),
    id_torneo INT NOT NULL,
    PRIMARY KEY (fecha, equipo_local, equipo_visitante),
    FOREIGN KEY (id_torneo) REFERENCES torneo(id_torneo) ON DELETE CASCADE
);

CREATE TABLE pronostico (
    fecha_partido DATE NOT NULL, 
    equipo_local VARCHAR(32) NOT NULL,
    equipo_visitante VARCHAR(32) NOT NULL,
    email VARCHAR(32) NOT NULL,
    resultado_local INT NOT NULL CHECK (resultado_local >= 0),
    resultado_vis INT NOT NULL CHECK (resultado_vis >= 0),
    PRIMARY KEY (email, fecha_partido, equipo_local, equipo_visitante),
    FOREIGN KEY (fecha_partido, equipo_local, equipo_visitante) REFERENCES partido(fecha, equipo_local, equipo_visitante) ON DELETE CASCADE,
    FOREIGN KEY (email) REFERENCES usuario(email) ON DELETE CASCADE 
);