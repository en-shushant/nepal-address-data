-- Nepal Address Mapper — Database Schema (PostgreSQL)
-- Source: https://github.com/en-shushant/nepal-address-data
-- Tables prefixed with addr_ to avoid namespace collisions.

CREATE TABLE IF NOT EXISTS addr_zones (
    id       SERIAL PRIMARY KEY,
    name     TEXT NOT NULL UNIQUE,
    name_np  TEXT
);

CREATE TABLE IF NOT EXISTS addr_old_districts (
    id       SERIAL PRIMARY KEY,
    name     TEXT NOT NULL UNIQUE,
    name_np  TEXT DEFAULT '',
    zone_id  INT REFERENCES addr_zones(id)
);

CREATE TABLE IF NOT EXISTS addr_new_districts (
    id           SERIAL PRIMARY KEY,
    name         TEXT NOT NULL UNIQUE,
    name_np      TEXT DEFAULT '',
    old_name_en  TEXT DEFAULT '',
    old_name_np  TEXT DEFAULT '',
    province_num TEXT DEFAULT ''
);

CREATE TABLE IF NOT EXISTS addr_vdcs (
    id              SERIAL PRIMARY KEY,
    name            TEXT NOT NULL,
    norm_key        TEXT NOT NULL,
    fuzzy_key       TEXT NOT NULL,
    district_name   TEXT DEFAULT '',
    zone_name       TEXT DEFAULT '',
    code            TEXT DEFAULT '',
    UNIQUE(district_name, fuzzy_key)
);
CREATE INDEX IF NOT EXISTS idx_addr_vdcs_district ON addr_vdcs(district_name);

CREATE TABLE IF NOT EXISTS addr_palikas (
    id               SERIAL PRIMARY KEY,
    name             TEXT NOT NULL,
    name_np          TEXT DEFAULT '',
    type             TEXT NOT NULL DEFAULT '',
    district_name    TEXT DEFAULT '',
    district_name_np TEXT DEFAULT '',
    province_num     TEXT DEFAULT '',
    hlcit_code       TEXT DEFAULT '',
    verified         INT DEFAULT 0
);

CREATE TABLE IF NOT EXISTS addr_ward_mapping (
    id                BIGSERIAL PRIMARY KEY,
    norm_key          TEXT NOT NULL,
    fuzzy_key         TEXT NOT NULL,
    old_vdc           TEXT NOT NULL,
    old_vdc_np        TEXT DEFAULT '',
    old_district      TEXT NOT NULL,
    old_district_np   TEXT DEFAULT '',
    zone_name         TEXT DEFAULT '',
    old_ward          INT NOT NULL,
    province          TEXT NOT NULL DEFAULT '',
    new_district      TEXT NOT NULL DEFAULT '',
    new_district_np   TEXT DEFAULT '',
    new_palika        TEXT NOT NULL DEFAULT '',
    new_palika_np     TEXT DEFAULT '',
    palika_type       TEXT NOT NULL DEFAULT '',
    new_ward          INT NOT NULL DEFAULT 1,
    new_ward_np       TEXT DEFAULT '',
    old_vdc_code      TEXT DEFAULT '',
    old_ward_code     TEXT DEFAULT '',
    new_palika_code   TEXT DEFAULT '',
    new_ward_code     TEXT DEFAULT '',
    source            TEXT NOT NULL DEFAULT 'cg'
);
CREATE INDEX IF NOT EXISTS idx_addr_wm_fuzzy ON addr_ward_mapping(fuzzy_key);
CREATE INDEX IF NOT EXISTS idx_addr_wm_district ON addr_ward_mapping(old_district);
CREATE INDEX IF NOT EXISTS idx_addr_wm_dist_fk ON addr_ward_mapping(old_district, fuzzy_key);
