/**
	This script migrates a v6.1.0 AnimalTrakker Database to v6.1.1.

	THINGS TO NOTE:

	- As different script execution environments (UIs, CLIs, etc.) handle transactions differently,
		it is assumed that the client is handling the following:
		- Foreign keys should be disabled before running the script and re-enabled after it completes
			PRAGMA FOREIGN_KEYS = 0; later followed by PRAGMA FOREIGN_KEYS = 1;
		- Transaction management is either handled by the environment (many UIs automatically wrap
			script execution in transactions) or the client is specifically beginning and
			committing transactions.

	- Aside from the point above regarding destructive operations, this script aims to be idempotent
		and any updates to the script should aim to keep the script idempotent.
**/

--------------------------------------------------------------------------------------
-- Use some DDL and trigger tricks to check the current version is 6.1.0
--------------------------------------------------------------------------------------

/**
 * Because SQLite does not provide for even the most basic of
 * procedural programming elements, we perform a dummy insertion
 * into a dummy table to run a query to check the current version
 * and raise an error to stop the migration if we are not
 * attempting to migrate from the proper version.
 *
 * Yes, this is hacky.
 */

-- Drop shim elements if they exist from a previous run

DROP TABLE IF EXISTS ATRKKR_VERSION_CHECK_SHIM_TABLE;
DROP TRIGGER IF EXISTS ATRKKR_VERSION_CHECK_SHIM_TRIGGER;

-- Create the shim elements for raising errors to stop script if version is not 6.1.0

CREATE TABLE ATRKKR_VERSION_CHECK_SHIM_TABLE ("version_check_shim" NUMBER);
CREATE TRIGGER ATRKKR_VERSION_CHECK_SHIM_TRIGGER
BEFORE INSERT ON ATRKKR_VERSION_CHECK_SHIM_TABLE
WHEN '6.1.0' <> (SELECT property_value FROM metadata_table WHERE id_metadataid = '59e2a273-8755-4e59-81ee-a4c941755df9' LIMIT 1)
BEGIN
	SELECT RAISE(ROLLBACK, 'Current version is not 6.1.0');
END;

-- Do a dummy insert to activate the shim error reporting if version is not 6.1.0

INSERT INTO ATRKKR_VERSION_CHECK_SHIM_TABLE VALUES (1);

-- If the error reporting does not rollback the transaction, drop the shim elements.

DROP TRIGGER ATRKKR_VERSION_CHECK_SHIM_TRIGGER;
DROP TABLE ATRKKR_VERSION_CHECK_SHIM_TABLE;

--------------------------------------------------------------------------------------------------------
-- Update Database Versions in Metadata Tables
--------------------------------------------------------------------------------------------------------

UPDATE metadata_table
SET property_value = '6.1.1', modified = '2026-03-31 15:49:00'
WHERE id_metadataid = '59e2a273-8755-4e59-81ee-a4c941755df9';

UPDATE animaltrakker_metadata_table
SET database_version = '6.1.1', modified = '2026-03-31 15:49:00'
WHERE id_animaltrakkermetadataid = 'dd7ce5d0-4aa5-44cd-bfe4-97e35259430f';

--------------------------------------------------------------------------------------------------------
-- Update saved_evaluations_table is_system_only to be false for additional system provided evaluations
--------------------------------------------------------------------------------------------------------

UPDATE saved_evaluations_table
SET is_system_only = 0, modified = '2026-03-31 15:49:00'
WHERE id_savedevaluationsid IN (
      'f5efab5f-d4e1-48dc-b122-5e2ef7fc36f9' -- Simple Lambing
    , '01040d27-4019-4e30-8149-dc22c070980e' -- Simple Sort
    , 'b1f535e0-ab49-4497-8784-7fefc9c2a0a6' -- Male Breeding Soundness
    , '129b3b03-2de2-4200-8480-b5df6f3cc8ff' -- Optimal Livestock Ewe Ultrasound
    , 'a42e39e3-c892-4783-b5bc-2665f1cc8d2c' -- Suck Reflex
    , '2402f686-9be9-4247-b925-e37c36906007' -- Simple Births
);
