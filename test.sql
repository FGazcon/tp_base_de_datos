SET search_path TO app_pronosticos;

-- 1. DDL: crear schema y tablas
\i creacion.sql
-- Verificar: \dt app_pronosticos.*  → deben aparecer usuario, torneo, partido, pronostico

-- 2. Seed: cargar datos base
\i seed.sql
-- Verificar:
SELECT COUNT(*) FROM torneo;      -- esperás 4
SELECT COUNT(*) FROM usuario;     -- esperás 8
SELECT COUNT(*) FROM partido;     -- contá tus filas (19+15+34+19 = 87 aprox.)
SELECT COUNT(*) FROM pronostico;  -- contá tus filas

-- 3. Permisos (si vas a completarlo)
\i permisos.sql
-- Verificar: \dp usuario / \dp torneo / etc., o conectarte con el rol creado y probar que tenga (o no tenga) acceso esperado

-- 4. Consultas: ejecutar consultas.sql paso a paso, no de una
-- Para los INSERT/UPDATE/DELETE de ejemplo, correlos uno por uno y revisá:
SELECT * FROM torneo WHERE nombre_torneo = 'Copa Libertadores' AND temporada = 2016; -- tras el INSERT inicial
SELECT * FROM partido WHERE id_torneo = 5; -- confirmar que existe el torneo 5 ANTES de insertar partidos con ese id_torneo
SELECT * FROM pronostico WHERE email = 'joseriosc@outlook.com'; -- tras el INSERT del pronóstico
-- luego corré las SELECT de listados y verificá visualmente que los resultados tengan sentido
-- (ej: "aciertos por usuario" no debería dar 0 en todas las filas; si pasa eso, sospechá del JOIN)

-- Para el UPDATE de torneo:
SELECT * FROM torneo WHERE nombre_torneo = 'Copa Sudamericana'; -- debe aparecer post-UPDATE

-- Para el DELETE de torneo:
SELECT * FROM torneo WHERE nombre_torneo = 'Copa Sudamericana'; -- debe estar vacío post-DELETE

-- Para desregistro de usuario:
SELECT * FROM usuario WHERE email = 'burton1tim@gmail.com'; -- vacío tras el DELETE

-- Para la consulta de torneos más populares:
-- corré el WITH y confirmá a mano contando pronosticos por id_torneo que el resultado sea coherente
SELECT id_torneo, COUNT(DISTINCT email) 
FROM partido m JOIN pronostico p ON p.fecha_partido=m.fecha AND p.equipo_local=m.equipo_local AND p.equipo_visitante=m.equipo_visitante
GROUP BY id_torneo ORDER BY 2 DESC;