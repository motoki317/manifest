\getenv password OPEN_WEARABLES_PASSWORD

SELECT 'CREATE ROLE "open-wearables"' WHERE NOT EXISTS (SELECT FROM pg_roles WHERE rolname = 'open-wearables') \gexec
ALTER ROLE "open-wearables" WITH LOGIN PASSWORD :'password';

SELECT 'CREATE DATABASE "open-wearables" OWNER "open-wearables"' WHERE NOT EXISTS (SELECT FROM pg_database WHERE datname = 'open-wearables') \gexec
-- Other apps' roles share this server, so only the owner and Grafana may connect.
REVOKE CONNECT, TEMPORARY ON DATABASE "open-wearables" FROM PUBLIC;
GRANT CONNECT ON DATABASE "open-wearables" TO grafana;

\connect open-wearables
GRANT USAGE ON SCHEMA public TO grafana;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO grafana;
-- Migrations create tables after this runs; this grants Grafana SELECT on those too.
ALTER DEFAULT PRIVILEGES FOR ROLE "open-wearables" IN SCHEMA public GRANT SELECT ON TABLES TO grafana;
