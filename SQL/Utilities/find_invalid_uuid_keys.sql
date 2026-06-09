-- find_invalid_uuid_keys.sql
-- Reports every PRIMARY KEY and FOREIGN KEY value that is NOT a validly-formatted v4 UUID.
-- Schema source: animaltrakker_database_schema.md (database version 6.1.0, 150 tables).
-- Result columns: table_name, column_role, column_name, column_value, violation_reason, rowid
--   column_role      : 'pk' or 'fk'
--   violation_reason : 'null value' | 'wrong length: N' | 'not a valid v4 uuid'
--   rowid            : SQLite implicit rowid of the offending row (no WITHOUT ROWID tables exist)
--
-- v4 UUID format (GLOB, case-INSENSITIVE): 8-4-4-4-12 hex, 3rd group starts '4' (version),
--   4th group starts 8/9/a/b (variant). Pattern defined once in the uuidpat CTE.
-- PK rule: flagged when NULL or not a valid v4 UUID.
-- FK rule: flagged ONLY when non-NULL and not a valid v4 UUID (NULL FK = legitimate/unset).
-- 468 checks = 151 PK + 317 FK. Columns that are both PK and FK are checked once, as 'pk'.
-- All single-column keys; related_registry_table's composite PK is checked per component.
-- The sqlite_master / sqlite metadata tables are intentionally not queried.

WITH uuidpat(v4) AS (VALUES (
  '[0-9a-fA-F][0-9a-fA-F][0-9a-fA-F][0-9a-fA-F][0-9a-fA-F][0-9a-fA-F][0-9a-fA-F][0-9a-fA-F]-[0-9a-fA-F][0-9a-fA-F][0-9a-fA-F][0-9a-fA-F]-4[0-9a-fA-F][0-9a-fA-F][0-9a-fA-F]-[89abAB][0-9a-fA-F][0-9a-fA-F][0-9a-fA-F]-[0-9a-fA-F][0-9a-fA-F][0-9a-fA-F][0-9a-fA-F][0-9a-fA-F][0-9a-fA-F][0-9a-fA-F][0-9a-fA-F][0-9a-fA-F][0-9a-fA-F][0-9a-fA-F][0-9a-fA-F]'
))

SELECT 'alert_type_table' AS table_name, 'pk' AS column_role, 'id_alerttypeid' AS column_name,
       CAST(id_alerttypeid AS TEXT) AS column_value,
       CASE WHEN id_alerttypeid IS NULL THEN 'null value'
            WHEN length(id_alerttypeid) <> 36 THEN 'wrong length: ' || length(id_alerttypeid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       alert_type_table.rowid AS rowid
FROM   alert_type_table, uuidpat
WHERE  id_alerttypeid IS NULL OR id_alerttypeid NOT GLOB v4
UNION ALL
SELECT 'animal_alert_table' AS table_name, 'pk' AS column_role, 'id_animalalertid' AS column_name,
       CAST(id_animalalertid AS TEXT) AS column_value,
       CASE WHEN id_animalalertid IS NULL THEN 'null value'
            WHEN length(id_animalalertid) <> 36 THEN 'wrong length: ' || length(id_animalalertid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_alert_table.rowid AS rowid
FROM   animal_alert_table, uuidpat
WHERE  id_animalalertid IS NULL OR id_animalalertid NOT GLOB v4
UNION ALL
SELECT 'animal_alert_table' AS table_name, 'fk' AS column_role, 'id_alerttypeid' AS column_name,
       CAST(id_alerttypeid AS TEXT) AS column_value,
       CASE WHEN length(id_alerttypeid) <> 36 THEN 'wrong length: ' || length(id_alerttypeid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_alert_table.rowid AS rowid
FROM   animal_alert_table, uuidpat
WHERE  id_alerttypeid IS NOT NULL AND id_alerttypeid NOT GLOB v4
UNION ALL
SELECT 'animal_alert_table' AS table_name, 'fk' AS column_role, 'id_animalid' AS column_name,
       CAST(id_animalid AS TEXT) AS column_value,
       CASE WHEN length(id_animalid) <> 36 THEN 'wrong length: ' || length(id_animalid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_alert_table.rowid AS rowid
FROM   animal_alert_table, uuidpat
WHERE  id_animalid IS NOT NULL AND id_animalid NOT GLOB v4
UNION ALL
SELECT 'animal_at_stud_table' AS table_name, 'pk' AS column_role, 'id_animalatstudid' AS column_name,
       CAST(id_animalatstudid AS TEXT) AS column_value,
       CASE WHEN id_animalatstudid IS NULL THEN 'null value'
            WHEN length(id_animalatstudid) <> 36 THEN 'wrong length: ' || length(id_animalatstudid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_at_stud_table.rowid AS rowid
FROM   animal_at_stud_table, uuidpat
WHERE  id_animalatstudid IS NULL OR id_animalatstudid NOT GLOB v4
UNION ALL
SELECT 'animal_at_stud_table' AS table_name, 'fk' AS column_role, 'frozen_semen_price_units' AS column_name,
       CAST(frozen_semen_price_units AS TEXT) AS column_value,
       CASE WHEN length(frozen_semen_price_units) <> 36 THEN 'wrong length: ' || length(frozen_semen_price_units)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_at_stud_table.rowid AS rowid
FROM   animal_at_stud_table, uuidpat
WHERE  frozen_semen_price_units IS NOT NULL AND frozen_semen_price_units NOT GLOB v4
UNION ALL
SELECT 'animal_at_stud_table' AS table_name, 'fk' AS column_role, 'id_animalid' AS column_name,
       CAST(id_animalid AS TEXT) AS column_value,
       CASE WHEN length(id_animalid) <> 36 THEN 'wrong length: ' || length(id_animalid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_at_stud_table.rowid AS rowid
FROM   animal_at_stud_table, uuidpat
WHERE  id_animalid IS NOT NULL AND id_animalid NOT GLOB v4
UNION ALL
SELECT 'animal_at_stud_table' AS table_name, 'fk' AS column_role, 'live_cover_price_units' AS column_name,
       CAST(live_cover_price_units AS TEXT) AS column_value,
       CASE WHEN length(live_cover_price_units) <> 36 THEN 'wrong length: ' || length(live_cover_price_units)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_at_stud_table.rowid AS rowid
FROM   animal_at_stud_table, uuidpat
WHERE  live_cover_price_units IS NOT NULL AND live_cover_price_units NOT GLOB v4
UNION ALL
SELECT 'animal_breed_table' AS table_name, 'pk' AS column_role, 'id_animalbreedid' AS column_name,
       CAST(id_animalbreedid AS TEXT) AS column_value,
       CASE WHEN id_animalbreedid IS NULL THEN 'null value'
            WHEN length(id_animalbreedid) <> 36 THEN 'wrong length: ' || length(id_animalbreedid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_breed_table.rowid AS rowid
FROM   animal_breed_table, uuidpat
WHERE  id_animalbreedid IS NULL OR id_animalbreedid NOT GLOB v4
UNION ALL
SELECT 'animal_breed_table' AS table_name, 'fk' AS column_role, 'id_animalid' AS column_name,
       CAST(id_animalid AS TEXT) AS column_value,
       CASE WHEN length(id_animalid) <> 36 THEN 'wrong length: ' || length(id_animalid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_breed_table.rowid AS rowid
FROM   animal_breed_table, uuidpat
WHERE  id_animalid IS NOT NULL AND id_animalid NOT GLOB v4
UNION ALL
SELECT 'animal_breed_table' AS table_name, 'fk' AS column_role, 'id_breedid' AS column_name,
       CAST(id_breedid AS TEXT) AS column_value,
       CASE WHEN length(id_breedid) <> 36 THEN 'wrong length: ' || length(id_breedid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_breed_table.rowid AS rowid
FROM   animal_breed_table, uuidpat
WHERE  id_breedid IS NOT NULL AND id_breedid NOT GLOB v4
UNION ALL
SELECT 'animal_cluster_table' AS table_name, 'pk' AS column_role, 'id_animalclusterid' AS column_name,
       CAST(id_animalclusterid AS TEXT) AS column_value,
       CASE WHEN id_animalclusterid IS NULL THEN 'null value'
            WHEN length(id_animalclusterid) <> 36 THEN 'wrong length: ' || length(id_animalclusterid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_cluster_table.rowid AS rowid
FROM   animal_cluster_table, uuidpat
WHERE  id_animalclusterid IS NULL OR id_animalclusterid NOT GLOB v4
UNION ALL
SELECT 'animal_cluster_table' AS table_name, 'fk' AS column_role, 'id_animalid' AS column_name,
       CAST(id_animalid AS TEXT) AS column_value,
       CASE WHEN length(id_animalid) <> 36 THEN 'wrong length: ' || length(id_animalid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_cluster_table.rowid AS rowid
FROM   animal_cluster_table, uuidpat
WHERE  id_animalid IS NOT NULL AND id_animalid NOT GLOB v4
UNION ALL
SELECT 'animal_cluster_table' AS table_name, 'fk' AS column_role, 'id_clusternameid' AS column_name,
       CAST(id_clusternameid AS TEXT) AS column_value,
       CASE WHEN length(id_clusternameid) <> 36 THEN 'wrong length: ' || length(id_clusternameid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_cluster_table.rowid AS rowid
FROM   animal_cluster_table, uuidpat
WHERE  id_clusternameid IS NOT NULL AND id_clusternameid NOT GLOB v4
UNION ALL
SELECT 'animal_date_last_seen_table' AS table_name, 'pk' AS column_role, 'id_animalid' AS column_name,
       CAST(id_animalid AS TEXT) AS column_value,
       CASE WHEN id_animalid IS NULL THEN 'null value'
            WHEN length(id_animalid) <> 36 THEN 'wrong length: ' || length(id_animalid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_date_last_seen_table.rowid AS rowid
FROM   animal_date_last_seen_table, uuidpat
WHERE  id_animalid IS NULL OR id_animalid NOT GLOB v4
UNION ALL
SELECT 'animal_drug_table' AS table_name, 'pk' AS column_role, 'id_animaldrugid' AS column_name,
       CAST(id_animaldrugid AS TEXT) AS column_value,
       CASE WHEN id_animaldrugid IS NULL THEN 'null value'
            WHEN length(id_animaldrugid) <> 36 THEN 'wrong length: ' || length(id_animaldrugid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_drug_table.rowid AS rowid
FROM   animal_drug_table, uuidpat
WHERE  id_animaldrugid IS NULL OR id_animaldrugid NOT GLOB v4
UNION ALL
SELECT 'animal_drug_table' AS table_name, 'fk' AS column_role, 'id_animalid' AS column_name,
       CAST(id_animalid AS TEXT) AS column_value,
       CASE WHEN length(id_animalid) <> 36 THEN 'wrong length: ' || length(id_animalid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_drug_table.rowid AS rowid
FROM   animal_drug_table, uuidpat
WHERE  id_animalid IS NOT NULL AND id_animalid NOT GLOB v4
UNION ALL
SELECT 'animal_drug_table' AS table_name, 'fk' AS column_role, 'id_druglocationid' AS column_name,
       CAST(id_druglocationid AS TEXT) AS column_value,
       CASE WHEN length(id_druglocationid) <> 36 THEN 'wrong length: ' || length(id_druglocationid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_drug_table.rowid AS rowid
FROM   animal_drug_table, uuidpat
WHERE  id_druglocationid IS NOT NULL AND id_druglocationid NOT GLOB v4
UNION ALL
SELECT 'animal_drug_table' AS table_name, 'fk' AS column_role, 'id_druglotid' AS column_name,
       CAST(id_druglotid AS TEXT) AS column_value,
       CASE WHEN length(id_druglotid) <> 36 THEN 'wrong length: ' || length(id_druglotid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_drug_table.rowid AS rowid
FROM   animal_drug_table, uuidpat
WHERE  id_druglotid IS NOT NULL AND id_druglotid NOT GLOB v4
UNION ALL
SELECT 'animal_drug_table' AS table_name, 'fk' AS column_role, 'id_drugofflabelid' AS column_name,
       CAST(id_drugofflabelid AS TEXT) AS column_value,
       CASE WHEN length(id_drugofflabelid) <> 36 THEN 'wrong length: ' || length(id_drugofflabelid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_drug_table.rowid AS rowid
FROM   animal_drug_table, uuidpat
WHERE  id_drugofflabelid IS NOT NULL AND id_drugofflabelid NOT GLOB v4
UNION ALL
SELECT 'animal_ebv_table' AS table_name, 'pk' AS column_role, 'id_animalebvid' AS column_name,
       CAST(id_animalebvid AS TEXT) AS column_value,
       CASE WHEN id_animalebvid IS NULL THEN 'null value'
            WHEN length(id_animalebvid) <> 36 THEN 'wrong length: ' || length(id_animalebvid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_ebv_table.rowid AS rowid
FROM   animal_ebv_table, uuidpat
WHERE  id_animalebvid IS NULL OR id_animalebvid NOT GLOB v4
UNION ALL
SELECT 'animal_ebv_table' AS table_name, 'fk' AS column_role, 'id_animalid' AS column_name,
       CAST(id_animalid AS TEXT) AS column_value,
       CASE WHEN length(id_animalid) <> 36 THEN 'wrong length: ' || length(id_animalid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_ebv_table.rowid AS rowid
FROM   animal_ebv_table, uuidpat
WHERE  id_animalid IS NOT NULL AND id_animalid NOT GLOB v4
UNION ALL
SELECT 'animal_ebv_table' AS table_name, 'fk' AS column_role, 'id_ebvcalculationmethodid' AS column_name,
       CAST(id_ebvcalculationmethodid AS TEXT) AS column_value,
       CASE WHEN length(id_ebvcalculationmethodid) <> 36 THEN 'wrong length: ' || length(id_ebvcalculationmethodid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_ebv_table.rowid AS rowid
FROM   animal_ebv_table, uuidpat
WHERE  id_ebvcalculationmethodid IS NOT NULL AND id_ebvcalculationmethodid NOT GLOB v4
UNION ALL
SELECT 'animal_evaluation_table' AS table_name, 'pk' AS column_role, 'id_animalevaluationid' AS column_name,
       CAST(id_animalevaluationid AS TEXT) AS column_value,
       CASE WHEN id_animalevaluationid IS NULL THEN 'null value'
            WHEN length(id_animalevaluationid) <> 36 THEN 'wrong length: ' || length(id_animalevaluationid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_evaluation_table.rowid AS rowid
FROM   animal_evaluation_table, uuidpat
WHERE  id_animalevaluationid IS NULL OR id_animalevaluationid NOT GLOB v4
UNION ALL
SELECT 'animal_evaluation_table' AS table_name, 'fk' AS column_role, 'id_animalid' AS column_name,
       CAST(id_animalid AS TEXT) AS column_value,
       CASE WHEN length(id_animalid) <> 36 THEN 'wrong length: ' || length(id_animalid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_evaluation_table.rowid AS rowid
FROM   animal_evaluation_table, uuidpat
WHERE  id_animalid IS NOT NULL AND id_animalid NOT GLOB v4
UNION ALL
SELECT 'animal_evaluation_table' AS table_name, 'fk' AS column_role, 'trait_name01' AS column_name,
       CAST(trait_name01 AS TEXT) AS column_value,
       CASE WHEN length(trait_name01) <> 36 THEN 'wrong length: ' || length(trait_name01)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_evaluation_table.rowid AS rowid
FROM   animal_evaluation_table, uuidpat
WHERE  trait_name01 IS NOT NULL AND trait_name01 NOT GLOB v4
UNION ALL
SELECT 'animal_evaluation_table' AS table_name, 'fk' AS column_role, 'trait_name02' AS column_name,
       CAST(trait_name02 AS TEXT) AS column_value,
       CASE WHEN length(trait_name02) <> 36 THEN 'wrong length: ' || length(trait_name02)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_evaluation_table.rowid AS rowid
FROM   animal_evaluation_table, uuidpat
WHERE  trait_name02 IS NOT NULL AND trait_name02 NOT GLOB v4
UNION ALL
SELECT 'animal_evaluation_table' AS table_name, 'fk' AS column_role, 'trait_name03' AS column_name,
       CAST(trait_name03 AS TEXT) AS column_value,
       CASE WHEN length(trait_name03) <> 36 THEN 'wrong length: ' || length(trait_name03)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_evaluation_table.rowid AS rowid
FROM   animal_evaluation_table, uuidpat
WHERE  trait_name03 IS NOT NULL AND trait_name03 NOT GLOB v4
UNION ALL
SELECT 'animal_evaluation_table' AS table_name, 'fk' AS column_role, 'trait_name04' AS column_name,
       CAST(trait_name04 AS TEXT) AS column_value,
       CASE WHEN length(trait_name04) <> 36 THEN 'wrong length: ' || length(trait_name04)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_evaluation_table.rowid AS rowid
FROM   animal_evaluation_table, uuidpat
WHERE  trait_name04 IS NOT NULL AND trait_name04 NOT GLOB v4
UNION ALL
SELECT 'animal_evaluation_table' AS table_name, 'fk' AS column_role, 'trait_name05' AS column_name,
       CAST(trait_name05 AS TEXT) AS column_value,
       CASE WHEN length(trait_name05) <> 36 THEN 'wrong length: ' || length(trait_name05)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_evaluation_table.rowid AS rowid
FROM   animal_evaluation_table, uuidpat
WHERE  trait_name05 IS NOT NULL AND trait_name05 NOT GLOB v4
UNION ALL
SELECT 'animal_evaluation_table' AS table_name, 'fk' AS column_role, 'trait_name06' AS column_name,
       CAST(trait_name06 AS TEXT) AS column_value,
       CASE WHEN length(trait_name06) <> 36 THEN 'wrong length: ' || length(trait_name06)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_evaluation_table.rowid AS rowid
FROM   animal_evaluation_table, uuidpat
WHERE  trait_name06 IS NOT NULL AND trait_name06 NOT GLOB v4
UNION ALL
SELECT 'animal_evaluation_table' AS table_name, 'fk' AS column_role, 'trait_name07' AS column_name,
       CAST(trait_name07 AS TEXT) AS column_value,
       CASE WHEN length(trait_name07) <> 36 THEN 'wrong length: ' || length(trait_name07)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_evaluation_table.rowid AS rowid
FROM   animal_evaluation_table, uuidpat
WHERE  trait_name07 IS NOT NULL AND trait_name07 NOT GLOB v4
UNION ALL
SELECT 'animal_evaluation_table' AS table_name, 'fk' AS column_role, 'trait_name08' AS column_name,
       CAST(trait_name08 AS TEXT) AS column_value,
       CASE WHEN length(trait_name08) <> 36 THEN 'wrong length: ' || length(trait_name08)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_evaluation_table.rowid AS rowid
FROM   animal_evaluation_table, uuidpat
WHERE  trait_name08 IS NOT NULL AND trait_name08 NOT GLOB v4
UNION ALL
SELECT 'animal_evaluation_table' AS table_name, 'fk' AS column_role, 'trait_name09' AS column_name,
       CAST(trait_name09 AS TEXT) AS column_value,
       CASE WHEN length(trait_name09) <> 36 THEN 'wrong length: ' || length(trait_name09)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_evaluation_table.rowid AS rowid
FROM   animal_evaluation_table, uuidpat
WHERE  trait_name09 IS NOT NULL AND trait_name09 NOT GLOB v4
UNION ALL
SELECT 'animal_evaluation_table' AS table_name, 'fk' AS column_role, 'trait_name10' AS column_name,
       CAST(trait_name10 AS TEXT) AS column_value,
       CASE WHEN length(trait_name10) <> 36 THEN 'wrong length: ' || length(trait_name10)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_evaluation_table.rowid AS rowid
FROM   animal_evaluation_table, uuidpat
WHERE  trait_name10 IS NOT NULL AND trait_name10 NOT GLOB v4
UNION ALL
SELECT 'animal_evaluation_table' AS table_name, 'fk' AS column_role, 'trait_name11' AS column_name,
       CAST(trait_name11 AS TEXT) AS column_value,
       CASE WHEN length(trait_name11) <> 36 THEN 'wrong length: ' || length(trait_name11)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_evaluation_table.rowid AS rowid
FROM   animal_evaluation_table, uuidpat
WHERE  trait_name11 IS NOT NULL AND trait_name11 NOT GLOB v4
UNION ALL
SELECT 'animal_evaluation_table' AS table_name, 'fk' AS column_role, 'trait_name12' AS column_name,
       CAST(trait_name12 AS TEXT) AS column_value,
       CASE WHEN length(trait_name12) <> 36 THEN 'wrong length: ' || length(trait_name12)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_evaluation_table.rowid AS rowid
FROM   animal_evaluation_table, uuidpat
WHERE  trait_name12 IS NOT NULL AND trait_name12 NOT GLOB v4
UNION ALL
SELECT 'animal_evaluation_table' AS table_name, 'fk' AS column_role, 'trait_name13' AS column_name,
       CAST(trait_name13 AS TEXT) AS column_value,
       CASE WHEN length(trait_name13) <> 36 THEN 'wrong length: ' || length(trait_name13)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_evaluation_table.rowid AS rowid
FROM   animal_evaluation_table, uuidpat
WHERE  trait_name13 IS NOT NULL AND trait_name13 NOT GLOB v4
UNION ALL
SELECT 'animal_evaluation_table' AS table_name, 'fk' AS column_role, 'trait_name14' AS column_name,
       CAST(trait_name14 AS TEXT) AS column_value,
       CASE WHEN length(trait_name14) <> 36 THEN 'wrong length: ' || length(trait_name14)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_evaluation_table.rowid AS rowid
FROM   animal_evaluation_table, uuidpat
WHERE  trait_name14 IS NOT NULL AND trait_name14 NOT GLOB v4
UNION ALL
SELECT 'animal_evaluation_table' AS table_name, 'fk' AS column_role, 'trait_name15' AS column_name,
       CAST(trait_name15 AS TEXT) AS column_value,
       CASE WHEN length(trait_name15) <> 36 THEN 'wrong length: ' || length(trait_name15)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_evaluation_table.rowid AS rowid
FROM   animal_evaluation_table, uuidpat
WHERE  trait_name15 IS NOT NULL AND trait_name15 NOT GLOB v4
UNION ALL
SELECT 'animal_evaluation_table' AS table_name, 'fk' AS column_role, 'trait_name16' AS column_name,
       CAST(trait_name16 AS TEXT) AS column_value,
       CASE WHEN length(trait_name16) <> 36 THEN 'wrong length: ' || length(trait_name16)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_evaluation_table.rowid AS rowid
FROM   animal_evaluation_table, uuidpat
WHERE  trait_name16 IS NOT NULL AND trait_name16 NOT GLOB v4
UNION ALL
SELECT 'animal_evaluation_table' AS table_name, 'fk' AS column_role, 'trait_name17' AS column_name,
       CAST(trait_name17 AS TEXT) AS column_value,
       CASE WHEN length(trait_name17) <> 36 THEN 'wrong length: ' || length(trait_name17)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_evaluation_table.rowid AS rowid
FROM   animal_evaluation_table, uuidpat
WHERE  trait_name17 IS NOT NULL AND trait_name17 NOT GLOB v4
UNION ALL
SELECT 'animal_evaluation_table' AS table_name, 'fk' AS column_role, 'trait_name18' AS column_name,
       CAST(trait_name18 AS TEXT) AS column_value,
       CASE WHEN length(trait_name18) <> 36 THEN 'wrong length: ' || length(trait_name18)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_evaluation_table.rowid AS rowid
FROM   animal_evaluation_table, uuidpat
WHERE  trait_name18 IS NOT NULL AND trait_name18 NOT GLOB v4
UNION ALL
SELECT 'animal_evaluation_table' AS table_name, 'fk' AS column_role, 'trait_name19' AS column_name,
       CAST(trait_name19 AS TEXT) AS column_value,
       CASE WHEN length(trait_name19) <> 36 THEN 'wrong length: ' || length(trait_name19)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_evaluation_table.rowid AS rowid
FROM   animal_evaluation_table, uuidpat
WHERE  trait_name19 IS NOT NULL AND trait_name19 NOT GLOB v4
UNION ALL
SELECT 'animal_evaluation_table' AS table_name, 'fk' AS column_role, 'trait_name20' AS column_name,
       CAST(trait_name20 AS TEXT) AS column_value,
       CASE WHEN length(trait_name20) <> 36 THEN 'wrong length: ' || length(trait_name20)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_evaluation_table.rowid AS rowid
FROM   animal_evaluation_table, uuidpat
WHERE  trait_name20 IS NOT NULL AND trait_name20 NOT GLOB v4
UNION ALL
SELECT 'animal_evaluation_table' AS table_name, 'fk' AS column_role, 'trait_score16' AS column_name,
       CAST(trait_score16 AS TEXT) AS column_value,
       CASE WHEN length(trait_score16) <> 36 THEN 'wrong length: ' || length(trait_score16)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_evaluation_table.rowid AS rowid
FROM   animal_evaluation_table, uuidpat
WHERE  trait_score16 IS NOT NULL AND trait_score16 NOT GLOB v4
UNION ALL
SELECT 'animal_evaluation_table' AS table_name, 'fk' AS column_role, 'trait_score17' AS column_name,
       CAST(trait_score17 AS TEXT) AS column_value,
       CASE WHEN length(trait_score17) <> 36 THEN 'wrong length: ' || length(trait_score17)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_evaluation_table.rowid AS rowid
FROM   animal_evaluation_table, uuidpat
WHERE  trait_score17 IS NOT NULL AND trait_score17 NOT GLOB v4
UNION ALL
SELECT 'animal_evaluation_table' AS table_name, 'fk' AS column_role, 'trait_score18' AS column_name,
       CAST(trait_score18 AS TEXT) AS column_value,
       CASE WHEN length(trait_score18) <> 36 THEN 'wrong length: ' || length(trait_score18)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_evaluation_table.rowid AS rowid
FROM   animal_evaluation_table, uuidpat
WHERE  trait_score18 IS NOT NULL AND trait_score18 NOT GLOB v4
UNION ALL
SELECT 'animal_evaluation_table' AS table_name, 'fk' AS column_role, 'trait_score19' AS column_name,
       CAST(trait_score19 AS TEXT) AS column_value,
       CASE WHEN length(trait_score19) <> 36 THEN 'wrong length: ' || length(trait_score19)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_evaluation_table.rowid AS rowid
FROM   animal_evaluation_table, uuidpat
WHERE  trait_score19 IS NOT NULL AND trait_score19 NOT GLOB v4
UNION ALL
SELECT 'animal_evaluation_table' AS table_name, 'fk' AS column_role, 'trait_score20' AS column_name,
       CAST(trait_score20 AS TEXT) AS column_value,
       CASE WHEN length(trait_score20) <> 36 THEN 'wrong length: ' || length(trait_score20)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_evaluation_table.rowid AS rowid
FROM   animal_evaluation_table, uuidpat
WHERE  trait_score20 IS NOT NULL AND trait_score20 NOT GLOB v4
UNION ALL
SELECT 'animal_evaluation_table' AS table_name, 'fk' AS column_role, 'trait_units11' AS column_name,
       CAST(trait_units11 AS TEXT) AS column_value,
       CASE WHEN length(trait_units11) <> 36 THEN 'wrong length: ' || length(trait_units11)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_evaluation_table.rowid AS rowid
FROM   animal_evaluation_table, uuidpat
WHERE  trait_units11 IS NOT NULL AND trait_units11 NOT GLOB v4
UNION ALL
SELECT 'animal_evaluation_table' AS table_name, 'fk' AS column_role, 'trait_units12' AS column_name,
       CAST(trait_units12 AS TEXT) AS column_value,
       CASE WHEN length(trait_units12) <> 36 THEN 'wrong length: ' || length(trait_units12)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_evaluation_table.rowid AS rowid
FROM   animal_evaluation_table, uuidpat
WHERE  trait_units12 IS NOT NULL AND trait_units12 NOT GLOB v4
UNION ALL
SELECT 'animal_evaluation_table' AS table_name, 'fk' AS column_role, 'trait_units13' AS column_name,
       CAST(trait_units13 AS TEXT) AS column_value,
       CASE WHEN length(trait_units13) <> 36 THEN 'wrong length: ' || length(trait_units13)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_evaluation_table.rowid AS rowid
FROM   animal_evaluation_table, uuidpat
WHERE  trait_units13 IS NOT NULL AND trait_units13 NOT GLOB v4
UNION ALL
SELECT 'animal_evaluation_table' AS table_name, 'fk' AS column_role, 'trait_units14' AS column_name,
       CAST(trait_units14 AS TEXT) AS column_value,
       CASE WHEN length(trait_units14) <> 36 THEN 'wrong length: ' || length(trait_units14)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_evaluation_table.rowid AS rowid
FROM   animal_evaluation_table, uuidpat
WHERE  trait_units14 IS NOT NULL AND trait_units14 NOT GLOB v4
UNION ALL
SELECT 'animal_evaluation_table' AS table_name, 'fk' AS column_role, 'trait_units15' AS column_name,
       CAST(trait_units15 AS TEXT) AS column_value,
       CASE WHEN length(trait_units15) <> 36 THEN 'wrong length: ' || length(trait_units15)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_evaluation_table.rowid AS rowid
FROM   animal_evaluation_table, uuidpat
WHERE  trait_units15 IS NOT NULL AND trait_units15 NOT GLOB v4
UNION ALL
SELECT 'animal_external_file_table' AS table_name, 'pk' AS column_role, 'id_animalexternalfileid' AS column_name,
       CAST(id_animalexternalfileid AS TEXT) AS column_value,
       CASE WHEN id_animalexternalfileid IS NULL THEN 'null value'
            WHEN length(id_animalexternalfileid) <> 36 THEN 'wrong length: ' || length(id_animalexternalfileid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_external_file_table.rowid AS rowid
FROM   animal_external_file_table, uuidpat
WHERE  id_animalexternalfileid IS NULL OR id_animalexternalfileid NOT GLOB v4
UNION ALL
SELECT 'animal_external_file_table' AS table_name, 'fk' AS column_role, 'id_animalid' AS column_name,
       CAST(id_animalid AS TEXT) AS column_value,
       CASE WHEN length(id_animalid) <> 36 THEN 'wrong length: ' || length(id_animalid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_external_file_table.rowid AS rowid
FROM   animal_external_file_table, uuidpat
WHERE  id_animalid IS NOT NULL AND id_animalid NOT GLOB v4
UNION ALL
SELECT 'animal_external_file_table' AS table_name, 'fk' AS column_role, 'id_externalfiletypeid' AS column_name,
       CAST(id_externalfiletypeid AS TEXT) AS column_value,
       CASE WHEN length(id_externalfiletypeid) <> 36 THEN 'wrong length: ' || length(id_externalfiletypeid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_external_file_table.rowid AS rowid
FROM   animal_external_file_table, uuidpat
WHERE  id_externalfiletypeid IS NOT NULL AND id_externalfiletypeid NOT GLOB v4
UNION ALL
SELECT 'animal_farm_location_history_table' AS table_name, 'pk' AS column_role, 'id_animalfarmlocationhistoryid' AS column_name,
       CAST(id_animalfarmlocationhistoryid AS TEXT) AS column_value,
       CASE WHEN id_animalfarmlocationhistoryid IS NULL THEN 'null value'
            WHEN length(id_animalfarmlocationhistoryid) <> 36 THEN 'wrong length: ' || length(id_animalfarmlocationhistoryid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_farm_location_history_table.rowid AS rowid
FROM   animal_farm_location_history_table, uuidpat
WHERE  id_animalfarmlocationhistoryid IS NULL OR id_animalfarmlocationhistoryid NOT GLOB v4
UNION ALL
SELECT 'animal_farm_location_history_table' AS table_name, 'fk' AS column_role, 'id_animalid' AS column_name,
       CAST(id_animalid AS TEXT) AS column_value,
       CASE WHEN length(id_animalid) <> 36 THEN 'wrong length: ' || length(id_animalid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_farm_location_history_table.rowid AS rowid
FROM   animal_farm_location_history_table, uuidpat
WHERE  id_animalid IS NOT NULL AND id_animalid NOT GLOB v4
UNION ALL
SELECT 'animal_farm_location_history_table' AS table_name, 'fk' AS column_role, 'id_farmlocationid' AS column_name,
       CAST(id_farmlocationid AS TEXT) AS column_value,
       CASE WHEN length(id_farmlocationid) <> 36 THEN 'wrong length: ' || length(id_farmlocationid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_farm_location_history_table.rowid AS rowid
FROM   animal_farm_location_history_table, uuidpat
WHERE  id_farmlocationid IS NOT NULL AND id_farmlocationid NOT GLOB v4
UNION ALL
SELECT 'animal_female_breeding_table' AS table_name, 'pk' AS column_role, 'id_animalfemalebreedingid' AS column_name,
       CAST(id_animalfemalebreedingid AS TEXT) AS column_value,
       CASE WHEN id_animalfemalebreedingid IS NULL THEN 'null value'
            WHEN length(id_animalfemalebreedingid) <> 36 THEN 'wrong length: ' || length(id_animalfemalebreedingid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_female_breeding_table.rowid AS rowid
FROM   animal_female_breeding_table, uuidpat
WHERE  id_animalfemalebreedingid IS NULL OR id_animalfemalebreedingid NOT GLOB v4
UNION ALL
SELECT 'animal_female_breeding_table' AS table_name, 'fk' AS column_role, 'id_animalid' AS column_name,
       CAST(id_animalid AS TEXT) AS column_value,
       CASE WHEN length(id_animalid) <> 36 THEN 'wrong length: ' || length(id_animalid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_female_breeding_table.rowid AS rowid
FROM   animal_female_breeding_table, uuidpat
WHERE  id_animalid IS NOT NULL AND id_animalid NOT GLOB v4
UNION ALL
SELECT 'animal_female_breeding_table' AS table_name, 'fk' AS column_role, 'id_animalmalebreedingid' AS column_name,
       CAST(id_animalmalebreedingid AS TEXT) AS column_value,
       CASE WHEN length(id_animalmalebreedingid) <> 36 THEN 'wrong length: ' || length(id_animalmalebreedingid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_female_breeding_table.rowid AS rowid
FROM   animal_female_breeding_table, uuidpat
WHERE  id_animalmalebreedingid IS NOT NULL AND id_animalmalebreedingid NOT GLOB v4
UNION ALL
SELECT 'animal_flock_prefix_table' AS table_name, 'pk' AS column_role, 'id_animalflockprefixid' AS column_name,
       CAST(id_animalflockprefixid AS TEXT) AS column_value,
       CASE WHEN id_animalflockprefixid IS NULL THEN 'null value'
            WHEN length(id_animalflockprefixid) <> 36 THEN 'wrong length: ' || length(id_animalflockprefixid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_flock_prefix_table.rowid AS rowid
FROM   animal_flock_prefix_table, uuidpat
WHERE  id_animalflockprefixid IS NULL OR id_animalflockprefixid NOT GLOB v4
UNION ALL
SELECT 'animal_flock_prefix_table' AS table_name, 'fk' AS column_role, 'id_animalid' AS column_name,
       CAST(id_animalid AS TEXT) AS column_value,
       CASE WHEN length(id_animalid) <> 36 THEN 'wrong length: ' || length(id_animalid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_flock_prefix_table.rowid AS rowid
FROM   animal_flock_prefix_table, uuidpat
WHERE  id_animalid IS NOT NULL AND id_animalid NOT GLOB v4
UNION ALL
SELECT 'animal_flock_prefix_table' AS table_name, 'fk' AS column_role, 'id_flockprefixid' AS column_name,
       CAST(id_flockprefixid AS TEXT) AS column_value,
       CASE WHEN length(id_flockprefixid) <> 36 THEN 'wrong length: ' || length(id_flockprefixid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_flock_prefix_table.rowid AS rowid
FROM   animal_flock_prefix_table, uuidpat
WHERE  id_flockprefixid IS NOT NULL AND id_flockprefixid NOT GLOB v4
UNION ALL
SELECT 'animal_for_sale_table' AS table_name, 'pk' AS column_role, 'id_animalforsaleid' AS column_name,
       CAST(id_animalforsaleid AS TEXT) AS column_value,
       CASE WHEN id_animalforsaleid IS NULL THEN 'null value'
            WHEN length(id_animalforsaleid) <> 36 THEN 'wrong length: ' || length(id_animalforsaleid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_for_sale_table.rowid AS rowid
FROM   animal_for_sale_table, uuidpat
WHERE  id_animalforsaleid IS NULL OR id_animalforsaleid NOT GLOB v4
UNION ALL
SELECT 'animal_for_sale_table' AS table_name, 'fk' AS column_role, 'id_animalid' AS column_name,
       CAST(id_animalid AS TEXT) AS column_value,
       CASE WHEN length(id_animalid) <> 36 THEN 'wrong length: ' || length(id_animalid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_for_sale_table.rowid AS rowid
FROM   animal_for_sale_table, uuidpat
WHERE  id_animalid IS NOT NULL AND id_animalid NOT GLOB v4
UNION ALL
SELECT 'animal_for_sale_table' AS table_name, 'fk' AS column_role, 'sale_price_id_unitsid' AS column_name,
       CAST(sale_price_id_unitsid AS TEXT) AS column_value,
       CASE WHEN length(sale_price_id_unitsid) <> 36 THEN 'wrong length: ' || length(sale_price_id_unitsid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_for_sale_table.rowid AS rowid
FROM   animal_for_sale_table, uuidpat
WHERE  sale_price_id_unitsid IS NOT NULL AND sale_price_id_unitsid NOT GLOB v4
UNION ALL
SELECT 'animal_genetic_characteristic_table' AS table_name, 'pk' AS column_role, 'id_animalgeneticcharacteristicid' AS column_name,
       CAST(id_animalgeneticcharacteristicid AS TEXT) AS column_value,
       CASE WHEN id_animalgeneticcharacteristicid IS NULL THEN 'null value'
            WHEN length(id_animalgeneticcharacteristicid) <> 36 THEN 'wrong length: ' || length(id_animalgeneticcharacteristicid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_genetic_characteristic_table.rowid AS rowid
FROM   animal_genetic_characteristic_table, uuidpat
WHERE  id_animalgeneticcharacteristicid IS NULL OR id_animalgeneticcharacteristicid NOT GLOB v4
UNION ALL
SELECT 'animal_genetic_characteristic_table' AS table_name, 'fk' AS column_role, 'id_animalid' AS column_name,
       CAST(id_animalid AS TEXT) AS column_value,
       CASE WHEN length(id_animalid) <> 36 THEN 'wrong length: ' || length(id_animalid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_genetic_characteristic_table.rowid AS rowid
FROM   animal_genetic_characteristic_table, uuidpat
WHERE  id_animalid IS NOT NULL AND id_animalid NOT GLOB v4
UNION ALL
SELECT 'animal_genetic_characteristic_table' AS table_name, 'fk' AS column_role, 'id_geneticcharacteristiccalculationmethodid' AS column_name,
       CAST(id_geneticcharacteristiccalculationmethodid AS TEXT) AS column_value,
       CASE WHEN length(id_geneticcharacteristiccalculationmethodid) <> 36 THEN 'wrong length: ' || length(id_geneticcharacteristiccalculationmethodid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_genetic_characteristic_table.rowid AS rowid
FROM   animal_genetic_characteristic_table, uuidpat
WHERE  id_geneticcharacteristiccalculationmethodid IS NOT NULL AND id_geneticcharacteristiccalculationmethodid NOT GLOB v4
UNION ALL
SELECT 'animal_genetic_characteristic_table' AS table_name, 'fk' AS column_role, 'id_geneticcharacteristictableid' AS column_name,
       CAST(id_geneticcharacteristictableid AS TEXT) AS column_value,
       CASE WHEN length(id_geneticcharacteristictableid) <> 36 THEN 'wrong length: ' || length(id_geneticcharacteristictableid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_genetic_characteristic_table.rowid AS rowid
FROM   animal_genetic_characteristic_table, uuidpat
WHERE  id_geneticcharacteristictableid IS NOT NULL AND id_geneticcharacteristictableid NOT GLOB v4
UNION ALL
SELECT 'animal_id_info_table' AS table_name, 'pk' AS column_role, 'id_animalidinfoid' AS column_name,
       CAST(id_animalidinfoid AS TEXT) AS column_value,
       CASE WHEN id_animalidinfoid IS NULL THEN 'null value'
            WHEN length(id_animalidinfoid) <> 36 THEN 'wrong length: ' || length(id_animalidinfoid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_id_info_table.rowid AS rowid
FROM   animal_id_info_table, uuidpat
WHERE  id_animalidinfoid IS NULL OR id_animalidinfoid NOT GLOB v4
UNION ALL
SELECT 'animal_id_info_table' AS table_name, 'fk' AS column_role, 'id_animalid' AS column_name,
       CAST(id_animalid AS TEXT) AS column_value,
       CASE WHEN length(id_animalid) <> 36 THEN 'wrong length: ' || length(id_animalid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_id_info_table.rowid AS rowid
FROM   animal_id_info_table, uuidpat
WHERE  id_animalid IS NOT NULL AND id_animalid NOT GLOB v4
UNION ALL
SELECT 'animal_id_info_table' AS table_name, 'fk' AS column_role, 'id_female_id_idcolorid' AS column_name,
       CAST(id_female_id_idcolorid AS TEXT) AS column_value,
       CASE WHEN length(id_female_id_idcolorid) <> 36 THEN 'wrong length: ' || length(id_female_id_idcolorid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_id_info_table.rowid AS rowid
FROM   animal_id_info_table, uuidpat
WHERE  id_female_id_idcolorid IS NOT NULL AND id_female_id_idcolorid NOT GLOB v4
UNION ALL
SELECT 'animal_id_info_table' AS table_name, 'fk' AS column_role, 'id_idlocationid' AS column_name,
       CAST(id_idlocationid AS TEXT) AS column_value,
       CASE WHEN length(id_idlocationid) <> 36 THEN 'wrong length: ' || length(id_idlocationid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_id_info_table.rowid AS rowid
FROM   animal_id_info_table, uuidpat
WHERE  id_idlocationid IS NOT NULL AND id_idlocationid NOT GLOB v4
UNION ALL
SELECT 'animal_id_info_table' AS table_name, 'fk' AS column_role, 'id_idremovereasonid' AS column_name,
       CAST(id_idremovereasonid AS TEXT) AS column_value,
       CASE WHEN length(id_idremovereasonid) <> 36 THEN 'wrong length: ' || length(id_idremovereasonid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_id_info_table.rowid AS rowid
FROM   animal_id_info_table, uuidpat
WHERE  id_idremovereasonid IS NOT NULL AND id_idremovereasonid NOT GLOB v4
UNION ALL
SELECT 'animal_id_info_table' AS table_name, 'fk' AS column_role, 'id_idtypeid' AS column_name,
       CAST(id_idtypeid AS TEXT) AS column_value,
       CASE WHEN length(id_idtypeid) <> 36 THEN 'wrong length: ' || length(id_idtypeid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_id_info_table.rowid AS rowid
FROM   animal_id_info_table, uuidpat
WHERE  id_idtypeid IS NOT NULL AND id_idtypeid NOT GLOB v4
UNION ALL
SELECT 'animal_id_info_table' AS table_name, 'fk' AS column_role, 'id_male_id_idcolorid' AS column_name,
       CAST(id_male_id_idcolorid AS TEXT) AS column_value,
       CASE WHEN length(id_male_id_idcolorid) <> 36 THEN 'wrong length: ' || length(id_male_id_idcolorid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_id_info_table.rowid AS rowid
FROM   animal_id_info_table, uuidpat
WHERE  id_male_id_idcolorid IS NOT NULL AND id_male_id_idcolorid NOT GLOB v4
UNION ALL
SELECT 'animal_id_info_table' AS table_name, 'fk' AS column_role, 'id_scrapieflockid' AS column_name,
       CAST(id_scrapieflockid AS TEXT) AS column_value,
       CASE WHEN length(id_scrapieflockid) <> 36 THEN 'wrong length: ' || length(id_scrapieflockid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_id_info_table.rowid AS rowid
FROM   animal_id_info_table, uuidpat
WHERE  id_scrapieflockid IS NOT NULL AND id_scrapieflockid NOT GLOB v4
UNION ALL
SELECT 'animal_inbreeding_table' AS table_name, 'pk' AS column_role, 'id_animalinbreedingid' AS column_name,
       CAST(id_animalinbreedingid AS TEXT) AS column_value,
       CASE WHEN id_animalinbreedingid IS NULL THEN 'null value'
            WHEN length(id_animalinbreedingid) <> 36 THEN 'wrong length: ' || length(id_animalinbreedingid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_inbreeding_table.rowid AS rowid
FROM   animal_inbreeding_table, uuidpat
WHERE  id_animalinbreedingid IS NULL OR id_animalinbreedingid NOT GLOB v4
UNION ALL
SELECT 'animal_inbreeding_table' AS table_name, 'fk' AS column_role, 'id_animalid' AS column_name,
       CAST(id_animalid AS TEXT) AS column_value,
       CASE WHEN length(id_animalid) <> 36 THEN 'wrong length: ' || length(id_animalid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_inbreeding_table.rowid AS rowid
FROM   animal_inbreeding_table, uuidpat
WHERE  id_animalid IS NOT NULL AND id_animalid NOT GLOB v4
UNION ALL
SELECT 'animal_inbreeding_table' AS table_name, 'fk' AS column_role, 'id_inbreedingcalculationtypeid' AS column_name,
       CAST(id_inbreedingcalculationtypeid AS TEXT) AS column_value,
       CASE WHEN length(id_inbreedingcalculationtypeid) <> 36 THEN 'wrong length: ' || length(id_inbreedingcalculationtypeid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_inbreeding_table.rowid AS rowid
FROM   animal_inbreeding_table, uuidpat
WHERE  id_inbreedingcalculationtypeid IS NOT NULL AND id_inbreedingcalculationtypeid NOT GLOB v4
UNION ALL
SELECT 'animal_location_history_table' AS table_name, 'pk' AS column_role, 'id_animallocationhistoryid' AS column_name,
       CAST(id_animallocationhistoryid AS TEXT) AS column_value,
       CASE WHEN id_animallocationhistoryid IS NULL THEN 'null value'
            WHEN length(id_animallocationhistoryid) <> 36 THEN 'wrong length: ' || length(id_animallocationhistoryid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_location_history_table.rowid AS rowid
FROM   animal_location_history_table, uuidpat
WHERE  id_animallocationhistoryid IS NULL OR id_animallocationhistoryid NOT GLOB v4
UNION ALL
SELECT 'animal_location_history_table' AS table_name, 'fk' AS column_role, 'from_id_premiseid' AS column_name,
       CAST(from_id_premiseid AS TEXT) AS column_value,
       CASE WHEN length(from_id_premiseid) <> 36 THEN 'wrong length: ' || length(from_id_premiseid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_location_history_table.rowid AS rowid
FROM   animal_location_history_table, uuidpat
WHERE  from_id_premiseid IS NOT NULL AND from_id_premiseid NOT GLOB v4
UNION ALL
SELECT 'animal_location_history_table' AS table_name, 'fk' AS column_role, 'id_animalid' AS column_name,
       CAST(id_animalid AS TEXT) AS column_value,
       CASE WHEN length(id_animalid) <> 36 THEN 'wrong length: ' || length(id_animalid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_location_history_table.rowid AS rowid
FROM   animal_location_history_table, uuidpat
WHERE  id_animalid IS NOT NULL AND id_animalid NOT GLOB v4
UNION ALL
SELECT 'animal_location_history_table' AS table_name, 'fk' AS column_role, 'to_id_premiseid' AS column_name,
       CAST(to_id_premiseid AS TEXT) AS column_value,
       CASE WHEN length(to_id_premiseid) <> 36 THEN 'wrong length: ' || length(to_id_premiseid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_location_history_table.rowid AS rowid
FROM   animal_location_history_table, uuidpat
WHERE  to_id_premiseid IS NOT NULL AND to_id_premiseid NOT GLOB v4
UNION ALL
SELECT 'animal_male_breeding_table' AS table_name, 'pk' AS column_role, 'id_animalmalebreedingid' AS column_name,
       CAST(id_animalmalebreedingid AS TEXT) AS column_value,
       CASE WHEN id_animalmalebreedingid IS NULL THEN 'null value'
            WHEN length(id_animalmalebreedingid) <> 36 THEN 'wrong length: ' || length(id_animalmalebreedingid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_male_breeding_table.rowid AS rowid
FROM   animal_male_breeding_table, uuidpat
WHERE  id_animalmalebreedingid IS NULL OR id_animalmalebreedingid NOT GLOB v4
UNION ALL
SELECT 'animal_male_breeding_table' AS table_name, 'fk' AS column_role, 'id_animalid' AS column_name,
       CAST(id_animalid AS TEXT) AS column_value,
       CASE WHEN length(id_animalid) <> 36 THEN 'wrong length: ' || length(id_animalid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_male_breeding_table.rowid AS rowid
FROM   animal_male_breeding_table, uuidpat
WHERE  id_animalid IS NOT NULL AND id_animalid NOT GLOB v4
UNION ALL
SELECT 'animal_male_breeding_table' AS table_name, 'fk' AS column_role, 'id_animalstoredsemenid' AS column_name,
       CAST(id_animalstoredsemenid AS TEXT) AS column_value,
       CASE WHEN length(id_animalstoredsemenid) <> 36 THEN 'wrong length: ' || length(id_animalstoredsemenid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_male_breeding_table.rowid AS rowid
FROM   animal_male_breeding_table, uuidpat
WHERE  id_animalstoredsemenid IS NOT NULL AND id_animalstoredsemenid NOT GLOB v4
UNION ALL
SELECT 'animal_male_breeding_table' AS table_name, 'fk' AS column_role, 'id_servicetypeid' AS column_name,
       CAST(id_servicetypeid AS TEXT) AS column_value,
       CASE WHEN length(id_servicetypeid) <> 36 THEN 'wrong length: ' || length(id_servicetypeid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_male_breeding_table.rowid AS rowid
FROM   animal_male_breeding_table, uuidpat
WHERE  id_servicetypeid IS NOT NULL AND id_servicetypeid NOT GLOB v4
UNION ALL
SELECT 'animal_note_table' AS table_name, 'pk' AS column_role, 'id_animalnoteid' AS column_name,
       CAST(id_animalnoteid AS TEXT) AS column_value,
       CASE WHEN id_animalnoteid IS NULL THEN 'null value'
            WHEN length(id_animalnoteid) <> 36 THEN 'wrong length: ' || length(id_animalnoteid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_note_table.rowid AS rowid
FROM   animal_note_table, uuidpat
WHERE  id_animalnoteid IS NULL OR id_animalnoteid NOT GLOB v4
UNION ALL
SELECT 'animal_note_table' AS table_name, 'fk' AS column_role, 'id_animalid' AS column_name,
       CAST(id_animalid AS TEXT) AS column_value,
       CASE WHEN length(id_animalid) <> 36 THEN 'wrong length: ' || length(id_animalid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_note_table.rowid AS rowid
FROM   animal_note_table, uuidpat
WHERE  id_animalid IS NOT NULL AND id_animalid NOT GLOB v4
UNION ALL
SELECT 'animal_note_table' AS table_name, 'fk' AS column_role, 'id_predefinednotesid' AS column_name,
       CAST(id_predefinednotesid AS TEXT) AS column_value,
       CASE WHEN length(id_predefinednotesid) <> 36 THEN 'wrong length: ' || length(id_predefinednotesid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_note_table.rowid AS rowid
FROM   animal_note_table, uuidpat
WHERE  id_predefinednotesid IS NOT NULL AND id_predefinednotesid NOT GLOB v4
UNION ALL
SELECT 'animal_on_lease_table' AS table_name, 'pk' AS column_role, 'id_animalonleaseid' AS column_name,
       CAST(id_animalonleaseid AS TEXT) AS column_value,
       CASE WHEN id_animalonleaseid IS NULL THEN 'null value'
            WHEN length(id_animalonleaseid) <> 36 THEN 'wrong length: ' || length(id_animalonleaseid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_on_lease_table.rowid AS rowid
FROM   animal_on_lease_table, uuidpat
WHERE  id_animalonleaseid IS NULL OR id_animalonleaseid NOT GLOB v4
UNION ALL
SELECT 'animal_on_lease_table' AS table_name, 'fk' AS column_role, 'from_id_companyid' AS column_name,
       CAST(from_id_companyid AS TEXT) AS column_value,
       CASE WHEN length(from_id_companyid) <> 36 THEN 'wrong length: ' || length(from_id_companyid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_on_lease_table.rowid AS rowid
FROM   animal_on_lease_table, uuidpat
WHERE  from_id_companyid IS NOT NULL AND from_id_companyid NOT GLOB v4
UNION ALL
SELECT 'animal_on_lease_table' AS table_name, 'fk' AS column_role, 'from_id_contactid' AS column_name,
       CAST(from_id_contactid AS TEXT) AS column_value,
       CASE WHEN length(from_id_contactid) <> 36 THEN 'wrong length: ' || length(from_id_contactid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_on_lease_table.rowid AS rowid
FROM   animal_on_lease_table, uuidpat
WHERE  from_id_contactid IS NOT NULL AND from_id_contactid NOT GLOB v4
UNION ALL
SELECT 'animal_on_lease_table' AS table_name, 'fk' AS column_role, 'id_animalid' AS column_name,
       CAST(id_animalid AS TEXT) AS column_value,
       CASE WHEN length(id_animalid) <> 36 THEN 'wrong length: ' || length(id_animalid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_on_lease_table.rowid AS rowid
FROM   animal_on_lease_table, uuidpat
WHERE  id_animalid IS NOT NULL AND id_animalid NOT GLOB v4
UNION ALL
SELECT 'animal_on_lease_table' AS table_name, 'fk' AS column_role, 'to_id_companyid' AS column_name,
       CAST(to_id_companyid AS TEXT) AS column_value,
       CASE WHEN length(to_id_companyid) <> 36 THEN 'wrong length: ' || length(to_id_companyid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_on_lease_table.rowid AS rowid
FROM   animal_on_lease_table, uuidpat
WHERE  to_id_companyid IS NOT NULL AND to_id_companyid NOT GLOB v4
UNION ALL
SELECT 'animal_on_lease_table' AS table_name, 'fk' AS column_role, 'to_id_contactid' AS column_name,
       CAST(to_id_contactid AS TEXT) AS column_value,
       CASE WHEN length(to_id_contactid) <> 36 THEN 'wrong length: ' || length(to_id_contactid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_on_lease_table.rowid AS rowid
FROM   animal_on_lease_table, uuidpat
WHERE  to_id_contactid IS NOT NULL AND to_id_contactid NOT GLOB v4
UNION ALL
SELECT 'animal_ownership_history_table' AS table_name, 'pk' AS column_role, 'id_animalownershiphistoryid' AS column_name,
       CAST(id_animalownershiphistoryid AS TEXT) AS column_value,
       CASE WHEN id_animalownershiphistoryid IS NULL THEN 'null value'
            WHEN length(id_animalownershiphistoryid) <> 36 THEN 'wrong length: ' || length(id_animalownershiphistoryid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_ownership_history_table.rowid AS rowid
FROM   animal_ownership_history_table, uuidpat
WHERE  id_animalownershiphistoryid IS NULL OR id_animalownershiphistoryid NOT GLOB v4
UNION ALL
SELECT 'animal_ownership_history_table' AS table_name, 'fk' AS column_role, 'from_id_companyid' AS column_name,
       CAST(from_id_companyid AS TEXT) AS column_value,
       CASE WHEN length(from_id_companyid) <> 36 THEN 'wrong length: ' || length(from_id_companyid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_ownership_history_table.rowid AS rowid
FROM   animal_ownership_history_table, uuidpat
WHERE  from_id_companyid IS NOT NULL AND from_id_companyid NOT GLOB v4
UNION ALL
SELECT 'animal_ownership_history_table' AS table_name, 'fk' AS column_role, 'from_id_contactid' AS column_name,
       CAST(from_id_contactid AS TEXT) AS column_value,
       CASE WHEN length(from_id_contactid) <> 36 THEN 'wrong length: ' || length(from_id_contactid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_ownership_history_table.rowid AS rowid
FROM   animal_ownership_history_table, uuidpat
WHERE  from_id_contactid IS NOT NULL AND from_id_contactid NOT GLOB v4
UNION ALL
SELECT 'animal_ownership_history_table' AS table_name, 'fk' AS column_role, 'id_animalid' AS column_name,
       CAST(id_animalid AS TEXT) AS column_value,
       CASE WHEN length(id_animalid) <> 36 THEN 'wrong length: ' || length(id_animalid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_ownership_history_table.rowid AS rowid
FROM   animal_ownership_history_table, uuidpat
WHERE  id_animalid IS NOT NULL AND id_animalid NOT GLOB v4
UNION ALL
SELECT 'animal_ownership_history_table' AS table_name, 'fk' AS column_role, 'id_transferreasonid' AS column_name,
       CAST(id_transferreasonid AS TEXT) AS column_value,
       CASE WHEN length(id_transferreasonid) <> 36 THEN 'wrong length: ' || length(id_transferreasonid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_ownership_history_table.rowid AS rowid
FROM   animal_ownership_history_table, uuidpat
WHERE  id_transferreasonid IS NOT NULL AND id_transferreasonid NOT GLOB v4
UNION ALL
SELECT 'animal_ownership_history_table' AS table_name, 'fk' AS column_role, 'sale_price_id_unitsid' AS column_name,
       CAST(sale_price_id_unitsid AS TEXT) AS column_value,
       CASE WHEN length(sale_price_id_unitsid) <> 36 THEN 'wrong length: ' || length(sale_price_id_unitsid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_ownership_history_table.rowid AS rowid
FROM   animal_ownership_history_table, uuidpat
WHERE  sale_price_id_unitsid IS NOT NULL AND sale_price_id_unitsid NOT GLOB v4
UNION ALL
SELECT 'animal_ownership_history_table' AS table_name, 'fk' AS column_role, 'to_id_companyid' AS column_name,
       CAST(to_id_companyid AS TEXT) AS column_value,
       CASE WHEN length(to_id_companyid) <> 36 THEN 'wrong length: ' || length(to_id_companyid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_ownership_history_table.rowid AS rowid
FROM   animal_ownership_history_table, uuidpat
WHERE  to_id_companyid IS NOT NULL AND to_id_companyid NOT GLOB v4
UNION ALL
SELECT 'animal_ownership_history_table' AS table_name, 'fk' AS column_role, 'to_id_contactid' AS column_name,
       CAST(to_id_contactid AS TEXT) AS column_value,
       CASE WHEN length(to_id_contactid) <> 36 THEN 'wrong length: ' || length(to_id_contactid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_ownership_history_table.rowid AS rowid
FROM   animal_ownership_history_table, uuidpat
WHERE  to_id_contactid IS NOT NULL AND to_id_contactid NOT GLOB v4
UNION ALL
SELECT 'animal_registration_table' AS table_name, 'pk' AS column_role, 'id_animalregistrationid' AS column_name,
       CAST(id_animalregistrationid AS TEXT) AS column_value,
       CASE WHEN id_animalregistrationid IS NULL THEN 'null value'
            WHEN length(id_animalregistrationid) <> 36 THEN 'wrong length: ' || length(id_animalregistrationid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_registration_table.rowid AS rowid
FROM   animal_registration_table, uuidpat
WHERE  id_animalregistrationid IS NULL OR id_animalregistrationid NOT GLOB v4
UNION ALL
SELECT 'animal_registration_table' AS table_name, 'fk' AS column_role, 'id_animalid' AS column_name,
       CAST(id_animalid AS TEXT) AS column_value,
       CASE WHEN length(id_animalid) <> 36 THEN 'wrong length: ' || length(id_animalid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_registration_table.rowid AS rowid
FROM   animal_registration_table, uuidpat
WHERE  id_animalid IS NOT NULL AND id_animalid NOT GLOB v4
UNION ALL
SELECT 'animal_registration_table' AS table_name, 'fk' AS column_role, 'id_animalregistrationtypeid' AS column_name,
       CAST(id_animalregistrationtypeid AS TEXT) AS column_value,
       CASE WHEN length(id_animalregistrationtypeid) <> 36 THEN 'wrong length: ' || length(id_animalregistrationtypeid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_registration_table.rowid AS rowid
FROM   animal_registration_table, uuidpat
WHERE  id_animalregistrationtypeid IS NOT NULL AND id_animalregistrationtypeid NOT GLOB v4
UNION ALL
SELECT 'animal_registration_table' AS table_name, 'fk' AS column_role, 'id_breeder_id_companyid' AS column_name,
       CAST(id_breeder_id_companyid AS TEXT) AS column_value,
       CASE WHEN length(id_breeder_id_companyid) <> 36 THEN 'wrong length: ' || length(id_breeder_id_companyid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_registration_table.rowid AS rowid
FROM   animal_registration_table, uuidpat
WHERE  id_breeder_id_companyid IS NOT NULL AND id_breeder_id_companyid NOT GLOB v4
UNION ALL
SELECT 'animal_registration_table' AS table_name, 'fk' AS column_role, 'id_breeder_id_contactid' AS column_name,
       CAST(id_breeder_id_contactid AS TEXT) AS column_value,
       CASE WHEN length(id_breeder_id_contactid) <> 36 THEN 'wrong length: ' || length(id_breeder_id_contactid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_registration_table.rowid AS rowid
FROM   animal_registration_table, uuidpat
WHERE  id_breeder_id_contactid IS NOT NULL AND id_breeder_id_contactid NOT GLOB v4
UNION ALL
SELECT 'animal_registration_table' AS table_name, 'fk' AS column_role, 'id_flockbookid' AS column_name,
       CAST(id_flockbookid AS TEXT) AS column_value,
       CASE WHEN length(id_flockbookid) <> 36 THEN 'wrong length: ' || length(id_flockbookid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_registration_table.rowid AS rowid
FROM   animal_registration_table, uuidpat
WHERE  id_flockbookid IS NOT NULL AND id_flockbookid NOT GLOB v4
UNION ALL
SELECT 'animal_registration_table' AS table_name, 'fk' AS column_role, 'id_registry_id_companyid' AS column_name,
       CAST(id_registry_id_companyid AS TEXT) AS column_value,
       CASE WHEN length(id_registry_id_companyid) <> 36 THEN 'wrong length: ' || length(id_registry_id_companyid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_registration_table.rowid AS rowid
FROM   animal_registration_table, uuidpat
WHERE  id_registry_id_companyid IS NOT NULL AND id_registry_id_companyid NOT GLOB v4
UNION ALL
SELECT 'animal_stored_embryo_table' AS table_name, 'pk' AS column_role, 'id_animalstoredembryoid' AS column_name,
       CAST(id_animalstoredembryoid AS TEXT) AS column_value,
       CASE WHEN id_animalstoredembryoid IS NULL THEN 'null value'
            WHEN length(id_animalstoredembryoid) <> 36 THEN 'wrong length: ' || length(id_animalstoredembryoid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_stored_embryo_table.rowid AS rowid
FROM   animal_stored_embryo_table, uuidpat
WHERE  id_animalstoredembryoid IS NULL OR id_animalstoredembryoid NOT GLOB v4
UNION ALL
SELECT 'animal_stored_embryo_table' AS table_name, 'fk' AS column_role, 'dam_id' AS column_name,
       CAST(dam_id AS TEXT) AS column_value,
       CASE WHEN length(dam_id) <> 36 THEN 'wrong length: ' || length(dam_id)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_stored_embryo_table.rowid AS rowid
FROM   animal_stored_embryo_table, uuidpat
WHERE  dam_id IS NOT NULL AND dam_id NOT GLOB v4
UNION ALL
SELECT 'animal_stored_embryo_table' AS table_name, 'fk' AS column_role, 'id_animalfemalebreedingid' AS column_name,
       CAST(id_animalfemalebreedingid AS TEXT) AS column_value,
       CASE WHEN length(id_animalfemalebreedingid) <> 36 THEN 'wrong length: ' || length(id_animalfemalebreedingid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_stored_embryo_table.rowid AS rowid
FROM   animal_stored_embryo_table, uuidpat
WHERE  id_animalfemalebreedingid IS NOT NULL AND id_animalfemalebreedingid NOT GLOB v4
UNION ALL
SELECT 'animal_stored_embryo_table' AS table_name, 'fk' AS column_role, 'id_embryofreezingmethodid' AS column_name,
       CAST(id_embryofreezingmethodid AS TEXT) AS column_value,
       CASE WHEN length(id_embryofreezingmethodid) <> 36 THEN 'wrong length: ' || length(id_embryofreezingmethodid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_stored_embryo_table.rowid AS rowid
FROM   animal_stored_embryo_table, uuidpat
WHERE  id_embryofreezingmethodid IS NOT NULL AND id_embryofreezingmethodid NOT GLOB v4
UNION ALL
SELECT 'animal_stored_embryo_table' AS table_name, 'fk' AS column_role, 'id_embryogradeid' AS column_name,
       CAST(id_embryogradeid AS TEXT) AS column_value,
       CASE WHEN length(id_embryogradeid) <> 36 THEN 'wrong length: ' || length(id_embryogradeid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_stored_embryo_table.rowid AS rowid
FROM   animal_stored_embryo_table, uuidpat
WHERE  id_embryogradeid IS NOT NULL AND id_embryogradeid NOT GLOB v4
UNION ALL
SELECT 'animal_stored_embryo_table' AS table_name, 'fk' AS column_role, 'id_embryostageid' AS column_name,
       CAST(id_embryostageid AS TEXT) AS column_value,
       CASE WHEN length(id_embryostageid) <> 36 THEN 'wrong length: ' || length(id_embryostageid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_stored_embryo_table.rowid AS rowid
FROM   animal_stored_embryo_table, uuidpat
WHERE  id_embryostageid IS NOT NULL AND id_embryostageid NOT GLOB v4
UNION ALL
SELECT 'animal_stored_embryo_table' AS table_name, 'fk' AS column_role, 'id_locationcollectedid' AS column_name,
       CAST(id_locationcollectedid AS TEXT) AS column_value,
       CASE WHEN length(id_locationcollectedid) <> 36 THEN 'wrong length: ' || length(id_locationcollectedid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_stored_embryo_table.rowid AS rowid
FROM   animal_stored_embryo_table, uuidpat
WHERE  id_locationcollectedid IS NOT NULL AND id_locationcollectedid NOT GLOB v4
UNION ALL
SELECT 'animal_stored_embryo_table' AS table_name, 'fk' AS column_role, 'id_locationstoredid' AS column_name,
       CAST(id_locationstoredid AS TEXT) AS column_value,
       CASE WHEN length(id_locationstoredid) <> 36 THEN 'wrong length: ' || length(id_locationstoredid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_stored_embryo_table.rowid AS rowid
FROM   animal_stored_embryo_table, uuidpat
WHERE  id_locationstoredid IS NOT NULL AND id_locationstoredid NOT GLOB v4
UNION ALL
SELECT 'animal_stored_embryo_table' AS table_name, 'fk' AS column_role, 'id_vetcollectedid' AS column_name,
       CAST(id_vetcollectedid AS TEXT) AS column_value,
       CASE WHEN length(id_vetcollectedid) <> 36 THEN 'wrong length: ' || length(id_vetcollectedid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_stored_embryo_table.rowid AS rowid
FROM   animal_stored_embryo_table, uuidpat
WHERE  id_vetcollectedid IS NOT NULL AND id_vetcollectedid NOT GLOB v4
UNION ALL
SELECT 'animal_stored_embryo_table' AS table_name, 'fk' AS column_role, 'owner_at_collection_id_companyid' AS column_name,
       CAST(owner_at_collection_id_companyid AS TEXT) AS column_value,
       CASE WHEN length(owner_at_collection_id_companyid) <> 36 THEN 'wrong length: ' || length(owner_at_collection_id_companyid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_stored_embryo_table.rowid AS rowid
FROM   animal_stored_embryo_table, uuidpat
WHERE  owner_at_collection_id_companyid IS NOT NULL AND owner_at_collection_id_companyid NOT GLOB v4
UNION ALL
SELECT 'animal_stored_embryo_table' AS table_name, 'fk' AS column_role, 'owner_at_collection_id_contactid' AS column_name,
       CAST(owner_at_collection_id_contactid AS TEXT) AS column_value,
       CASE WHEN length(owner_at_collection_id_contactid) <> 36 THEN 'wrong length: ' || length(owner_at_collection_id_contactid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_stored_embryo_table.rowid AS rowid
FROM   animal_stored_embryo_table, uuidpat
WHERE  owner_at_collection_id_contactid IS NOT NULL AND owner_at_collection_id_contactid NOT GLOB v4
UNION ALL
SELECT 'animal_stored_embryo_table' AS table_name, 'fk' AS column_role, 'owner_id_companyid' AS column_name,
       CAST(owner_id_companyid AS TEXT) AS column_value,
       CASE WHEN length(owner_id_companyid) <> 36 THEN 'wrong length: ' || length(owner_id_companyid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_stored_embryo_table.rowid AS rowid
FROM   animal_stored_embryo_table, uuidpat
WHERE  owner_id_companyid IS NOT NULL AND owner_id_companyid NOT GLOB v4
UNION ALL
SELECT 'animal_stored_embryo_table' AS table_name, 'fk' AS column_role, 'owner_id_contactid' AS column_name,
       CAST(owner_id_contactid AS TEXT) AS column_value,
       CASE WHEN length(owner_id_contactid) <> 36 THEN 'wrong length: ' || length(owner_id_contactid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_stored_embryo_table.rowid AS rowid
FROM   animal_stored_embryo_table, uuidpat
WHERE  owner_id_contactid IS NOT NULL AND owner_id_contactid NOT GLOB v4
UNION ALL
SELECT 'animal_stored_embryo_table' AS table_name, 'fk' AS column_role, 'sire_id' AS column_name,
       CAST(sire_id AS TEXT) AS column_value,
       CASE WHEN length(sire_id) <> 36 THEN 'wrong length: ' || length(sire_id)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_stored_embryo_table.rowid AS rowid
FROM   animal_stored_embryo_table, uuidpat
WHERE  sire_id IS NOT NULL AND sire_id NOT GLOB v4
UNION ALL
SELECT 'animal_stored_semen_table' AS table_name, 'pk' AS column_role, 'id_animalstoredsemenid' AS column_name,
       CAST(id_animalstoredsemenid AS TEXT) AS column_value,
       CASE WHEN id_animalstoredsemenid IS NULL THEN 'null value'
            WHEN length(id_animalstoredsemenid) <> 36 THEN 'wrong length: ' || length(id_animalstoredsemenid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_stored_semen_table.rowid AS rowid
FROM   animal_stored_semen_table, uuidpat
WHERE  id_animalstoredsemenid IS NULL OR id_animalstoredsemenid NOT GLOB v4
UNION ALL
SELECT 'animal_stored_semen_table' AS table_name, 'fk' AS column_role, 'id_animalid' AS column_name,
       CAST(id_animalid AS TEXT) AS column_value,
       CASE WHEN length(id_animalid) <> 36 THEN 'wrong length: ' || length(id_animalid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_stored_semen_table.rowid AS rowid
FROM   animal_stored_semen_table, uuidpat
WHERE  id_animalid IS NOT NULL AND id_animalid NOT GLOB v4
UNION ALL
SELECT 'animal_stored_semen_table' AS table_name, 'fk' AS column_role, 'id_locationcollectedid' AS column_name,
       CAST(id_locationcollectedid AS TEXT) AS column_value,
       CASE WHEN length(id_locationcollectedid) <> 36 THEN 'wrong length: ' || length(id_locationcollectedid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_stored_semen_table.rowid AS rowid
FROM   animal_stored_semen_table, uuidpat
WHERE  id_locationcollectedid IS NOT NULL AND id_locationcollectedid NOT GLOB v4
UNION ALL
SELECT 'animal_stored_semen_table' AS table_name, 'fk' AS column_role, 'id_semenextenderid' AS column_name,
       CAST(id_semenextenderid AS TEXT) AS column_value,
       CASE WHEN length(id_semenextenderid) <> 36 THEN 'wrong length: ' || length(id_semenextenderid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_stored_semen_table.rowid AS rowid
FROM   animal_stored_semen_table, uuidpat
WHERE  id_semenextenderid IS NOT NULL AND id_semenextenderid NOT GLOB v4
UNION ALL
SELECT 'animal_stored_semen_table' AS table_name, 'fk' AS column_role, 'owner_at_collection_id_companyid' AS column_name,
       CAST(owner_at_collection_id_companyid AS TEXT) AS column_value,
       CASE WHEN length(owner_at_collection_id_companyid) <> 36 THEN 'wrong length: ' || length(owner_at_collection_id_companyid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_stored_semen_table.rowid AS rowid
FROM   animal_stored_semen_table, uuidpat
WHERE  owner_at_collection_id_companyid IS NOT NULL AND owner_at_collection_id_companyid NOT GLOB v4
UNION ALL
SELECT 'animal_stored_semen_table' AS table_name, 'fk' AS column_role, 'owner_at_collection_id_contactid' AS column_name,
       CAST(owner_at_collection_id_contactid AS TEXT) AS column_value,
       CASE WHEN length(owner_at_collection_id_contactid) <> 36 THEN 'wrong length: ' || length(owner_at_collection_id_contactid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_stored_semen_table.rowid AS rowid
FROM   animal_stored_semen_table, uuidpat
WHERE  owner_at_collection_id_contactid IS NOT NULL AND owner_at_collection_id_contactid NOT GLOB v4
UNION ALL
SELECT 'animal_stored_semen_table' AS table_name, 'fk' AS column_role, 'owner_id_companyid' AS column_name,
       CAST(owner_id_companyid AS TEXT) AS column_value,
       CASE WHEN length(owner_id_companyid) <> 36 THEN 'wrong length: ' || length(owner_id_companyid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_stored_semen_table.rowid AS rowid
FROM   animal_stored_semen_table, uuidpat
WHERE  owner_id_companyid IS NOT NULL AND owner_id_companyid NOT GLOB v4
UNION ALL
SELECT 'animal_stored_semen_table' AS table_name, 'fk' AS column_role, 'owner_id_contactid' AS column_name,
       CAST(owner_id_contactid AS TEXT) AS column_value,
       CASE WHEN length(owner_id_contactid) <> 36 THEN 'wrong length: ' || length(owner_id_contactid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_stored_semen_table.rowid AS rowid
FROM   animal_stored_semen_table, uuidpat
WHERE  owner_id_contactid IS NOT NULL AND owner_id_contactid NOT GLOB v4
UNION ALL
SELECT 'animal_table' AS table_name, 'pk' AS column_role, 'id_animalid' AS column_name,
       CAST(id_animalid AS TEXT) AS column_value,
       CASE WHEN id_animalid IS NULL THEN 'null value'
            WHEN length(id_animalid) <> 36 THEN 'wrong length: ' || length(id_animalid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_table.rowid AS rowid
FROM   animal_table, uuidpat
WHERE  id_animalid IS NULL OR id_animalid NOT GLOB v4
UNION ALL
SELECT 'animal_table' AS table_name, 'fk' AS column_role, 'birth_weight_id_unitsid' AS column_name,
       CAST(birth_weight_id_unitsid AS TEXT) AS column_value,
       CASE WHEN length(birth_weight_id_unitsid) <> 36 THEN 'wrong length: ' || length(birth_weight_id_unitsid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_table.rowid AS rowid
FROM   animal_table, uuidpat
WHERE  birth_weight_id_unitsid IS NOT NULL AND birth_weight_id_unitsid NOT GLOB v4
UNION ALL
SELECT 'animal_table' AS table_name, 'fk' AS column_role, 'dam_id' AS column_name,
       CAST(dam_id AS TEXT) AS column_value,
       CASE WHEN length(dam_id) <> 36 THEN 'wrong length: ' || length(dam_id)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_table.rowid AS rowid
FROM   animal_table, uuidpat
WHERE  dam_id IS NOT NULL AND dam_id NOT GLOB v4
UNION ALL
SELECT 'animal_table' AS table_name, 'fk' AS column_role, 'foster_dam_id' AS column_name,
       CAST(foster_dam_id AS TEXT) AS column_value,
       CASE WHEN length(foster_dam_id) <> 36 THEN 'wrong length: ' || length(foster_dam_id)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_table.rowid AS rowid
FROM   animal_table, uuidpat
WHERE  foster_dam_id IS NOT NULL AND foster_dam_id NOT GLOB v4
UNION ALL
SELECT 'animal_table' AS table_name, 'fk' AS column_role, 'id_birthtypeid' AS column_name,
       CAST(id_birthtypeid AS TEXT) AS column_value,
       CASE WHEN length(id_birthtypeid) <> 36 THEN 'wrong length: ' || length(id_birthtypeid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_table.rowid AS rowid
FROM   animal_table, uuidpat
WHERE  id_birthtypeid IS NOT NULL AND id_birthtypeid NOT GLOB v4
UNION ALL
SELECT 'animal_table' AS table_name, 'fk' AS column_role, 'id_deathreasonid' AS column_name,
       CAST(id_deathreasonid AS TEXT) AS column_value,
       CASE WHEN length(id_deathreasonid) <> 36 THEN 'wrong length: ' || length(id_deathreasonid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_table.rowid AS rowid
FROM   animal_table, uuidpat
WHERE  id_deathreasonid IS NOT NULL AND id_deathreasonid NOT GLOB v4
UNION ALL
SELECT 'animal_table' AS table_name, 'fk' AS column_role, 'id_managementgroupid' AS column_name,
       CAST(id_managementgroupid AS TEXT) AS column_value,
       CASE WHEN length(id_managementgroupid) <> 36 THEN 'wrong length: ' || length(id_managementgroupid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_table.rowid AS rowid
FROM   animal_table, uuidpat
WHERE  id_managementgroupid IS NOT NULL AND id_managementgroupid NOT GLOB v4
UNION ALL
SELECT 'animal_table' AS table_name, 'fk' AS column_role, 'id_sexid' AS column_name,
       CAST(id_sexid AS TEXT) AS column_value,
       CASE WHEN length(id_sexid) <> 36 THEN 'wrong length: ' || length(id_sexid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_table.rowid AS rowid
FROM   animal_table, uuidpat
WHERE  id_sexid IS NOT NULL AND id_sexid NOT GLOB v4
UNION ALL
SELECT 'animal_table' AS table_name, 'fk' AS column_role, 'rear_type' AS column_name,
       CAST(rear_type AS TEXT) AS column_value,
       CASE WHEN length(rear_type) <> 36 THEN 'wrong length: ' || length(rear_type)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_table.rowid AS rowid
FROM   animal_table, uuidpat
WHERE  rear_type IS NOT NULL AND rear_type NOT GLOB v4
UNION ALL
SELECT 'animal_table' AS table_name, 'fk' AS column_role, 'sire_id' AS column_name,
       CAST(sire_id AS TEXT) AS column_value,
       CASE WHEN length(sire_id) <> 36 THEN 'wrong length: ' || length(sire_id)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_table.rowid AS rowid
FROM   animal_table, uuidpat
WHERE  sire_id IS NOT NULL AND sire_id NOT GLOB v4
UNION ALL
SELECT 'animal_table' AS table_name, 'fk' AS column_role, 'surrogate_dam_id' AS column_name,
       CAST(surrogate_dam_id AS TEXT) AS column_value,
       CASE WHEN length(surrogate_dam_id) <> 36 THEN 'wrong length: ' || length(surrogate_dam_id)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_table.rowid AS rowid
FROM   animal_table, uuidpat
WHERE  surrogate_dam_id IS NOT NULL AND surrogate_dam_id NOT GLOB v4
UNION ALL
SELECT 'animal_tissue_sample_taken_table' AS table_name, 'pk' AS column_role, 'id_animaltissuesampletakenid' AS column_name,
       CAST(id_animaltissuesampletakenid AS TEXT) AS column_value,
       CASE WHEN id_animaltissuesampletakenid IS NULL THEN 'null value'
            WHEN length(id_animaltissuesampletakenid) <> 36 THEN 'wrong length: ' || length(id_animaltissuesampletakenid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_tissue_sample_taken_table.rowid AS rowid
FROM   animal_tissue_sample_taken_table, uuidpat
WHERE  id_animaltissuesampletakenid IS NULL OR id_animaltissuesampletakenid NOT GLOB v4
UNION ALL
SELECT 'animal_tissue_sample_taken_table' AS table_name, 'fk' AS column_role, 'id_animalid' AS column_name,
       CAST(id_animalid AS TEXT) AS column_value,
       CASE WHEN length(id_animalid) <> 36 THEN 'wrong length: ' || length(id_animalid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_tissue_sample_taken_table.rowid AS rowid
FROM   animal_tissue_sample_taken_table, uuidpat
WHERE  id_animalid IS NOT NULL AND id_animalid NOT GLOB v4
UNION ALL
SELECT 'animal_tissue_sample_taken_table' AS table_name, 'fk' AS column_role, 'id_tissuesamplecontainertypeid' AS column_name,
       CAST(id_tissuesamplecontainertypeid AS TEXT) AS column_value,
       CASE WHEN length(id_tissuesamplecontainertypeid) <> 36 THEN 'wrong length: ' || length(id_tissuesamplecontainertypeid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_tissue_sample_taken_table.rowid AS rowid
FROM   animal_tissue_sample_taken_table, uuidpat
WHERE  id_tissuesamplecontainertypeid IS NOT NULL AND id_tissuesamplecontainertypeid NOT GLOB v4
UNION ALL
SELECT 'animal_tissue_sample_taken_table' AS table_name, 'fk' AS column_role, 'id_tissuesampletypeid' AS column_name,
       CAST(id_tissuesampletypeid AS TEXT) AS column_value,
       CASE WHEN length(id_tissuesampletypeid) <> 36 THEN 'wrong length: ' || length(id_tissuesampletypeid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_tissue_sample_taken_table.rowid AS rowid
FROM   animal_tissue_sample_taken_table, uuidpat
WHERE  id_tissuesampletypeid IS NOT NULL AND id_tissuesampletypeid NOT GLOB v4
UNION ALL
SELECT 'animal_tissue_test_request_table' AS table_name, 'pk' AS column_role, 'id_animaltissuetestrequestid' AS column_name,
       CAST(id_animaltissuetestrequestid AS TEXT) AS column_value,
       CASE WHEN id_animaltissuetestrequestid IS NULL THEN 'null value'
            WHEN length(id_animaltissuetestrequestid) <> 36 THEN 'wrong length: ' || length(id_animaltissuetestrequestid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_tissue_test_request_table.rowid AS rowid
FROM   animal_tissue_test_request_table, uuidpat
WHERE  id_animaltissuetestrequestid IS NULL OR id_animaltissuetestrequestid NOT GLOB v4
UNION ALL
SELECT 'animal_tissue_test_request_table' AS table_name, 'fk' AS column_role, 'id_animaltissuesampletakenid' AS column_name,
       CAST(id_animaltissuesampletakenid AS TEXT) AS column_value,
       CASE WHEN length(id_animaltissuesampletakenid) <> 36 THEN 'wrong length: ' || length(id_animaltissuesampletakenid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_tissue_test_request_table.rowid AS rowid
FROM   animal_tissue_test_request_table, uuidpat
WHERE  id_animaltissuesampletakenid IS NOT NULL AND id_animaltissuesampletakenid NOT GLOB v4
UNION ALL
SELECT 'animal_tissue_test_request_table' AS table_name, 'fk' AS column_role, 'id_companylaboratoryid' AS column_name,
       CAST(id_companylaboratoryid AS TEXT) AS column_value,
       CASE WHEN length(id_companylaboratoryid) <> 36 THEN 'wrong length: ' || length(id_companylaboratoryid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_tissue_test_request_table.rowid AS rowid
FROM   animal_tissue_test_request_table, uuidpat
WHERE  id_companylaboratoryid IS NOT NULL AND id_companylaboratoryid NOT GLOB v4
UNION ALL
SELECT 'animal_tissue_test_request_table' AS table_name, 'fk' AS column_role, 'id_tissuetestid' AS column_name,
       CAST(id_tissuetestid AS TEXT) AS column_value,
       CASE WHEN length(id_tissuetestid) <> 36 THEN 'wrong length: ' || length(id_tissuetestid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_tissue_test_request_table.rowid AS rowid
FROM   animal_tissue_test_request_table, uuidpat
WHERE  id_tissuetestid IS NOT NULL AND id_tissuetestid NOT GLOB v4
UNION ALL
SELECT 'animal_tissue_test_request_table' AS table_name, 'fk' AS column_role, 'id_tissue_test_results_id_animalexternalfileid' AS column_name,
       CAST(id_tissue_test_results_id_animalexternalfileid AS TEXT) AS column_value,
       CASE WHEN length(id_tissue_test_results_id_animalexternalfileid) <> 36 THEN 'wrong length: ' || length(id_tissue_test_results_id_animalexternalfileid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animal_tissue_test_request_table.rowid AS rowid
FROM   animal_tissue_test_request_table, uuidpat
WHERE  id_tissue_test_results_id_animalexternalfileid IS NOT NULL AND id_tissue_test_results_id_animalexternalfileid NOT GLOB v4
UNION ALL
SELECT 'animaltrakker_default_settings_table' AS table_name, 'pk' AS column_role, 'id_animaltrakkerdefaultsettingsid' AS column_name,
       CAST(id_animaltrakkerdefaultsettingsid AS TEXT) AS column_value,
       CASE WHEN id_animaltrakkerdefaultsettingsid IS NULL THEN 'null value'
            WHEN length(id_animaltrakkerdefaultsettingsid) <> 36 THEN 'wrong length: ' || length(id_animaltrakkerdefaultsettingsid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animaltrakker_default_settings_table.rowid AS rowid
FROM   animaltrakker_default_settings_table, uuidpat
WHERE  id_animaltrakkerdefaultsettingsid IS NULL OR id_animaltrakkerdefaultsettingsid NOT GLOB v4
UNION ALL
SELECT 'animaltrakker_default_settings_table' AS table_name, 'fk' AS column_role, 'bangs_tag_color_female' AS column_name,
       CAST(bangs_tag_color_female AS TEXT) AS column_value,
       CASE WHEN length(bangs_tag_color_female) <> 36 THEN 'wrong length: ' || length(bangs_tag_color_female)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animaltrakker_default_settings_table.rowid AS rowid
FROM   animaltrakker_default_settings_table, uuidpat
WHERE  bangs_tag_color_female IS NOT NULL AND bangs_tag_color_female NOT GLOB v4
UNION ALL
SELECT 'animaltrakker_default_settings_table' AS table_name, 'fk' AS column_role, 'bangs_tag_color_male' AS column_name,
       CAST(bangs_tag_color_male AS TEXT) AS column_value,
       CASE WHEN length(bangs_tag_color_male) <> 36 THEN 'wrong length: ' || length(bangs_tag_color_male)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animaltrakker_default_settings_table.rowid AS rowid
FROM   animaltrakker_default_settings_table, uuidpat
WHERE  bangs_tag_color_male IS NOT NULL AND bangs_tag_color_male NOT GLOB v4
UNION ALL
SELECT 'animaltrakker_default_settings_table' AS table_name, 'fk' AS column_role, 'bangs_tag_location' AS column_name,
       CAST(bangs_tag_location AS TEXT) AS column_value,
       CASE WHEN length(bangs_tag_location) <> 36 THEN 'wrong length: ' || length(bangs_tag_location)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animaltrakker_default_settings_table.rowid AS rowid
FROM   animaltrakker_default_settings_table, uuidpat
WHERE  bangs_tag_location IS NOT NULL AND bangs_tag_location NOT GLOB v4
UNION ALL
SELECT 'animaltrakker_default_settings_table' AS table_name, 'fk' AS column_role, 'birth_type' AS column_name,
       CAST(birth_type AS TEXT) AS column_value,
       CASE WHEN length(birth_type) <> 36 THEN 'wrong length: ' || length(birth_type)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animaltrakker_default_settings_table.rowid AS rowid
FROM   animaltrakker_default_settings_table, uuidpat
WHERE  birth_type IS NOT NULL AND birth_type NOT GLOB v4
UNION ALL
SELECT 'animaltrakker_default_settings_table' AS table_name, 'fk' AS column_role, 'birth_weight_id_unitsid' AS column_name,
       CAST(birth_weight_id_unitsid AS TEXT) AS column_value,
       CASE WHEN length(birth_weight_id_unitsid) <> 36 THEN 'wrong length: ' || length(birth_weight_id_unitsid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animaltrakker_default_settings_table.rowid AS rowid
FROM   animaltrakker_default_settings_table, uuidpat
WHERE  birth_weight_id_unitsid IS NOT NULL AND birth_weight_id_unitsid NOT GLOB v4
UNION ALL
SELECT 'animaltrakker_default_settings_table' AS table_name, 'fk' AS column_role, 'breeder_id_companyid' AS column_name,
       CAST(breeder_id_companyid AS TEXT) AS column_value,
       CASE WHEN length(breeder_id_companyid) <> 36 THEN 'wrong length: ' || length(breeder_id_companyid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animaltrakker_default_settings_table.rowid AS rowid
FROM   animaltrakker_default_settings_table, uuidpat
WHERE  breeder_id_companyid IS NOT NULL AND breeder_id_companyid NOT GLOB v4
UNION ALL
SELECT 'animaltrakker_default_settings_table' AS table_name, 'fk' AS column_role, 'breeder_id_contactid' AS column_name,
       CAST(breeder_id_contactid AS TEXT) AS column_value,
       CASE WHEN length(breeder_id_contactid) <> 36 THEN 'wrong length: ' || length(breeder_id_contactid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animaltrakker_default_settings_table.rowid AS rowid
FROM   animaltrakker_default_settings_table, uuidpat
WHERE  breeder_id_contactid IS NOT NULL AND breeder_id_contactid NOT GLOB v4
UNION ALL
SELECT 'animaltrakker_default_settings_table' AS table_name, 'fk' AS column_role, 'breeder_id_premiseid' AS column_name,
       CAST(breeder_id_premiseid AS TEXT) AS column_value,
       CASE WHEN length(breeder_id_premiseid) <> 36 THEN 'wrong length: ' || length(breeder_id_premiseid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animaltrakker_default_settings_table.rowid AS rowid
FROM   animaltrakker_default_settings_table, uuidpat
WHERE  breeder_id_premiseid IS NOT NULL AND breeder_id_premiseid NOT GLOB v4
UNION ALL
SELECT 'animaltrakker_default_settings_table' AS table_name, 'fk' AS column_role, 'eid_tag_color_female' AS column_name,
       CAST(eid_tag_color_female AS TEXT) AS column_value,
       CASE WHEN length(eid_tag_color_female) <> 36 THEN 'wrong length: ' || length(eid_tag_color_female)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animaltrakker_default_settings_table.rowid AS rowid
FROM   animaltrakker_default_settings_table, uuidpat
WHERE  eid_tag_color_female IS NOT NULL AND eid_tag_color_female NOT GLOB v4
UNION ALL
SELECT 'animaltrakker_default_settings_table' AS table_name, 'fk' AS column_role, 'eid_tag_color_male' AS column_name,
       CAST(eid_tag_color_male AS TEXT) AS column_value,
       CASE WHEN length(eid_tag_color_male) <> 36 THEN 'wrong length: ' || length(eid_tag_color_male)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animaltrakker_default_settings_table.rowid AS rowid
FROM   animaltrakker_default_settings_table, uuidpat
WHERE  eid_tag_color_male IS NOT NULL AND eid_tag_color_male NOT GLOB v4
UNION ALL
SELECT 'animaltrakker_default_settings_table' AS table_name, 'fk' AS column_role, 'eid_tag_location' AS column_name,
       CAST(eid_tag_location AS TEXT) AS column_value,
       CASE WHEN length(eid_tag_location) <> 36 THEN 'wrong length: ' || length(eid_tag_location)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animaltrakker_default_settings_table.rowid AS rowid
FROM   animaltrakker_default_settings_table, uuidpat
WHERE  eid_tag_location IS NOT NULL AND eid_tag_location NOT GLOB v4
UNION ALL
SELECT 'animaltrakker_default_settings_table' AS table_name, 'fk' AS column_role, 'farm_tag_color_female' AS column_name,
       CAST(farm_tag_color_female AS TEXT) AS column_value,
       CASE WHEN length(farm_tag_color_female) <> 36 THEN 'wrong length: ' || length(farm_tag_color_female)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animaltrakker_default_settings_table.rowid AS rowid
FROM   animaltrakker_default_settings_table, uuidpat
WHERE  farm_tag_color_female IS NOT NULL AND farm_tag_color_female NOT GLOB v4
UNION ALL
SELECT 'animaltrakker_default_settings_table' AS table_name, 'fk' AS column_role, 'farm_tag_color_male' AS column_name,
       CAST(farm_tag_color_male AS TEXT) AS column_value,
       CASE WHEN length(farm_tag_color_male) <> 36 THEN 'wrong length: ' || length(farm_tag_color_male)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animaltrakker_default_settings_table.rowid AS rowid
FROM   animaltrakker_default_settings_table, uuidpat
WHERE  farm_tag_color_male IS NOT NULL AND farm_tag_color_male NOT GLOB v4
UNION ALL
SELECT 'animaltrakker_default_settings_table' AS table_name, 'fk' AS column_role, 'farm_tag_location' AS column_name,
       CAST(farm_tag_location AS TEXT) AS column_value,
       CASE WHEN length(farm_tag_location) <> 36 THEN 'wrong length: ' || length(farm_tag_location)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animaltrakker_default_settings_table.rowid AS rowid
FROM   animaltrakker_default_settings_table, uuidpat
WHERE  farm_tag_location IS NOT NULL AND farm_tag_location NOT GLOB v4
UNION ALL
SELECT 'animaltrakker_default_settings_table' AS table_name, 'fk' AS column_role, 'fed_tag_color_female' AS column_name,
       CAST(fed_tag_color_female AS TEXT) AS column_value,
       CASE WHEN length(fed_tag_color_female) <> 36 THEN 'wrong length: ' || length(fed_tag_color_female)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animaltrakker_default_settings_table.rowid AS rowid
FROM   animaltrakker_default_settings_table, uuidpat
WHERE  fed_tag_color_female IS NOT NULL AND fed_tag_color_female NOT GLOB v4
UNION ALL
SELECT 'animaltrakker_default_settings_table' AS table_name, 'fk' AS column_role, 'fed_tag_color_male' AS column_name,
       CAST(fed_tag_color_male AS TEXT) AS column_value,
       CASE WHEN length(fed_tag_color_male) <> 36 THEN 'wrong length: ' || length(fed_tag_color_male)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animaltrakker_default_settings_table.rowid AS rowid
FROM   animaltrakker_default_settings_table, uuidpat
WHERE  fed_tag_color_male IS NOT NULL AND fed_tag_color_male NOT GLOB v4
UNION ALL
SELECT 'animaltrakker_default_settings_table' AS table_name, 'fk' AS column_role, 'fed_tag_location' AS column_name,
       CAST(fed_tag_location AS TEXT) AS column_value,
       CASE WHEN length(fed_tag_location) <> 36 THEN 'wrong length: ' || length(fed_tag_location)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animaltrakker_default_settings_table.rowid AS rowid
FROM   animaltrakker_default_settings_table, uuidpat
WHERE  fed_tag_location IS NOT NULL AND fed_tag_location NOT GLOB v4
UNION ALL
SELECT 'animaltrakker_default_settings_table' AS table_name, 'fk' AS column_role, 'freeze_brand_location' AS column_name,
       CAST(freeze_brand_location AS TEXT) AS column_value,
       CASE WHEN length(freeze_brand_location) <> 36 THEN 'wrong length: ' || length(freeze_brand_location)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animaltrakker_default_settings_table.rowid AS rowid
FROM   animaltrakker_default_settings_table, uuidpat
WHERE  freeze_brand_location IS NOT NULL AND freeze_brand_location NOT GLOB v4
UNION ALL
SELECT 'animaltrakker_default_settings_table' AS table_name, 'fk' AS column_role, 'id_breedid' AS column_name,
       CAST(id_breedid AS TEXT) AS column_value,
       CASE WHEN length(id_breedid) <> 36 THEN 'wrong length: ' || length(id_breedid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animaltrakker_default_settings_table.rowid AS rowid
FROM   animaltrakker_default_settings_table, uuidpat
WHERE  id_breedid IS NOT NULL AND id_breedid NOT GLOB v4
UNION ALL
SELECT 'animaltrakker_default_settings_table' AS table_name, 'fk' AS column_role, 'id_deathreasonid' AS column_name,
       CAST(id_deathreasonid AS TEXT) AS column_value,
       CASE WHEN length(id_deathreasonid) <> 36 THEN 'wrong length: ' || length(id_deathreasonid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animaltrakker_default_settings_table.rowid AS rowid
FROM   animaltrakker_default_settings_table, uuidpat
WHERE  id_deathreasonid IS NOT NULL AND id_deathreasonid NOT GLOB v4
UNION ALL
SELECT 'animaltrakker_default_settings_table' AS table_name, 'fk' AS column_role, 'id_flockprefixid' AS column_name,
       CAST(id_flockprefixid AS TEXT) AS column_value,
       CASE WHEN length(id_flockprefixid) <> 36 THEN 'wrong length: ' || length(id_flockprefixid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animaltrakker_default_settings_table.rowid AS rowid
FROM   animaltrakker_default_settings_table, uuidpat
WHERE  id_flockprefixid IS NOT NULL AND id_flockprefixid NOT GLOB v4
UNION ALL
SELECT 'animaltrakker_default_settings_table' AS table_name, 'fk' AS column_role, 'id_idremovereasonid' AS column_name,
       CAST(id_idremovereasonid AS TEXT) AS column_value,
       CASE WHEN length(id_idremovereasonid) <> 36 THEN 'wrong length: ' || length(id_idremovereasonid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animaltrakker_default_settings_table.rowid AS rowid
FROM   animaltrakker_default_settings_table, uuidpat
WHERE  id_idremovereasonid IS NOT NULL AND id_idremovereasonid NOT GLOB v4
UNION ALL
SELECT 'animaltrakker_default_settings_table' AS table_name, 'fk' AS column_role, 'id_idtypeid_primary' AS column_name,
       CAST(id_idtypeid_primary AS TEXT) AS column_value,
       CASE WHEN length(id_idtypeid_primary) <> 36 THEN 'wrong length: ' || length(id_idtypeid_primary)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animaltrakker_default_settings_table.rowid AS rowid
FROM   animaltrakker_default_settings_table, uuidpat
WHERE  id_idtypeid_primary IS NOT NULL AND id_idtypeid_primary NOT GLOB v4
UNION ALL
SELECT 'animaltrakker_default_settings_table' AS table_name, 'fk' AS column_role, 'id_idtypeid_secondary' AS column_name,
       CAST(id_idtypeid_secondary AS TEXT) AS column_value,
       CASE WHEN length(id_idtypeid_secondary) <> 36 THEN 'wrong length: ' || length(id_idtypeid_secondary)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animaltrakker_default_settings_table.rowid AS rowid
FROM   animaltrakker_default_settings_table, uuidpat
WHERE  id_idtypeid_secondary IS NOT NULL AND id_idtypeid_secondary NOT GLOB v4
UNION ALL
SELECT 'animaltrakker_default_settings_table' AS table_name, 'fk' AS column_role, 'id_idtypeid_tertiary' AS column_name,
       CAST(id_idtypeid_tertiary AS TEXT) AS column_value,
       CASE WHEN length(id_idtypeid_tertiary) <> 36 THEN 'wrong length: ' || length(id_idtypeid_tertiary)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animaltrakker_default_settings_table.rowid AS rowid
FROM   animaltrakker_default_settings_table, uuidpat
WHERE  id_idtypeid_tertiary IS NOT NULL AND id_idtypeid_tertiary NOT GLOB v4
UNION ALL
SELECT 'animaltrakker_default_settings_table' AS table_name, 'fk' AS column_role, 'id_registry_id_companyid' AS column_name,
       CAST(id_registry_id_companyid AS TEXT) AS column_value,
       CASE WHEN length(id_registry_id_companyid) <> 36 THEN 'wrong length: ' || length(id_registry_id_companyid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animaltrakker_default_settings_table.rowid AS rowid
FROM   animaltrakker_default_settings_table, uuidpat
WHERE  id_registry_id_companyid IS NOT NULL AND id_registry_id_companyid NOT GLOB v4
UNION ALL
SELECT 'animaltrakker_default_settings_table' AS table_name, 'fk' AS column_role, 'id_sexid' AS column_name,
       CAST(id_sexid AS TEXT) AS column_value,
       CASE WHEN length(id_sexid) <> 36 THEN 'wrong length: ' || length(id_sexid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animaltrakker_default_settings_table.rowid AS rowid
FROM   animaltrakker_default_settings_table, uuidpat
WHERE  id_sexid IS NOT NULL AND id_sexid NOT GLOB v4
UNION ALL
SELECT 'animaltrakker_default_settings_table' AS table_name, 'fk' AS column_role, 'id_tissuesamplecontainertypeid' AS column_name,
       CAST(id_tissuesamplecontainertypeid AS TEXT) AS column_value,
       CASE WHEN length(id_tissuesamplecontainertypeid) <> 36 THEN 'wrong length: ' || length(id_tissuesamplecontainertypeid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animaltrakker_default_settings_table.rowid AS rowid
FROM   animaltrakker_default_settings_table, uuidpat
WHERE  id_tissuesamplecontainertypeid IS NOT NULL AND id_tissuesamplecontainertypeid NOT GLOB v4
UNION ALL
SELECT 'animaltrakker_default_settings_table' AS table_name, 'fk' AS column_role, 'id_tissuesampletypeid' AS column_name,
       CAST(id_tissuesampletypeid AS TEXT) AS column_value,
       CASE WHEN length(id_tissuesampletypeid) <> 36 THEN 'wrong length: ' || length(id_tissuesampletypeid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animaltrakker_default_settings_table.rowid AS rowid
FROM   animaltrakker_default_settings_table, uuidpat
WHERE  id_tissuesampletypeid IS NOT NULL AND id_tissuesampletypeid NOT GLOB v4
UNION ALL
SELECT 'animaltrakker_default_settings_table' AS table_name, 'fk' AS column_role, 'id_tissuetestid' AS column_name,
       CAST(id_tissuetestid AS TEXT) AS column_value,
       CASE WHEN length(id_tissuetestid) <> 36 THEN 'wrong length: ' || length(id_tissuetestid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animaltrakker_default_settings_table.rowid AS rowid
FROM   animaltrakker_default_settings_table, uuidpat
WHERE  id_tissuetestid IS NOT NULL AND id_tissuetestid NOT GLOB v4
UNION ALL
SELECT 'animaltrakker_default_settings_table' AS table_name, 'fk' AS column_role, 'id_transferreasonid' AS column_name,
       CAST(id_transferreasonid AS TEXT) AS column_value,
       CASE WHEN length(id_transferreasonid) <> 36 THEN 'wrong length: ' || length(id_transferreasonid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animaltrakker_default_settings_table.rowid AS rowid
FROM   animaltrakker_default_settings_table, uuidpat
WHERE  id_transferreasonid IS NOT NULL AND id_transferreasonid NOT GLOB v4
UNION ALL
SELECT 'animaltrakker_default_settings_table' AS table_name, 'fk' AS column_role, 'lab_id_companyid' AS column_name,
       CAST(lab_id_companyid AS TEXT) AS column_value,
       CASE WHEN length(lab_id_companyid) <> 36 THEN 'wrong length: ' || length(lab_id_companyid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animaltrakker_default_settings_table.rowid AS rowid
FROM   animaltrakker_default_settings_table, uuidpat
WHERE  lab_id_companyid IS NOT NULL AND lab_id_companyid NOT GLOB v4
UNION ALL
SELECT 'animaltrakker_default_settings_table' AS table_name, 'fk' AS column_role, 'lab_id_premiseid' AS column_name,
       CAST(lab_id_premiseid AS TEXT) AS column_value,
       CASE WHEN length(lab_id_premiseid) <> 36 THEN 'wrong length: ' || length(lab_id_premiseid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animaltrakker_default_settings_table.rowid AS rowid
FROM   animaltrakker_default_settings_table, uuidpat
WHERE  lab_id_premiseid IS NOT NULL AND lab_id_premiseid NOT GLOB v4
UNION ALL
SELECT 'animaltrakker_default_settings_table' AS table_name, 'fk' AS column_role, 'nues_tag_color_female' AS column_name,
       CAST(nues_tag_color_female AS TEXT) AS column_value,
       CASE WHEN length(nues_tag_color_female) <> 36 THEN 'wrong length: ' || length(nues_tag_color_female)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animaltrakker_default_settings_table.rowid AS rowid
FROM   animaltrakker_default_settings_table, uuidpat
WHERE  nues_tag_color_female IS NOT NULL AND nues_tag_color_female NOT GLOB v4
UNION ALL
SELECT 'animaltrakker_default_settings_table' AS table_name, 'fk' AS column_role, 'nues_tag_color_male' AS column_name,
       CAST(nues_tag_color_male AS TEXT) AS column_value,
       CASE WHEN length(nues_tag_color_male) <> 36 THEN 'wrong length: ' || length(nues_tag_color_male)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animaltrakker_default_settings_table.rowid AS rowid
FROM   animaltrakker_default_settings_table, uuidpat
WHERE  nues_tag_color_male IS NOT NULL AND nues_tag_color_male NOT GLOB v4
UNION ALL
SELECT 'animaltrakker_default_settings_table' AS table_name, 'fk' AS column_role, 'nues_tag_location' AS column_name,
       CAST(nues_tag_location AS TEXT) AS column_value,
       CASE WHEN length(nues_tag_location) <> 36 THEN 'wrong length: ' || length(nues_tag_location)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animaltrakker_default_settings_table.rowid AS rowid
FROM   animaltrakker_default_settings_table, uuidpat
WHERE  nues_tag_location IS NOT NULL AND nues_tag_location NOT GLOB v4
UNION ALL
SELECT 'animaltrakker_default_settings_table' AS table_name, 'fk' AS column_role, 'owner_id_companyid' AS column_name,
       CAST(owner_id_companyid AS TEXT) AS column_value,
       CASE WHEN length(owner_id_companyid) <> 36 THEN 'wrong length: ' || length(owner_id_companyid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animaltrakker_default_settings_table.rowid AS rowid
FROM   animaltrakker_default_settings_table, uuidpat
WHERE  owner_id_companyid IS NOT NULL AND owner_id_companyid NOT GLOB v4
UNION ALL
SELECT 'animaltrakker_default_settings_table' AS table_name, 'fk' AS column_role, 'owner_id_contactid' AS column_name,
       CAST(owner_id_contactid AS TEXT) AS column_value,
       CASE WHEN length(owner_id_contactid) <> 36 THEN 'wrong length: ' || length(owner_id_contactid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animaltrakker_default_settings_table.rowid AS rowid
FROM   animaltrakker_default_settings_table, uuidpat
WHERE  owner_id_contactid IS NOT NULL AND owner_id_contactid NOT GLOB v4
UNION ALL
SELECT 'animaltrakker_default_settings_table' AS table_name, 'fk' AS column_role, 'owner_id_premiseid' AS column_name,
       CAST(owner_id_premiseid AS TEXT) AS column_value,
       CASE WHEN length(owner_id_premiseid) <> 36 THEN 'wrong length: ' || length(owner_id_premiseid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animaltrakker_default_settings_table.rowid AS rowid
FROM   animaltrakker_default_settings_table, uuidpat
WHERE  owner_id_premiseid IS NOT NULL AND owner_id_premiseid NOT GLOB v4
UNION ALL
SELECT 'animaltrakker_default_settings_table' AS table_name, 'fk' AS column_role, 'paint_mark_color' AS column_name,
       CAST(paint_mark_color AS TEXT) AS column_value,
       CASE WHEN length(paint_mark_color) <> 36 THEN 'wrong length: ' || length(paint_mark_color)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animaltrakker_default_settings_table.rowid AS rowid
FROM   animaltrakker_default_settings_table, uuidpat
WHERE  paint_mark_color IS NOT NULL AND paint_mark_color NOT GLOB v4
UNION ALL
SELECT 'animaltrakker_default_settings_table' AS table_name, 'fk' AS column_role, 'paint_mark_location' AS column_name,
       CAST(paint_mark_location AS TEXT) AS column_value,
       CASE WHEN length(paint_mark_location) <> 36 THEN 'wrong length: ' || length(paint_mark_location)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animaltrakker_default_settings_table.rowid AS rowid
FROM   animaltrakker_default_settings_table, uuidpat
WHERE  paint_mark_location IS NOT NULL AND paint_mark_location NOT GLOB v4
UNION ALL
SELECT 'animaltrakker_default_settings_table' AS table_name, 'fk' AS column_role, 'rear_type' AS column_name,
       CAST(rear_type AS TEXT) AS column_value,
       CASE WHEN length(rear_type) <> 36 THEN 'wrong length: ' || length(rear_type)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animaltrakker_default_settings_table.rowid AS rowid
FROM   animaltrakker_default_settings_table, uuidpat
WHERE  rear_type IS NOT NULL AND rear_type NOT GLOB v4
UNION ALL
SELECT 'animaltrakker_default_settings_table' AS table_name, 'fk' AS column_role, 'registry_id_premiseid' AS column_name,
       CAST(registry_id_premiseid AS TEXT) AS column_value,
       CASE WHEN length(registry_id_premiseid) <> 36 THEN 'wrong length: ' || length(registry_id_premiseid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animaltrakker_default_settings_table.rowid AS rowid
FROM   animaltrakker_default_settings_table, uuidpat
WHERE  registry_id_premiseid IS NOT NULL AND registry_id_premiseid NOT GLOB v4
UNION ALL
SELECT 'animaltrakker_default_settings_table' AS table_name, 'fk' AS column_role, 'sale_order_tag_color_female' AS column_name,
       CAST(sale_order_tag_color_female AS TEXT) AS column_value,
       CASE WHEN length(sale_order_tag_color_female) <> 36 THEN 'wrong length: ' || length(sale_order_tag_color_female)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animaltrakker_default_settings_table.rowid AS rowid
FROM   animaltrakker_default_settings_table, uuidpat
WHERE  sale_order_tag_color_female IS NOT NULL AND sale_order_tag_color_female NOT GLOB v4
UNION ALL
SELECT 'animaltrakker_default_settings_table' AS table_name, 'fk' AS column_role, 'sale_order_tag_color_male' AS column_name,
       CAST(sale_order_tag_color_male AS TEXT) AS column_value,
       CASE WHEN length(sale_order_tag_color_male) <> 36 THEN 'wrong length: ' || length(sale_order_tag_color_male)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animaltrakker_default_settings_table.rowid AS rowid
FROM   animaltrakker_default_settings_table, uuidpat
WHERE  sale_order_tag_color_male IS NOT NULL AND sale_order_tag_color_male NOT GLOB v4
UNION ALL
SELECT 'animaltrakker_default_settings_table' AS table_name, 'fk' AS column_role, 'sale_order_tag_location' AS column_name,
       CAST(sale_order_tag_location AS TEXT) AS column_value,
       CASE WHEN length(sale_order_tag_location) <> 36 THEN 'wrong length: ' || length(sale_order_tag_location)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animaltrakker_default_settings_table.rowid AS rowid
FROM   animaltrakker_default_settings_table, uuidpat
WHERE  sale_order_tag_location IS NOT NULL AND sale_order_tag_location NOT GLOB v4
UNION ALL
SELECT 'animaltrakker_default_settings_table' AS table_name, 'fk' AS column_role, 'sale_price_id_unitsid' AS column_name,
       CAST(sale_price_id_unitsid AS TEXT) AS column_value,
       CASE WHEN length(sale_price_id_unitsid) <> 36 THEN 'wrong length: ' || length(sale_price_id_unitsid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animaltrakker_default_settings_table.rowid AS rowid
FROM   animaltrakker_default_settings_table, uuidpat
WHERE  sale_price_id_unitsid IS NOT NULL AND sale_price_id_unitsid NOT GLOB v4
UNION ALL
SELECT 'animaltrakker_default_settings_table' AS table_name, 'fk' AS column_role, 'tattoo_color' AS column_name,
       CAST(tattoo_color AS TEXT) AS column_value,
       CASE WHEN length(tattoo_color) <> 36 THEN 'wrong length: ' || length(tattoo_color)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animaltrakker_default_settings_table.rowid AS rowid
FROM   animaltrakker_default_settings_table, uuidpat
WHERE  tattoo_color IS NOT NULL AND tattoo_color NOT GLOB v4
UNION ALL
SELECT 'animaltrakker_default_settings_table' AS table_name, 'fk' AS column_role, 'tattoo_location' AS column_name,
       CAST(tattoo_location AS TEXT) AS column_value,
       CASE WHEN length(tattoo_location) <> 36 THEN 'wrong length: ' || length(tattoo_location)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animaltrakker_default_settings_table.rowid AS rowid
FROM   animaltrakker_default_settings_table, uuidpat
WHERE  tattoo_location IS NOT NULL AND tattoo_location NOT GLOB v4
UNION ALL
SELECT 'animaltrakker_default_settings_table' AS table_name, 'fk' AS column_role, 'trich_tag_color_female' AS column_name,
       CAST(trich_tag_color_female AS TEXT) AS column_value,
       CASE WHEN length(trich_tag_color_female) <> 36 THEN 'wrong length: ' || length(trich_tag_color_female)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animaltrakker_default_settings_table.rowid AS rowid
FROM   animaltrakker_default_settings_table, uuidpat
WHERE  trich_tag_color_female IS NOT NULL AND trich_tag_color_female NOT GLOB v4
UNION ALL
SELECT 'animaltrakker_default_settings_table' AS table_name, 'fk' AS column_role, 'trich_tag_color_male' AS column_name,
       CAST(trich_tag_color_male AS TEXT) AS column_value,
       CASE WHEN length(trich_tag_color_male) <> 36 THEN 'wrong length: ' || length(trich_tag_color_male)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animaltrakker_default_settings_table.rowid AS rowid
FROM   animaltrakker_default_settings_table, uuidpat
WHERE  trich_tag_color_male IS NOT NULL AND trich_tag_color_male NOT GLOB v4
UNION ALL
SELECT 'animaltrakker_default_settings_table' AS table_name, 'fk' AS column_role, 'trich_tag_location' AS column_name,
       CAST(trich_tag_location AS TEXT) AS column_value,
       CASE WHEN length(trich_tag_location) <> 36 THEN 'wrong length: ' || length(trich_tag_location)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animaltrakker_default_settings_table.rowid AS rowid
FROM   animaltrakker_default_settings_table, uuidpat
WHERE  trich_tag_location IS NOT NULL AND trich_tag_location NOT GLOB v4
UNION ALL
SELECT 'animaltrakker_default_settings_table' AS table_name, 'fk' AS column_role, 'vet_id_contactid' AS column_name,
       CAST(vet_id_contactid AS TEXT) AS column_value,
       CASE WHEN length(vet_id_contactid) <> 36 THEN 'wrong length: ' || length(vet_id_contactid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animaltrakker_default_settings_table.rowid AS rowid
FROM   animaltrakker_default_settings_table, uuidpat
WHERE  vet_id_contactid IS NOT NULL AND vet_id_contactid NOT GLOB v4
UNION ALL
SELECT 'animaltrakker_default_settings_table' AS table_name, 'fk' AS column_role, 'vet_id_premiseid' AS column_name,
       CAST(vet_id_premiseid AS TEXT) AS column_value,
       CASE WHEN length(vet_id_premiseid) <> 36 THEN 'wrong length: ' || length(vet_id_premiseid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animaltrakker_default_settings_table.rowid AS rowid
FROM   animaltrakker_default_settings_table, uuidpat
WHERE  vet_id_premiseid IS NOT NULL AND vet_id_premiseid NOT GLOB v4
UNION ALL
SELECT 'animaltrakker_default_settings_table' AS table_name, 'fk' AS column_role, 'weight_id_unitsid' AS column_name,
       CAST(weight_id_unitsid AS TEXT) AS column_value,
       CASE WHEN length(weight_id_unitsid) <> 36 THEN 'wrong length: ' || length(weight_id_unitsid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animaltrakker_default_settings_table.rowid AS rowid
FROM   animaltrakker_default_settings_table, uuidpat
WHERE  weight_id_unitsid IS NOT NULL AND weight_id_unitsid NOT GLOB v4
UNION ALL
SELECT 'animaltrakker_metadata_table' AS table_name, 'pk' AS column_role, 'id_animaltrakkermetadataid' AS column_name,
       CAST(id_animaltrakkermetadataid AS TEXT) AS column_value,
       CASE WHEN id_animaltrakkermetadataid IS NULL THEN 'null value'
            WHEN length(id_animaltrakkermetadataid) <> 36 THEN 'wrong length: ' || length(id_animaltrakkermetadataid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       animaltrakker_metadata_table.rowid AS rowid
FROM   animaltrakker_metadata_table, uuidpat
WHERE  id_animaltrakkermetadataid IS NULL OR id_animaltrakkermetadataid NOT GLOB v4
UNION ALL
SELECT 'birth_type_table' AS table_name, 'pk' AS column_role, 'id_birthtypeid' AS column_name,
       CAST(id_birthtypeid AS TEXT) AS column_value,
       CASE WHEN id_birthtypeid IS NULL THEN 'null value'
            WHEN length(id_birthtypeid) <> 36 THEN 'wrong length: ' || length(id_birthtypeid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       birth_type_table.rowid AS rowid
FROM   birth_type_table, uuidpat
WHERE  id_birthtypeid IS NULL OR id_birthtypeid NOT GLOB v4
UNION ALL
SELECT 'breed_table' AS table_name, 'pk' AS column_role, 'id_breedid' AS column_name,
       CAST(id_breedid AS TEXT) AS column_value,
       CASE WHEN id_breedid IS NULL THEN 'null value'
            WHEN length(id_breedid) <> 36 THEN 'wrong length: ' || length(id_breedid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       breed_table.rowid AS rowid
FROM   breed_table, uuidpat
WHERE  id_breedid IS NULL OR id_breedid NOT GLOB v4
UNION ALL
SELECT 'cluster_calculation_type_table' AS table_name, 'pk' AS column_role, 'id_clustercalculationtypeid' AS column_name,
       CAST(id_clustercalculationtypeid AS TEXT) AS column_value,
       CASE WHEN id_clustercalculationtypeid IS NULL THEN 'null value'
            WHEN length(id_clustercalculationtypeid) <> 36 THEN 'wrong length: ' || length(id_clustercalculationtypeid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       cluster_calculation_type_table.rowid AS rowid
FROM   cluster_calculation_type_table, uuidpat
WHERE  id_clustercalculationtypeid IS NULL OR id_clustercalculationtypeid NOT GLOB v4
UNION ALL
SELECT 'cluster_evaluation_table' AS table_name, 'pk' AS column_role, 'id_clusterevaluationid' AS column_name,
       CAST(id_clusterevaluationid AS TEXT) AS column_value,
       CASE WHEN id_clusterevaluationid IS NULL THEN 'null value'
            WHEN length(id_clusterevaluationid) <> 36 THEN 'wrong length: ' || length(id_clusterevaluationid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       cluster_evaluation_table.rowid AS rowid
FROM   cluster_evaluation_table, uuidpat
WHERE  id_clusterevaluationid IS NULL OR id_clusterevaluationid NOT GLOB v4
UNION ALL
SELECT 'cluster_evaluation_table' AS table_name, 'fk' AS column_role, 'cluster_calculation_id_companyid' AS column_name,
       CAST(cluster_calculation_id_companyid AS TEXT) AS column_value,
       CASE WHEN length(cluster_calculation_id_companyid) <> 36 THEN 'wrong length: ' || length(cluster_calculation_id_companyid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       cluster_evaluation_table.rowid AS rowid
FROM   cluster_evaluation_table, uuidpat
WHERE  cluster_calculation_id_companyid IS NOT NULL AND cluster_calculation_id_companyid NOT GLOB v4
UNION ALL
SELECT 'cluster_evaluation_table' AS table_name, 'fk' AS column_role, 'cluster_calculation_id_contactid' AS column_name,
       CAST(cluster_calculation_id_contactid AS TEXT) AS column_value,
       CASE WHEN length(cluster_calculation_id_contactid) <> 36 THEN 'wrong length: ' || length(cluster_calculation_id_contactid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       cluster_evaluation_table.rowid AS rowid
FROM   cluster_evaluation_table, uuidpat
WHERE  cluster_calculation_id_contactid IS NOT NULL AND cluster_calculation_id_contactid NOT GLOB v4
UNION ALL
SELECT 'cluster_evaluation_table' AS table_name, 'fk' AS column_role, 'id_clustercalculationtypeid' AS column_name,
       CAST(id_clustercalculationtypeid AS TEXT) AS column_value,
       CASE WHEN length(id_clustercalculationtypeid) <> 36 THEN 'wrong length: ' || length(id_clustercalculationtypeid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       cluster_evaluation_table.rowid AS rowid
FROM   cluster_evaluation_table, uuidpat
WHERE  id_clustercalculationtypeid IS NOT NULL AND id_clustercalculationtypeid NOT GLOB v4
UNION ALL
SELECT 'cluster_name_table' AS table_name, 'pk' AS column_role, 'id_clusternameid' AS column_name,
       CAST(id_clusternameid AS TEXT) AS column_value,
       CASE WHEN id_clusternameid IS NULL THEN 'null value'
            WHEN length(id_clusternameid) <> 36 THEN 'wrong length: ' || length(id_clusternameid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       cluster_name_table.rowid AS rowid
FROM   cluster_name_table, uuidpat
WHERE  id_clusternameid IS NULL OR id_clusternameid NOT GLOB v4
UNION ALL
SELECT 'cluster_name_table' AS table_name, 'fk' AS column_role, 'id_clusterevaluationid' AS column_name,
       CAST(id_clusterevaluationid AS TEXT) AS column_value,
       CASE WHEN length(id_clusterevaluationid) <> 36 THEN 'wrong length: ' || length(id_clusterevaluationid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       cluster_name_table.rowid AS rowid
FROM   cluster_name_table, uuidpat
WHERE  id_clusterevaluationid IS NOT NULL AND id_clusterevaluationid NOT GLOB v4
UNION ALL
SELECT 'company_email_table' AS table_name, 'pk' AS column_role, 'id_companyemailid' AS column_name,
       CAST(id_companyemailid AS TEXT) AS column_value,
       CASE WHEN id_companyemailid IS NULL THEN 'null value'
            WHEN length(id_companyemailid) <> 36 THEN 'wrong length: ' || length(id_companyemailid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       company_email_table.rowid AS rowid
FROM   company_email_table, uuidpat
WHERE  id_companyemailid IS NULL OR id_companyemailid NOT GLOB v4
UNION ALL
SELECT 'company_email_table' AS table_name, 'fk' AS column_role, 'id_companyid' AS column_name,
       CAST(id_companyid AS TEXT) AS column_value,
       CASE WHEN length(id_companyid) <> 36 THEN 'wrong length: ' || length(id_companyid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       company_email_table.rowid AS rowid
FROM   company_email_table, uuidpat
WHERE  id_companyid IS NOT NULL AND id_companyid NOT GLOB v4
UNION ALL
SELECT 'company_email_table' AS table_name, 'fk' AS column_role, 'id_emailtypeid' AS column_name,
       CAST(id_emailtypeid AS TEXT) AS column_value,
       CASE WHEN length(id_emailtypeid) <> 36 THEN 'wrong length: ' || length(id_emailtypeid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       company_email_table.rowid AS rowid
FROM   company_email_table, uuidpat
WHERE  id_emailtypeid IS NOT NULL AND id_emailtypeid NOT GLOB v4
UNION ALL
SELECT 'company_laboratory_table' AS table_name, 'pk' AS column_role, 'id_companylaboratoryid' AS column_name,
       CAST(id_companylaboratoryid AS TEXT) AS column_value,
       CASE WHEN id_companylaboratoryid IS NULL THEN 'null value'
            WHEN length(id_companylaboratoryid) <> 36 THEN 'wrong length: ' || length(id_companylaboratoryid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       company_laboratory_table.rowid AS rowid
FROM   company_laboratory_table, uuidpat
WHERE  id_companylaboratoryid IS NULL OR id_companylaboratoryid NOT GLOB v4
UNION ALL
SELECT 'company_laboratory_table' AS table_name, 'fk' AS column_role, 'id_companyid' AS column_name,
       CAST(id_companyid AS TEXT) AS column_value,
       CASE WHEN length(id_companyid) <> 36 THEN 'wrong length: ' || length(id_companyid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       company_laboratory_table.rowid AS rowid
FROM   company_laboratory_table, uuidpat
WHERE  id_companyid IS NOT NULL AND id_companyid NOT GLOB v4
UNION ALL
SELECT 'company_note_table' AS table_name, 'pk' AS column_role, 'id_companynoteid' AS column_name,
       CAST(id_companynoteid AS TEXT) AS column_value,
       CASE WHEN id_companynoteid IS NULL THEN 'null value'
            WHEN length(id_companynoteid) <> 36 THEN 'wrong length: ' || length(id_companynoteid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       company_note_table.rowid AS rowid
FROM   company_note_table, uuidpat
WHERE  id_companynoteid IS NULL OR id_companynoteid NOT GLOB v4
UNION ALL
SELECT 'company_note_table' AS table_name, 'fk' AS column_role, 'id_companyid' AS column_name,
       CAST(id_companyid AS TEXT) AS column_value,
       CASE WHEN length(id_companyid) <> 36 THEN 'wrong length: ' || length(id_companyid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       company_note_table.rowid AS rowid
FROM   company_note_table, uuidpat
WHERE  id_companyid IS NOT NULL AND id_companyid NOT GLOB v4
UNION ALL
SELECT 'company_phone_table' AS table_name, 'pk' AS column_role, 'id_companyphoneid' AS column_name,
       CAST(id_companyphoneid AS TEXT) AS column_value,
       CASE WHEN id_companyphoneid IS NULL THEN 'null value'
            WHEN length(id_companyphoneid) <> 36 THEN 'wrong length: ' || length(id_companyphoneid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       company_phone_table.rowid AS rowid
FROM   company_phone_table, uuidpat
WHERE  id_companyphoneid IS NULL OR id_companyphoneid NOT GLOB v4
UNION ALL
SELECT 'company_phone_table' AS table_name, 'fk' AS column_role, 'id_companyid' AS column_name,
       CAST(id_companyid AS TEXT) AS column_value,
       CASE WHEN length(id_companyid) <> 36 THEN 'wrong length: ' || length(id_companyid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       company_phone_table.rowid AS rowid
FROM   company_phone_table, uuidpat
WHERE  id_companyid IS NOT NULL AND id_companyid NOT GLOB v4
UNION ALL
SELECT 'company_phone_table' AS table_name, 'fk' AS column_role, 'id_phonetypeid' AS column_name,
       CAST(id_phonetypeid AS TEXT) AS column_value,
       CASE WHEN length(id_phonetypeid) <> 36 THEN 'wrong length: ' || length(id_phonetypeid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       company_phone_table.rowid AS rowid
FROM   company_phone_table, uuidpat
WHERE  id_phonetypeid IS NOT NULL AND id_phonetypeid NOT GLOB v4
UNION ALL
SELECT 'company_premise_table' AS table_name, 'pk' AS column_role, 'id_companypremiseid' AS column_name,
       CAST(id_companypremiseid AS TEXT) AS column_value,
       CASE WHEN id_companypremiseid IS NULL THEN 'null value'
            WHEN length(id_companypremiseid) <> 36 THEN 'wrong length: ' || length(id_companypremiseid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       company_premise_table.rowid AS rowid
FROM   company_premise_table, uuidpat
WHERE  id_companypremiseid IS NULL OR id_companypremiseid NOT GLOB v4
UNION ALL
SELECT 'company_premise_table' AS table_name, 'fk' AS column_role, 'id_companyid' AS column_name,
       CAST(id_companyid AS TEXT) AS column_value,
       CASE WHEN length(id_companyid) <> 36 THEN 'wrong length: ' || length(id_companyid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       company_premise_table.rowid AS rowid
FROM   company_premise_table, uuidpat
WHERE  id_companyid IS NOT NULL AND id_companyid NOT GLOB v4
UNION ALL
SELECT 'company_premise_table' AS table_name, 'fk' AS column_role, 'id_premiseid' AS column_name,
       CAST(id_premiseid AS TEXT) AS column_value,
       CASE WHEN length(id_premiseid) <> 36 THEN 'wrong length: ' || length(id_premiseid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       company_premise_table.rowid AS rowid
FROM   company_premise_table, uuidpat
WHERE  id_premiseid IS NOT NULL AND id_premiseid NOT GLOB v4
UNION ALL
SELECT 'company_table' AS table_name, 'pk' AS column_role, 'id_companyid' AS column_name,
       CAST(id_companyid AS TEXT) AS column_value,
       CASE WHEN id_companyid IS NULL THEN 'null value'
            WHEN length(id_companyid) <> 36 THEN 'wrong length: ' || length(id_companyid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       company_table.rowid AS rowid
FROM   company_table, uuidpat
WHERE  id_companyid IS NULL OR id_companyid NOT GLOB v4
UNION ALL
SELECT 'company_website_table' AS table_name, 'pk' AS column_role, 'id_companywebsiteid' AS column_name,
       CAST(id_companywebsiteid AS TEXT) AS column_value,
       CASE WHEN id_companywebsiteid IS NULL THEN 'null value'
            WHEN length(id_companywebsiteid) <> 36 THEN 'wrong length: ' || length(id_companywebsiteid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       company_website_table.rowid AS rowid
FROM   company_website_table, uuidpat
WHERE  id_companywebsiteid IS NULL OR id_companywebsiteid NOT GLOB v4
UNION ALL
SELECT 'company_website_table' AS table_name, 'fk' AS column_role, 'id_companyid' AS column_name,
       CAST(id_companyid AS TEXT) AS column_value,
       CASE WHEN length(id_companyid) <> 36 THEN 'wrong length: ' || length(id_companyid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       company_website_table.rowid AS rowid
FROM   company_website_table, uuidpat
WHERE  id_companyid IS NOT NULL AND id_companyid NOT GLOB v4
UNION ALL
SELECT 'contact_company_table' AS table_name, 'pk' AS column_role, 'id_contactcompanyid' AS column_name,
       CAST(id_contactcompanyid AS TEXT) AS column_value,
       CASE WHEN id_contactcompanyid IS NULL THEN 'null value'
            WHEN length(id_contactcompanyid) <> 36 THEN 'wrong length: ' || length(id_contactcompanyid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       contact_company_table.rowid AS rowid
FROM   contact_company_table, uuidpat
WHERE  id_contactcompanyid IS NULL OR id_contactcompanyid NOT GLOB v4
UNION ALL
SELECT 'contact_company_table' AS table_name, 'fk' AS column_role, 'id_companyid' AS column_name,
       CAST(id_companyid AS TEXT) AS column_value,
       CASE WHEN length(id_companyid) <> 36 THEN 'wrong length: ' || length(id_companyid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       contact_company_table.rowid AS rowid
FROM   contact_company_table, uuidpat
WHERE  id_companyid IS NOT NULL AND id_companyid NOT GLOB v4
UNION ALL
SELECT 'contact_company_table' AS table_name, 'fk' AS column_role, 'id_contactid' AS column_name,
       CAST(id_contactid AS TEXT) AS column_value,
       CASE WHEN length(id_contactid) <> 36 THEN 'wrong length: ' || length(id_contactid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       contact_company_table.rowid AS rowid
FROM   contact_company_table, uuidpat
WHERE  id_contactid IS NOT NULL AND id_contactid NOT GLOB v4
UNION ALL
SELECT 'contact_email_table' AS table_name, 'pk' AS column_role, 'id_contactemailid' AS column_name,
       CAST(id_contactemailid AS TEXT) AS column_value,
       CASE WHEN id_contactemailid IS NULL THEN 'null value'
            WHEN length(id_contactemailid) <> 36 THEN 'wrong length: ' || length(id_contactemailid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       contact_email_table.rowid AS rowid
FROM   contact_email_table, uuidpat
WHERE  id_contactemailid IS NULL OR id_contactemailid NOT GLOB v4
UNION ALL
SELECT 'contact_email_table' AS table_name, 'fk' AS column_role, 'id_contactid' AS column_name,
       CAST(id_contactid AS TEXT) AS column_value,
       CASE WHEN length(id_contactid) <> 36 THEN 'wrong length: ' || length(id_contactid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       contact_email_table.rowid AS rowid
FROM   contact_email_table, uuidpat
WHERE  id_contactid IS NOT NULL AND id_contactid NOT GLOB v4
UNION ALL
SELECT 'contact_email_table' AS table_name, 'fk' AS column_role, 'id_emailtypeid' AS column_name,
       CAST(id_emailtypeid AS TEXT) AS column_value,
       CASE WHEN length(id_emailtypeid) <> 36 THEN 'wrong length: ' || length(id_emailtypeid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       contact_email_table.rowid AS rowid
FROM   contact_email_table, uuidpat
WHERE  id_emailtypeid IS NOT NULL AND id_emailtypeid NOT GLOB v4
UNION ALL
SELECT 'contact_note_table' AS table_name, 'pk' AS column_role, 'id_contactnoteid' AS column_name,
       CAST(id_contactnoteid AS TEXT) AS column_value,
       CASE WHEN id_contactnoteid IS NULL THEN 'null value'
            WHEN length(id_contactnoteid) <> 36 THEN 'wrong length: ' || length(id_contactnoteid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       contact_note_table.rowid AS rowid
FROM   contact_note_table, uuidpat
WHERE  id_contactnoteid IS NULL OR id_contactnoteid NOT GLOB v4
UNION ALL
SELECT 'contact_note_table' AS table_name, 'fk' AS column_role, 'id_contactid' AS column_name,
       CAST(id_contactid AS TEXT) AS column_value,
       CASE WHEN length(id_contactid) <> 36 THEN 'wrong length: ' || length(id_contactid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       contact_note_table.rowid AS rowid
FROM   contact_note_table, uuidpat
WHERE  id_contactid IS NOT NULL AND id_contactid NOT GLOB v4
UNION ALL
SELECT 'contact_phone_table' AS table_name, 'pk' AS column_role, 'id_contactphoneid' AS column_name,
       CAST(id_contactphoneid AS TEXT) AS column_value,
       CASE WHEN id_contactphoneid IS NULL THEN 'null value'
            WHEN length(id_contactphoneid) <> 36 THEN 'wrong length: ' || length(id_contactphoneid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       contact_phone_table.rowid AS rowid
FROM   contact_phone_table, uuidpat
WHERE  id_contactphoneid IS NULL OR id_contactphoneid NOT GLOB v4
UNION ALL
SELECT 'contact_phone_table' AS table_name, 'fk' AS column_role, 'id_contactid' AS column_name,
       CAST(id_contactid AS TEXT) AS column_value,
       CASE WHEN length(id_contactid) <> 36 THEN 'wrong length: ' || length(id_contactid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       contact_phone_table.rowid AS rowid
FROM   contact_phone_table, uuidpat
WHERE  id_contactid IS NOT NULL AND id_contactid NOT GLOB v4
UNION ALL
SELECT 'contact_phone_table' AS table_name, 'fk' AS column_role, 'id_phonetypeid' AS column_name,
       CAST(id_phonetypeid AS TEXT) AS column_value,
       CASE WHEN length(id_phonetypeid) <> 36 THEN 'wrong length: ' || length(id_phonetypeid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       contact_phone_table.rowid AS rowid
FROM   contact_phone_table, uuidpat
WHERE  id_phonetypeid IS NOT NULL AND id_phonetypeid NOT GLOB v4
UNION ALL
SELECT 'contact_premise_table' AS table_name, 'pk' AS column_role, 'id_contactpremiseid' AS column_name,
       CAST(id_contactpremiseid AS TEXT) AS column_value,
       CASE WHEN id_contactpremiseid IS NULL THEN 'null value'
            WHEN length(id_contactpremiseid) <> 36 THEN 'wrong length: ' || length(id_contactpremiseid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       contact_premise_table.rowid AS rowid
FROM   contact_premise_table, uuidpat
WHERE  id_contactpremiseid IS NULL OR id_contactpremiseid NOT GLOB v4
UNION ALL
SELECT 'contact_premise_table' AS table_name, 'fk' AS column_role, 'id_contactid' AS column_name,
       CAST(id_contactid AS TEXT) AS column_value,
       CASE WHEN length(id_contactid) <> 36 THEN 'wrong length: ' || length(id_contactid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       contact_premise_table.rowid AS rowid
FROM   contact_premise_table, uuidpat
WHERE  id_contactid IS NOT NULL AND id_contactid NOT GLOB v4
UNION ALL
SELECT 'contact_premise_table' AS table_name, 'fk' AS column_role, 'id_premiseid' AS column_name,
       CAST(id_premiseid AS TEXT) AS column_value,
       CASE WHEN length(id_premiseid) <> 36 THEN 'wrong length: ' || length(id_premiseid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       contact_premise_table.rowid AS rowid
FROM   contact_premise_table, uuidpat
WHERE  id_premiseid IS NOT NULL AND id_premiseid NOT GLOB v4
UNION ALL
SELECT 'contact_table' AS table_name, 'pk' AS column_role, 'id_contactid' AS column_name,
       CAST(id_contactid AS TEXT) AS column_value,
       CASE WHEN id_contactid IS NULL THEN 'null value'
            WHEN length(id_contactid) <> 36 THEN 'wrong length: ' || length(id_contactid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       contact_table.rowid AS rowid
FROM   contact_table, uuidpat
WHERE  id_contactid IS NULL OR id_contactid NOT GLOB v4
UNION ALL
SELECT 'contact_table' AS table_name, 'fk' AS column_role, 'id_contacttitleid' AS column_name,
       CAST(id_contacttitleid AS TEXT) AS column_value,
       CASE WHEN length(id_contacttitleid) <> 36 THEN 'wrong length: ' || length(id_contacttitleid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       contact_table.rowid AS rowid
FROM   contact_table, uuidpat
WHERE  id_contacttitleid IS NOT NULL AND id_contacttitleid NOT GLOB v4
UNION ALL
SELECT 'contact_title_table' AS table_name, 'pk' AS column_role, 'id_contacttitleid' AS column_name,
       CAST(id_contacttitleid AS TEXT) AS column_value,
       CASE WHEN id_contacttitleid IS NULL THEN 'null value'
            WHEN length(id_contacttitleid) <> 36 THEN 'wrong length: ' || length(id_contacttitleid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       contact_title_table.rowid AS rowid
FROM   contact_title_table, uuidpat
WHERE  id_contacttitleid IS NULL OR id_contacttitleid NOT GLOB v4
UNION ALL
SELECT 'contact_veterinarian_license_table' AS table_name, 'pk' AS column_role, 'id_contactveterinarianlicenseid' AS column_name,
       CAST(id_contactveterinarianlicenseid AS TEXT) AS column_value,
       CASE WHEN id_contactveterinarianlicenseid IS NULL THEN 'null value'
            WHEN length(id_contactveterinarianlicenseid) <> 36 THEN 'wrong length: ' || length(id_contactveterinarianlicenseid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       contact_veterinarian_license_table.rowid AS rowid
FROM   contact_veterinarian_license_table, uuidpat
WHERE  id_contactveterinarianlicenseid IS NULL OR id_contactveterinarianlicenseid NOT GLOB v4
UNION ALL
SELECT 'contact_veterinarian_license_table' AS table_name, 'fk' AS column_role, 'id_contactid' AS column_name,
       CAST(id_contactid AS TEXT) AS column_value,
       CASE WHEN length(id_contactid) <> 36 THEN 'wrong length: ' || length(id_contactid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       contact_veterinarian_license_table.rowid AS rowid
FROM   contact_veterinarian_license_table, uuidpat
WHERE  id_contactid IS NOT NULL AND id_contactid NOT GLOB v4
UNION ALL
SELECT 'contact_veterinarian_license_table' AS table_name, 'fk' AS column_role, 'id_contactveterinarianlicensetypeid' AS column_name,
       CAST(id_contactveterinarianlicensetypeid AS TEXT) AS column_value,
       CASE WHEN length(id_contactveterinarianlicensetypeid) <> 36 THEN 'wrong length: ' || length(id_contactveterinarianlicensetypeid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       contact_veterinarian_license_table.rowid AS rowid
FROM   contact_veterinarian_license_table, uuidpat
WHERE  id_contactveterinarianlicensetypeid IS NOT NULL AND id_contactveterinarianlicensetypeid NOT GLOB v4
UNION ALL
SELECT 'contact_veterinarian_license_table' AS table_name, 'fk' AS column_role, 'vet_license_state' AS column_name,
       CAST(vet_license_state AS TEXT) AS column_value,
       CASE WHEN length(vet_license_state) <> 36 THEN 'wrong length: ' || length(vet_license_state)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       contact_veterinarian_license_table.rowid AS rowid
FROM   contact_veterinarian_license_table, uuidpat
WHERE  vet_license_state IS NOT NULL AND vet_license_state NOT GLOB v4
UNION ALL
SELECT 'contact_veterinarian_license_type_table' AS table_name, 'pk' AS column_role, 'id_contactveterinarianlicensetypeid' AS column_name,
       CAST(id_contactveterinarianlicensetypeid AS TEXT) AS column_value,
       CASE WHEN id_contactveterinarianlicensetypeid IS NULL THEN 'null value'
            WHEN length(id_contactveterinarianlicensetypeid) <> 36 THEN 'wrong length: ' || length(id_contactveterinarianlicensetypeid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       contact_veterinarian_license_type_table.rowid AS rowid
FROM   contact_veterinarian_license_type_table, uuidpat
WHERE  id_contactveterinarianlicensetypeid IS NULL OR id_contactveterinarianlicensetypeid NOT GLOB v4
UNION ALL
SELECT 'contact_veterinarian_table' AS table_name, 'pk' AS column_role, 'id_contactveterinarianid' AS column_name,
       CAST(id_contactveterinarianid AS TEXT) AS column_value,
       CASE WHEN id_contactveterinarianid IS NULL THEN 'null value'
            WHEN length(id_contactveterinarianid) <> 36 THEN 'wrong length: ' || length(id_contactveterinarianid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       contact_veterinarian_table.rowid AS rowid
FROM   contact_veterinarian_table, uuidpat
WHERE  id_contactveterinarianid IS NULL OR id_contactveterinarianid NOT GLOB v4
UNION ALL
SELECT 'contact_veterinarian_table' AS table_name, 'fk' AS column_role, 'id_contactid' AS column_name,
       CAST(id_contactid AS TEXT) AS column_value,
       CASE WHEN length(id_contactid) <> 36 THEN 'wrong length: ' || length(id_contactid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       contact_veterinarian_table.rowid AS rowid
FROM   contact_veterinarian_table, uuidpat
WHERE  id_contactid IS NOT NULL AND id_contactid NOT GLOB v4
UNION ALL
SELECT 'contact_website_table' AS table_name, 'pk' AS column_role, 'id_contactwebsiteid' AS column_name,
       CAST(id_contactwebsiteid AS TEXT) AS column_value,
       CASE WHEN id_contactwebsiteid IS NULL THEN 'null value'
            WHEN length(id_contactwebsiteid) <> 36 THEN 'wrong length: ' || length(id_contactwebsiteid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       contact_website_table.rowid AS rowid
FROM   contact_website_table, uuidpat
WHERE  id_contactwebsiteid IS NULL OR id_contactwebsiteid NOT GLOB v4
UNION ALL
SELECT 'contact_website_table' AS table_name, 'fk' AS column_role, 'id_contactid' AS column_name,
       CAST(id_contactid AS TEXT) AS column_value,
       CASE WHEN length(id_contactid) <> 36 THEN 'wrong length: ' || length(id_contactid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       contact_website_table.rowid AS rowid
FROM   contact_website_table, uuidpat
WHERE  id_contactid IS NOT NULL AND id_contactid NOT GLOB v4
UNION ALL
SELECT 'country_table' AS table_name, 'pk' AS column_role, 'id_countryid' AS column_name,
       CAST(id_countryid AS TEXT) AS column_value,
       CASE WHEN id_countryid IS NULL THEN 'null value'
            WHEN length(id_countryid) <> 36 THEN 'wrong length: ' || length(id_countryid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       country_table.rowid AS rowid
FROM   country_table, uuidpat
WHERE  id_countryid IS NULL OR id_countryid NOT GLOB v4
UNION ALL
SELECT 'county_table' AS table_name, 'pk' AS column_role, 'id_countyid' AS column_name,
       CAST(id_countyid AS TEXT) AS column_value,
       CASE WHEN id_countyid IS NULL THEN 'null value'
            WHEN length(id_countyid) <> 36 THEN 'wrong length: ' || length(id_countyid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       county_table.rowid AS rowid
FROM   county_table, uuidpat
WHERE  id_countyid IS NULL OR id_countyid NOT GLOB v4
UNION ALL
SELECT 'county_table' AS table_name, 'fk' AS column_role, 'id_stateid' AS column_name,
       CAST(id_stateid AS TEXT) AS column_value,
       CASE WHEN length(id_stateid) <> 36 THEN 'wrong length: ' || length(id_stateid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       county_table.rowid AS rowid
FROM   county_table, uuidpat
WHERE  id_stateid IS NOT NULL AND id_stateid NOT GLOB v4
UNION ALL
SELECT 'custom_evaluation_traits_table' AS table_name, 'pk' AS column_role, 'id_customevaluationtraitsid' AS column_name,
       CAST(id_customevaluationtraitsid AS TEXT) AS column_value,
       CASE WHEN id_customevaluationtraitsid IS NULL THEN 'null value'
            WHEN length(id_customevaluationtraitsid) <> 36 THEN 'wrong length: ' || length(id_customevaluationtraitsid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       custom_evaluation_traits_table.rowid AS rowid
FROM   custom_evaluation_traits_table, uuidpat
WHERE  id_customevaluationtraitsid IS NULL OR id_customevaluationtraitsid NOT GLOB v4
UNION ALL
SELECT 'custom_evaluation_traits_table' AS table_name, 'fk' AS column_role, 'id_evaluationtraitid' AS column_name,
       CAST(id_evaluationtraitid AS TEXT) AS column_value,
       CASE WHEN length(id_evaluationtraitid) <> 36 THEN 'wrong length: ' || length(id_evaluationtraitid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       custom_evaluation_traits_table.rowid AS rowid
FROM   custom_evaluation_traits_table, uuidpat
WHERE  id_evaluationtraitid IS NOT NULL AND id_evaluationtraitid NOT GLOB v4
UNION ALL
SELECT 'death_reason_table' AS table_name, 'pk' AS column_role, 'id_deathreasonid' AS column_name,
       CAST(id_deathreasonid AS TEXT) AS column_value,
       CASE WHEN id_deathreasonid IS NULL THEN 'null value'
            WHEN length(id_deathreasonid) <> 36 THEN 'wrong length: ' || length(id_deathreasonid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       death_reason_table.rowid AS rowid
FROM   death_reason_table, uuidpat
WHERE  id_deathreasonid IS NULL OR id_deathreasonid NOT GLOB v4
UNION ALL
SELECT 'death_reason_table' AS table_name, 'fk' AS column_role, 'id_companyid' AS column_name,
       CAST(id_companyid AS TEXT) AS column_value,
       CASE WHEN length(id_companyid) <> 36 THEN 'wrong length: ' || length(id_companyid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       death_reason_table.rowid AS rowid
FROM   death_reason_table, uuidpat
WHERE  id_companyid IS NOT NULL AND id_companyid NOT GLOB v4
UNION ALL
SELECT 'death_reason_table' AS table_name, 'fk' AS column_role, 'id_contactid' AS column_name,
       CAST(id_contactid AS TEXT) AS column_value,
       CASE WHEN length(id_contactid) <> 36 THEN 'wrong length: ' || length(id_contactid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       death_reason_table.rowid AS rowid
FROM   death_reason_table, uuidpat
WHERE  id_contactid IS NOT NULL AND id_contactid NOT GLOB v4
UNION ALL
SELECT 'drug_location_table' AS table_name, 'pk' AS column_role, 'id_druglocationid' AS column_name,
       CAST(id_druglocationid AS TEXT) AS column_value,
       CASE WHEN id_druglocationid IS NULL THEN 'null value'
            WHEN length(id_druglocationid) <> 36 THEN 'wrong length: ' || length(id_druglocationid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       drug_location_table.rowid AS rowid
FROM   drug_location_table, uuidpat
WHERE  id_druglocationid IS NULL OR id_druglocationid NOT GLOB v4
UNION ALL
SELECT 'drug_lot_table' AS table_name, 'pk' AS column_role, 'id_druglotid' AS column_name,
       CAST(id_druglotid AS TEXT) AS column_value,
       CASE WHEN id_druglotid IS NULL THEN 'null value'
            WHEN length(id_druglotid) <> 36 THEN 'wrong length: ' || length(id_druglotid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       drug_lot_table.rowid AS rowid
FROM   drug_lot_table, uuidpat
WHERE  id_druglotid IS NULL OR id_druglotid NOT GLOB v4
UNION ALL
SELECT 'drug_lot_table' AS table_name, 'fk' AS column_role, 'id_drug_cost_id_unitsid' AS column_name,
       CAST(id_drug_cost_id_unitsid AS TEXT) AS column_value,
       CASE WHEN length(id_drug_cost_id_unitsid) <> 36 THEN 'wrong length: ' || length(id_drug_cost_id_unitsid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       drug_lot_table.rowid AS rowid
FROM   drug_lot_table, uuidpat
WHERE  id_drug_cost_id_unitsid IS NOT NULL AND id_drug_cost_id_unitsid NOT GLOB v4
UNION ALL
SELECT 'drug_lot_table' AS table_name, 'fk' AS column_role, 'id_drugid' AS column_name,
       CAST(id_drugid AS TEXT) AS column_value,
       CASE WHEN length(id_drugid) <> 36 THEN 'wrong length: ' || length(id_drugid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       drug_lot_table.rowid AS rowid
FROM   drug_lot_table, uuidpat
WHERE  id_drugid IS NOT NULL AND id_drugid NOT GLOB v4
UNION ALL
SELECT 'drug_off_label_table' AS table_name, 'pk' AS column_role, 'id_drugofflabelid' AS column_name,
       CAST(id_drugofflabelid AS TEXT) AS column_value,
       CASE WHEN id_drugofflabelid IS NULL THEN 'null value'
            WHEN length(id_drugofflabelid) <> 36 THEN 'wrong length: ' || length(id_drugofflabelid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       drug_off_label_table.rowid AS rowid
FROM   drug_off_label_table, uuidpat
WHERE  id_drugofflabelid IS NULL OR id_drugofflabelid NOT GLOB v4
UNION ALL
SELECT 'drug_off_label_table' AS table_name, 'fk' AS column_role, 'id_drugid' AS column_name,
       CAST(id_drugid AS TEXT) AS column_value,
       CASE WHEN length(id_drugid) <> 36 THEN 'wrong length: ' || length(id_drugid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       drug_off_label_table.rowid AS rowid
FROM   drug_off_label_table, uuidpat
WHERE  id_drugid IS NOT NULL AND id_drugid NOT GLOB v4
UNION ALL
SELECT 'drug_off_label_table' AS table_name, 'fk' AS column_role, 'id_speciesid' AS column_name,
       CAST(id_speciesid AS TEXT) AS column_value,
       CASE WHEN length(id_speciesid) <> 36 THEN 'wrong length: ' || length(id_speciesid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       drug_off_label_table.rowid AS rowid
FROM   drug_off_label_table, uuidpat
WHERE  id_speciesid IS NOT NULL AND id_speciesid NOT GLOB v4
UNION ALL
SELECT 'drug_off_label_table' AS table_name, 'fk' AS column_role, 'off_label_id_contactveterinarianid' AS column_name,
       CAST(off_label_id_contactveterinarianid AS TEXT) AS column_value,
       CASE WHEN length(off_label_id_contactveterinarianid) <> 36 THEN 'wrong length: ' || length(off_label_id_contactveterinarianid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       drug_off_label_table.rowid AS rowid
FROM   drug_off_label_table, uuidpat
WHERE  off_label_id_contactveterinarianid IS NOT NULL AND off_label_id_contactveterinarianid NOT GLOB v4
UNION ALL
SELECT 'drug_table' AS table_name, 'pk' AS column_role, 'id_drugid' AS column_name,
       CAST(id_drugid AS TEXT) AS column_value,
       CASE WHEN id_drugid IS NULL THEN 'null value'
            WHEN length(id_drugid) <> 36 THEN 'wrong length: ' || length(id_drugid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       drug_table.rowid AS rowid
FROM   drug_table, uuidpat
WHERE  id_drugid IS NULL OR id_drugid NOT GLOB v4
UNION ALL
SELECT 'drug_table' AS table_name, 'fk' AS column_role, 'id_drugtypeid' AS column_name,
       CAST(id_drugtypeid AS TEXT) AS column_value,
       CASE WHEN length(id_drugtypeid) <> 36 THEN 'wrong length: ' || length(id_drugtypeid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       drug_table.rowid AS rowid
FROM   drug_table, uuidpat
WHERE  id_drugtypeid IS NOT NULL AND id_drugtypeid NOT GLOB v4
UNION ALL
SELECT 'drug_type_table' AS table_name, 'pk' AS column_role, 'id_drugtypeid' AS column_name,
       CAST(id_drugtypeid AS TEXT) AS column_value,
       CASE WHEN id_drugtypeid IS NULL THEN 'null value'
            WHEN length(id_drugtypeid) <> 36 THEN 'wrong length: ' || length(id_drugtypeid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       drug_type_table.rowid AS rowid
FROM   drug_type_table, uuidpat
WHERE  id_drugtypeid IS NULL OR id_drugtypeid NOT GLOB v4
UNION ALL
SELECT 'drug_withdrawal_table' AS table_name, 'pk' AS column_role, 'id_drugwithdrawalid' AS column_name,
       CAST(id_drugwithdrawalid AS TEXT) AS column_value,
       CASE WHEN id_drugwithdrawalid IS NULL THEN 'null value'
            WHEN length(id_drugwithdrawalid) <> 36 THEN 'wrong length: ' || length(id_drugwithdrawalid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       drug_withdrawal_table.rowid AS rowid
FROM   drug_withdrawal_table, uuidpat
WHERE  id_drugwithdrawalid IS NULL OR id_drugwithdrawalid NOT GLOB v4
UNION ALL
SELECT 'drug_withdrawal_table' AS table_name, 'fk' AS column_role, 'id_drugid' AS column_name,
       CAST(id_drugid AS TEXT) AS column_value,
       CASE WHEN length(id_drugid) <> 36 THEN 'wrong length: ' || length(id_drugid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       drug_withdrawal_table.rowid AS rowid
FROM   drug_withdrawal_table, uuidpat
WHERE  id_drugid IS NOT NULL AND id_drugid NOT GLOB v4
UNION ALL
SELECT 'drug_withdrawal_table' AS table_name, 'fk' AS column_role, 'id_meat_withdrawal_id_unitsid' AS column_name,
       CAST(id_meat_withdrawal_id_unitsid AS TEXT) AS column_value,
       CASE WHEN length(id_meat_withdrawal_id_unitsid) <> 36 THEN 'wrong length: ' || length(id_meat_withdrawal_id_unitsid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       drug_withdrawal_table.rowid AS rowid
FROM   drug_withdrawal_table, uuidpat
WHERE  id_meat_withdrawal_id_unitsid IS NOT NULL AND id_meat_withdrawal_id_unitsid NOT GLOB v4
UNION ALL
SELECT 'drug_withdrawal_table' AS table_name, 'fk' AS column_role, 'id_milk_withdrawal_id_unitsid' AS column_name,
       CAST(id_milk_withdrawal_id_unitsid AS TEXT) AS column_value,
       CASE WHEN length(id_milk_withdrawal_id_unitsid) <> 36 THEN 'wrong length: ' || length(id_milk_withdrawal_id_unitsid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       drug_withdrawal_table.rowid AS rowid
FROM   drug_withdrawal_table, uuidpat
WHERE  id_milk_withdrawal_id_unitsid IS NOT NULL AND id_milk_withdrawal_id_unitsid NOT GLOB v4
UNION ALL
SELECT 'drug_withdrawal_table' AS table_name, 'fk' AS column_role, 'id_speciesid' AS column_name,
       CAST(id_speciesid AS TEXT) AS column_value,
       CASE WHEN length(id_speciesid) <> 36 THEN 'wrong length: ' || length(id_speciesid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       drug_withdrawal_table.rowid AS rowid
FROM   drug_withdrawal_table, uuidpat
WHERE  id_speciesid IS NOT NULL AND id_speciesid NOT GLOB v4
UNION ALL
SELECT 'ebv_calculation_method_table' AS table_name, 'pk' AS column_role, 'id_ebvcalculationmethodid' AS column_name,
       CAST(id_ebvcalculationmethodid AS TEXT) AS column_value,
       CASE WHEN id_ebvcalculationmethodid IS NULL THEN 'null value'
            WHEN length(id_ebvcalculationmethodid) <> 36 THEN 'wrong length: ' || length(id_ebvcalculationmethodid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       ebv_calculation_method_table.rowid AS rowid
FROM   ebv_calculation_method_table, uuidpat
WHERE  id_ebvcalculationmethodid IS NULL OR id_ebvcalculationmethodid NOT GLOB v4
UNION ALL
SELECT 'ebv_date_ranges_table' AS table_name, 'pk' AS column_role, 'id_ebvdaterangesid' AS column_name,
       CAST(id_ebvdaterangesid AS TEXT) AS column_value,
       CASE WHEN id_ebvdaterangesid IS NULL THEN 'null value'
            WHEN length(id_ebvdaterangesid) <> 36 THEN 'wrong length: ' || length(id_ebvdaterangesid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       ebv_date_ranges_table.rowid AS rowid
FROM   ebv_date_ranges_table, uuidpat
WHERE  id_ebvdaterangesid IS NULL OR id_ebvdaterangesid NOT GLOB v4
UNION ALL
SELECT 'ebv_date_ranges_table' AS table_name, 'fk' AS column_role, 'id_ebvcalculationmethodid' AS column_name,
       CAST(id_ebvcalculationmethodid AS TEXT) AS column_value,
       CASE WHEN length(id_ebvcalculationmethodid) <> 36 THEN 'wrong length: ' || length(id_ebvcalculationmethodid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       ebv_date_ranges_table.rowid AS rowid
FROM   ebv_date_ranges_table, uuidpat
WHERE  id_ebvcalculationmethodid IS NOT NULL AND id_ebvcalculationmethodid NOT GLOB v4
UNION ALL
SELECT 'email_type_table' AS table_name, 'pk' AS column_role, 'id_emailtypeid' AS column_name,
       CAST(id_emailtypeid AS TEXT) AS column_value,
       CASE WHEN id_emailtypeid IS NULL THEN 'null value'
            WHEN length(id_emailtypeid) <> 36 THEN 'wrong length: ' || length(id_emailtypeid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       email_type_table.rowid AS rowid
FROM   email_type_table, uuidpat
WHERE  id_emailtypeid IS NULL OR id_emailtypeid NOT GLOB v4
UNION ALL
SELECT 'embryo_freezing_method_table' AS table_name, 'pk' AS column_role, 'id_embryofreezingmethodid' AS column_name,
       CAST(id_embryofreezingmethodid AS TEXT) AS column_value,
       CASE WHEN id_embryofreezingmethodid IS NULL THEN 'null value'
            WHEN length(id_embryofreezingmethodid) <> 36 THEN 'wrong length: ' || length(id_embryofreezingmethodid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       embryo_freezing_method_table.rowid AS rowid
FROM   embryo_freezing_method_table, uuidpat
WHERE  id_embryofreezingmethodid IS NULL OR id_embryofreezingmethodid NOT GLOB v4
UNION ALL
SELECT 'embryo_grade_table' AS table_name, 'pk' AS column_role, 'id_embryogradeid' AS column_name,
       CAST(id_embryogradeid AS TEXT) AS column_value,
       CASE WHEN id_embryogradeid IS NULL THEN 'null value'
            WHEN length(id_embryogradeid) <> 36 THEN 'wrong length: ' || length(id_embryogradeid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       embryo_grade_table.rowid AS rowid
FROM   embryo_grade_table, uuidpat
WHERE  id_embryogradeid IS NULL OR id_embryogradeid NOT GLOB v4
UNION ALL
SELECT 'embryo_stage_table' AS table_name, 'pk' AS column_role, 'id_embryostageid' AS column_name,
       CAST(id_embryostageid AS TEXT) AS column_value,
       CASE WHEN id_embryostageid IS NULL THEN 'null value'
            WHEN length(id_embryostageid) <> 36 THEN 'wrong length: ' || length(id_embryostageid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       embryo_stage_table.rowid AS rowid
FROM   embryo_stage_table, uuidpat
WHERE  id_embryostageid IS NULL OR id_embryostageid NOT GLOB v4
UNION ALL
SELECT 'evaluation_trait_table' AS table_name, 'pk' AS column_role, 'id_evaluationtraitid' AS column_name,
       CAST(id_evaluationtraitid AS TEXT) AS column_value,
       CASE WHEN id_evaluationtraitid IS NULL THEN 'null value'
            WHEN length(id_evaluationtraitid) <> 36 THEN 'wrong length: ' || length(id_evaluationtraitid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       evaluation_trait_table.rowid AS rowid
FROM   evaluation_trait_table, uuidpat
WHERE  id_evaluationtraitid IS NULL OR id_evaluationtraitid NOT GLOB v4
UNION ALL
SELECT 'evaluation_trait_table' AS table_name, 'fk' AS column_role, 'id_evaluationtraittypeid' AS column_name,
       CAST(id_evaluationtraittypeid AS TEXT) AS column_value,
       CASE WHEN length(id_evaluationtraittypeid) <> 36 THEN 'wrong length: ' || length(id_evaluationtraittypeid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       evaluation_trait_table.rowid AS rowid
FROM   evaluation_trait_table, uuidpat
WHERE  id_evaluationtraittypeid IS NOT NULL AND id_evaluationtraittypeid NOT GLOB v4
UNION ALL
SELECT 'evaluation_trait_table' AS table_name, 'fk' AS column_role, 'id_unitstypeid' AS column_name,
       CAST(id_unitstypeid AS TEXT) AS column_value,
       CASE WHEN length(id_unitstypeid) <> 36 THEN 'wrong length: ' || length(id_unitstypeid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       evaluation_trait_table.rowid AS rowid
FROM   evaluation_trait_table, uuidpat
WHERE  id_unitstypeid IS NOT NULL AND id_unitstypeid NOT GLOB v4
UNION ALL
SELECT 'evaluation_trait_type_table' AS table_name, 'pk' AS column_role, 'id_evaluationtraittypeid' AS column_name,
       CAST(id_evaluationtraittypeid AS TEXT) AS column_value,
       CASE WHEN id_evaluationtraittypeid IS NULL THEN 'null value'
            WHEN length(id_evaluationtraittypeid) <> 36 THEN 'wrong length: ' || length(id_evaluationtraittypeid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       evaluation_trait_type_table.rowid AS rowid
FROM   evaluation_trait_type_table, uuidpat
WHERE  id_evaluationtraittypeid IS NULL OR id_evaluationtraittypeid NOT GLOB v4
UNION ALL
SELECT 'external_file_root_folder_table' AS table_name, 'pk' AS column_role, 'id_externalfilerootfolderid' AS column_name,
       CAST(id_externalfilerootfolderid AS TEXT) AS column_value,
       CASE WHEN id_externalfilerootfolderid IS NULL THEN 'null value'
            WHEN length(id_externalfilerootfolderid) <> 36 THEN 'wrong length: ' || length(id_externalfilerootfolderid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       external_file_root_folder_table.rowid AS rowid
FROM   external_file_root_folder_table, uuidpat
WHERE  id_externalfilerootfolderid IS NULL OR id_externalfilerootfolderid NOT GLOB v4
UNION ALL
SELECT 'external_file_root_folder_table' AS table_name, 'fk' AS column_role, 'id_companyid' AS column_name,
       CAST(id_companyid AS TEXT) AS column_value,
       CASE WHEN length(id_companyid) <> 36 THEN 'wrong length: ' || length(id_companyid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       external_file_root_folder_table.rowid AS rowid
FROM   external_file_root_folder_table, uuidpat
WHERE  id_companyid IS NOT NULL AND id_companyid NOT GLOB v4
UNION ALL
SELECT 'external_file_root_folder_table' AS table_name, 'fk' AS column_role, 'id_contactid' AS column_name,
       CAST(id_contactid AS TEXT) AS column_value,
       CASE WHEN length(id_contactid) <> 36 THEN 'wrong length: ' || length(id_contactid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       external_file_root_folder_table.rowid AS rowid
FROM   external_file_root_folder_table, uuidpat
WHERE  id_contactid IS NOT NULL AND id_contactid NOT GLOB v4
UNION ALL
SELECT 'external_file_type_table' AS table_name, 'pk' AS column_role, 'id_externalfiletypeid' AS column_name,
       CAST(id_externalfiletypeid AS TEXT) AS column_value,
       CASE WHEN id_externalfiletypeid IS NULL THEN 'null value'
            WHEN length(id_externalfiletypeid) <> 36 THEN 'wrong length: ' || length(id_externalfiletypeid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       external_file_type_table.rowid AS rowid
FROM   external_file_type_table, uuidpat
WHERE  id_externalfiletypeid IS NULL OR id_externalfiletypeid NOT GLOB v4
UNION ALL
SELECT 'farm_location_table' AS table_name, 'pk' AS column_role, 'id_farmlocationid' AS column_name,
       CAST(id_farmlocationid AS TEXT) AS column_value,
       CASE WHEN id_farmlocationid IS NULL THEN 'null value'
            WHEN length(id_farmlocationid) <> 36 THEN 'wrong length: ' || length(id_farmlocationid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       farm_location_table.rowid AS rowid
FROM   farm_location_table, uuidpat
WHERE  id_farmlocationid IS NULL OR id_farmlocationid NOT GLOB v4
UNION ALL
SELECT 'farm_location_table' AS table_name, 'fk' AS column_role, 'id_premiseid' AS column_name,
       CAST(id_premiseid AS TEXT) AS column_value,
       CASE WHEN length(id_premiseid) <> 36 THEN 'wrong length: ' || length(id_premiseid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       farm_location_table.rowid AS rowid
FROM   farm_location_table, uuidpat
WHERE  id_premiseid IS NOT NULL AND id_premiseid NOT GLOB v4
UNION ALL
SELECT 'flock_book_table' AS table_name, 'pk' AS column_role, 'id_flockbookid' AS column_name,
       CAST(id_flockbookid AS TEXT) AS column_value,
       CASE WHEN id_flockbookid IS NULL THEN 'null value'
            WHEN length(id_flockbookid) <> 36 THEN 'wrong length: ' || length(id_flockbookid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       flock_book_table.rowid AS rowid
FROM   flock_book_table, uuidpat
WHERE  id_flockbookid IS NULL OR id_flockbookid NOT GLOB v4
UNION ALL
SELECT 'flock_book_table' AS table_name, 'fk' AS column_role, 'registry_id_companyid' AS column_name,
       CAST(registry_id_companyid AS TEXT) AS column_value,
       CASE WHEN length(registry_id_companyid) <> 36 THEN 'wrong length: ' || length(registry_id_companyid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       flock_book_table.rowid AS rowid
FROM   flock_book_table, uuidpat
WHERE  registry_id_companyid IS NOT NULL AND registry_id_companyid NOT GLOB v4
UNION ALL
SELECT 'flock_prefix_table' AS table_name, 'pk' AS column_role, 'id_flockprefixid' AS column_name,
       CAST(id_flockprefixid AS TEXT) AS column_value,
       CASE WHEN id_flockprefixid IS NULL THEN 'null value'
            WHEN length(id_flockprefixid) <> 36 THEN 'wrong length: ' || length(id_flockprefixid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       flock_prefix_table.rowid AS rowid
FROM   flock_prefix_table, uuidpat
WHERE  id_flockprefixid IS NULL OR id_flockprefixid NOT GLOB v4
UNION ALL
SELECT 'flock_prefix_table' AS table_name, 'fk' AS column_role, 'id_prefixowner_id_companyid' AS column_name,
       CAST(id_prefixowner_id_companyid AS TEXT) AS column_value,
       CASE WHEN length(id_prefixowner_id_companyid) <> 36 THEN 'wrong length: ' || length(id_prefixowner_id_companyid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       flock_prefix_table.rowid AS rowid
FROM   flock_prefix_table, uuidpat
WHERE  id_prefixowner_id_companyid IS NOT NULL AND id_prefixowner_id_companyid NOT GLOB v4
UNION ALL
SELECT 'flock_prefix_table' AS table_name, 'fk' AS column_role, 'id_prefixowner_id_contactid' AS column_name,
       CAST(id_prefixowner_id_contactid AS TEXT) AS column_value,
       CASE WHEN length(id_prefixowner_id_contactid) <> 36 THEN 'wrong length: ' || length(id_prefixowner_id_contactid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       flock_prefix_table.rowid AS rowid
FROM   flock_prefix_table, uuidpat
WHERE  id_prefixowner_id_contactid IS NOT NULL AND id_prefixowner_id_contactid NOT GLOB v4
UNION ALL
SELECT 'flock_prefix_table' AS table_name, 'fk' AS column_role, 'id_registry_id_companyid' AS column_name,
       CAST(id_registry_id_companyid AS TEXT) AS column_value,
       CASE WHEN length(id_registry_id_companyid) <> 36 THEN 'wrong length: ' || length(id_registry_id_companyid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       flock_prefix_table.rowid AS rowid
FROM   flock_prefix_table, uuidpat
WHERE  id_registry_id_companyid IS NOT NULL AND id_registry_id_companyid NOT GLOB v4
UNION ALL
SELECT 'genetic_batten_disease_table' AS table_name, 'pk' AS column_role, 'id_geneticbattendiseaseid' AS column_name,
       CAST(id_geneticbattendiseaseid AS TEXT) AS column_value,
       CASE WHEN id_geneticbattendiseaseid IS NULL THEN 'null value'
            WHEN length(id_geneticbattendiseaseid) <> 36 THEN 'wrong length: ' || length(id_geneticbattendiseaseid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       genetic_batten_disease_table.rowid AS rowid
FROM   genetic_batten_disease_table, uuidpat
WHERE  id_geneticbattendiseaseid IS NULL OR id_geneticbattendiseaseid NOT GLOB v4
UNION ALL
SELECT 'genetic_callipyge_table' AS table_name, 'pk' AS column_role, 'id_geneticcallipygeid' AS column_name,
       CAST(id_geneticcallipygeid AS TEXT) AS column_value,
       CASE WHEN id_geneticcallipygeid IS NULL THEN 'null value'
            WHEN length(id_geneticcallipygeid) <> 36 THEN 'wrong length: ' || length(id_geneticcallipygeid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       genetic_callipyge_table.rowid AS rowid
FROM   genetic_callipyge_table, uuidpat
WHERE  id_geneticcallipygeid IS NULL OR id_geneticcallipygeid NOT GLOB v4
UNION ALL
SELECT 'genetic_characteristic_calculation_method_table' AS table_name, 'pk' AS column_role, 'id_geneticcharacteristiccalculationmethodid' AS column_name,
       CAST(id_geneticcharacteristiccalculationmethodid AS TEXT) AS column_value,
       CASE WHEN id_geneticcharacteristiccalculationmethodid IS NULL THEN 'null value'
            WHEN length(id_geneticcharacteristiccalculationmethodid) <> 36 THEN 'wrong length: ' || length(id_geneticcharacteristiccalculationmethodid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       genetic_characteristic_calculation_method_table.rowid AS rowid
FROM   genetic_characteristic_calculation_method_table, uuidpat
WHERE  id_geneticcharacteristiccalculationmethodid IS NULL OR id_geneticcharacteristiccalculationmethodid NOT GLOB v4
UNION ALL
SELECT 'genetic_characteristic_table' AS table_name, 'pk' AS column_role, 'id_geneticcharacteristicid' AS column_name,
       CAST(id_geneticcharacteristicid AS TEXT) AS column_value,
       CASE WHEN id_geneticcharacteristicid IS NULL THEN 'null value'
            WHEN length(id_geneticcharacteristicid) <> 36 THEN 'wrong length: ' || length(id_geneticcharacteristicid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       genetic_characteristic_table.rowid AS rowid
FROM   genetic_characteristic_table, uuidpat
WHERE  id_geneticcharacteristicid IS NULL OR id_geneticcharacteristicid NOT GLOB v4
UNION ALL
SELECT 'genetic_chondrodysplasia_table' AS table_name, 'pk' AS column_role, 'id_geneticchondrodysplasiaid' AS column_name,
       CAST(id_geneticchondrodysplasiaid AS TEXT) AS column_value,
       CASE WHEN id_geneticchondrodysplasiaid IS NULL THEN 'null value'
            WHEN length(id_geneticchondrodysplasiaid) <> 36 THEN 'wrong length: ' || length(id_geneticchondrodysplasiaid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       genetic_chondrodysplasia_table.rowid AS rowid
FROM   genetic_chondrodysplasia_table, uuidpat
WHERE  id_geneticchondrodysplasiaid IS NULL OR id_geneticchondrodysplasiaid NOT GLOB v4
UNION ALL
SELECT 'genetic_coat_color_table' AS table_name, 'pk' AS column_role, 'id_geneticcoatcolorid' AS column_name,
       CAST(id_geneticcoatcolorid AS TEXT) AS column_value,
       CASE WHEN id_geneticcoatcolorid IS NULL THEN 'null value'
            WHEN length(id_geneticcoatcolorid) <> 36 THEN 'wrong length: ' || length(id_geneticcoatcolorid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       genetic_coat_color_table.rowid AS rowid
FROM   genetic_coat_color_table, uuidpat
WHERE  id_geneticcoatcolorid IS NULL OR id_geneticcoatcolorid NOT GLOB v4
UNION ALL
SELECT 'genetic_coat_color_table' AS table_name, 'fk' AS column_role, 'id_registry_id_companyid' AS column_name,
       CAST(id_registry_id_companyid AS TEXT) AS column_value,
       CASE WHEN length(id_registry_id_companyid) <> 36 THEN 'wrong length: ' || length(id_registry_id_companyid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       genetic_coat_color_table.rowid AS rowid
FROM   genetic_coat_color_table, uuidpat
WHERE  id_registry_id_companyid IS NOT NULL AND id_registry_id_companyid NOT GLOB v4
UNION ALL
SELECT 'genetic_coat_marking_table' AS table_name, 'pk' AS column_role, 'id_geneticcoatmarkingid' AS column_name,
       CAST(id_geneticcoatmarkingid AS TEXT) AS column_value,
       CASE WHEN id_geneticcoatmarkingid IS NULL THEN 'null value'
            WHEN length(id_geneticcoatmarkingid) <> 36 THEN 'wrong length: ' || length(id_geneticcoatmarkingid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       genetic_coat_marking_table.rowid AS rowid
FROM   genetic_coat_marking_table, uuidpat
WHERE  id_geneticcoatmarkingid IS NULL OR id_geneticcoatmarkingid NOT GLOB v4
UNION ALL
SELECT 'genetic_coat_marking_table' AS table_name, 'fk' AS column_role, 'id_registry_id_companyid' AS column_name,
       CAST(id_registry_id_companyid AS TEXT) AS column_value,
       CASE WHEN length(id_registry_id_companyid) <> 36 THEN 'wrong length: ' || length(id_registry_id_companyid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       genetic_coat_marking_table.rowid AS rowid
FROM   genetic_coat_marking_table, uuidpat
WHERE  id_registry_id_companyid IS NOT NULL AND id_registry_id_companyid NOT GLOB v4
UNION ALL
SELECT 'genetic_coat_pattern_table' AS table_name, 'pk' AS column_role, 'id_geneticcoatpatternid' AS column_name,
       CAST(id_geneticcoatpatternid AS TEXT) AS column_value,
       CASE WHEN id_geneticcoatpatternid IS NULL THEN 'null value'
            WHEN length(id_geneticcoatpatternid) <> 36 THEN 'wrong length: ' || length(id_geneticcoatpatternid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       genetic_coat_pattern_table.rowid AS rowid
FROM   genetic_coat_pattern_table, uuidpat
WHERE  id_geneticcoatpatternid IS NULL OR id_geneticcoatpatternid NOT GLOB v4
UNION ALL
SELECT 'genetic_coat_pattern_table' AS table_name, 'fk' AS column_role, 'id_registry_id_companyid' AS column_name,
       CAST(id_registry_id_companyid AS TEXT) AS column_value,
       CASE WHEN length(id_registry_id_companyid) <> 36 THEN 'wrong length: ' || length(id_registry_id_companyid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       genetic_coat_pattern_table.rowid AS rowid
FROM   genetic_coat_pattern_table, uuidpat
WHERE  id_registry_id_companyid IS NOT NULL AND id_registry_id_companyid NOT GLOB v4
UNION ALL
SELECT 'genetic_codon112_table' AS table_name, 'pk' AS column_role, 'id_geneticcodon112id' AS column_name,
       CAST(id_geneticcodon112id AS TEXT) AS column_value,
       CASE WHEN id_geneticcodon112id IS NULL THEN 'null value'
            WHEN length(id_geneticcodon112id) <> 36 THEN 'wrong length: ' || length(id_geneticcodon112id)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       genetic_codon112_table.rowid AS rowid
FROM   genetic_codon112_table, uuidpat
WHERE  id_geneticcodon112id IS NULL OR id_geneticcodon112id NOT GLOB v4
UNION ALL
SELECT 'genetic_codon136_table' AS table_name, 'pk' AS column_role, 'id_geneticcodon136id' AS column_name,
       CAST(id_geneticcodon136id AS TEXT) AS column_value,
       CASE WHEN id_geneticcodon136id IS NULL THEN 'null value'
            WHEN length(id_geneticcodon136id) <> 36 THEN 'wrong length: ' || length(id_geneticcodon136id)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       genetic_codon136_table.rowid AS rowid
FROM   genetic_codon136_table, uuidpat
WHERE  id_geneticcodon136id IS NULL OR id_geneticcodon136id NOT GLOB v4
UNION ALL
SELECT 'genetic_codon141_table' AS table_name, 'pk' AS column_role, 'id_geneticcodon141id' AS column_name,
       CAST(id_geneticcodon141id AS TEXT) AS column_value,
       CASE WHEN id_geneticcodon141id IS NULL THEN 'null value'
            WHEN length(id_geneticcodon141id) <> 36 THEN 'wrong length: ' || length(id_geneticcodon141id)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       genetic_codon141_table.rowid AS rowid
FROM   genetic_codon141_table, uuidpat
WHERE  id_geneticcodon141id IS NULL OR id_geneticcodon141id NOT GLOB v4
UNION ALL
SELECT 'genetic_codon154_table' AS table_name, 'pk' AS column_role, 'id_geneticcodon154id' AS column_name,
       CAST(id_geneticcodon154id AS TEXT) AS column_value,
       CASE WHEN id_geneticcodon154id IS NULL THEN 'null value'
            WHEN length(id_geneticcodon154id) <> 36 THEN 'wrong length: ' || length(id_geneticcodon154id)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       genetic_codon154_table.rowid AS rowid
FROM   genetic_codon154_table, uuidpat
WHERE  id_geneticcodon154id IS NULL OR id_geneticcodon154id NOT GLOB v4
UNION ALL
SELECT 'genetic_codon171_table' AS table_name, 'pk' AS column_role, 'id_geneticcodon171id' AS column_name,
       CAST(id_geneticcodon171id AS TEXT) AS column_value,
       CASE WHEN id_geneticcodon171id IS NULL THEN 'null value'
            WHEN length(id_geneticcodon171id) <> 36 THEN 'wrong length: ' || length(id_geneticcodon171id)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       genetic_codon171_table.rowid AS rowid
FROM   genetic_codon171_table, uuidpat
WHERE  id_geneticcodon171id IS NULL OR id_geneticcodon171id NOT GLOB v4
UNION ALL
SELECT 'genetic_dermatosparaxis_table' AS table_name, 'pk' AS column_role, 'id_geneticdermatosparaxisid' AS column_name,
       CAST(id_geneticdermatosparaxisid AS TEXT) AS column_value,
       CASE WHEN id_geneticdermatosparaxisid IS NULL THEN 'null value'
            WHEN length(id_geneticdermatosparaxisid) <> 36 THEN 'wrong length: ' || length(id_geneticdermatosparaxisid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       genetic_dermatosparaxis_table.rowid AS rowid
FROM   genetic_dermatosparaxis_table, uuidpat
WHERE  id_geneticdermatosparaxisid IS NULL OR id_geneticdermatosparaxisid NOT GLOB v4
UNION ALL
SELECT 'genetic_epidermolysis_bullosa_junctionalis_table' AS table_name, 'pk' AS column_role, 'id_geneticepidermolysisbullosajunctionalisid' AS column_name,
       CAST(id_geneticepidermolysisbullosajunctionalisid AS TEXT) AS column_value,
       CASE WHEN id_geneticepidermolysisbullosajunctionalisid IS NULL THEN 'null value'
            WHEN length(id_geneticepidermolysisbullosajunctionalisid) <> 36 THEN 'wrong length: ' || length(id_geneticepidermolysisbullosajunctionalisid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       genetic_epidermolysis_bullosa_junctionalis_table.rowid AS rowid
FROM   genetic_epidermolysis_bullosa_junctionalis_table, uuidpat
WHERE  id_geneticepidermolysisbullosajunctionalisid IS NULL OR id_geneticepidermolysisbullosajunctionalisid NOT GLOB v4
UNION ALL
SELECT 'genetic_fecundity_booroola_table' AS table_name, 'pk' AS column_role, 'id_geneticfecunditybooroolaid' AS column_name,
       CAST(id_geneticfecunditybooroolaid AS TEXT) AS column_value,
       CASE WHEN id_geneticfecunditybooroolaid IS NULL THEN 'null value'
            WHEN length(id_geneticfecunditybooroolaid) <> 36 THEN 'wrong length: ' || length(id_geneticfecunditybooroolaid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       genetic_fecundity_booroola_table.rowid AS rowid
FROM   genetic_fecundity_booroola_table, uuidpat
WHERE  id_geneticfecunditybooroolaid IS NULL OR id_geneticfecunditybooroolaid NOT GLOB v4
UNION ALL
SELECT 'genetic_fecundity_gdf9_table' AS table_name, 'pk' AS column_role, 'id_geneticfecunditygdf9id' AS column_name,
       CAST(id_geneticfecunditygdf9id AS TEXT) AS column_value,
       CASE WHEN id_geneticfecunditygdf9id IS NULL THEN 'null value'
            WHEN length(id_geneticfecunditygdf9id) <> 36 THEN 'wrong length: ' || length(id_geneticfecunditygdf9id)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       genetic_fecundity_gdf9_table.rowid AS rowid
FROM   genetic_fecundity_gdf9_table, uuidpat
WHERE  id_geneticfecunditygdf9id IS NULL OR id_geneticfecunditygdf9id NOT GLOB v4
UNION ALL
SELECT 'genetic_gaucher_disease_table' AS table_name, 'pk' AS column_role, 'id_geneticgaucherdiseaseid' AS column_name,
       CAST(id_geneticgaucherdiseaseid AS TEXT) AS column_value,
       CASE WHEN id_geneticgaucherdiseaseid IS NULL THEN 'null value'
            WHEN length(id_geneticgaucherdiseaseid) <> 36 THEN 'wrong length: ' || length(id_geneticgaucherdiseaseid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       genetic_gaucher_disease_table.rowid AS rowid
FROM   genetic_gaucher_disease_table, uuidpat
WHERE  id_geneticgaucherdiseaseid IS NULL OR id_geneticgaucherdiseaseid NOT GLOB v4
UNION ALL
SELECT 'genetic_glycogen_storage_disease_v_table' AS table_name, 'pk' AS column_role, 'id_geneticglycogenstoragediseasevid' AS column_name,
       CAST(id_geneticglycogenstoragediseasevid AS TEXT) AS column_value,
       CASE WHEN id_geneticglycogenstoragediseasevid IS NULL THEN 'null value'
            WHEN length(id_geneticglycogenstoragediseasevid) <> 36 THEN 'wrong length: ' || length(id_geneticglycogenstoragediseasevid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       genetic_glycogen_storage_disease_v_table.rowid AS rowid
FROM   genetic_glycogen_storage_disease_v_table, uuidpat
WHERE  id_geneticglycogenstoragediseasevid IS NULL OR id_geneticglycogenstoragediseasevid NOT GLOB v4
UNION ALL
SELECT 'genetic_gm1_table' AS table_name, 'pk' AS column_role, 'id_geneticgm1id' AS column_name,
       CAST(id_geneticgm1id AS TEXT) AS column_value,
       CASE WHEN id_geneticgm1id IS NULL THEN 'null value'
            WHEN length(id_geneticgm1id) <> 36 THEN 'wrong length: ' || length(id_geneticgm1id)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       genetic_gm1_table.rowid AS rowid
FROM   genetic_gm1_table, uuidpat
WHERE  id_geneticgm1id IS NULL OR id_geneticgm1id NOT GLOB v4
UNION ALL
SELECT 'genetic_horn_type_table' AS table_name, 'pk' AS column_role, 'id_genetichorntypeid' AS column_name,
       CAST(id_genetichorntypeid AS TEXT) AS column_value,
       CASE WHEN id_genetichorntypeid IS NULL THEN 'null value'
            WHEN length(id_genetichorntypeid) <> 36 THEN 'wrong length: ' || length(id_genetichorntypeid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       genetic_horn_type_table.rowid AS rowid
FROM   genetic_horn_type_table, uuidpat
WHERE  id_genetichorntypeid IS NULL OR id_genetichorntypeid NOT GLOB v4
UNION ALL
SELECT 'genetic_horn_type_table' AS table_name, 'fk' AS column_role, 'id_registry_id_companyid' AS column_name,
       CAST(id_registry_id_companyid AS TEXT) AS column_value,
       CASE WHEN length(id_registry_id_companyid) <> 36 THEN 'wrong length: ' || length(id_registry_id_companyid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       genetic_horn_type_table.rowid AS rowid
FROM   genetic_horn_type_table, uuidpat
WHERE  id_registry_id_companyid IS NOT NULL AND id_registry_id_companyid NOT GLOB v4
UNION ALL
SELECT 'genetic_hypotrichosis_table' AS table_name, 'pk' AS column_role, 'id_genetichypotrichosisid' AS column_name,
       CAST(id_genetichypotrichosisid AS TEXT) AS column_value,
       CASE WHEN id_genetichypotrichosisid IS NULL THEN 'null value'
            WHEN length(id_genetichypotrichosisid) <> 36 THEN 'wrong length: ' || length(id_genetichypotrichosisid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       genetic_hypotrichosis_table.rowid AS rowid
FROM   genetic_hypotrichosis_table, uuidpat
WHERE  id_genetichypotrichosisid IS NULL OR id_genetichypotrichosisid NOT GLOB v4
UNION ALL
SELECT 'genetic_lissencephaly_cerebellar_hypoplasia_table' AS table_name, 'pk' AS column_role, 'id_geneticlissencephalycerebellarhypoplasiaid' AS column_name,
       CAST(id_geneticlissencephalycerebellarhypoplasiaid AS TEXT) AS column_value,
       CASE WHEN id_geneticlissencephalycerebellarhypoplasiaid IS NULL THEN 'null value'
            WHEN length(id_geneticlissencephalycerebellarhypoplasiaid) <> 36 THEN 'wrong length: ' || length(id_geneticlissencephalycerebellarhypoplasiaid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       genetic_lissencephaly_cerebellar_hypoplasia_table.rowid AS rowid
FROM   genetic_lissencephaly_cerebellar_hypoplasia_table, uuidpat
WHERE  id_geneticlissencephalycerebellarhypoplasiaid IS NULL OR id_geneticlissencephalycerebellarhypoplasiaid NOT GLOB v4
UNION ALL
SELECT 'genetic_motor_neuron_disease_table' AS table_name, 'pk' AS column_role, 'id_geneticmotorneurondiseaseid' AS column_name,
       CAST(id_geneticmotorneurondiseaseid AS TEXT) AS column_value,
       CASE WHEN id_geneticmotorneurondiseaseid IS NULL THEN 'null value'
            WHEN length(id_geneticmotorneurondiseaseid) <> 36 THEN 'wrong length: ' || length(id_geneticmotorneurondiseaseid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       genetic_motor_neuron_disease_table.rowid AS rowid
FROM   genetic_motor_neuron_disease_table, uuidpat
WHERE  id_geneticmotorneurondiseaseid IS NULL OR id_geneticmotorneurondiseaseid NOT GLOB v4
UNION ALL
SELECT 'genetic_myotonia_table' AS table_name, 'pk' AS column_role, 'id_geneticmyotoniaid' AS column_name,
       CAST(id_geneticmyotoniaid AS TEXT) AS column_value,
       CASE WHEN id_geneticmyotoniaid IS NULL THEN 'null value'
            WHEN length(id_geneticmyotoniaid) <> 36 THEN 'wrong length: ' || length(id_geneticmyotoniaid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       genetic_myotonia_table.rowid AS rowid
FROM   genetic_myotonia_table, uuidpat
WHERE  id_geneticmyotoniaid IS NULL OR id_geneticmyotoniaid NOT GLOB v4
UNION ALL
SELECT 'genetic_neuronal_ceroid_lipofuscinosis_table' AS table_name, 'pk' AS column_role, 'id_geneticneuronalceroidlipofuscinosisid' AS column_name,
       CAST(id_geneticneuronalceroidlipofuscinosisid AS TEXT) AS column_value,
       CASE WHEN id_geneticneuronalceroidlipofuscinosisid IS NULL THEN 'null value'
            WHEN length(id_geneticneuronalceroidlipofuscinosisid) <> 36 THEN 'wrong length: ' || length(id_geneticneuronalceroidlipofuscinosisid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       genetic_neuronal_ceroid_lipofuscinosis_table.rowid AS rowid
FROM   genetic_neuronal_ceroid_lipofuscinosis_table, uuidpat
WHERE  id_geneticneuronalceroidlipofuscinosisid IS NULL OR id_geneticneuronalceroidlipofuscinosisid NOT GLOB v4
UNION ALL
SELECT 'genetic_porphyria_cutanea_tarda_table' AS table_name, 'pk' AS column_role, 'id_geneticporphyriacutaneatardaid' AS column_name,
       CAST(id_geneticporphyriacutaneatardaid AS TEXT) AS column_value,
       CASE WHEN id_geneticporphyriacutaneatardaid IS NULL THEN 'null value'
            WHEN length(id_geneticporphyriacutaneatardaid) <> 36 THEN 'wrong length: ' || length(id_geneticporphyriacutaneatardaid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       genetic_porphyria_cutanea_tarda_table.rowid AS rowid
FROM   genetic_porphyria_cutanea_tarda_table, uuidpat
WHERE  id_geneticporphyriacutaneatardaid IS NULL OR id_geneticporphyriacutaneatardaid NOT GLOB v4
UNION ALL
SELECT 'genetic_rickets_table' AS table_name, 'pk' AS column_role, 'id_geneticricketsid' AS column_name,
       CAST(id_geneticricketsid AS TEXT) AS column_value,
       CASE WHEN id_geneticricketsid IS NULL THEN 'null value'
            WHEN length(id_geneticricketsid) <> 36 THEN 'wrong length: ' || length(id_geneticricketsid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       genetic_rickets_table.rowid AS rowid
FROM   genetic_rickets_table, uuidpat
WHERE  id_geneticricketsid IS NULL OR id_geneticricketsid NOT GLOB v4
UNION ALL
SELECT 'genetic_spider_lamb_table' AS table_name, 'pk' AS column_role, 'id_geneticspiderlambid' AS column_name,
       CAST(id_geneticspiderlambid AS TEXT) AS column_value,
       CASE WHEN id_geneticspiderlambid IS NULL THEN 'null value'
            WHEN length(id_geneticspiderlambid) <> 36 THEN 'wrong length: ' || length(id_geneticspiderlambid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       genetic_spider_lamb_table.rowid AS rowid
FROM   genetic_spider_lamb_table, uuidpat
WHERE  id_geneticspiderlambid IS NULL OR id_geneticspiderlambid NOT GLOB v4
UNION ALL
SELECT 'genetic_vitamin_k_dependent_blood_coagulation_factors_table' AS table_name, 'pk' AS column_role, 'id_geneticvitaminkdependentbloodcoagulationfactorsid' AS column_name,
       CAST(id_geneticvitaminkdependentbloodcoagulationfactorsid AS TEXT) AS column_value,
       CASE WHEN id_geneticvitaminkdependentbloodcoagulationfactorsid IS NULL THEN 'null value'
            WHEN length(id_geneticvitaminkdependentbloodcoagulationfactorsid) <> 36 THEN 'wrong length: ' || length(id_geneticvitaminkdependentbloodcoagulationfactorsid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       genetic_vitamin_k_dependent_blood_coagulation_factors_table.rowid AS rowid
FROM   genetic_vitamin_k_dependent_blood_coagulation_factors_table, uuidpat
WHERE  id_geneticvitaminkdependentbloodcoagulationfactorsid IS NULL OR id_geneticvitaminkdependentbloodcoagulationfactorsid NOT GLOB v4
UNION ALL
SELECT 'id_color_table' AS table_name, 'pk' AS column_role, 'id_idcolorid' AS column_name,
       CAST(id_idcolorid AS TEXT) AS column_value,
       CASE WHEN id_idcolorid IS NULL THEN 'null value'
            WHEN length(id_idcolorid) <> 36 THEN 'wrong length: ' || length(id_idcolorid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       id_color_table.rowid AS rowid
FROM   id_color_table, uuidpat
WHERE  id_idcolorid IS NULL OR id_idcolorid NOT GLOB v4
UNION ALL
SELECT 'id_location_table' AS table_name, 'pk' AS column_role, 'id_idlocationid' AS column_name,
       CAST(id_idlocationid AS TEXT) AS column_value,
       CASE WHEN id_idlocationid IS NULL THEN 'null value'
            WHEN length(id_idlocationid) <> 36 THEN 'wrong length: ' || length(id_idlocationid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       id_location_table.rowid AS rowid
FROM   id_location_table, uuidpat
WHERE  id_idlocationid IS NULL OR id_idlocationid NOT GLOB v4
UNION ALL
SELECT 'id_remove_reason_table' AS table_name, 'pk' AS column_role, 'id_idremovereasonid' AS column_name,
       CAST(id_idremovereasonid AS TEXT) AS column_value,
       CASE WHEN id_idremovereasonid IS NULL THEN 'null value'
            WHEN length(id_idremovereasonid) <> 36 THEN 'wrong length: ' || length(id_idremovereasonid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       id_remove_reason_table.rowid AS rowid
FROM   id_remove_reason_table, uuidpat
WHERE  id_idremovereasonid IS NULL OR id_idremovereasonid NOT GLOB v4
UNION ALL
SELECT 'id_type_table' AS table_name, 'pk' AS column_role, 'id_idtypeid' AS column_name,
       CAST(id_idtypeid AS TEXT) AS column_value,
       CASE WHEN id_idtypeid IS NULL THEN 'null value'
            WHEN length(id_idtypeid) <> 36 THEN 'wrong length: ' || length(id_idtypeid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       id_type_table.rowid AS rowid
FROM   id_type_table, uuidpat
WHERE  id_idtypeid IS NULL OR id_idtypeid NOT GLOB v4
UNION ALL
SELECT 'inbreeding_calculation_type_table' AS table_name, 'pk' AS column_role, 'id_inbreedingcalculationtypeid' AS column_name,
       CAST(id_inbreedingcalculationtypeid AS TEXT) AS column_value,
       CASE WHEN id_inbreedingcalculationtypeid IS NULL THEN 'null value'
            WHEN length(id_inbreedingcalculationtypeid) <> 36 THEN 'wrong length: ' || length(id_inbreedingcalculationtypeid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       inbreeding_calculation_type_table.rowid AS rowid
FROM   inbreeding_calculation_type_table, uuidpat
WHERE  id_inbreedingcalculationtypeid IS NULL OR id_inbreedingcalculationtypeid NOT GLOB v4
UNION ALL
SELECT 'lab_test_external_submission_form_table' AS table_name, 'pk' AS column_role, 'id_labtestexternalsubmissionformid' AS column_name,
       CAST(id_labtestexternalsubmissionformid AS TEXT) AS column_value,
       CASE WHEN id_labtestexternalsubmissionformid IS NULL THEN 'null value'
            WHEN length(id_labtestexternalsubmissionformid) <> 36 THEN 'wrong length: ' || length(id_labtestexternalsubmissionformid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       lab_test_external_submission_form_table.rowid AS rowid
FROM   lab_test_external_submission_form_table, uuidpat
WHERE  id_labtestexternalsubmissionformid IS NULL OR id_labtestexternalsubmissionformid NOT GLOB v4
UNION ALL
SELECT 'lab_test_external_submission_form_table' AS table_name, 'fk' AS column_role, 'id_companyid' AS column_name,
       CAST(id_companyid AS TEXT) AS column_value,
       CASE WHEN length(id_companyid) <> 36 THEN 'wrong length: ' || length(id_companyid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       lab_test_external_submission_form_table.rowid AS rowid
FROM   lab_test_external_submission_form_table, uuidpat
WHERE  id_companyid IS NOT NULL AND id_companyid NOT GLOB v4
UNION ALL
SELECT 'lab_test_external_submission_form_table' AS table_name, 'fk' AS column_role, 'id_externalfiletypeid' AS column_name,
       CAST(id_externalfiletypeid AS TEXT) AS column_value,
       CASE WHEN length(id_externalfiletypeid) <> 36 THEN 'wrong length: ' || length(id_externalfiletypeid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       lab_test_external_submission_form_table.rowid AS rowid
FROM   lab_test_external_submission_form_table, uuidpat
WHERE  id_externalfiletypeid IS NOT NULL AND id_externalfiletypeid NOT GLOB v4
UNION ALL
SELECT 'lab_test_external_submission_form_table' AS table_name, 'fk' AS column_role, 'id_tissuetestid' AS column_name,
       CAST(id_tissuetestid AS TEXT) AS column_value,
       CASE WHEN length(id_tissuetestid) <> 36 THEN 'wrong length: ' || length(id_tissuetestid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       lab_test_external_submission_form_table.rowid AS rowid
FROM   lab_test_external_submission_form_table, uuidpat
WHERE  id_tissuetestid IS NOT NULL AND id_tissuetestid NOT GLOB v4
UNION ALL
SELECT 'management_group_table' AS table_name, 'pk' AS column_role, 'id_managementgroupid' AS column_name,
       CAST(id_managementgroupid AS TEXT) AS column_value,
       CASE WHEN id_managementgroupid IS NULL THEN 'null value'
            WHEN length(id_managementgroupid) <> 36 THEN 'wrong length: ' || length(id_managementgroupid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       management_group_table.rowid AS rowid
FROM   management_group_table, uuidpat
WHERE  id_managementgroupid IS NULL OR id_managementgroupid NOT GLOB v4
UNION ALL
SELECT 'management_group_table' AS table_name, 'fk' AS column_role, 'id_companyid' AS column_name,
       CAST(id_companyid AS TEXT) AS column_value,
       CASE WHEN length(id_companyid) <> 36 THEN 'wrong length: ' || length(id_companyid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       management_group_table.rowid AS rowid
FROM   management_group_table, uuidpat
WHERE  id_companyid IS NOT NULL AND id_companyid NOT GLOB v4
UNION ALL
SELECT 'management_group_table' AS table_name, 'fk' AS column_role, 'id_contactid' AS column_name,
       CAST(id_contactid AS TEXT) AS column_value,
       CASE WHEN length(id_contactid) <> 36 THEN 'wrong length: ' || length(id_contactid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       management_group_table.rowid AS rowid
FROM   management_group_table, uuidpat
WHERE  id_contactid IS NOT NULL AND id_contactid NOT GLOB v4
UNION ALL
SELECT 'metadata_table' AS table_name, 'pk' AS column_role, 'id_metadataid' AS column_name,
       CAST(id_metadataid AS TEXT) AS column_value,
       CASE WHEN id_metadataid IS NULL THEN 'null value'
            WHEN length(id_metadataid) <> 36 THEN 'wrong length: ' || length(id_metadataid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       metadata_table.rowid AS rowid
FROM   metadata_table, uuidpat
WHERE  id_metadataid IS NULL OR id_metadataid NOT GLOB v4
UNION ALL
SELECT 'owner_note_table' AS table_name, 'pk' AS column_role, 'id_ownernoteid' AS column_name,
       CAST(id_ownernoteid AS TEXT) AS column_value,
       CASE WHEN id_ownernoteid IS NULL THEN 'null value'
            WHEN length(id_ownernoteid) <> 36 THEN 'wrong length: ' || length(id_ownernoteid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       owner_note_table.rowid AS rowid
FROM   owner_note_table, uuidpat
WHERE  id_ownernoteid IS NULL OR id_ownernoteid NOT GLOB v4
UNION ALL
SELECT 'owner_note_table' AS table_name, 'fk' AS column_role, 'id_owner_id_companyid' AS column_name,
       CAST(id_owner_id_companyid AS TEXT) AS column_value,
       CASE WHEN length(id_owner_id_companyid) <> 36 THEN 'wrong length: ' || length(id_owner_id_companyid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       owner_note_table.rowid AS rowid
FROM   owner_note_table, uuidpat
WHERE  id_owner_id_companyid IS NOT NULL AND id_owner_id_companyid NOT GLOB v4
UNION ALL
SELECT 'owner_note_table' AS table_name, 'fk' AS column_role, 'id_owner_id_contactid' AS column_name,
       CAST(id_owner_id_contactid AS TEXT) AS column_value,
       CASE WHEN length(id_owner_id_contactid) <> 36 THEN 'wrong length: ' || length(id_owner_id_contactid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       owner_note_table.rowid AS rowid
FROM   owner_note_table, uuidpat
WHERE  id_owner_id_contactid IS NOT NULL AND id_owner_id_contactid NOT GLOB v4
UNION ALL
SELECT 'owner_note_table' AS table_name, 'fk' AS column_role, 'id_registry_id_companyid' AS column_name,
       CAST(id_registry_id_companyid AS TEXT) AS column_value,
       CASE WHEN length(id_registry_id_companyid) <> 36 THEN 'wrong length: ' || length(id_registry_id_companyid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       owner_note_table.rowid AS rowid
FROM   owner_note_table, uuidpat
WHERE  id_registry_id_companyid IS NOT NULL AND id_registry_id_companyid NOT GLOB v4
UNION ALL
SELECT 'owner_registration_table' AS table_name, 'pk' AS column_role, 'id_ownerregistrationid' AS column_name,
       CAST(id_ownerregistrationid AS TEXT) AS column_value,
       CASE WHEN id_ownerregistrationid IS NULL THEN 'null value'
            WHEN length(id_ownerregistrationid) <> 36 THEN 'wrong length: ' || length(id_ownerregistrationid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       owner_registration_table.rowid AS rowid
FROM   owner_registration_table, uuidpat
WHERE  id_ownerregistrationid IS NULL OR id_ownerregistrationid NOT GLOB v4
UNION ALL
SELECT 'owner_registration_table' AS table_name, 'fk' AS column_role, 'id_companyid' AS column_name,
       CAST(id_companyid AS TEXT) AS column_value,
       CASE WHEN length(id_companyid) <> 36 THEN 'wrong length: ' || length(id_companyid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       owner_registration_table.rowid AS rowid
FROM   owner_registration_table, uuidpat
WHERE  id_companyid IS NOT NULL AND id_companyid NOT GLOB v4
UNION ALL
SELECT 'owner_registration_table' AS table_name, 'fk' AS column_role, 'id_contactid' AS column_name,
       CAST(id_contactid AS TEXT) AS column_value,
       CASE WHEN length(id_contactid) <> 36 THEN 'wrong length: ' || length(id_contactid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       owner_registration_table.rowid AS rowid
FROM   owner_registration_table, uuidpat
WHERE  id_contactid IS NOT NULL AND id_contactid NOT GLOB v4
UNION ALL
SELECT 'owner_registration_table' AS table_name, 'fk' AS column_role, 'id_flockprefixid' AS column_name,
       CAST(id_flockprefixid AS TEXT) AS column_value,
       CASE WHEN length(id_flockprefixid) <> 36 THEN 'wrong length: ' || length(id_flockprefixid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       owner_registration_table.rowid AS rowid
FROM   owner_registration_table, uuidpat
WHERE  id_flockprefixid IS NOT NULL AND id_flockprefixid NOT GLOB v4
UNION ALL
SELECT 'owner_registration_table' AS table_name, 'fk' AS column_role, 'id_registry_id_companyid' AS column_name,
       CAST(id_registry_id_companyid AS TEXT) AS column_value,
       CASE WHEN length(id_registry_id_companyid) <> 36 THEN 'wrong length: ' || length(id_registry_id_companyid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       owner_registration_table.rowid AS rowid
FROM   owner_registration_table, uuidpat
WHERE  id_registry_id_companyid IS NOT NULL AND id_registry_id_companyid NOT GLOB v4
UNION ALL
SELECT 'owner_registration_table' AS table_name, 'fk' AS column_role, 'id_registrymembershipregionid' AS column_name,
       CAST(id_registrymembershipregionid AS TEXT) AS column_value,
       CASE WHEN length(id_registrymembershipregionid) <> 36 THEN 'wrong length: ' || length(id_registrymembershipregionid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       owner_registration_table.rowid AS rowid
FROM   owner_registration_table, uuidpat
WHERE  id_registrymembershipregionid IS NOT NULL AND id_registrymembershipregionid NOT GLOB v4
UNION ALL
SELECT 'owner_registration_table' AS table_name, 'fk' AS column_role, 'id_registrymembershipstatusid' AS column_name,
       CAST(id_registrymembershipstatusid AS TEXT) AS column_value,
       CASE WHEN length(id_registrymembershipstatusid) <> 36 THEN 'wrong length: ' || length(id_registrymembershipstatusid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       owner_registration_table.rowid AS rowid
FROM   owner_registration_table, uuidpat
WHERE  id_registrymembershipstatusid IS NOT NULL AND id_registrymembershipstatusid NOT GLOB v4
UNION ALL
SELECT 'owner_registration_table' AS table_name, 'fk' AS column_role, 'id_registrymembershiptypeid' AS column_name,
       CAST(id_registrymembershiptypeid AS TEXT) AS column_value,
       CASE WHEN length(id_registrymembershiptypeid) <> 36 THEN 'wrong length: ' || length(id_registrymembershiptypeid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       owner_registration_table.rowid AS rowid
FROM   owner_registration_table, uuidpat
WHERE  id_registrymembershiptypeid IS NOT NULL AND id_registrymembershiptypeid NOT GLOB v4
UNION ALL
SELECT 'owner_registration_table' AS table_name, 'fk' AS column_role, 'id_registryprivacyid' AS column_name,
       CAST(id_registryprivacyid AS TEXT) AS column_value,
       CASE WHEN length(id_registryprivacyid) <> 36 THEN 'wrong length: ' || length(id_registryprivacyid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       owner_registration_table.rowid AS rowid
FROM   owner_registration_table, uuidpat
WHERE  id_registryprivacyid IS NOT NULL AND id_registryprivacyid NOT GLOB v4
UNION ALL
SELECT 'phone_type_table' AS table_name, 'pk' AS column_role, 'id_phonetypeid' AS column_name,
       CAST(id_phonetypeid AS TEXT) AS column_value,
       CASE WHEN id_phonetypeid IS NULL THEN 'null value'
            WHEN length(id_phonetypeid) <> 36 THEN 'wrong length: ' || length(id_phonetypeid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       phone_type_table.rowid AS rowid
FROM   phone_type_table, uuidpat
WHERE  id_phonetypeid IS NULL OR id_phonetypeid NOT GLOB v4
UNION ALL
SELECT 'predefined_notes_table' AS table_name, 'pk' AS column_role, 'id_predefinednotesid' AS column_name,
       CAST(id_predefinednotesid AS TEXT) AS column_value,
       CASE WHEN id_predefinednotesid IS NULL THEN 'null value'
            WHEN length(id_predefinednotesid) <> 36 THEN 'wrong length: ' || length(id_predefinednotesid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       predefined_notes_table.rowid AS rowid
FROM   predefined_notes_table, uuidpat
WHERE  id_predefinednotesid IS NULL OR id_predefinednotesid NOT GLOB v4
UNION ALL
SELECT 'predefined_notes_table' AS table_name, 'fk' AS column_role, 'id_companyid' AS column_name,
       CAST(id_companyid AS TEXT) AS column_value,
       CASE WHEN length(id_companyid) <> 36 THEN 'wrong length: ' || length(id_companyid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       predefined_notes_table.rowid AS rowid
FROM   predefined_notes_table, uuidpat
WHERE  id_companyid IS NOT NULL AND id_companyid NOT GLOB v4
UNION ALL
SELECT 'predefined_notes_table' AS table_name, 'fk' AS column_role, 'id_contactid' AS column_name,
       CAST(id_contactid AS TEXT) AS column_value,
       CASE WHEN length(id_contactid) <> 36 THEN 'wrong length: ' || length(id_contactid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       predefined_notes_table.rowid AS rowid
FROM   predefined_notes_table, uuidpat
WHERE  id_contactid IS NOT NULL AND id_contactid NOT GLOB v4
UNION ALL
SELECT 'premise_jurisdiction_table' AS table_name, 'pk' AS column_role, 'id_premisejurisdictionid' AS column_name,
       CAST(id_premisejurisdictionid AS TEXT) AS column_value,
       CASE WHEN id_premisejurisdictionid IS NULL THEN 'null value'
            WHEN length(id_premisejurisdictionid) <> 36 THEN 'wrong length: ' || length(id_premisejurisdictionid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       premise_jurisdiction_table.rowid AS rowid
FROM   premise_jurisdiction_table, uuidpat
WHERE  id_premisejurisdictionid IS NULL OR id_premisejurisdictionid NOT GLOB v4
UNION ALL
SELECT 'premise_nickname_table' AS table_name, 'pk' AS column_role, 'id_premisenicknameid' AS column_name,
       CAST(id_premisenicknameid AS TEXT) AS column_value,
       CASE WHEN id_premisenicknameid IS NULL THEN 'null value'
            WHEN length(id_premisenicknameid) <> 36 THEN 'wrong length: ' || length(id_premisenicknameid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       premise_nickname_table.rowid AS rowid
FROM   premise_nickname_table, uuidpat
WHERE  id_premisenicknameid IS NULL OR id_premisenicknameid NOT GLOB v4
UNION ALL
SELECT 'premise_nickname_table' AS table_name, 'fk' AS column_role, 'id_companyid' AS column_name,
       CAST(id_companyid AS TEXT) AS column_value,
       CASE WHEN length(id_companyid) <> 36 THEN 'wrong length: ' || length(id_companyid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       premise_nickname_table.rowid AS rowid
FROM   premise_nickname_table, uuidpat
WHERE  id_companyid IS NOT NULL AND id_companyid NOT GLOB v4
UNION ALL
SELECT 'premise_nickname_table' AS table_name, 'fk' AS column_role, 'id_contactid' AS column_name,
       CAST(id_contactid AS TEXT) AS column_value,
       CASE WHEN length(id_contactid) <> 36 THEN 'wrong length: ' || length(id_contactid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       premise_nickname_table.rowid AS rowid
FROM   premise_nickname_table, uuidpat
WHERE  id_contactid IS NOT NULL AND id_contactid NOT GLOB v4
UNION ALL
SELECT 'premise_nickname_table' AS table_name, 'fk' AS column_role, 'id_premiseid' AS column_name,
       CAST(id_premiseid AS TEXT) AS column_value,
       CASE WHEN length(id_premiseid) <> 36 THEN 'wrong length: ' || length(id_premiseid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       premise_nickname_table.rowid AS rowid
FROM   premise_nickname_table, uuidpat
WHERE  id_premiseid IS NOT NULL AND id_premiseid NOT GLOB v4
UNION ALL
SELECT 'premise_table' AS table_name, 'pk' AS column_role, 'id_premiseid' AS column_name,
       CAST(id_premiseid AS TEXT) AS column_value,
       CASE WHEN id_premiseid IS NULL THEN 'null value'
            WHEN length(id_premiseid) <> 36 THEN 'wrong length: ' || length(id_premiseid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       premise_table.rowid AS rowid
FROM   premise_table, uuidpat
WHERE  id_premiseid IS NULL OR id_premiseid NOT GLOB v4
UNION ALL
SELECT 'premise_table' AS table_name, 'fk' AS column_role, 'id_premisejurisdictionid' AS column_name,
       CAST(id_premisejurisdictionid AS TEXT) AS column_value,
       CASE WHEN length(id_premisejurisdictionid) <> 36 THEN 'wrong length: ' || length(id_premisejurisdictionid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       premise_table.rowid AS rowid
FROM   premise_table, uuidpat
WHERE  id_premisejurisdictionid IS NOT NULL AND id_premisejurisdictionid NOT GLOB v4
UNION ALL
SELECT 'premise_table' AS table_name, 'fk' AS column_role, 'id_premisetypeid' AS column_name,
       CAST(id_premisetypeid AS TEXT) AS column_value,
       CASE WHEN length(id_premisetypeid) <> 36 THEN 'wrong length: ' || length(id_premisetypeid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       premise_table.rowid AS rowid
FROM   premise_table, uuidpat
WHERE  id_premisetypeid IS NOT NULL AND id_premisetypeid NOT GLOB v4
UNION ALL
SELECT 'premise_table' AS table_name, 'fk' AS column_role, 'premise_id_countryid' AS column_name,
       CAST(premise_id_countryid AS TEXT) AS column_value,
       CASE WHEN length(premise_id_countryid) <> 36 THEN 'wrong length: ' || length(premise_id_countryid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       premise_table.rowid AS rowid
FROM   premise_table, uuidpat
WHERE  premise_id_countryid IS NOT NULL AND premise_id_countryid NOT GLOB v4
UNION ALL
SELECT 'premise_table' AS table_name, 'fk' AS column_role, 'premise_id_countyid' AS column_name,
       CAST(premise_id_countyid AS TEXT) AS column_value,
       CASE WHEN length(premise_id_countyid) <> 36 THEN 'wrong length: ' || length(premise_id_countyid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       premise_table.rowid AS rowid
FROM   premise_table, uuidpat
WHERE  premise_id_countyid IS NOT NULL AND premise_id_countyid NOT GLOB v4
UNION ALL
SELECT 'premise_table' AS table_name, 'fk' AS column_role, 'premise_id_stateid' AS column_name,
       CAST(premise_id_stateid AS TEXT) AS column_value,
       CASE WHEN length(premise_id_stateid) <> 36 THEN 'wrong length: ' || length(premise_id_stateid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       premise_table.rowid AS rowid
FROM   premise_table, uuidpat
WHERE  premise_id_stateid IS NOT NULL AND premise_id_stateid NOT GLOB v4
UNION ALL
SELECT 'premise_table' AS table_name, 'fk' AS column_role, 'premise_lat_long_id_unitsid' AS column_name,
       CAST(premise_lat_long_id_unitsid AS TEXT) AS column_value,
       CASE WHEN length(premise_lat_long_id_unitsid) <> 36 THEN 'wrong length: ' || length(premise_lat_long_id_unitsid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       premise_table.rowid AS rowid
FROM   premise_table, uuidpat
WHERE  premise_lat_long_id_unitsid IS NOT NULL AND premise_lat_long_id_unitsid NOT GLOB v4
UNION ALL
SELECT 'premise_type_table' AS table_name, 'pk' AS column_role, 'id_premisetypeid' AS column_name,
       CAST(id_premisetypeid AS TEXT) AS column_value,
       CASE WHEN id_premisetypeid IS NULL THEN 'null value'
            WHEN length(id_premisetypeid) <> 36 THEN 'wrong length: ' || length(id_premisetypeid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       premise_type_table.rowid AS rowid
FROM   premise_type_table, uuidpat
WHERE  id_premisetypeid IS NULL OR id_premisetypeid NOT GLOB v4
UNION ALL
SELECT 'registration_type_table' AS table_name, 'pk' AS column_role, 'id_registrationtypeid' AS column_name,
       CAST(id_registrationtypeid AS TEXT) AS column_value,
       CASE WHEN id_registrationtypeid IS NULL THEN 'null value'
            WHEN length(id_registrationtypeid) <> 36 THEN 'wrong length: ' || length(id_registrationtypeid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       registration_type_table.rowid AS rowid
FROM   registration_type_table, uuidpat
WHERE  id_registrationtypeid IS NULL OR id_registrationtypeid NOT GLOB v4
UNION ALL
SELECT 'registration_type_table' AS table_name, 'fk' AS column_role, 'id_registry_id_companyid' AS column_name,
       CAST(id_registry_id_companyid AS TEXT) AS column_value,
       CASE WHEN length(id_registry_id_companyid) <> 36 THEN 'wrong length: ' || length(id_registry_id_companyid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       registration_type_table.rowid AS rowid
FROM   registration_type_table, uuidpat
WHERE  id_registry_id_companyid IS NOT NULL AND id_registry_id_companyid NOT GLOB v4
UNION ALL
SELECT 'registration_type_table' AS table_name, 'fk' AS column_role, 'registration_certificate_id_externalfiletypeid' AS column_name,
       CAST(registration_certificate_id_externalfiletypeid AS TEXT) AS column_value,
       CASE WHEN length(registration_certificate_id_externalfiletypeid) <> 36 THEN 'wrong length: ' || length(registration_certificate_id_externalfiletypeid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       registration_type_table.rowid AS rowid
FROM   registration_type_table, uuidpat
WHERE  registration_certificate_id_externalfiletypeid IS NOT NULL AND registration_certificate_id_externalfiletypeid NOT GLOB v4
UNION ALL
SELECT 'registry_certificate_print_table' AS table_name, 'pk' AS column_role, 'id_registrycertificateprintid' AS column_name,
       CAST(id_registrycertificateprintid AS TEXT) AS column_value,
       CASE WHEN id_registrycertificateprintid IS NULL THEN 'null value'
            WHEN length(id_registrycertificateprintid) <> 36 THEN 'wrong length: ' || length(id_registrycertificateprintid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       registry_certificate_print_table.rowid AS rowid
FROM   registry_certificate_print_table, uuidpat
WHERE  id_registrycertificateprintid IS NULL OR id_registrycertificateprintid NOT GLOB v4
UNION ALL
SELECT 'registry_certificate_print_table' AS table_name, 'fk' AS column_role, 'id_animalid' AS column_name,
       CAST(id_animalid AS TEXT) AS column_value,
       CASE WHEN length(id_animalid) <> 36 THEN 'wrong length: ' || length(id_animalid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       registry_certificate_print_table.rowid AS rowid
FROM   registry_certificate_print_table, uuidpat
WHERE  id_animalid IS NOT NULL AND id_animalid NOT GLOB v4
UNION ALL
SELECT 'registry_certificate_print_table' AS table_name, 'fk' AS column_role, 'id_companyid' AS column_name,
       CAST(id_companyid AS TEXT) AS column_value,
       CASE WHEN length(id_companyid) <> 36 THEN 'wrong length: ' || length(id_companyid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       registry_certificate_print_table.rowid AS rowid
FROM   registry_certificate_print_table, uuidpat
WHERE  id_companyid IS NOT NULL AND id_companyid NOT GLOB v4
UNION ALL
SELECT 'registry_certificate_print_table' AS table_name, 'fk' AS column_role, 'id_registrationtypeid' AS column_name,
       CAST(id_registrationtypeid AS TEXT) AS column_value,
       CASE WHEN length(id_registrationtypeid) <> 36 THEN 'wrong length: ' || length(id_registrationtypeid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       registry_certificate_print_table.rowid AS rowid
FROM   registry_certificate_print_table, uuidpat
WHERE  id_registrationtypeid IS NOT NULL AND id_registrationtypeid NOT GLOB v4
UNION ALL
SELECT 'registry_default_settings_table' AS table_name, 'pk' AS column_role, 'id_registrydefaultsettingsid' AS column_name,
       CAST(id_registrydefaultsettingsid AS TEXT) AS column_value,
       CASE WHEN id_registrydefaultsettingsid IS NULL THEN 'null value'
            WHEN length(id_registrydefaultsettingsid) <> 36 THEN 'wrong length: ' || length(id_registrydefaultsettingsid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       registry_default_settings_table.rowid AS rowid
FROM   registry_default_settings_table, uuidpat
WHERE  id_registrydefaultsettingsid IS NULL OR id_registrydefaultsettingsid NOT GLOB v4
UNION ALL
SELECT 'registry_default_settings_table' AS table_name, 'fk' AS column_role, 'current_id_flockbookid' AS column_name,
       CAST(current_id_flockbookid AS TEXT) AS column_value,
       CASE WHEN length(current_id_flockbookid) <> 36 THEN 'wrong length: ' || length(current_id_flockbookid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       registry_default_settings_table.rowid AS rowid
FROM   registry_default_settings_table, uuidpat
WHERE  current_id_flockbookid IS NOT NULL AND current_id_flockbookid NOT GLOB v4
UNION ALL
SELECT 'registry_default_settings_table' AS table_name, 'fk' AS column_role, 'id_companyid' AS column_name,
       CAST(id_companyid AS TEXT) AS column_value,
       CASE WHEN length(id_companyid) <> 36 THEN 'wrong length: ' || length(id_companyid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       registry_default_settings_table.rowid AS rowid
FROM   registry_default_settings_table, uuidpat
WHERE  id_companyid IS NOT NULL AND id_companyid NOT GLOB v4
UNION ALL
SELECT 'registry_info_table' AS table_name, 'pk' AS column_role, 'id_registryinfoid' AS column_name,
       CAST(id_registryinfoid AS TEXT) AS column_value,
       CASE WHEN id_registryinfoid IS NULL THEN 'null value'
            WHEN length(id_registryinfoid) <> 36 THEN 'wrong length: ' || length(id_registryinfoid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       registry_info_table.rowid AS rowid
FROM   registry_info_table, uuidpat
WHERE  id_registryinfoid IS NULL OR id_registryinfoid NOT GLOB v4
UNION ALL
SELECT 'registry_info_table' AS table_name, 'fk' AS column_role, 'id_breedid' AS column_name,
       CAST(id_breedid AS TEXT) AS column_value,
       CASE WHEN length(id_breedid) <> 36 THEN 'wrong length: ' || length(id_breedid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       registry_info_table.rowid AS rowid
FROM   registry_info_table, uuidpat
WHERE  id_breedid IS NOT NULL AND id_breedid NOT GLOB v4
UNION ALL
SELECT 'registry_info_table' AS table_name, 'fk' AS column_role, 'id_companyid' AS column_name,
       CAST(id_companyid AS TEXT) AS column_value,
       CASE WHEN length(id_companyid) <> 36 THEN 'wrong length: ' || length(id_companyid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       registry_info_table.rowid AS rowid
FROM   registry_info_table, uuidpat
WHERE  id_companyid IS NOT NULL AND id_companyid NOT GLOB v4
UNION ALL
SELECT 'registry_membership_region_table' AS table_name, 'pk' AS column_role, 'id_registrymembershipregionid' AS column_name,
       CAST(id_registrymembershipregionid AS TEXT) AS column_value,
       CASE WHEN id_registrymembershipregionid IS NULL THEN 'null value'
            WHEN length(id_registrymembershipregionid) <> 36 THEN 'wrong length: ' || length(id_registrymembershipregionid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       registry_membership_region_table.rowid AS rowid
FROM   registry_membership_region_table, uuidpat
WHERE  id_registrymembershipregionid IS NULL OR id_registrymembershipregionid NOT GLOB v4
UNION ALL
SELECT 'registry_membership_region_table' AS table_name, 'fk' AS column_role, 'registry_id_companyid' AS column_name,
       CAST(registry_id_companyid AS TEXT) AS column_value,
       CASE WHEN length(registry_id_companyid) <> 36 THEN 'wrong length: ' || length(registry_id_companyid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       registry_membership_region_table.rowid AS rowid
FROM   registry_membership_region_table, uuidpat
WHERE  registry_id_companyid IS NOT NULL AND registry_id_companyid NOT GLOB v4
UNION ALL
SELECT 'registry_membership_status_table' AS table_name, 'pk' AS column_role, 'id_registrymembershipstatusid' AS column_name,
       CAST(id_registrymembershipstatusid AS TEXT) AS column_value,
       CASE WHEN id_registrymembershipstatusid IS NULL THEN 'null value'
            WHEN length(id_registrymembershipstatusid) <> 36 THEN 'wrong length: ' || length(id_registrymembershipstatusid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       registry_membership_status_table.rowid AS rowid
FROM   registry_membership_status_table, uuidpat
WHERE  id_registrymembershipstatusid IS NULL OR id_registrymembershipstatusid NOT GLOB v4
UNION ALL
SELECT 'registry_membership_status_table' AS table_name, 'fk' AS column_role, 'registry_id_companyid' AS column_name,
       CAST(registry_id_companyid AS TEXT) AS column_value,
       CASE WHEN length(registry_id_companyid) <> 36 THEN 'wrong length: ' || length(registry_id_companyid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       registry_membership_status_table.rowid AS rowid
FROM   registry_membership_status_table, uuidpat
WHERE  registry_id_companyid IS NOT NULL AND registry_id_companyid NOT GLOB v4
UNION ALL
SELECT 'registry_membership_type_table' AS table_name, 'pk' AS column_role, 'id_registrymembershiptypeid' AS column_name,
       CAST(id_registrymembershiptypeid AS TEXT) AS column_value,
       CASE WHEN id_registrymembershiptypeid IS NULL THEN 'null value'
            WHEN length(id_registrymembershiptypeid) <> 36 THEN 'wrong length: ' || length(id_registrymembershiptypeid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       registry_membership_type_table.rowid AS rowid
FROM   registry_membership_type_table, uuidpat
WHERE  id_registrymembershiptypeid IS NULL OR id_registrymembershiptypeid NOT GLOB v4
UNION ALL
SELECT 'registry_membership_type_table' AS table_name, 'fk' AS column_role, 'registry_id_companyid' AS column_name,
       CAST(registry_id_companyid AS TEXT) AS column_value,
       CASE WHEN length(registry_id_companyid) <> 36 THEN 'wrong length: ' || length(registry_id_companyid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       registry_membership_type_table.rowid AS rowid
FROM   registry_membership_type_table, uuidpat
WHERE  registry_id_companyid IS NOT NULL AND registry_id_companyid NOT GLOB v4
UNION ALL
SELECT 'registry_privacy_table' AS table_name, 'pk' AS column_role, 'id_registryprivacyid' AS column_name,
       CAST(id_registryprivacyid AS TEXT) AS column_value,
       CASE WHEN id_registryprivacyid IS NULL THEN 'null value'
            WHEN length(id_registryprivacyid) <> 36 THEN 'wrong length: ' || length(id_registryprivacyid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       registry_privacy_table.rowid AS rowid
FROM   registry_privacy_table, uuidpat
WHERE  id_registryprivacyid IS NULL OR id_registryprivacyid NOT GLOB v4
UNION ALL
SELECT 'registry_privacy_table' AS table_name, 'fk' AS column_role, 'registry_id_companyid' AS column_name,
       CAST(registry_id_companyid AS TEXT) AS column_value,
       CASE WHEN length(registry_id_companyid) <> 36 THEN 'wrong length: ' || length(registry_id_companyid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       registry_privacy_table.rowid AS rowid
FROM   registry_privacy_table, uuidpat
WHERE  registry_id_companyid IS NOT NULL AND registry_id_companyid NOT GLOB v4
UNION ALL
SELECT 'related_registry_table' AS table_name, 'pk' AS column_role, 'primary_registry_id_companyid' AS column_name,
       CAST(primary_registry_id_companyid AS TEXT) AS column_value,
       CASE WHEN primary_registry_id_companyid IS NULL THEN 'null value'
            WHEN length(primary_registry_id_companyid) <> 36 THEN 'wrong length: ' || length(primary_registry_id_companyid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       related_registry_table.rowid AS rowid
FROM   related_registry_table, uuidpat
WHERE  primary_registry_id_companyid IS NULL OR primary_registry_id_companyid NOT GLOB v4
UNION ALL
SELECT 'related_registry_table' AS table_name, 'pk' AS column_role, 'related_registry_id_companyid' AS column_name,
       CAST(related_registry_id_companyid AS TEXT) AS column_value,
       CASE WHEN related_registry_id_companyid IS NULL THEN 'null value'
            WHEN length(related_registry_id_companyid) <> 36 THEN 'wrong length: ' || length(related_registry_id_companyid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       related_registry_table.rowid AS rowid
FROM   related_registry_table, uuidpat
WHERE  related_registry_id_companyid IS NULL OR related_registry_id_companyid NOT GLOB v4
UNION ALL
SELECT 'saved_evaluations_table' AS table_name, 'pk' AS column_role, 'id_savedevaluationsid' AS column_name,
       CAST(id_savedevaluationsid AS TEXT) AS column_value,
       CASE WHEN id_savedevaluationsid IS NULL THEN 'null value'
            WHEN length(id_savedevaluationsid) <> 36 THEN 'wrong length: ' || length(id_savedevaluationsid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       saved_evaluations_table.rowid AS rowid
FROM   saved_evaluations_table, uuidpat
WHERE  id_savedevaluationsid IS NULL OR id_savedevaluationsid NOT GLOB v4
UNION ALL
SELECT 'saved_evaluations_table' AS table_name, 'fk' AS column_role, 'saved_evaluation_id_companyid' AS column_name,
       CAST(saved_evaluation_id_companyid AS TEXT) AS column_value,
       CASE WHEN length(saved_evaluation_id_companyid) <> 36 THEN 'wrong length: ' || length(saved_evaluation_id_companyid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       saved_evaluations_table.rowid AS rowid
FROM   saved_evaluations_table, uuidpat
WHERE  saved_evaluation_id_companyid IS NOT NULL AND saved_evaluation_id_companyid NOT GLOB v4
UNION ALL
SELECT 'saved_evaluations_table' AS table_name, 'fk' AS column_role, 'saved_evaluation_id_contactid' AS column_name,
       CAST(saved_evaluation_id_contactid AS TEXT) AS column_value,
       CASE WHEN length(saved_evaluation_id_contactid) <> 36 THEN 'wrong length: ' || length(saved_evaluation_id_contactid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       saved_evaluations_table.rowid AS rowid
FROM   saved_evaluations_table, uuidpat
WHERE  saved_evaluation_id_contactid IS NOT NULL AND saved_evaluation_id_contactid NOT GLOB v4
UNION ALL
SELECT 'saved_evaluations_table' AS table_name, 'fk' AS column_role, 'trait_name01' AS column_name,
       CAST(trait_name01 AS TEXT) AS column_value,
       CASE WHEN length(trait_name01) <> 36 THEN 'wrong length: ' || length(trait_name01)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       saved_evaluations_table.rowid AS rowid
FROM   saved_evaluations_table, uuidpat
WHERE  trait_name01 IS NOT NULL AND trait_name01 NOT GLOB v4
UNION ALL
SELECT 'saved_evaluations_table' AS table_name, 'fk' AS column_role, 'trait_name02' AS column_name,
       CAST(trait_name02 AS TEXT) AS column_value,
       CASE WHEN length(trait_name02) <> 36 THEN 'wrong length: ' || length(trait_name02)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       saved_evaluations_table.rowid AS rowid
FROM   saved_evaluations_table, uuidpat
WHERE  trait_name02 IS NOT NULL AND trait_name02 NOT GLOB v4
UNION ALL
SELECT 'saved_evaluations_table' AS table_name, 'fk' AS column_role, 'trait_name03' AS column_name,
       CAST(trait_name03 AS TEXT) AS column_value,
       CASE WHEN length(trait_name03) <> 36 THEN 'wrong length: ' || length(trait_name03)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       saved_evaluations_table.rowid AS rowid
FROM   saved_evaluations_table, uuidpat
WHERE  trait_name03 IS NOT NULL AND trait_name03 NOT GLOB v4
UNION ALL
SELECT 'saved_evaluations_table' AS table_name, 'fk' AS column_role, 'trait_name04' AS column_name,
       CAST(trait_name04 AS TEXT) AS column_value,
       CASE WHEN length(trait_name04) <> 36 THEN 'wrong length: ' || length(trait_name04)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       saved_evaluations_table.rowid AS rowid
FROM   saved_evaluations_table, uuidpat
WHERE  trait_name04 IS NOT NULL AND trait_name04 NOT GLOB v4
UNION ALL
SELECT 'saved_evaluations_table' AS table_name, 'fk' AS column_role, 'trait_name05' AS column_name,
       CAST(trait_name05 AS TEXT) AS column_value,
       CASE WHEN length(trait_name05) <> 36 THEN 'wrong length: ' || length(trait_name05)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       saved_evaluations_table.rowid AS rowid
FROM   saved_evaluations_table, uuidpat
WHERE  trait_name05 IS NOT NULL AND trait_name05 NOT GLOB v4
UNION ALL
SELECT 'saved_evaluations_table' AS table_name, 'fk' AS column_role, 'trait_name06' AS column_name,
       CAST(trait_name06 AS TEXT) AS column_value,
       CASE WHEN length(trait_name06) <> 36 THEN 'wrong length: ' || length(trait_name06)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       saved_evaluations_table.rowid AS rowid
FROM   saved_evaluations_table, uuidpat
WHERE  trait_name06 IS NOT NULL AND trait_name06 NOT GLOB v4
UNION ALL
SELECT 'saved_evaluations_table' AS table_name, 'fk' AS column_role, 'trait_name07' AS column_name,
       CAST(trait_name07 AS TEXT) AS column_value,
       CASE WHEN length(trait_name07) <> 36 THEN 'wrong length: ' || length(trait_name07)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       saved_evaluations_table.rowid AS rowid
FROM   saved_evaluations_table, uuidpat
WHERE  trait_name07 IS NOT NULL AND trait_name07 NOT GLOB v4
UNION ALL
SELECT 'saved_evaluations_table' AS table_name, 'fk' AS column_role, 'trait_name08' AS column_name,
       CAST(trait_name08 AS TEXT) AS column_value,
       CASE WHEN length(trait_name08) <> 36 THEN 'wrong length: ' || length(trait_name08)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       saved_evaluations_table.rowid AS rowid
FROM   saved_evaluations_table, uuidpat
WHERE  trait_name08 IS NOT NULL AND trait_name08 NOT GLOB v4
UNION ALL
SELECT 'saved_evaluations_table' AS table_name, 'fk' AS column_role, 'trait_name09' AS column_name,
       CAST(trait_name09 AS TEXT) AS column_value,
       CASE WHEN length(trait_name09) <> 36 THEN 'wrong length: ' || length(trait_name09)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       saved_evaluations_table.rowid AS rowid
FROM   saved_evaluations_table, uuidpat
WHERE  trait_name09 IS NOT NULL AND trait_name09 NOT GLOB v4
UNION ALL
SELECT 'saved_evaluations_table' AS table_name, 'fk' AS column_role, 'trait_name10' AS column_name,
       CAST(trait_name10 AS TEXT) AS column_value,
       CASE WHEN length(trait_name10) <> 36 THEN 'wrong length: ' || length(trait_name10)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       saved_evaluations_table.rowid AS rowid
FROM   saved_evaluations_table, uuidpat
WHERE  trait_name10 IS NOT NULL AND trait_name10 NOT GLOB v4
UNION ALL
SELECT 'saved_evaluations_table' AS table_name, 'fk' AS column_role, 'trait_name11' AS column_name,
       CAST(trait_name11 AS TEXT) AS column_value,
       CASE WHEN length(trait_name11) <> 36 THEN 'wrong length: ' || length(trait_name11)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       saved_evaluations_table.rowid AS rowid
FROM   saved_evaluations_table, uuidpat
WHERE  trait_name11 IS NOT NULL AND trait_name11 NOT GLOB v4
UNION ALL
SELECT 'saved_evaluations_table' AS table_name, 'fk' AS column_role, 'trait_name12' AS column_name,
       CAST(trait_name12 AS TEXT) AS column_value,
       CASE WHEN length(trait_name12) <> 36 THEN 'wrong length: ' || length(trait_name12)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       saved_evaluations_table.rowid AS rowid
FROM   saved_evaluations_table, uuidpat
WHERE  trait_name12 IS NOT NULL AND trait_name12 NOT GLOB v4
UNION ALL
SELECT 'saved_evaluations_table' AS table_name, 'fk' AS column_role, 'trait_name13' AS column_name,
       CAST(trait_name13 AS TEXT) AS column_value,
       CASE WHEN length(trait_name13) <> 36 THEN 'wrong length: ' || length(trait_name13)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       saved_evaluations_table.rowid AS rowid
FROM   saved_evaluations_table, uuidpat
WHERE  trait_name13 IS NOT NULL AND trait_name13 NOT GLOB v4
UNION ALL
SELECT 'saved_evaluations_table' AS table_name, 'fk' AS column_role, 'trait_name14' AS column_name,
       CAST(trait_name14 AS TEXT) AS column_value,
       CASE WHEN length(trait_name14) <> 36 THEN 'wrong length: ' || length(trait_name14)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       saved_evaluations_table.rowid AS rowid
FROM   saved_evaluations_table, uuidpat
WHERE  trait_name14 IS NOT NULL AND trait_name14 NOT GLOB v4
UNION ALL
SELECT 'saved_evaluations_table' AS table_name, 'fk' AS column_role, 'trait_name15' AS column_name,
       CAST(trait_name15 AS TEXT) AS column_value,
       CASE WHEN length(trait_name15) <> 36 THEN 'wrong length: ' || length(trait_name15)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       saved_evaluations_table.rowid AS rowid
FROM   saved_evaluations_table, uuidpat
WHERE  trait_name15 IS NOT NULL AND trait_name15 NOT GLOB v4
UNION ALL
SELECT 'saved_evaluations_table' AS table_name, 'fk' AS column_role, 'trait_name16' AS column_name,
       CAST(trait_name16 AS TEXT) AS column_value,
       CASE WHEN length(trait_name16) <> 36 THEN 'wrong length: ' || length(trait_name16)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       saved_evaluations_table.rowid AS rowid
FROM   saved_evaluations_table, uuidpat
WHERE  trait_name16 IS NOT NULL AND trait_name16 NOT GLOB v4
UNION ALL
SELECT 'saved_evaluations_table' AS table_name, 'fk' AS column_role, 'trait_name17' AS column_name,
       CAST(trait_name17 AS TEXT) AS column_value,
       CASE WHEN length(trait_name17) <> 36 THEN 'wrong length: ' || length(trait_name17)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       saved_evaluations_table.rowid AS rowid
FROM   saved_evaluations_table, uuidpat
WHERE  trait_name17 IS NOT NULL AND trait_name17 NOT GLOB v4
UNION ALL
SELECT 'saved_evaluations_table' AS table_name, 'fk' AS column_role, 'trait_name18' AS column_name,
       CAST(trait_name18 AS TEXT) AS column_value,
       CASE WHEN length(trait_name18) <> 36 THEN 'wrong length: ' || length(trait_name18)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       saved_evaluations_table.rowid AS rowid
FROM   saved_evaluations_table, uuidpat
WHERE  trait_name18 IS NOT NULL AND trait_name18 NOT GLOB v4
UNION ALL
SELECT 'saved_evaluations_table' AS table_name, 'fk' AS column_role, 'trait_name19' AS column_name,
       CAST(trait_name19 AS TEXT) AS column_value,
       CASE WHEN length(trait_name19) <> 36 THEN 'wrong length: ' || length(trait_name19)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       saved_evaluations_table.rowid AS rowid
FROM   saved_evaluations_table, uuidpat
WHERE  trait_name19 IS NOT NULL AND trait_name19 NOT GLOB v4
UNION ALL
SELECT 'saved_evaluations_table' AS table_name, 'fk' AS column_role, 'trait_name20' AS column_name,
       CAST(trait_name20 AS TEXT) AS column_value,
       CASE WHEN length(trait_name20) <> 36 THEN 'wrong length: ' || length(trait_name20)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       saved_evaluations_table.rowid AS rowid
FROM   saved_evaluations_table, uuidpat
WHERE  trait_name20 IS NOT NULL AND trait_name20 NOT GLOB v4
UNION ALL
SELECT 'saved_evaluations_table' AS table_name, 'fk' AS column_role, 'trait_units11' AS column_name,
       CAST(trait_units11 AS TEXT) AS column_value,
       CASE WHEN length(trait_units11) <> 36 THEN 'wrong length: ' || length(trait_units11)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       saved_evaluations_table.rowid AS rowid
FROM   saved_evaluations_table, uuidpat
WHERE  trait_units11 IS NOT NULL AND trait_units11 NOT GLOB v4
UNION ALL
SELECT 'saved_evaluations_table' AS table_name, 'fk' AS column_role, 'trait_units12' AS column_name,
       CAST(trait_units12 AS TEXT) AS column_value,
       CASE WHEN length(trait_units12) <> 36 THEN 'wrong length: ' || length(trait_units12)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       saved_evaluations_table.rowid AS rowid
FROM   saved_evaluations_table, uuidpat
WHERE  trait_units12 IS NOT NULL AND trait_units12 NOT GLOB v4
UNION ALL
SELECT 'saved_evaluations_table' AS table_name, 'fk' AS column_role, 'trait_units13' AS column_name,
       CAST(trait_units13 AS TEXT) AS column_value,
       CASE WHEN length(trait_units13) <> 36 THEN 'wrong length: ' || length(trait_units13)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       saved_evaluations_table.rowid AS rowid
FROM   saved_evaluations_table, uuidpat
WHERE  trait_units13 IS NOT NULL AND trait_units13 NOT GLOB v4
UNION ALL
SELECT 'saved_evaluations_table' AS table_name, 'fk' AS column_role, 'trait_units14' AS column_name,
       CAST(trait_units14 AS TEXT) AS column_value,
       CASE WHEN length(trait_units14) <> 36 THEN 'wrong length: ' || length(trait_units14)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       saved_evaluations_table.rowid AS rowid
FROM   saved_evaluations_table, uuidpat
WHERE  trait_units14 IS NOT NULL AND trait_units14 NOT GLOB v4
UNION ALL
SELECT 'saved_evaluations_table' AS table_name, 'fk' AS column_role, 'trait_units15' AS column_name,
       CAST(trait_units15 AS TEXT) AS column_value,
       CASE WHEN length(trait_units15) <> 36 THEN 'wrong length: ' || length(trait_units15)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       saved_evaluations_table.rowid AS rowid
FROM   saved_evaluations_table, uuidpat
WHERE  trait_units15 IS NOT NULL AND trait_units15 NOT GLOB v4
UNION ALL
SELECT 'scrapie_flock_number_table' AS table_name, 'pk' AS column_role, 'id_scrapieflocknumberid' AS column_name,
       CAST(id_scrapieflocknumberid AS TEXT) AS column_value,
       CASE WHEN id_scrapieflocknumberid IS NULL THEN 'null value'
            WHEN length(id_scrapieflocknumberid) <> 36 THEN 'wrong length: ' || length(id_scrapieflocknumberid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       scrapie_flock_number_table.rowid AS rowid
FROM   scrapie_flock_number_table, uuidpat
WHERE  id_scrapieflocknumberid IS NULL OR id_scrapieflocknumberid NOT GLOB v4
UNION ALL
SELECT 'scrapie_flock_owner_table' AS table_name, 'pk' AS column_role, 'id_scrapieflockownerid' AS column_name,
       CAST(id_scrapieflockownerid AS TEXT) AS column_value,
       CASE WHEN id_scrapieflockownerid IS NULL THEN 'null value'
            WHEN length(id_scrapieflockownerid) <> 36 THEN 'wrong length: ' || length(id_scrapieflockownerid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       scrapie_flock_owner_table.rowid AS rowid
FROM   scrapie_flock_owner_table, uuidpat
WHERE  id_scrapieflockownerid IS NULL OR id_scrapieflockownerid NOT GLOB v4
UNION ALL
SELECT 'scrapie_flock_owner_table' AS table_name, 'fk' AS column_role, 'owner_id_companyid' AS column_name,
       CAST(owner_id_companyid AS TEXT) AS column_value,
       CASE WHEN length(owner_id_companyid) <> 36 THEN 'wrong length: ' || length(owner_id_companyid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       scrapie_flock_owner_table.rowid AS rowid
FROM   scrapie_flock_owner_table, uuidpat
WHERE  owner_id_companyid IS NOT NULL AND owner_id_companyid NOT GLOB v4
UNION ALL
SELECT 'scrapie_flock_owner_table' AS table_name, 'fk' AS column_role, 'owner_id_contactid' AS column_name,
       CAST(owner_id_contactid AS TEXT) AS column_value,
       CASE WHEN length(owner_id_contactid) <> 36 THEN 'wrong length: ' || length(owner_id_contactid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       scrapie_flock_owner_table.rowid AS rowid
FROM   scrapie_flock_owner_table, uuidpat
WHERE  owner_id_contactid IS NOT NULL AND owner_id_contactid NOT GLOB v4
UNION ALL
SELECT 'semen_extender_table' AS table_name, 'pk' AS column_role, 'id_semenextenderid' AS column_name,
       CAST(id_semenextenderid AS TEXT) AS column_value,
       CASE WHEN id_semenextenderid IS NULL THEN 'null value'
            WHEN length(id_semenextenderid) <> 36 THEN 'wrong length: ' || length(id_semenextenderid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       semen_extender_table.rowid AS rowid
FROM   semen_extender_table, uuidpat
WHERE  id_semenextenderid IS NULL OR id_semenextenderid NOT GLOB v4
UNION ALL
SELECT 'service_type_table' AS table_name, 'pk' AS column_role, 'id_servicetypeid' AS column_name,
       CAST(id_servicetypeid AS TEXT) AS column_value,
       CASE WHEN id_servicetypeid IS NULL THEN 'null value'
            WHEN length(id_servicetypeid) <> 36 THEN 'wrong length: ' || length(id_servicetypeid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       service_type_table.rowid AS rowid
FROM   service_type_table, uuidpat
WHERE  id_servicetypeid IS NULL OR id_servicetypeid NOT GLOB v4
UNION ALL
SELECT 'sex_table' AS table_name, 'pk' AS column_role, 'id_sexid' AS column_name,
       CAST(id_sexid AS TEXT) AS column_value,
       CASE WHEN id_sexid IS NULL THEN 'null value'
            WHEN length(id_sexid) <> 36 THEN 'wrong length: ' || length(id_sexid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       sex_table.rowid AS rowid
FROM   sex_table, uuidpat
WHERE  id_sexid IS NULL OR id_sexid NOT GLOB v4
UNION ALL
SELECT 'sex_table' AS table_name, 'fk' AS column_role, 'id_speciesid' AS column_name,
       CAST(id_speciesid AS TEXT) AS column_value,
       CASE WHEN length(id_speciesid) <> 36 THEN 'wrong length: ' || length(id_speciesid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       sex_table.rowid AS rowid
FROM   sex_table, uuidpat
WHERE  id_speciesid IS NOT NULL AND id_speciesid NOT GLOB v4
UNION ALL
SELECT 'sheep_ebv_nsip_lambplan_cross_reference_table' AS table_name, 'pk' AS column_role, 'id_sheepebvnsiplambplancrossreferenceid' AS column_name,
       CAST(id_sheepebvnsiplambplancrossreferenceid AS TEXT) AS column_value,
       CASE WHEN id_sheepebvnsiplambplancrossreferenceid IS NULL THEN 'null value'
            WHEN length(id_sheepebvnsiplambplancrossreferenceid) <> 36 THEN 'wrong length: ' || length(id_sheepebvnsiplambplancrossreferenceid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       sheep_ebv_nsip_lambplan_cross_reference_table.rowid AS rowid
FROM   sheep_ebv_nsip_lambplan_cross_reference_table, uuidpat
WHERE  id_sheepebvnsiplambplancrossreferenceid IS NULL OR id_sheepebvnsiplambplancrossreferenceid NOT GLOB v4
UNION ALL
SELECT 'sheep_fleece_weight_adjustment_table' AS table_name, 'pk' AS column_role, 'id_sheepfleeceweightadjustmentid' AS column_name,
       CAST(id_sheepfleeceweightadjustmentid AS TEXT) AS column_value,
       CASE WHEN id_sheepfleeceweightadjustmentid IS NULL THEN 'null value'
            WHEN length(id_sheepfleeceweightadjustmentid) <> 36 THEN 'wrong length: ' || length(id_sheepfleeceweightadjustmentid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       sheep_fleece_weight_adjustment_table.rowid AS rowid
FROM   sheep_fleece_weight_adjustment_table, uuidpat
WHERE  id_sheepfleeceweightadjustmentid IS NULL OR id_sheepfleeceweightadjustmentid NOT GLOB v4
UNION ALL
SELECT 'sheep_lambs_born_adjustment_table' AS table_name, 'pk' AS column_role, 'id_sheeplambsbornadjustmentid' AS column_name,
       CAST(id_sheeplambsbornadjustmentid AS TEXT) AS column_value,
       CASE WHEN id_sheeplambsbornadjustmentid IS NULL THEN 'null value'
            WHEN length(id_sheeplambsbornadjustmentid) <> 36 THEN 'wrong length: ' || length(id_sheeplambsbornadjustmentid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       sheep_lambs_born_adjustment_table.rowid AS rowid
FROM   sheep_lambs_born_adjustment_table, uuidpat
WHERE  id_sheeplambsbornadjustmentid IS NULL OR id_sheeplambsbornadjustmentid NOT GLOB v4
UNION ALL
SELECT 'sheep_nsip_ebv_table' AS table_name, 'pk' AS column_role, 'id_sheepnsipebvid' AS column_name,
       CAST(id_sheepnsipebvid AS TEXT) AS column_value,
       CASE WHEN id_sheepnsipebvid IS NULL THEN 'null value'
            WHEN length(id_sheepnsipebvid) <> 36 THEN 'wrong length: ' || length(id_sheepnsipebvid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       sheep_nsip_ebv_table.rowid AS rowid
FROM   sheep_nsip_ebv_table, uuidpat
WHERE  id_sheepnsipebvid IS NULL OR id_sheepnsipebvid NOT GLOB v4
UNION ALL
SELECT 'sheep_nsip_ebv_table' AS table_name, 'fk' AS column_role, 'id_animalid' AS column_name,
       CAST(id_animalid AS TEXT) AS column_value,
       CASE WHEN length(id_animalid) <> 36 THEN 'wrong length: ' || length(id_animalid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       sheep_nsip_ebv_table.rowid AS rowid
FROM   sheep_nsip_ebv_table, uuidpat
WHERE  id_animalid IS NOT NULL AND id_animalid NOT GLOB v4
UNION ALL
SELECT 'sheep_nsip_ebv_table' AS table_name, 'fk' AS column_role, 'id_ebvcalculationmethodid' AS column_name,
       CAST(id_ebvcalculationmethodid AS TEXT) AS column_value,
       CASE WHEN length(id_ebvcalculationmethodid) <> 36 THEN 'wrong length: ' || length(id_ebvcalculationmethodid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       sheep_nsip_ebv_table.rowid AS rowid
FROM   sheep_nsip_ebv_table, uuidpat
WHERE  id_ebvcalculationmethodid IS NOT NULL AND id_ebvcalculationmethodid NOT GLOB v4
UNION ALL
SELECT 'sheep_weaning_adjustment_table' AS table_name, 'pk' AS column_role, 'id_sheepweaningadjustmentid' AS column_name,
       CAST(id_sheepweaningadjustmentid AS TEXT) AS column_value,
       CASE WHEN id_sheepweaningadjustmentid IS NULL THEN 'null value'
            WHEN length(id_sheepweaningadjustmentid) <> 36 THEN 'wrong length: ' || length(id_sheepweaningadjustmentid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       sheep_weaning_adjustment_table.rowid AS rowid
FROM   sheep_weaning_adjustment_table, uuidpat
WHERE  id_sheepweaningadjustmentid IS NULL OR id_sheepweaningadjustmentid NOT GLOB v4
UNION ALL
SELECT 'species_table' AS table_name, 'pk' AS column_role, 'id_speciesid' AS column_name,
       CAST(id_speciesid AS TEXT) AS column_value,
       CASE WHEN id_speciesid IS NULL THEN 'null value'
            WHEN length(id_speciesid) <> 36 THEN 'wrong length: ' || length(id_speciesid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       species_table.rowid AS rowid
FROM   species_table, uuidpat
WHERE  id_speciesid IS NULL OR id_speciesid NOT GLOB v4
UNION ALL
SELECT 'state_table' AS table_name, 'pk' AS column_role, 'id_stateid' AS column_name,
       CAST(id_stateid AS TEXT) AS column_value,
       CASE WHEN id_stateid IS NULL THEN 'null value'
            WHEN length(id_stateid) <> 36 THEN 'wrong length: ' || length(id_stateid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       state_table.rowid AS rowid
FROM   state_table, uuidpat
WHERE  id_stateid IS NULL OR id_stateid NOT GLOB v4
UNION ALL
SELECT 'state_table' AS table_name, 'fk' AS column_role, 'id_countryid' AS column_name,
       CAST(id_countryid AS TEXT) AS column_value,
       CASE WHEN length(id_countryid) <> 36 THEN 'wrong length: ' || length(id_countryid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       state_table.rowid AS rowid
FROM   state_table, uuidpat
WHERE  id_countryid IS NOT NULL AND id_countryid NOT GLOB v4
UNION ALL
SELECT 'tissue_sample_container_type_table' AS table_name, 'pk' AS column_role, 'id_tissuesamplecontainertypeid' AS column_name,
       CAST(id_tissuesamplecontainertypeid AS TEXT) AS column_value,
       CASE WHEN id_tissuesamplecontainertypeid IS NULL THEN 'null value'
            WHEN length(id_tissuesamplecontainertypeid) <> 36 THEN 'wrong length: ' || length(id_tissuesamplecontainertypeid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       tissue_sample_container_type_table.rowid AS rowid
FROM   tissue_sample_container_type_table, uuidpat
WHERE  id_tissuesamplecontainertypeid IS NULL OR id_tissuesamplecontainertypeid NOT GLOB v4
UNION ALL
SELECT 'tissue_sample_type_table' AS table_name, 'pk' AS column_role, 'id_tissuesampletypeid' AS column_name,
       CAST(id_tissuesampletypeid AS TEXT) AS column_value,
       CASE WHEN id_tissuesampletypeid IS NULL THEN 'null value'
            WHEN length(id_tissuesampletypeid) <> 36 THEN 'wrong length: ' || length(id_tissuesampletypeid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       tissue_sample_type_table.rowid AS rowid
FROM   tissue_sample_type_table, uuidpat
WHERE  id_tissuesampletypeid IS NULL OR id_tissuesampletypeid NOT GLOB v4
UNION ALL
SELECT 'tissue_test_table' AS table_name, 'pk' AS column_role, 'id_tissuetestid' AS column_name,
       CAST(id_tissuetestid AS TEXT) AS column_value,
       CASE WHEN id_tissuetestid IS NULL THEN 'null value'
            WHEN length(id_tissuetestid) <> 36 THEN 'wrong length: ' || length(id_tissuetestid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       tissue_test_table.rowid AS rowid
FROM   tissue_test_table, uuidpat
WHERE  id_tissuetestid IS NULL OR id_tissuetestid NOT GLOB v4
UNION ALL
SELECT 'transfer_reason_table' AS table_name, 'pk' AS column_role, 'id_transferreasonid' AS column_name,
       CAST(id_transferreasonid AS TEXT) AS column_value,
       CASE WHEN id_transferreasonid IS NULL THEN 'null value'
            WHEN length(id_transferreasonid) <> 36 THEN 'wrong length: ' || length(id_transferreasonid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       transfer_reason_table.rowid AS rowid
FROM   transfer_reason_table, uuidpat
WHERE  id_transferreasonid IS NULL OR id_transferreasonid NOT GLOB v4
UNION ALL
SELECT 'transfer_reason_table' AS table_name, 'fk' AS column_role, 'id_registry_id_companyid' AS column_name,
       CAST(id_registry_id_companyid AS TEXT) AS column_value,
       CASE WHEN length(id_registry_id_companyid) <> 36 THEN 'wrong length: ' || length(id_registry_id_companyid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       transfer_reason_table.rowid AS rowid
FROM   transfer_reason_table, uuidpat
WHERE  id_registry_id_companyid IS NOT NULL AND id_registry_id_companyid NOT GLOB v4
UNION ALL
SELECT 'units_table' AS table_name, 'pk' AS column_role, 'id_unitsid' AS column_name,
       CAST(id_unitsid AS TEXT) AS column_value,
       CASE WHEN id_unitsid IS NULL THEN 'null value'
            WHEN length(id_unitsid) <> 36 THEN 'wrong length: ' || length(id_unitsid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       units_table.rowid AS rowid
FROM   units_table, uuidpat
WHERE  id_unitsid IS NULL OR id_unitsid NOT GLOB v4
UNION ALL
SELECT 'units_table' AS table_name, 'fk' AS column_role, 'id_unitstypeid' AS column_name,
       CAST(id_unitstypeid AS TEXT) AS column_value,
       CASE WHEN length(id_unitstypeid) <> 36 THEN 'wrong length: ' || length(id_unitstypeid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       units_table.rowid AS rowid
FROM   units_table, uuidpat
WHERE  id_unitstypeid IS NOT NULL AND id_unitstypeid NOT GLOB v4
UNION ALL
SELECT 'units_type_table' AS table_name, 'pk' AS column_role, 'id_unitstypeid' AS column_name,
       CAST(id_unitstypeid AS TEXT) AS column_value,
       CASE WHEN id_unitstypeid IS NULL THEN 'null value'
            WHEN length(id_unitstypeid) <> 36 THEN 'wrong length: ' || length(id_unitstypeid)
            ELSE 'not a valid v4 uuid' END AS violation_reason,
       units_type_table.rowid AS rowid
FROM   units_type_table, uuidpat
WHERE  id_unitstypeid IS NULL OR id_unitstypeid NOT GLOB v4
;
