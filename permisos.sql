CREATE ROLE administrador;
CREATE ROLE usuario;
GRANT ALL PRIVILEGES ON SCHEMA app_pronosticos TO administrador;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA app_pronosticos TO administrador;
GRANT SELECT ON torneo TO usuario;
GRANT SELECT (fecha, equipo_local, equipo_visitante, id_torneo) ON partido TO usuario;
GRANT INSERT, SELECT, UPDATE ON pronostico TO usuario;
