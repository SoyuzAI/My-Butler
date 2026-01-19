BEGIN;

--
-- ACTION DROP TABLE
--
DROP TABLE "my_butler_alert" CASCADE;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "my_butler_alert" (
    "id" bigserial PRIMARY KEY,
    "subscriptionId" bigint NOT NULL,
    "channel" text NOT NULL,
    "type" text NOT NULL,
    "scheduledAt" timestamp without time zone NOT NULL,
    "sentAt" timestamp without time zone
);

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "my_butler_alert"
    ADD CONSTRAINT "my_butler_alert_fk_0"
    FOREIGN KEY("subscriptionId")
    REFERENCES "my_butler_subscription"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR my_butler
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('my_butler', '20260111232153510', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260111232153510', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20251208110333922-v3-0-0', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20251208110333922-v3-0-0', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20260109031533194', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260109031533194', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20251208110412389-v3-0-0', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20251208110412389-v3-0-0', "timestamp" = now();


COMMIT;
