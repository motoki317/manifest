-- One read-only login for Grafana. Each app's file grants it SELECT on that app's database.
\getenv password GRAFANA_PASSWORD

SELECT 'CREATE ROLE grafana' WHERE NOT EXISTS (SELECT FROM pg_roles WHERE rolname = 'grafana') \gexec
ALTER ROLE grafana WITH LOGIN PASSWORD :'password';
