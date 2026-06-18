-- ◦ Registrar un torneo

INSERT INTO torneo (nombre_torneo, temporada) VALUES
('Copa Libertadores', 2016);


-- ◦ Registrar un equipo

INSERT INTO partido (fecha, equipo_local, equipo_visitante, goles_local, goles_visitante, id_torneo) VALUES
('2016-07-27', 'Atletico Nacional', 'Independiente del Valle', 1, 0, 5);


-- ◦ Registrar un pronóstico deportivo

INSERT INTO pronostico (fecha_partido, equipo_local, equipo_visitante, email, resultado_local, resultado_vis) VALUES
('2016-27-07', 'Atletico Nacional', 'Independiente del Valle', 'joseriosc@outlook.com', 1, 0);
 

 -- ◦ Registar un resultado de partido

INSERT INTO partido (fecha, equipo_local, equipo_visitante, goles_local, goles_visitante, id_torneo) VALUES
('2016-07-20', 'Independiente del Valle', 'Atletico Nacional' 1, 1, 5);


-- ◦ Listar todos los usuarios de la aplicación

SELECT * 
FROM usuario;


-- ◦ Listar los resultados de todos los partidos del torneo

SELECT goles_local, goles_visitante
FROM partido;


-- ◦ Listar los aciertos por usuario.

SELECT email, COUNT(*) AS aciertos
FROM usuario u 
JOIN pronostico p ON u.email = p.email
JOIN partido m ON m.fecha = p.fecha_partido AND m.equipo_local = p.equipo_local AND m.equipo_visitante = m.equipo_visitante
WHERE resultado_local = goles_local AND resultado_vis = goles_visitante
GROUP BY email
ORDER BY aciertos DESC;


-- ◦ Contabilizar la cantidad de usuarios, agrupados por país.

SELECT email, nacionalidad, COUNT(*) AS cantidad
FROM usuario 
GROUP BY nacionalidad
ORDER BY cantidad DESC;


-- ◦ Actualizar el nombre de un torneo.

UPDATE torneo
SET nombre_torneo = 'Copa Sudamericana'
WHERE nombre_torneo = 'Copa Libertadores' AND temporada = 2016;


-- ◦ Eliminar un torneo

DELETE FROM torneo
WHERE nombre_torneo = 'Copa Sudamericana' AND temporada = 2016;


-- ◦ Desregistrar a un usuario de la aplicación (dar un ejemplo).

INSERT INTO usuario (email, nombre, nacionalidad) VALUES
('burton1tim@gmail.com', 'Tim Burton', 'Argentina');

DELETE FROM usuario
WHERE email = 'burton1tim@gmail.com';


-- ◦ Mostrar los torneos más populares basandose en la cantidad de usuarios pronosticadores que posee dicho torneo.
WITH usuarios_torneo AS (
    SELECT id_torneo, nombre_torneo, temporada, COUNT(DISTINCT email) AS cantidad_usuarios
    FROM torneo t
    JOIN partido m ON m.id_torneo = t.id_torneo 
    JOIN pronostico p ON p.fecha_partido = m.fecha AND p.equipo_local = m.equipo_local AND p.equipo_visitante = m.equipo_visitante
)
SELECT nombre_torneo, temporada
FROM usuarios_torneo
WHERE cantidad_usuarios = (
    SELECT MAX(cantidad_usuarios)
    FROM usuarios_torneo
    GROUP BY id_torneo
); 

