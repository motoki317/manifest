\getenv password OPEN_WEARABLES_PASSWORD

SELECT 'CREATE ROLE "open-wearables"' WHERE NOT EXISTS (SELECT FROM pg_roles WHERE rolname = 'open-wearables') \gexec
ALTER ROLE "open-wearables" WITH LOGIN PASSWORD :'password';

SELECT 'CREATE DATABASE "open-wearables" OWNER "open-wearables"' WHERE NOT EXISTS (SELECT FROM pg_database WHERE datname = 'open-wearables') \gexec
-- Other apps' roles share this server, so only the owner and Grafana may connect.
REVOKE CONNECT, TEMPORARY ON DATABASE "open-wearables" FROM PUBLIC;
GRANT CONNECT ON DATABASE "open-wearables" TO grafana;

\connect open-wearables
GRANT USAGE ON SCHEMA public TO grafana;
-- Grafana reads only health-data tables: others hold live credentials (refresh_token, api_key,
-- user_invitation_code, user_connection tokens), and a refresh token alone grants full API access.
ALTER DEFAULT PRIVILEGES FOR ROLE "open-wearables" IN SCHEMA public REVOKE SELECT ON TABLES FROM grafana;
REVOKE SELECT ON ALL TABLES IN SCHEMA public FROM grafana;
-- Migrations create these tables after the first sync, so grant the ones that exist; the next db sync grants the rest.
DO $$
DECLARE t text;
BEGIN
  FOREACH t IN ARRAY ARRAY['data_source', 'series_type_definition', 'series_sample', 'series_aggregate',
                           'event_record', 'event_record_aggregate', 'sleep_details', 'workout_details',
                           'health_score', 'personal_record'] LOOP
    IF to_regclass(format('public.%I', t)) IS NOT NULL THEN
      EXECUTE format('GRANT SELECT ON public.%I TO grafana', t);
    END IF;
  END LOOP;
END $$;
