SET search_path TO app_pronosticos;

CREATE ROLE administrador;
CREATE ROLE usuario;

GRANT ALL PRIVILEGES ON SCHEMA app_pronosticos TO administrador;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA app_pronosticos TO administrador;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA app_pronosticos TO administrador;

GRANT SELECT ON torneo TO usuario;
GRANT SELECT ON partido TO usuario;
GRANT INSERT ON pronostico TO usuario;
GRANT SELECT ON pronostico TO usuario;
GRANT UPDATE ON pronostico TO usuario;
GRANT USAGE ON SCHEMA app_pronosticos TO usuario;
