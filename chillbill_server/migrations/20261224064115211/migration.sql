BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "bill" (
    "id" bigserial PRIMARY KEY,
    "invoice" text NOT NULL,
    "token" bigint NOT NULL,
    "customer" text NOT NULL,
    "tableRef" text NOT NULL,
    "payment" text NOT NULL,
    "subtotal" double precision NOT NULL,
    "discount" double precision NOT NULL,
    "gstPercent" bigint NOT NULL,
    "tax" double precision NOT NULL,
    "total" double precision NOT NULL,
    "status" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "items" json NOT NULL
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "dish" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "category" text NOT NULL,
    "icon" text NOT NULL,
    "price" bigint NOT NULL,
    "stock" bigint NOT NULL,
    "lowAlert" bigint NOT NULL,
    "active" boolean NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "dish_name_idx" ON "dish" USING btree ("name");


--
-- MIGRATION VERSION FOR chillbill
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('chillbill', '20261224064115211', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261224064115211', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20261125164232178', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261125164232178', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20261016112140362', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112140362', "timestamp" = now();


COMMIT;
