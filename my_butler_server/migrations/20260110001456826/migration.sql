BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "my_butler_ai_interaction" (
    "id" bigserial PRIMARY KEY,
    "userId" bigint NOT NULL,
    "prompt" text NOT NULL,
    "response" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "my_butler_alert" (
    "id" bigserial PRIMARY KEY,
    "subscriptionId" bigint NOT NULL,
    "type" text NOT NULL,
    "scheduledAt" timestamp without time zone NOT NULL,
    "sentAt" timestamp without time zone
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "my_butler_subscription" (
    "id" bigserial PRIMARY KEY,
    "userId" bigint NOT NULL,
    "name" text NOT NULL,
    "category" text NOT NULL,
    "amount" double precision NOT NULL,
    "currency" text NOT NULL,
    "billingCycle" text NOT NULL,
    "renewalDate" timestamp without time zone NOT NULL,
    "status" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "my_butler_user" (
    "id" bigserial PRIMARY KEY,
    "email" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "user_email_unique_idx" ON "my_butler_user" USING btree ("email");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "my_butler_ai_interaction"
    ADD CONSTRAINT "my_butler_ai_interaction_fk_0"
    FOREIGN KEY("userId")
    REFERENCES "my_butler_user"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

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
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "my_butler_subscription"
    ADD CONSTRAINT "my_butler_subscription_fk_0"
    FOREIGN KEY("userId")
    REFERENCES "my_butler_user"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR my_butler
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('my_butler', '20260110001456826', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260110001456826', "timestamp" = now();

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
