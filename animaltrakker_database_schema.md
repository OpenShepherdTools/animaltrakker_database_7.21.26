---
publish: false
created: 2024-12-29
modified: 2024-12-29
aliases: 
tags:
- 
---

#  [[animaltrakker_database_schema]]
```SQL
-- Version 4 x
BEGIN TRANSACTION;
CREATE TABLE IF NOT EXISTS "alert_type_table"
	("id_alerttypeid" INTEGER PRIMARY KEY
	, "alert_type_name" INTEGER NOT NULL 
	, "alert_type_definition" TEXT NOT NULL 
	, "created" TEXT NOT NULL 
	, "modified" TEXT NOT NULL 
	);
CREATE TABLE IF NOT EXISTS android_metadata (locale TEXT);
CREATE TABLE IF NOT EXISTS "animal_alert_table"
	("id_animalalertid" INTEGER PRIMARY KEY
	, "id_animalid" INTEGER NOT NULL 
	, "alert" TEXT NOT NULL 
	, "alert_date" TEXT NOT NULL 
	, "alert_time" TEXT NOT NULL 
	, "id_alerttypeid" INTEGER NOT NULL 
	, "created" TEXT NOT NULL 
	, "modified" TEXT NOT NULL 
	, FOREIGN KEY (id_animalid) REFERENCES animal_table(id_animalid)
	, FOREIGN KEY (id_alerttypeid) REFERENCES alert_type_table(id_alerttypeid)
	);
CREATE TABLE IF NOT EXISTS "animal_at_stud_table"
	("id_animalatstudid" INTEGER PRIMARY KEY
	, "id_animalid" INTEGER NOT NULL 
	, "live_cover" INTEGER NOT NULL -- Boolean 1 = TRUE indicates available live cover
	, "live_cover_price" REAL NOT NULL
	, "live_cover_price_units" INTEGER NOT NULL
	, "frozen_semen" INTEGER NOT NULL -- Boolean 1 = TRUE indicates frozen semen available
	, "frozen_semen_price" REAL NOT NULL
	, "frozen_semen_price_units"INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (id_animalid) REFERENCES animal_table(id_animalid)
	, FOREIGN Key (live_cover_price_units) REFERENCES units_table(id_unitsid)
	, FOREIGN Key (frozen_semen_price_units) REFERENCES units_table(id_unitsid)
	);
CREATE TABLE IF NOT EXISTS "animal_breed_table" (
	"id_animalbreedid" INTEGER PRIMARY KEY
	, "id_animalid" INTEGER NOT NULL 
	, "id_breedid" INTEGER NOT NULL 
	, "breed_percentage" REAL  NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (id_animalid) REFERENCES animal_table(id_animalid)
	, FOREIGN KEY (id_breedid) REFERENCES breed_table(id_breedid)
	);
CREATE TABLE IF NOT EXISTS "animal_cluster_table" (
	"id_animalclusterid" INTEGER PRIMARY KEY
	, "id_animalid" INTEGER NOT NULL 
	, "cluster_date" TEXT NOT NULL
	, "id_clusternameid" INTEGER  NOT NULL 
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (id_animalid) REFERENCES animal_table(id_animalid)
	, FOREIGN KEY (id_clusternameid) REFERENCES cluster_name_table(id_clusternameid)
	);
CREATE TABLE IF NOT EXISTS "animal_drug_table" (
	"id_animaldrugid"	INTEGER,
	"id_animalid"	INTEGER NOT NULL,
	"id_druglotid"	INTEGER NOT NULL,
	"drug_date_on"	TEXT NOT NULL,
	"drug_time_on"	TEXT NOT NULL,
	"drug_date_off"	TEXT,
	"drug_time_off"	TEXT,
	"id_druglocationid"	INTEGER NOT NULL,
	"created"	TEXT NOT NULL,
	"modified"	TEXT NOT NULL,
	"drug_dosage"	TEXT,
	PRIMARY KEY("id_animaldrugid"),
	FOREIGN KEY("id_animalid") REFERENCES "animal_table"("id_animalid"),
	FOREIGN KEY("id_druglocationid") REFERENCES "drug_location_table"("id_druglocationid"),
	FOREIGN KEY("id_druglotid") REFERENCES "drug_lot_table"("id_druglotid")
);
CREATE TABLE IF NOT EXISTS "animal_ebv_table"
	("id_animalebvid" INTEGER PRIMARY KEY
	, "id_animalid" INTEGER NOT NULL 
	, "animal_ebv_id_number" TEXT NOT NULL -- This is a foreign key into a particular EBV table for this record. because there can be multiple types of EBVs being kept on any given animal so we can't put a proper foreign key constraint into this table definition.
	, "id_ebvcalculationmethodid" INTEGER NOT NULL -- This is the pointer into all the EBV tables and is where we get the proper table name for the foreign key animal_ebv_id_number above. 
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (id_animalid) REFERENCES animal_table(id_animalid)
	, FOREIGN KEY (id_ebvcalculationmethodid) REFERENCES ebv_calculation_method_table(id_ebvcalculationmethodid)
	);
CREATE TABLE IF NOT EXISTS "animal_evaluation_table" 
	("id_animalevaluationid" INTEGER PRIMARY KEY
	, "id_animalid" INTEGER NOT NULL 
	, "trait_name01" INTEGER NOT NULL
	, "trait_score01" REAL NOT NULL
	, "trait_name02" INTEGER NOT NULL 
	, "trait_score02" REAL NOT NULL
	, "trait_name03" INTEGER NOT NULL 
	, "trait_score03" REAL NOT NULL
	, "trait_name04" INTEGER NOT NULL 
	, "trait_score04" REAL NOT NULL
	, "trait_name05" INTEGER NOT NULL 
	, "trait_score05" REAL NOT NULL
	, "trait_name06" INTEGER NOT NULL 
	, "trait_score06" REAL NOT NULL
	, "trait_name07" INTEGER NOT NULL 
	, "trait_score07" REAL NOT NULL
	, "trait_name08" INTEGER NOT NULL 
	, "trait_score08" REAL NOT NULL
	, "trait_name09" INTEGER NOT NULL 
	, "trait_score09" REAL NOT NULL
	, "trait_name10" INTEGER NOT NULL 
	, "trait_score10" REAL NOT NULL
	, "trait_name11" INTEGER NOT NULL 
	, "trait_score11" REAL NOT NULL
	, "trait_name12" INTEGER NOT NULL 
	, "trait_score12" REAL NOT NULL
	, "trait_name13" INTEGER NOT NULL 
	, "trait_score13" REAL NOT NULL
	, "trait_name14" INTEGER NOT NULL 
	, "trait_score14" REAL NOT NULL
	, "trait_name15" INTEGER NOT NULL 
	, "trait_score15" REAL NOT NULL
	, "trait_units11" INTEGER NOT NULL 
	, "trait_units12" INTEGER NOT NULL 
	, "trait_units13" INTEGER NOT NULL 
	, "trait_units14" INTEGER NOT NULL 
	, "trait_units15" INTEGER NOT NULL 
	, "trait_name16" INTEGER NOT NULL 
	, "trait_score16" INTEGER NOT NULL 
	, "trait_name17" INTEGER NOT NULL 
	, "trait_score17" INTEGER NOT NULL 
	, "trait_name18" INTEGER NOT NULL 
	, "trait_score18" INTEGER NOT NULL 
	, "trait_name19" INTEGER NOT NULL
	, "trait_score19" INTEGER NOT NULL 
	, "trait_name20" INTEGER NOT NULL 
	, "trait_score20" INTEGER NOT NULL 
	, "animal_rank" INTEGER NOT NULL
	, "number_animals_ranked" INTEGER NOT NULL
	, "eval_date" TEXT NOT NULL
	, "eval_time" TEXT NOT NULL
	, "age_in_days" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (id_animalid) REFERENCES animal_table(id_animalid)
	, FOREIGN KEY (trait_name01) REFERENCES evaluation_trait_table (id_evaluationtraitid)
	, FOREIGN KEY (trait_name02) REFERENCES evaluation_trait_table (id_evaluationtraitid)
	, FOREIGN KEY (trait_name03) REFERENCES evaluation_trait_table (id_evaluationtraitid)
	, FOREIGN KEY (trait_name04) REFERENCES evaluation_trait_table (id_evaluationtraitid)
	, FOREIGN KEY (trait_name05) REFERENCES evaluation_trait_table (id_evaluationtraitid)
	, FOREIGN KEY (trait_name06) REFERENCES evaluation_trait_table (id_evaluationtraitid)
	, FOREIGN KEY (trait_name07) REFERENCES evaluation_trait_table (id_evaluationtraitid)
	, FOREIGN KEY (trait_name08) REFERENCES evaluation_trait_table (id_evaluationtraitid)
	, FOREIGN KEY (trait_name09) REFERENCES evaluation_trait_table (id_evaluationtraitid)
	, FOREIGN KEY (trait_name10) REFERENCES evaluation_trait_table (id_evaluationtraitid)
	, FOREIGN KEY (trait_name11) REFERENCES evaluation_trait_table (id_evaluationtraitid)
	, FOREIGN KEY (trait_name12) REFERENCES evaluation_trait_table (id_evaluationtraitid)
	, FOREIGN KEY (trait_name13) REFERENCES evaluation_trait_table (id_evaluationtraitid)
	, FOREIGN KEY (trait_name14) REFERENCES evaluation_trait_table (id_evaluationtraitid)
	, FOREIGN KEY (trait_name15) REFERENCES evaluation_trait_table (id_evaluationtraitid)
	, FOREIGN KEY (trait_name16) REFERENCES evaluation_trait_table (id_evaluationtraitid)
	, FOREIGN KEY (trait_name17) REFERENCES evaluation_trait_table (id_evaluationtraitid)
	, FOREIGN KEY (trait_name18) REFERENCES evaluation_trait_table (id_evaluationtraitid)
	, FOREIGN KEY (trait_name19) REFERENCES evaluation_trait_table (id_evaluationtraitid)
	, FOREIGN KEY (trait_name20) REFERENCES evaluation_trait_table (id_evaluationtraitid)
	, FOREIGN KEY (trait_units11) REFERENCES units_table (id_unitsid)
	, FOREIGN KEY (trait_units12) REFERENCES units_table (id_unitsid)
	, FOREIGN KEY (trait_units13) REFERENCES units_table (id_unitsid)
	, FOREIGN KEY (trait_units14) REFERENCES units_table (id_unitsid)
	, FOREIGN KEY (trait_units15) REFERENCES units_table (id_unitsid)
	, FOREIGN KEY (trait_score16) REFERENCES custom_evaluation_traits_table (id_custom_evaluationtraitsid)
	, FOREIGN KEY (trait_score17) REFERENCES custom_evaluation_traits_table (id_custom_evaluationtraitsid)
	, FOREIGN KEY (trait_score18) REFERENCES custom_evaluation_traits_table (id_custom_evaluationtraitsid)
	, FOREIGN KEY (trait_score19) REFERENCES custom_evaluation_traits_table (id_custom_evaluationtraitsid)
	, FOREIGN KEY (trait_score20) REFERENCES custom_evaluation_traits_table (id_custom_evaluationtraitsid)
	);
CREATE TABLE IF NOT EXISTS "animal_external_file_table" 
	( "id_animalexternalfileid" INTEGER PRIMARY KEY
	, "id_animalid" INTEGER NOT NULL
	, "animal_external_file_name" TEXT NOT NULL
	, "animal_external_file_path_from_root" TEXT NOT NULL
	, "animalexternal_file_absolute_path" TEXT NOT NULL
	, "animalexternal_file_hash" TEXT NOT NULL
	, "animalexternal_file_date" TEXT NOT NULL
	, "animalexternal_file_time" TEXT NOT NULL
	, "id_externalfiletypeid" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (id_animalid) REFERENCES animal_table(id_animalid)
	, FOREIGN KEY (id_externalfiletypeid) REFERENCES external_file_type_table(id_externalfiletypeid)
	);
CREATE TABLE IF NOT EXISTS "animal_farm_location_history_table"
	("id_animalfarmlocationhistoryid" INTEGER PRIMARY KEY
	, "id_animalid" INTEGER NOT NULL 
	, "id_farmlocationid" INTEGER NOT NULL 
	, "farm_location_date_in" TEXT NOT NULL 
	, "farm_location_date_out" TEXT NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (id_animalid) REFERENCES animal_table(id_animalid)
	, FOREIGN KEY (id_farmlocationid) REFERENCES farm_location_table(id_farmlocationid)
	);
CREATE TABLE IF NOT EXISTS "animal_female_breeding_table" 
	("id_animalfemalebreedingid" INTEGER PRIMARY KEY
	, "id_animalid" INTEGER NOT NULL -- the mother
	, "birthing_date"TEXT
	, "birthing_time" TEXT
	, "birthing_notes" TEXT NOT NULL -- related to her birth notes not the individual offspring notes
	, "number_animals_born" INTEGER NOT NULL -- total number born including stillborn animals
	, "number_animals_weaned" INTEGER NOT NULL -- total number of animals weaned
	, "gestation_length" INTEGER  -- Calculated from first mating date
	, "id_animalmalebreedingid" INTEGER  -- which mating corresponds to this pregnancy
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (id_animalid) REFERENCES animal_table(id_animalid)
	, FOREIGN KEY (number_animals_born) REFERENCES birth_type_table(id_birthtypeid)
	, FOREIGN KEY (number_animals_weaned) REFERENCES birth_type_table(id_birthtypeid)
	, FOREIGN KEY (id_animalmalebreedingid) REFERENCES animal_male_breeding_table(id_animalmalebreedingid)
	);
CREATE TABLE IF NOT EXISTS "animal_flock_prefix_table"
	("id_animalflockprefixid" INTEGER PRIMARY KEY
	, "id_animalid" INTEGER NOT NULL 
	, "id_flockprefixid" INTEGER NOT NULL
	, "id_registry_id_companyid" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (id_animalid) REFERENCES animal_table(id_animalid)
	, FOREIGN KEY (id_flockprefixid) REFERENCES flock_prefix_table(id_flockprefixid)
	, FOREIGN KEY (id_registry_id_companyid) REFERENCES company_table (id_companyid)
	);
CREATE TABLE IF NOT EXISTS "animal_for_sale_table"
	("id_animalforsaleid" INTEGER PRIMARY KEY
	, "id_animalid" INTEGER NOT NULL 
	, "sale_price" REAL NOT NULL
	, "sale_price_units" INTEGER NOT NULL
	, "sale_notes" TEXT NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (id_animalid) REFERENCES animal_table(id_animalid)
	, FOREIGN Key (sale_price_units) REFERENCES units_table(id_unitsid)
	);
CREATE TABLE IF NOT EXISTS "animal_genetic_characteristic_table"
	("id_animalgeneticcharacteristicid" INTEGER PRIMARY KEY
	, "id_animalid" INTEGER NOT NULL
	, "id_geneticcharacteristictableid" INTEGER NOT NULL
	-- id_geneticcharacteristicvalueid can't be defined as a foreign key even though it is.
	-- Which table it's referring to depends on which table is referenced in the id_geneticcharacteristictableid field.
	, "id_geneticcharacteristicvalueid" INTEGER NOT NULL
	, "id_geneticcharacteristiccalculationmethodid" INTEGER NOT NULL
	, "genetic_characteristic_date" TEXT NOT NULL
	, "genetic_characteristic_time" TEXT NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (id_animalid) REFERENCES animal_table(id_animalid)
	, FOREIGN KEY (id_geneticcharacteristictableid) REFERENCES genetic_characteristic_table(id_geneticcharacteristicid)
	, FOREIGN KEY (id_geneticcharacteristiccalculationmethodid) REFERENCES genetic_characteristic_calculation_method_table(id_geneticcharacteristiccalculationmethodid)
	);
CREATE TABLE IF NOT EXISTS "animal_id_info_table" 
	("id_animalidinfoid" INTEGER PRIMARY KEY 
	, "id_animalid" INTEGER NOT NULL 
	, "id_idtypeid" INTEGER NOT NULL
	, "id_male_id_idcolorid" INTEGER NOT NULL
	, "id_female_id_idcolorid" INTEGER NOT NULL
	, "id_idlocationid" INTEGER NOT NULL
	, "id_date_on" TEXT NOT NULL
	, "id_time_on" TEXT NOT NULL
	, "id_date_off" TEXT NOT NULL
	, "id_time_off" TEXT NOT NULL
	, "id_number" TEXT NOT NULL
	, "id_scrapieflockid" INTEGER NOT NULL
	, "official_id" INTEGER NOT NULL -- Boolean 1 = TRUE indicates ID is an official ID
	, "id_idremovereasonid" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (id_animalid) REFERENCES animal_table(id_animalid)
	, FOREIGN KEY (id_idtypeid) REFERENCES id_type_table(id_idtypeid)
	, FOREIGN KEY (id_male_id_idcolorid) REFERENCES id_color_table(id_idcolorid)
	, FOREIGN KEY (id_female_id_idcolorid) REFERENCES id_color_table(id_idcolorid)
	, FOREIGN KEY (id_idlocationid) REFERENCES id_location_table(id_idlocationid)
	, FOREIGN KEY (id_scrapieflockid) REFERENCES scrapie_flock_table(id_scrapieflockid)
	, FOREIGN KEY (id_idremovereasonid) REFERENCES id_remove_reason_table(id_idremovereasonid)
	);
CREATE TABLE IF NOT EXISTS "animal_inbreeding_table" 
	("id_animalinbreedingid" INTEGER PRIMARY KEY
	, "id_animalid" INTEGER NOT NULL 
	, "inbreeding" REAL NOT NULL
	, "inbreeding_date" TEXT NOT NULL
	, "id_inbreedingcalculationtypeid" INTEGER NOT NULL 
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (id_animalid) REFERENCES animal_table(id_animalid)
	, FOREIGN KEY (id_inbreedingcalculationtypeid) REFERENCES inbreeding_calculation_type_table(id_inbreedingcalculationtypeid)
	);
CREATE TABLE IF NOT EXISTS "animal_location_history_table" 
	("id_animallocationhistoryid" INTEGER PRIMARY KEY
	, "id_animalid" INTEGER NOT NULL 
	, "movement_date" TEXT NOT NULL
	, "from_id_premiseid" INTEGER NOT NULL
	, "to_id_premiseid" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (id_animalid) REFERENCES animal_table(id_animalid)
	, FOREIGN KEY (from_id_premiseid) REFERENCES premise_table(id_premiseid)
	, FOREIGN KEY (to_id_premiseid) REFERENCES premise_table(id_premiseid)
	);
CREATE TABLE IF NOT EXISTS "animal_male_breeding_table" 
	("id_animalmalebreedingid" INTEGER PRIMARY KEY
	, "id_animalid" INTEGER NOT NULL
	, "date_male_in" TEXT NOT NULL
	, "time_male_in" TEXT NOT NULL
	, "date_male_out" TEXT NOT NULL
	, "time_male_out" TEXT NOT NULL
	, "id_servicetypeid" INTEGER NOT NULL
	, "id_animalstoredsemenid" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (id_animalid) REFERENCES animal_table(id_animalid)
	, FOREIGN KEY (id_servicetypeid) REFERENCES service_type_table(id_servicetypeid)
	, FOREIGN KEY (id_animalstoredsemenid) REFERENCES animal_stored_semen_table(id_animalstoredsemenid)
	);
CREATE TABLE IF NOT EXISTS "animal_note_table" 
	("id_animalnoteid" INTEGER PRIMARY KEY
	, "id_animalid" INTEGER NOT NULL 
	, "note_text" TEXT NOT NULL
	, "note_date" TEXT NOT NULL
	, "note_time" TEXT NOT NULL
	, "id_predefinednotesid" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (id_animalid) REFERENCES animal_table(id_animalid)
	, FOREIGN KEY (id_predefinednotesid) REFERENCES predefined_notes_table(id_predefinednotesid)
	);
CREATE TABLE IF NOT EXISTS "animal_ownership_history_table" 
	("id_animalownershiphistoryid" INTEGER PRIMARY KEY
	, "id_animalid" INTEGER NOT NULL 
	, "transfer_date" TEXT NOT NULL
	, "from_id_contactid" INTEGER NOT NULL
	, "to_id_contactid" INTEGER NOT NULL
	, "from_id_companyid" INTEGER NOT NULL
	, "to_id_companyid" INTEGER NOT NULL
	, "id_transferreasonid" INTEGER NOT NULL
	, "sell_price" REAL NOT NULL
	, "sell_price_id_unitsid" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (id_animalid) REFERENCES animal_table (id_animalid)
	, FOREIGN KEY (from_id_contactid) REFERENCES contact_table (id_contactid)
	, FOREIGN KEY (to_id_contactid) REFERENCES contact_table (id_contactid)
	, FOREIGN KEY (from_id_companyid) REFERENCES company_table (id_companyid)
	, FOREIGN KEY (to_id_companyid) REFERENCES company_table (id_companyid)
	, FOREIGN KEY (id_transferreasonid) REFERENCES transfer_reason_table (id_transferreasonid)
	, FOREIGN KEY (sell_price_id_unitsid) REFERENCES units_table (id_unitsid)
	);
CREATE TABLE IF NOT EXISTS "animal_registration_table" 
-- Note that unregistered animals will still have a record in this table so that the breeder can be identified. The id_registry_id_companyid for unregistered animals is the Unknown company.
-- For unregistered animals the breeder is the owner of the dam at the time of birth. 
-- Registries may use different rules for who is the breeder of any given animal. 
	("id_animalregistrationid" INTEGER PRIMARY KEY
	, "id_animalid" INTEGER NOT NULL 
	, "animal_name" TEXT NOT NULL -- Names can vary with the registry so need to be here. It might be a duplicate of the name in the animal table. 
	, "registration_number" TEXT NOT NULL
	, "id_registry_id_companyid" INTEGER NOT NULL --Points to the Unregisterd company record for unregistered animals. 
	, "id_animalregistrationtypeid" INTEGER NOT NULL
	, "id_flockbookid" INTEGER NOT NULL
	, "registration_date" TEXT NOT NULL
	, "registration_description" TEXT NOT NULL
	, "id_breeder_id_contactid" INTEGER NOT NULL 
	, "id_breeder_id_companyid" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (id_animalid) REFERENCES animal_table(id_animalid)
	, FOREIGN KEY (id_registry_id_companyid) REFERENCES company_table (id_companyid)
	, FOREIGN KEY (id_animalregistrationtypeid) REFERENCES registration_type_table (id_registrationtypeid)
	, FOREIGN KEY (id_flockbookid) REFERENCES flock_book_table (id_flockbookid)
	, FOREIGN KEY (id_breeder_id_contactid) REFERENCES contact_table (id_contactid)
	, FOREIGN KEY (id_breeder_id_companyid) REFERENCES company_table (id_companyid)
	);
CREATE TABLE IF NOT EXISTS "animal_sex_table" 
-- To handle documenting castrations and spays because registries have different rules about 
-- whether offspring can be registered via germplasm from neutered animals. 
	("id_animalsexid" INTEGER PRIMARY KEY 
	, "id_animalid" INTEGER NOT NULL 
	, "id_sexid" INTEGER NOT NULL
	, "sex_date_on" TEXT NOT NULL
	, "sex_time_on" TEXT NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (id_animalid) REFERENCES animal_table(id_animalid)
	, FOREIGN KEY (id_sexid) REFERENCES sex_table(id_sexid)
	);
CREATE TABLE IF NOT EXISTS "animal_stored_embryo_table" 
	("id_animalstoredembryoid" INTEGER PRIMARY KEY
	, "sire_id" INTEGER NOT NULL
	, "dam_id" INTEGER NOT NULL
	, "number_embryos_total" INTEGER NOT NULL
	, "goblet_identifier" TEXT NOT NULL
	, "id_locationcollectedid" INTEGER NOT NULL
	, "date_collected" TEXT NOT NULL
	, "time_collected" TEXT NOT NULL
	, "date_female_estrus" TEXT NOT NULL
	, "id_embryofreezingmethodid" INTEGER NOT NULL
	, "id_embryogradeid" INTEGER NOT NULL
	, "id_embryostageid" INTEGER NOT NULL
	, "id_vetcollectedid" INTEGER NOT NULL
	, "number_embryos_per_straw" INTEGER NOT NULL
	, "id_animalfemalebreedingid" INTEGER NOT NULL
	, "owner_at_collection_id_contactid" INTEGER NOT NULL
	, "owner_at_collection_id_companyid" INTEGER NOT NULL
	, "owner_id_contactid" INTEGER NOT NULL
	, "owner_id_companyid" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (sire_id) REFERENCES animal_table(id_animalid)
	, FOREIGN KEY (dam_id) REFERENCES animal_table(id_animalid)
	, FOREIGN KEY (id_locationcollectedid) REFERENCES premise_table (id_premiseid)
	, FOREIGN KEY (id_embryofreezingmethodid) REFERENCES embryo_freezing_method_table (id_embryofreezingmethodid) 
	, FOREIGN KEY (id_embryogradeid) REFERENCES embryo_grade_table (id_embryogradeid)
	, FOREIGN KEY (id_embryostageid) REFERENCES embryo_stage_table (id_embryostageid)
	, FOREIGN KEY (id_vetcollectedid) REFERENCES contact_table (id_contactid)
	, FOREIGN KEY (id_animalfemalebreedingid) REFERENCES animal_female_breeding_table (id_animalfemalebreedingid)
	, FOREIGN KEY (owner_at_collection_id_contactid) REFERENCES contact_table (id_contactid)
	, FOREIGN KEY (owner_at_collection_id_companyid) REFERENCES company_table (id_companyid)
	, FOREIGN KEY (owner_id_contactid) REFERENCES contact_table (id_contactid)
	, FOREIGN KEY (owner_id_companyid) REFERENCES company_table (id_companyid)
	);
CREATE TABLE IF NOT EXISTS "animal_stored_semen_table" 
	("id_animalstoredsemenid" INTEGER PRIMARY KEY
	, "id_animalid" INTEGER NOT NULL 
	, "number_straws" INTEGER NOT NULL
	, "straws_per_insemination" TEXT NOT NULL 
	, "id_semenextenderid" INTEGER NOT NULL
	, "post_thaw_motility" REAL NOT NULL
	, "post_thaw_progressive_motility" REAL NOT NULL
	, "motile_sperm_per_insemination" INTEGER NOT NULL
	, "goblet_identifier" TEXT NOT NULL
	, "id_locationcollectedid" INTEGER NOT NULL
	, "date_collected" TEXT NOT NULL
	, "time_collected" TEXT NOT NULL
	, "owner_at_collection_id_contactid" INTEGER NOT NULL
	, "owner_at_collection_id_companyid" INTEGER NOT NULL
	, "owner_id_contactid" INTEGER NOT NULL
	, "owner_id_companyid" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (id_animalid) REFERENCES animal_table (id_animalid)
	, FOREIGN KEY (id_semenextenderid) REFERENCES semen_extender_table (id_semenextenderid)
	, FOREIGN KEY (id_locationcollectedid) REFERENCES premise_table (id_premiseid)
	, FOREIGN KEY (owner_at_collection_id_contactid) REFERENCES contact_table (id_contactid)
	, FOREIGN KEY (owner_at_collection_id_companyid) REFERENCES company_table (id_companyid)
	, FOREIGN KEY (owner_id_contactid) REFERENCES contact_table (id_contactid)
	, FOREIGN KEY (owner_id_companyid) REFERENCES company_table (id_companyid)
	);
CREATE TABLE IF NOT EXISTS "animal_table" 
--	The sire_id and dam_id are pointers into this table
	("id_animalid" INTEGER PRIMARY KEY
	, "animal_name" TEXT NOT NULL -- This name is the call or farm name. Registered animals may have different registered names for each registry they are in. 
	-- This is the name field that can be queried to locate animal records on the farm mobile app. 
	-- Other registered names may be searchable in the desktop but cannot be searched on the mobile app. 
	, "id_sexid" INTEGER NOT NULL -- The current sex of the animal. This will change if the animal is spayed or castrated. 
	, "birth_date" TEXT NOT NULL
	, "birth_time" TEXT NOT NULL
	, "id_birthtypeid" INTEGER NOT NULL -- single twin etc. Unknown is 42
	, "birth_weight" REAL NOT NULL
	, "birth_weight_id_unitsid" INTEGER NOT NULL
	, "birth_order" INTEGER NOT NULL 
	, "rear_type" INTEGER NOT NULL
	, "weaned_date" TEXT NOT NULL
	, "death_date" TEXT NOT NULL DEFAULT ""
	, "id_deathreasonid" INTEGER NOT NULL
	, "sire_id" INTEGER NOT NULL -- genetic sire
	, "dam_id" INTEGER NOT NULL -- genetic dam
	, "foster_dam_id" INTEGER NOT NULL -- after birth dam that raised the animal
	, "surrogate_dam_id" INTEGER NOT NULL --embryo transfer recipient dam
	, "hand_reared" INTEGER NOT NULL -- Boolean TRUE = 1 if the animal was hand reared
	, "id_managementgroupid" INTEGER NOT NULL
	, "alert" TEXT NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (id_sexid) REFERENCES sex_table(id_sexid)
	, FOREIGN KEY (id_birthtypeid) REFERENCES birth_type_table (id_birthtypeid)
	, FOREIGN KEY (birth_weight_id_unitsid) REFERENCES units_table (id_unitsid)
	, FOREIGN KEY (rear_type) REFERENCES birth_type_table (id_birthtypeid)
	, FOREIGN KEY (id_deathreasonid) REFERENCES death_reason_table (id_deathreasonid)
	, FOREIGN KEY (sire_id) REFERENCES animal_table (id_animalid)
	, FOREIGN KEY (dam_id) REFERENCES animal_table (id_animalid)
	, FOREIGN KEY (foster_dam_id) REFERENCES animal_table (id_animalid)
	, FOREIGN KEY (surrogate_dam_id) REFERENCES animal_table (id_animalid)
	, FOREIGN KEY (id_managementgroupid) REFERENCES management_group_table (id_managementgroupid)
	);
CREATE TABLE IF NOT EXISTS "animal_tissue_sample_taken_table"
	( "id_animaltissuesampletakenid" INTEGER PRIMARY KEY
	, "id_animalid" INTEGER NOT NULL 
	, "id_tissuesampletypeid" INTEGER NOT NULL
	, "tissue_sample_date" TEXT NOT NULL
	, "tissue_sample_time" TEXT NOT NULL
	, "id_tissuesamplecontainertypeid" INTEGER NOT NULL
	, "tissue_sample_container_id" TEXT NOT NULL
	, "tissue_sample_container_exp_date" TEXT NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (id_animalid) REFERENCES animal_table (id_animalid)
	, FOREIGN KEY (id_tissuesampletypeid) REFERENCES tissue_sample_type_table (id_tissuesampletypeid)
	, FOREIGN KEY (id_tissuesamplecontainertypeid) REFERENCES tissue_sample_container_type_table (id_tissuesamplecontainertypeid)
	);
CREATE TABLE IF NOT EXISTS "animal_tissue_test_request_table"
	( "id_animaltissuetestrequestid" INTEGER PRIMARY KEY
	, "id_animaltissuesampletakenid" INTEGER NOT NULL
	, "id_tissuetestid" INTEGER NOT NULL
	, "id_companylaboratoryid" INTEGER NOT NULL
	, "tissue_sample_lab_accession_id" TEXT NOT NULL
	, "tissue_test_results" TEXT NOT NULL
	, "tissue_test_results_date" TEXT NOT NULL
	, "tissue_test_results_time" TEXT NOT NULL
	, "id_tissue_test_results_id_animalexternalfileid" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (id_animaltissuesampletakenid) REFERENCES animal_tissue_sample_taken_table (id_animaltissuesampletakenid)
	, FOREIGN KEY (id_tissuetestid) REFERENCES tissue_test_table (id_tissuetestid)
	, FOREIGN KEY (id_companylaboratoryid) REFERENCES copmpany_laboratory_table (id_companylaboratoryid)
	, FOREIGN KEY (id_tissue_test_results_id_animalexternalfileid) REFERENCES animal_external_file_table (id_animalexternalfileid)
	);
CREATE TABLE IF NOT EXISTS "animaltrakker_default_settings_table" 
--	Most of these are pointers into the referenced table
--  All the color fields are pointers into the id_color_table
--	 All the location fields are pointers into the id_location_table
--  All the contact fields are pointers into the contact_table
	("id_animaltrakkerdefaultsettingsid" INTEGER PRIMARY KEY
	, "default_settings_name" TEXT NOT NULL
	, "owner_id_contactid" INTEGER NOT NULL
	, "owner_id_companyid"  INTEGER NOT NULL
	, "owner_id_premiseid" INTEGER NOT NULL
	, "breeder_id_contactid" INTEGER NOT NULL
	, "breeder_id_companyid" INTEGER NOT NULL
	, "breeder_id_premiseid" INTEGER NOT NULL
	, "vet_id_contactid" INTEGER NOT NULL
	, "vet_id_premiseid" INTEGER NOT NULL
	, "lab_id_companyid" INTEGER NOT NULL
	, "lab_id_premiseid" INTEGER NOT NULL
	, "id_registry_id_companyid" INTEGER NOT NULL
	, "registry_id_premiseid" INTEGER NOT NULL
	, "id_stateid" INTEGER NOT NULL
	, "id_countyid" INTEGER NOT NULL
	, "id_flockprefixid" INTEGER NOT NULL	
	, "id_speciesid" INTEGER NOT NULL
	, "id_breedid" INTEGER NOT NULL 
	, "id_sexid" INTEGER NOT NULL	
	, "id_idtypeid_primary" INTEGER NOT NULL 
	, "id_idtypeid_secondary" INTEGER NOT NULL 
	, "id_idtypeid_tertiary" INTEGER NOT NULL 
	, "id_eid_tag_male_color_female_color_same" INTEGER NOT NULL-- Boolean 1 = true
	, "eid_tag_color_male" INTEGER NOT NULL
	, "eid_tag_color_female" INTEGER NOT NULL
	, "eid_tag_location" INTEGER NOT NULL	
	, "id_farm_tag_male_color_female_color_same" INTEGER NOT NULL-- Boolean 1 = true
	, "farm_tag_based_on_eid_tag" INTEGER NOT NULL -- Boolean 1 = true
	, "farm_tag_number_digits_from_eid" INTEGER NOT NULL
	, "farm_tag_color_male" INTEGER NOT NULL
	, "farm_tag_color_female" INTEGER NOT NULL
	, "farm_tag_location" INTEGER NOT NULL 
	, "id_fed_tag_male_color_female_color_same" INTEGER NOT NULL -- Boolean 1 = true
	, "fed_tag_color_male" INTEGER NOT NULL
	, "fed_tag_color_female" INTEGER NOT NULL
	, "fed_tag_location" INTEGER NOT NULL 	
	, "id_nues_tag_male_color_female_color_same" INTEGER NOT NULL-- Boolean 1 = true
	, "nues_tag_color_male" INTEGER NOT NULL
	, "nues_tag_color_female" INTEGER NOT NULL
	, "nues_tag_location" INTEGER NOT NULL 	 
	, "id_trich_tag_male_color_female_color_same" INTEGER NOT NULL-- Boolean 1 = true
	, "trich_tag_color_male" INTEGER NOT NULL
	, "trich_tag_color_female" INTEGER NOT NULL
	, "trich_tag_location" INTEGER NOT NULL 
	, "trich_tag_auto_increment" INTEGER NOT NULL-- Boolean 1 = true
	, "trich_tag_next_tag_number" INTEGER NOT NULL
	, "id_bangs_tag_male_color_female_color_same" INTEGER NOT NULL-- Boolean 1 = true
	, "bangs_tag_color_male" INTEGER NOT NULL
	, "bangs_tag_color_female" INTEGER NOT NULL
	, "bangs_tag_location" INTEGER NOT NULL 
	, "id_sale_order_tag_male_color_female_color_same" INTEGER NOT NULL-- Boolean 1 = true
	, "sale_order_tag_color_male" INTEGER NOT NULL
	, "sale_order_tag_color_female" INTEGER NOT NULL
	, "sale_order_tag_location" INTEGER NOT NULL 
	, "use_paint_marks" INTEGER NOT NULL -- Boolean 1 = true
	, "paint_mark_color" INTEGER NOT NULL
	, "paint_mark_location" INTEGER NOT NULL 	
	, "tattoo_color" INTEGER NOT NULL
	, "tattoo_location" INTEGER NOT NULL 	 
	, "freeze_brand_location" INTEGER NOT NULL 	 
	, "id_idremovereasonid" INTEGER NOT NULL	
	, "id_tissuesampletypeid" INTEGER NOT NULL
	, "id_tissuetestid" INTEGER NOT NULL
	, "id_tissuesamplecontainertypeid" INTEGER NOT NULL	
	, "birth_type" INTEGER NOT NULL
	, "rear_type" INTEGER NOT NULL
	, "minimum_birth_weight" REAL NOT NULL
	, "maximum_birth_weight" REAL NOT NULL
	, "birth_weight_id_unitsid" INTEGER NOT NULL
	, "weight_id_unitsid" INTEGER NOT NULL
	, "sale_price_id_unitsid" INTEGER NOT NULL
	, "evaluation_update_alert" INTEGER NOT NULL -- Boolean 1 = true
	, "death_reason_id_contactid"  INTEGER NOT NULL -- Which contact to use if you are sharing a death reason table with someone else
	, "death_reason_id_companyid"  INTEGER NOT NULL -- Which company to use if you are sharing a death reason table e.g. 700 to use the generic death reasons
	, "id_deathreasonid" INTEGER NOT NULL
	, "transfer_reason_id_contactid" INTEGER NOT NULL -- Which contact to use if you are sharing a transfer reason table with someone else 
	, "transfer_reason_id_companyid" INTEGER NOT NULL -- Which company to use if you are sharing a transfer reason table e.g. 700 to use the generic death reasons
	, "id_transferreasonid" INTEGER NOT NULL
	, "user_system_serial_number" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (owner_id_contactid) REFERENCES contact_table (id_contactid)
	, FOREIGN KEY (owner_id_companyid) REFERENCES company_table (id_companyid)
	, FOREIGN KEY (owner_id_premiseid) REFERENCES premise_table (id_premiseid)
	, FOREIGN KEY (breeder_id_contactid) REFERENCES contact_table (id_contactid)
	, FOREIGN KEY (breeder_id_companyid) REFERENCES company_table (id_companyid)
	, FOREIGN KEY (breeder_id_premiseid) REFERENCES premise_table (id_premiseid)
	, FOREIGN KEY (vet_id_contactid) REFERENCES contact_table (id_contactid)
	, FOREIGN KEY (vet_id_premiseid) REFERENCES premise_table (id_premiseid)
	, FOREIGN KEY (lab_id_companyid) REFERENCES company_table (id_companyid)
	, FOREIGN KEY (lab_id_premiseid) REFERENCES premise_table (id_premiseid)
	, FOREIGN KEY (id_registry_id_companyid) REFERENCES company_table (id_companyid)
	, FOREIGN KEY (registry_id_premiseid) REFERENCES premise_table (id_premiseid)
	, FOREIGN KEY (id_stateid) REFERENCES state_table (id_stateid)
	, FOREIGN KEY (id_countyid) REFERENCES county_table (id_countyid)
	, FOREIGN KEY (id_flockprefixid) REFERENCES flock_prefix_table(id_flockprefixid)
	, FOREIGN KEY (id_speciesid) REFERENCES species_table (id_speciesid)
	, FOREIGN KEY (id_breedid) REFERENCES breed_table (id_breedid)
	, FOREIGN KEY (id_sexid) REFERENCES sex_table (id_sexid)
	, FOREIGN KEY (id_idtypeid_primary) REFERENCES id_type_table (id_idtypeid)
	, FOREIGN KEY (id_idtypeid_secondary) REFERENCES id_type_table (id_idtypeid)
	, FOREIGN KEY (id_idtypeid_tertiary) REFERENCES id_type_table (id_idtypeid)
	, FOREIGN KEY (eid_tag_color_male) REFERENCES id_color_table (id_idcolorid)
	, FOREIGN KEY (eid_tag_color_female) REFERENCES id_color_table (id_idcolorid)
	, FOREIGN KEY (eid_tag_location) REFERENCES id_location_table (id_idlocationid)
	, FOREIGN KEY (farm_tag_color_male) REFERENCES id_color_table (id_idcolorid)
	, FOREIGN KEY (farm_tag_color_female) REFERENCES id_color_table (id_idcolorid)
	, FOREIGN KEY (farm_tag_location) REFERENCES id_location_table (id_idlocationid)
	, FOREIGN KEY (fed_tag_color_male) REFERENCES id_color_table (id_idcolorid)
	, FOREIGN KEY (fed_tag_color_female) REFERENCES id_color_table (id_idcolorid)
	, FOREIGN KEY (fed_tag_location) REFERENCES id_location_table (id_idlocationid)
	, FOREIGN KEY (nues_tag_color_male) REFERENCES id_color_table (id_idcolorid)
	, FOREIGN KEY (nues_tag_color_female) REFERENCES id_color_table (id_idcolorid)
	, FOREIGN KEY (nues_tag_location) REFERENCES id_location_table (id_idlocationid)
	, FOREIGN KEY (trich_tag_color_male) REFERENCES id_color_table (id_idcolorid)
	, FOREIGN KEY (trich_tag_color_female) REFERENCES id_color_table (id_idcolorid)
	, FOREIGN KEY (trich_tag_location) REFERENCES id_location_table (id_idlocationid)
	, FOREIGN KEY (bangs_tag_color_male) REFERENCES id_color_table (id_idcolorid)
	, FOREIGN KEY (bangs_tag_color_female) REFERENCES id_color_table (id_idcolorid)
	, FOREIGN KEY (bangs_tag_location) REFERENCES id_location_table (id_idlocationid)
	, FOREIGN KEY (sale_order_tag_color_male) REFERENCES id_color_table (id_idcolorid)
	, FOREIGN KEY (sale_order_tag_color_female) REFERENCES id_color_table (id_idcolorid)
	, FOREIGN KEY (sale_order_tag_location) REFERENCES id_location_table (id_idlocationid)
	, FOREIGN KEY (paint_mark_color) REFERENCES id_color_table (id_idcolorid)
	, FOREIGN KEY (paint_mark_location) REFERENCES id_location_table (id_idlocationid)
	, FOREIGN KEY (tattoo_color) REFERENCES id_color_table (id_idcolorid)
	, FOREIGN KEY (tattoo_location) REFERENCES id_location_table (id_idlocationid)
	, FOREIGN KEY (freeze_brand_location) REFERENCES id_location_table (id_idlocationid)
	, FOREIGN KEY (id_idremovereasonid) REFERENCES id_remove_reason_table (id_idremovereasonid)
	, FOREIGN KEY (id_tissuesampletypeid) REFERENCES tissue_sample_type_table (id_tissuesampletypeid)
	, FOREIGN KEY (id_tissuetestid) REFERENCES tissue_test_table (id_tissuetestid)
	, FOREIGN KEY (id_tissuesamplecontainertypeid) REFERENCES tissue_sample_container_type_table (id_tissuesamplecontainertypeid)
	, FOREIGN KEY (birth_type) REFERENCES birth_type_table (id_birthtypeid)
	, FOREIGN KEY (rear_type) REFERENCES birth_type_table (id_birthtypeid)
	, FOREIGN KEY (birth_weight_id_unitsid) REFERENCES units_table (id_unitsid)
	, FOREIGN KEY (weight_id_unitsid) REFERENCES units_table (id_unitsid)
	, FOREIGN KEY (sale_price_id_unitsid) REFERENCES units_table (id_unitsid)
	, FOREIGN KEY (id_deathreasonid) REFERENCES death_reason_table (id_deathreasonid)
	, FOREIGN KEY (death_reason_id_contactid) REFERENCES contact_table (id_contactid)
	, FOREIGN KEY (death_reason_id_companyid) REFERENCES company_table (id_companyid)
	, FOREIGN KEY (id_transferreasonid) REFERENCES transfer_reason_table (id_transferreasonid)
	);
CREATE TABLE IF NOT EXISTS "animaltrakker_metadata_table"
	( "id_animaltrakkermetadataid" INTEGER PRIMARY KEY
	, "database_version" TEXT
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	);
CREATE TABLE IF NOT EXISTS "birth_type_table" 
	( "id_birthtypeid" INTEGER PRIMARY KEY
	, "birth_type" TEXT NOT NULL
	, "birth_type_abbrev" TEXT NOT NULL
	, "birth_type_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	);
CREATE TABLE IF NOT EXISTS "breed_table" 
	("id_breedid" INTEGER PRIMARY KEY
	, "breed_name" TEXT NOT NULL
	, "breed_abbrev" TEXT NOT NULL
	, "breed_display_order" INTEGER NOT NULL
	, "id_speciesid" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	);
CREATE TABLE IF NOT EXISTS "cluster_calculation_type_table" 
	( "id_clustercalculationtypeid" INTEGER PRIMARY KEY
	, "cluster_calculation_type" TEXT NOT NULL
	, "cluster_calculation_type_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	);
CREATE TABLE IF NOT EXISTS "cluster_evaluation_table" 
	( "id_clusterevaluationid" INTEGER PRIMARY KEY
	, "description" TEXT NOT NULL
	, "description_abbrev" TEXT NOT NULL
	, "id_clustercalculationtypeid" INTEGER NOT NULL
	, "number_cluster_options"  INTEGER NOT NULL
	, "cluster_calculation_id_contactid" INTEGER NOT NULL
	, "cluster_calculation_id_companyid" INTEGER NOT NULL
	, "date_cluster_calculation"  TEXT NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	);
CREATE TABLE IF NOT EXISTS "cluster_name_table"
	("id_clusternameid" INTEGER PRIMARY KEY
	, "cluster_name" TEXT NOT NULL
	, "id_clusterevaluationid" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (id_clusterevaluationid) REFERENCES cluster_evaluation_table(id_clusterevaluationid)
	);
CREATE TABLE IF NOT EXISTS "company_email_table" 
	("id_companyemailid" INTEGER PRIMARY KEY
	, "id_companyid" INTEGER NOT NULL
	, "id_emailtypeid"INTEGER NOT NULL
	, "company_email" TEXT NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (id_companyid) REFERENCES company_table (id_companyid)
	, FOREIGN KEY (id_emailtypeid) REFERENCES email_type_table (id_emailtypeid)
	);
CREATE TABLE IF NOT EXISTS "company_laboratory_table" 
	("id_companylaboratoryid" INTEGER PRIMARY KEY
	, "id_companyid" TEXT NOT NULL
	, "laboratory_display_order" INTEGER NOT NULL
	, "lab_license_number" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (id_companyid) REFERENCES company_table (id_companyid)
	);
CREATE TABLE IF NOT EXISTS "company_note_table" 
	("id_companynoteid" INTEGER PRIMARY KEY
	, "id_companyid" INTEGER NOT NULL
	, "company_note_date" TEXT NOT NULL
	, "company_note_time" TEXT NOT NULL
	, "company_note" TEXT NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (id_companyid) REFERENCES company_table (id_companyid)
	);
CREATE TABLE IF NOT EXISTS "company_phone_table" 
	("id_companyphoneid" INTEGER PRIMARY KEY
	, "id_companyid" INTEGER NOT NULL
	, "id_phonetypeid"INTEGER NOT NULL
	, "company_phone" TEXT NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (id_companyid) REFERENCES companyt_table(id_companyid)
	, FOREIGN KEY (id_phonetypeid) REFERENCES phone_type_table(id_phonetypeid)
	);
CREATE TABLE IF NOT EXISTS "company_premise_table" 
	("id_companypremiseid" INTEGER PRIMARY KEY
	, "id_companyid" INTEGER NOT NULL
	, "id_premiseid" INTEGER NOT NULL
	, "start_premise_use" TEXT NOT NULL
	, "end_premise_use" TEXT NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (id_companyid) REFERENCES company_table (id_companyid)
	, FOREIGN KEY (id_premiseid) REFERENCES premise_table (id_premiseid)
	);
CREATE TABLE IF NOT EXISTS "company_table" 
	( "id_companyid" INTEGER PRIMARY KEY
	, "company" TEXT NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	);
CREATE TABLE IF NOT EXISTS "company_website_table" 
	("id_companywebsiteid" INTEGER PRIMARY KEY
	, "id_companyid" INTEGER NOT NULL
	, "company_website" TEXT NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (id_companyid) REFERENCES company_table( id_companyid)
	);
CREATE TABLE IF NOT EXISTS "contact_company_table" 
	("id_contactcompanyid" INTEGER PRIMARY KEY
	, "id_contactid" INTEGER NOT NULL
	, "id_companyid" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (id_contactid) REFERENCES contact_table (id_contactid)
	, FOREIGN KEY (id_companyid) REFERENCES company_table (id_companyid)
	);
CREATE TABLE IF NOT EXISTS "contact_email_table" 
	("id_contactemailid" INTEGER PRIMARY KEY
	, "id_contactid" INTEGER NOT NULL
	, "id_emailtypeid"INTEGER NOT NULL
	, "contact_email" TEXT NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (id_contactid) REFERENCES contact_table (id_contactid)
	, FOREIGN KEY (id_emailtypeid) REFERENCES email_type_table (id_emailtypeid)
	);
CREATE TABLE IF NOT EXISTS "contact_note_table" 
	("id_contactnoteid" INTEGER PRIMARY KEY
	, "id_contactid" INTEGER NOT NULL
	, "contact_note_date" TEXT NOT NULL
	, "contact_note_time" TEXT NOT NULL
	, "contact_note" TEXT NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (id_contactid) REFERENCES contact_table (id_contactid)
	);
CREATE TABLE IF NOT EXISTS "contact_phone_table" 
	("id_contactphoneid" INTEGER PRIMARY KEY
	, "id_contactid" INTEGER NOT NULL
	, "id_phonetypeid"INTEGER NOT NULL
	, "contact_phone" TEXT NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (id_contactid) REFERENCES contact_table(id_contactid)
	, FOREIGN KEY (id_phonetypeid) REFERENCES phone_type_table(id_phonetypeid)
	);
CREATE TABLE IF NOT EXISTS "contact_premise_table" 
	("id_contactpremiseid" INTEGER PRIMARY KEY
	, "id_contactid" INTEGER NOT NULL
	, "id_premiseid" INTEGER NOT NULL
	, "start_premise_use" TEXT NOT NULL
	, "end_premise_use" TEXT NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (id_contactid) REFERENCES contact_table (id_contactid)
	, FOREIGN KEY (id_premiseid) REFERENCES premise_table (id_premiseid)
	);
CREATE TABLE IF NOT EXISTS "contact_table" 
	("id_contactid" INTEGER PRIMARY KEY
	, "contact_last_name" TEXT NOT NULL
	, "contact_first_name" TEXT NOT NULL
	, "contact_middle_name" TEXT NOT NULL
	, "id_contacttitleid" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	);
CREATE TABLE IF NOT EXISTS "contact_title_table" 
	("id_contacttitleid" INTEGER PRIMARY KEY
	, "contact_title" TEXT NOT NULL
	, "contact_title_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	);
CREATE TABLE IF NOT EXISTS "contact_veterinarian_license_table" 
	("id_contactveterinarianlicenseid" INTEGER PRIMARY KEY
	, "id_contactid" TEXT NOT NULL
	, "id_contactveterinarianlicensetypeid" INTEGER NOT NULL
	, "vet_license_number" TEXT NOT NULL
	, "vet_license_state_submission_status" TEXT NOT NULL
	, "vet_license_state" INTEGER NOT NULL
	, "vet_license_expiration_date" TEXT NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (id_contactid) REFERENCES contact_table (id_contactid)	
	, FOREIGN KEY (id_contactveterinarianlicensetypeid) REFERENCES contact_veterinarian_license_type_table (id_contactveterinarianlicensetypeid)	
	, FOREIGN KEY (vet_license_state) REFERENCES state_table (id_stateid)
	);
CREATE TABLE IF NOT EXISTS "contact_veterinarian_license_type_table" 
	("id_contactveterinarianlicensetypeid" INTEGER PRIMARY KEY
	, "vet_license_type" TEXT NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	);
CREATE TABLE IF NOT EXISTS "contact_veterinarian_table" 
	("id_contactveterinarianid" INTEGER PRIMARY KEY
	, "id_contactid" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (id_contactid) REFERENCES contact_table (id_contactid)
	);
CREATE TABLE IF NOT EXISTS "contact_website_table" 
	("id_contactwebsiteid" INTEGER PRIMARY KEY
	, "id_contactid" INTEGER NOT NULL
	, "contact_website" TEXT NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (id_contactid) REFERENCES contact_table( id_contactid)
	);
CREATE TABLE IF NOT EXISTS "country_table" 
	("id_countryid" INTEGER PRIMARY KEY
	, "country_name" TEXT NOT NULL
	, "country_abbrev" TEXT NOT NULL
	, "country_eid_prefix" INTEGER NOT NULL
	, "country_name_display_order" INTEGER NOT NULL 
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	);
CREATE TABLE IF NOT EXISTS "county_table" 
	("id_countyid" INTEGER PRIMARY KEY
	, "county_name" TEXT NOT NULL
	, "county_abbrev" TEXT NOT NULL
	, "id_stateid"  INTEGER NOT NULL
	, "county_name_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (id_stateid) REFERENCES state_table (id_stateid)
	);
CREATE TABLE IF NOT EXISTS "custom_evaluation_number_options_table"
	("id_customevaluationnumberoptionsid" INTEGER PRIMARY KEY
	, "id_evaluationtraitid" INTEGER NOT NULL
	, "custom_eval_number" Integer NOT NULL --Number of choices for the custom evaluation
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (id_evaluationtraitid) REFERENCES evaluation_trait_table(id_evaluationtraitid)
	);
CREATE TABLE IF NOT EXISTS "custom_evaluation_traits_table" 
	("id_customevaluationtraitsid" INTEGER PRIMARY KEY
	, "id_evaluationtraitid" INTEGER NOT NULL
	, "custom_evaluation_item" TEXT NOT NULL
	, "custom_evaluation_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (id_evaluationtraitid) REFERENCES evaluation_trait_table (id_evaluationtraitid)
	);
CREATE TABLE IF NOT EXISTS "death_reason_table" 
	("id_deathreasonid" INTEGER PRIMARY KEY
	, "death_reason" TEXT NOT NULL
	, "id_contactid" INTEGER NOT NULL
	, "id_companyid" INTEGER NOT NULL
	, "death_reason_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (id_contactid) REFERENCES contact_table (id_contactid)
	, FOREIGN KEY (id_companyid) REFERENCES company_table (id_companyid)
	);
CREATE TABLE IF NOT EXISTS "drug_location_table" 
	("id_druglocationid" INTEGER PRIMARY KEY
	, "drug_location_name" TEXT NOT NULL
	, "drug_location_abbrev" TEXT NOT NULL
	, "drug_location_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	);
CREATE TABLE IF NOT EXISTS "drug_lot_table" 
	("id_druglotid" INTEGER PRIMARY KEY
	, "id_drugid" INTEGER NOT NULL
	, "drug_lot" TEXT NOT NULL
	, "drug_expire_date" TEXT NOT NULL
	, "drug_purchase_date" TEXT 
	, "drug_amount_purchased" TEXT
	, "drug_cost" REAL 
	, "id_drug_cost_id_unitsid" INTEGER 
	, "drug_dispose_date" TEXT
	, "drug_gone" INTEGER NOT NULL --BOOLEAN TRUE = 1 for all gone
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (id_drug_cost_id_unitsid) REFERENCES units_table (id_unitsid)
	);
CREATE TABLE IF NOT EXISTS "drug_table" 
	("id_drugid" INTEGER PRIMARY KEY
	, "id_drugtypeid" INTEGER NOT NULL
	, "trade_drug_name" TEXT NOT NULL
	, "generic_drug_name" TEXT NOT NULL
	, "drug_removable" INTEGER NOT NULL
	, "user_task_name" TEXT NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (id_drugtypeid) REFERENCES drug_type_table (id_drugtypeid)
	);
CREATE TABLE IF NOT EXISTS "drug_type_table" 
	("id_drugtypeid" INTEGER PRIMARY KEY
	, "drug_type" TEXT NOT NULL
	, "drug_type_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	);
CREATE TABLE IF NOT EXISTS "drug_withdrawal_table"
	("id_drugwithdrawalid" INTEGER PRIMARY KEY
	, "id_drugid" INTEGER NOT NULL
	, "id_speciesid" INTEGER NOT NULL
	, "drug_meat_withdrawal" INTEGER 
	, "id_meat_withdrawal_id_unitsid" INTEGER 
	, "user_meat_withdrawal" INTEGER
	, "drug_milk_withdrawal" INTEGER 
	, "id_milk_withdrawal_id_unitsid" INTEGER 
	, "user_milk_withdrawal" INTEGER 
	, "official_drug_dosage" TEXT NOT NULL
	, "user_drug_dosage" TEXT 
	, "off_label" INTEGER NOT NULL --BOOLEAN TRUE = 1 for has an off label prescription 
	, "off_label_id_contactveterinarianid" INTEGER 
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (id_speciesid) REFERENCES species_table (id_speciesid)
	, FOREIGN KEY (id_meat_withdrawal_id_unitsid) REFERENCES units_table (id_unitsid)
	, FOREIGN KEY (id_milk_withdrawal_id_unitsid) REFERENCES units_table (id_unitsid)
	, FOREIGN KEY (off_label_id_contactveterinarianid) REFERENCES contact_veterinarian_table (id_contactveterinarianid)		
	);
CREATE TABLE IF NOT EXISTS "ebv_calculation_method_table"
	("id_ebvcalculationmethodid" INTEGER PRIMARY KEY
	, "ebv_table_name" TEXT NOT NULL
	, "ebv_calculation_method_abbreviation" TEXT NOT NULL
	, "ebv_calculation_method_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	);
CREATE TABLE IF NOT EXISTS "email_type_table" 
	("id_emailtypeid" INTEGER PRIMARY KEY
	, "email_type" TEXT NOT NULL
	, "email_type_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	);
CREATE TABLE IF NOT EXISTS "embryo_freezing_method_table" 
	("id_embryofreezingmethodid" INTEGER PRIMARY KEY
	, "embryo_freezing_method_name" TEXT NOT NULL UNIQUE
	, "embryo_freezing_method_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	);
CREATE TABLE IF NOT EXISTS "embryo_grade_table" 
	("id_embryogradeid" INTEGER PRIMARY KEY
	, "embryo_grade_name" TEXT NOT NULL UNIQUE 
	, "embryo_grade_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	);
CREATE TABLE IF NOT EXISTS "embryo_stage_table" 
	("id_embryostageid" INTEGER PRIMARY KEY
	, "embryo_stage_name" TEXT NOT NULL UNIQUE
	, "embryo_stage_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	);
CREATE TABLE IF NOT EXISTS "evaluation_trait_table" 
	("id_evaluationtraitid" INTEGER PRIMARY KEY
	, "trait_name" TEXT NOT NULL
	, "id_evaluationtraittypeid" INTEGER NOT NULL
	, "evaluation_trait_display_order" INTEGER NOT NULL
	, "id_unitstypeid" INTEGER
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (id_evaluationtraittypeid) REFERENCES evaluation_trait_type_table (id_evaluationtraittypeid)
	, FOREIGN KEY (id_unitstypeid) REFERENCES units_type_table (id_unitstypeid)
	);
CREATE TABLE IF NOT EXISTS "evaluation_trait_type_table" 
	("id_evaluationtraittypeid" INTEGER PRIMARY KEY
	, "trait_type" TEXT NOT NULL
	, "trait_type_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	);
CREATE TABLE IF NOT EXISTS "external_file_root_folder_table"
	( "id_externalfilerootfolderid" INTEGER PRIMARY KEY
	, "id_contactid" INTEGER NOT NULL
	, "id_companyid" INTEGER NOT NULL
	, "absolute_path_root" TEXT NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (id_contactid) REFERENCES contact_table (id_contactid)
	, FOREIGN KEY (id_companyid) REFERENCES company_table (id_companyid)
	);
CREATE TABLE IF NOT EXISTS "external_file_type_table" 
	("id_externalfiletypeid" INTEGER PRIMARY KEY
	, "external_file_type" TEXT NOT NULL
	, "external_file_type_suffix" TEXT NOT NULL
	, "external_file_type_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	);
CREATE TABLE IF NOT EXISTS "farm_location_table" 
	("id_farmlocationid" INTEGER PRIMARY KEY
	, "farm_location_name" TEXT NOT NULL
	, "farm_location_abbreviation" TEXT NOT NULL
	, "id_premiseid" INTEGER NOT NULL
	, "farm_location_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (id_premiseid) REFERENCES premise_table (id_premiseid)
	);
CREATE TABLE IF NOT EXISTS "flock_book_table" 
	("id_flockbookid" INTEGER PRIMARY KEY
	, "registry_id_companyid" INTEGER NOT NULL
	, "flock_book_volume_name" TEXT NOT NULL
	, "flock_book_publication_date" TEXT NOT NULL
	, "flock_book_volume_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (registry_id_companyid) REFERENCES company_table (id_companyid)
	);
CREATE TABLE IF NOT EXISTS "flock_prefix_table" 
	("id_flockprefixid" INTEGER PRIMARY KEY
	, "flock_prefix" TEXT NOT NULL 
	, "id_prefixowner_id_contactid" TEXT NOT NULL
	, "id_prefixowner_id_companyid" INTEGER NOT NULL 
	, "id_registry_id_companyid" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (id_prefixowner_id_contactid) REFERENCES contact_table (id_contactid)
	, FOREIGN KEY (id_prefixowner_id_companyid) REFERENCES company_table (id_companyid)
	, FOREIGN KEY (id_registry_id_companyid) REFERENCES company_table (id_companyid)	
	);
CREATE TABLE IF NOT EXISTS "genetic_characteristic_calculation_method_table"
	("id_geneticcharacteristiccalculationmethodid" INTEGER PRIMARY KEY
	, "genetic_characteristic_calculation_method" TEXT NOT NULL
	, "genetic_characteristic_calculation_method_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	);
CREATE TABLE IF NOT EXISTS "genetic_characteristic_table"
	("id_geneticcharacteristicid" INTEGER PRIMARY KEY
	, "genetic_characteristic_table_name" TEXT NOT NULL
	, "genetic_characteristic_table_display_name" TEXT NOT NULL
	, "genetic_characteristic_table_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	);
CREATE TABLE IF NOT EXISTS "genetic_coat_color_table" 
	("id_geneticcoatcolorid" INTEGER PRIMARY KEY
	, "id_registry_id_companyid" INTEGER NOT NULL 
	, "coat_color" TEXT NOT NULL
	, "coat_color_abbrev" TEXT NOT NULL
	, "coat_color_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (id_registry_id_companyid) REFERENCES company_table (id_companyid)
	);
CREATE TABLE IF NOT EXISTS "genetic_codon112_table" 
	("id_geneticcodon112id" INTEGER PRIMARY KEY
	, "codon112_alleles" TEXT NOT NULL
	, "codon112_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	);
CREATE TABLE IF NOT EXISTS "genetic_codon136_table" 
	("id_geneticcodon136id" INTEGER PRIMARY KEY
	, "codon136_alleles" TEXT NOT NULL
	, "codon136_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	);
CREATE TABLE IF NOT EXISTS "genetic_codon141_table" 
	("id_geneticcodon141id" INTEGER PRIMARY KEY
	, "codon141_alleles" TEXT NOT NULL
	, "codon141_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	);
CREATE TABLE IF NOT EXISTS "genetic_codon154_table" 
	("id_geneticcodon154id" INTEGER PRIMARY KEY
	, "codon154_alleles" TEXT NOT NULL
	, "codon154_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	);
CREATE TABLE IF NOT EXISTS "genetic_codon171_table" 
	("id_geneticcodon171id" INTEGER PRIMARY KEY
	, "codon171_alleles" TEXT NOT NULL
	, "codon171_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	);
CREATE TABLE IF NOT EXISTS "genetic_horn_type_table" 
	("id_genetichorntypeid" INTEGER PRIMARY KEY
	, "id_registry_id_companyid" INTEGER NOT NULL 
	, "horn_type" TEXT NOT NULL
	, "horn_type_abbrev" TEXT NOT NULL
	, "horn_type_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (id_registry_id_companyid) REFERENCES company_table (id_companyid)
	);
CREATE TABLE IF NOT EXISTS "id_color_table" 
	( "id_idcolorid" INTEGER PRIMARY KEY
	, "id_color_name" TEXT NOT NULL
	, "id_color_abbrev" TEXT NOT NULL
	, "id_color_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	);
CREATE TABLE IF NOT EXISTS "id_location_table" 
	("id_idlocationid" INTEGER PRIMARY KEY
	, "id_location_name" TEXT NOT NULL DEFAULT ('Right Ear')
	, "id_location_abbrev" TEXT (2) NOT NULL DEFAULT ('RE')
	, "id_location_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	);
CREATE TABLE IF NOT EXISTS "id_remove_reason_table" 
	("id_idremovereasonid" INTEGER PRIMARY KEY
	, "id_remove_reason" TEXT NOT NULL
	, "id_remove_reason_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	);
CREATE TABLE IF NOT EXISTS "id_type_table" 
	("id_idtypeid" INTEGER PRIMARY KEY
	, "id_type_name" TEXT NOT NULL
	, "id_type_abbrev" TEXT NOT NULL
	, "id_type_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	);
CREATE TABLE IF NOT EXISTS "inbreeding_calculation_type_table"
	("id_inbreedingcalculationtypeid" INTEGER PRIMARY KEY
	, "inbreeding_calculation_type" TEXT NOT NULL
	, "inbreeding_calculation_type_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	);
CREATE TABLE IF NOT EXISTS "lab_test_external_submission_form_table" 
	("id_labtestexternalsubmissionformid" INTEGER PRIMARY KEY
	, "id_externalfiletypeid" TEXT NOT NULL
	, "id_tissuetestid" TEXT NOT NULL
	, "id_companyid" TEXT NOT NULL
	, "lab_submission_form_filename" TEXT NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (id_externalfiletypeid) REFERENCES external_file_type_table(id_externalfiletypeid)
	, FOREIGN KEY (id_tissuetestid) REFERENCES tissue_test_table(id_tissuetestid)
	, FOREIGN KEY (id_companyid) REFERENCES company_table(id_companyid)
	);
CREATE TABLE IF NOT EXISTS "last_evaluation_table" 
	("id_lastevaluationid" INTEGER PRIMARY KEY
	, "id_evaluationtraitid" INTEGER NOT NULL
	, "id_unitsid" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (id_evaluationtraitid) REFERENCES evaluation_trait_table (id_evaluationtraitid)
	, FOREIGN KEY (id_unitsid) REFERENCES units_table (id_unitsid)
	);
CREATE TABLE IF NOT EXISTS "management_group_table" 
	("id_managementgroupid" INTEGER PRIMARY KEY 
	, "management_group" TEXT NOT NULL
	, "management_group_display_order" INTEGER NOT NULL
	, "id_contactid" INTEGER NOT NULL
	, "id_companyid" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (id_contactid) REFERENCES contact_table (id_contactid)
	, FOREIGN KEY (id_companyid) REFERENCES company_table (id_companyid)
	);
CREATE TABLE IF NOT EXISTS "owner_note_table" 
	("id_ownernoteid" INTEGER PRIMARY KEY 
	, "id_owner_id_contactid" INTEGER NOT NULL
	, "id_owner_id_companyid" INTEGER NOT NULL
	, "owner_note_date" TEXT NOT NULL
	, "owner_note_text" TEXT NOT NULL
	, "id_registry_id_companyid" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (id_owner_id_contactid) REFERENCES contact_table (id_contactid)
	, FOREIGN KEY (id_owner_id_companyid) REFERENCES company_table (id_companyid)
	, FOREIGN KEY (id_registry_id_companyid) REFERENCES company_table (id_companyid)
	);
CREATE TABLE IF NOT EXISTS "owner_registration_table" 
	("id_ownerregistrationid" INTEGER PRIMARY KEY
	, "membership_number" TEXT NOT NULL
	, "id_contactid" INTEGER NOT NULL 
	, "id_companyid" INTEGER NOT NULL
	, "id_registry_id_companyid" INTEGER NOT NULL 
	, "date_joined" TEXT NOT NULL
	, "dues_paid_until" TEXT NOT NULL
	, "date_resigned" TEXT NOT NULL
	, "online_password" TEXT NOT NULL
	, "id_registrymembershipregionid" INTEGER NOT NULL
	, "id_flockprefixid" INTEGER NOT NULL
	, "id_registrymembershipstatusid" INTEGER NOT NULL
	, "id_registrymembershiptypeid" INTEGER NOT NULL
	, "board_member" INTEGER NOT NULL --BOOLEAN TRUE = 1 for members of hthe Board of Directors of this registry
	, "last_census" TEXT NOT NULL
	, "id_registryprivacyid" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (id_contactid) REFERENCES contact_table (id_contactid)
	, FOREIGN KEY (id_companyid) REFERENCES company_table (id_companyid)
	, FOREIGN KEY (id_registry_id_companyid) REFERENCES company_table (id_companyid)
	, FOREIGN KEY (id_registrymembershipregionid) REFERENCES registry_membership_region_table (id_registrymembershipregionid)
	, FOREIGN KEY (id_flockprefixid) REFERENCES flock_prefix_table (id_flockprefixid)
	, FOREIGN KEY (id_registrymembershipstatusid) REFERENCES registry_membership_status_table (id_registrymembershipstatusid)
	, FOREIGN KEY (id_registrymembershiptypeid) REFERENCES registry_membership_type_table (id_registrymembershiptypeid)
	, FOREIGN KEY (id_registryprivacyid) REFERENCES registry_privacy_table (id_registryprivacyid)
	);
CREATE TABLE IF NOT EXISTS "phone_type_table" 
	("id_phonetypeid" INTEGER PRIMARY KEY
	, "phone_type" TEXT NOT NULL
	, "phone_type_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	);
CREATE TABLE IF NOT EXISTS "predefined_notes_table" 
	("id_predefinednotesid" INTEGER PRIMARY KEY 
	, "predefined_note_text" TEXT NOT NULL
	, "id_contactid" INTEGER NOT NULL
	, "id_companyid" INTEGER NOT NULL
	, "predefined_note_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (id_contactid) REFERENCES contact_table (id_contactid)
	, FOREIGN KEY (id_companyid) REFERENCES company_table (id_companyid)
	);
CREATE TABLE IF NOT EXISTS "premise_jurisdiction_table"
	("id_premisejurisdictionid" INTEGER PRIMARY KEY
	, "premise_jurisdiction" TEXT NOT NULL
	, "premise_jurisdiction_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	);
CREATE TABLE IF NOT EXISTS "premise_table" 
	("id_premiseid" INTEGER PRIMARY KEY
	, "id_premisetypeid" INTEGER NOT NULL 
	, "id_premisejurisdictionid" INTEGER NOT NULL 
	, "premise_number" TEXT NOT NULL
	, "premise_location_id_unitsid" INTEGER NOT NULL
	, "premise_latitude" REAL NOT NULL
	, "premise_longitude" REAL NOT NULL
	, "premise_address1" TEXT NOT NULL
	, "premise_address2" TEXT NOT NULL
	, "premise_city" TEXT NOT NULL
	, "premise_id_stateid" INTEGER NOT NULL 
	, "premise_postcode" TEXT NOT NULL
	, "premise_id_countyid" INTEGER NOT NULL 
	, "premise_id_countryid" INTEGER NOT NULL 
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (id_premisetypeid) REFERENCES premise_type_table (id_premisetypeid)
	, FOREIGN KEY (id_premisejurisdictionid) REFERENCES premise_jurisdiction_table(id_premisejurisdictionid)
	, FOREIGN KEY (premise_location_id_unitsid) REFERENCES units_table (id_unitsid)
	, FOREIGN KEY (premise_id_stateid) REFERENCES state_table (id_stateid)
	, FOREIGN KEY (premise_id_countyid) REFERENCES county_table (id_countyid)
	, FOREIGN KEY (premise_id_countryid) REFERENCES country_table (id_countryid)
	);
CREATE TABLE IF NOT EXISTS "premise_type_table"
	("id_premisetypeid" INTEGER PRIMARY KEY
	, "premise_type" TEXT NOT NULL
	, "premise_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	);
CREATE TABLE IF NOT EXISTS "registration_type_table" 
	("id_registrationtypeid" INTEGER PRIMARY KEY
	, "id_registry_id_companyid" INTEGER NOT NULL
	, "registration_type" TEXT NOT NULL
	, "registration_type_abbrev" TEXT NOT NULL
	, "registration_number_formula" TEXT NOT NULL
	, "registration_number_calculation"  TEXT NOT NULL
	, "last_registration_number"  TEXT NOT NULL
	, "registration_certificate_file_name" TEXT NOT NULL
	, "registration_certificate_file_path_from_root" TEXT NOT NULL
	, "registration_certificate_file_absolute_path" TEXT NOT NULL
	, "registration_certificate_file_hash" TEXT NOT NULL
	, "registration_certificate_file_date" TEXT NOT NULL
	, "registration_certificate_id_externalfiletypeid" INTEGER NOT NULL
	, "registration_type_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY ("id_registry_id_companyid") REFERENCES company_table (id_companyid)
	, FOREIGN KEY ("registration_certificate_id_externalfiletypeid") REFERENCES external_file_type_table(id_externalfiletypeid)
	);
CREATE TABLE IF NOT EXISTS "registry_certificate_print_table" 
	("id_registrycertificateprintid" INTEGER PRIMARY KEY
	, "id_companyid" INTEGER NOT NULL
	, "id_animalid" INTEGER NOT NULL
	, "id_registrationtypeid" INTEGER NOT NULL
	, "printed" INTEGER NOT NULL --Boolean 1 means paper has been printed 0 means it's ready to print
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (id_companyid) REFERENCES company_table (id_companyid)
	, FOREIGN KEY (id_animalid) REFERENCES animal_table (id_animalid)
	, FOREIGN KEY (id_registrationtypeid) REFERENCES registration_type_table (id_registrationtypeid)
	);
CREATE TABLE IF NOT EXISTS "registry_default_settings_table" 
	("id_registrydefaultsettingsid" INTEGER PRIMARY KEY
	, "id_companyid" INTEGER NOT NULL
	, "current_id_flockbookid" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (id_companyid) REFERENCES company_table (id_companyid)
	, FOREIGN KEY (current_id_flockbookid) REFERENCES flock_book_table (id_flockbookid)
		);
CREATE TABLE IF NOT EXISTS "registry_info_table" 
	("id_registryinfoid" INTEGER PRIMARY KEY
	, "id_companyid" INTEGER NOT NULL
	, "registry_founded_date" TEXT NOT NULL
	, "registry_closed_date" TEXT NOT NULL
	, "registry_abbrev" TEXT NOT NULL
	, "id_breedid" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (id_companyid) REFERENCES company_table (id_companyid)
	, FOREIGN KEY (id_breedid) REFERENCES breed_table (id_breedid)
	);
CREATE TABLE IF NOT EXISTS "registry_membership_region_table" 
	("id_registrymembershipregionid" INTEGER PRIMARY KEY
	, "registry_id_companyid" INTEGER NOT NULL
	, "membership_region" TEXT NOT NULL
	, "membership_region_number" INTEGER NOT NULL
	, "membership_region_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (registry_id_companyid) REFERENCES company_table (id_companyid)
	);
CREATE TABLE IF NOT EXISTS "registry_membership_status_table" 
	("id_registrymembershipstatusid" INTEGER PRIMARY KEY
	, "id_companyid" INTEGER NOT NULL
	, "membership_status" TEXT NOT NULL
	, "membership_status_abbrev" TEXT NOT NULL
	, "membership_status_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (id_companyid) REFERENCES company_table (id_companyid)
	);
CREATE TABLE IF NOT EXISTS "registry_membership_type_table"
	("id_registrymembershiptypeid" INTEGER PRIMARY KEY
	, "id_companyid" INTEGER NOT NULL
	, "membership_type" TEXT NOT NULL
	, "membership_type_abbrev" TEXT NOT NULL
	, "membership_type_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (id_companyid) REFERENCES company_table (id_companyid)
	);
CREATE TABLE IF NOT EXISTS "registry_privacy_table" 
	("id_registryprivacyid" INTEGER PRIMARY KEY
	, "id_companyid" INTEGER NOT NULL
	, "registry_privacy" TEXT NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (id_companyid) REFERENCES company_table (id_companyid)

	);
CREATE TABLE IF NOT EXISTS "saved_evaluations_table" (
	"id_savedevaluationstableid"	INTEGER,
	"evaluation_name"	TEXT NOT NULL,
	"saved_evaluation_id_contactid"	INTEGER NOT NULL,
	"saved_evaluation_id_companyid"	INTEGER NOT NULL,
	"trait_name01"	INTEGER NOT NULL,
	"trait_name02"	INTEGER NOT NULL,
	"trait_name03"	INTEGER NOT NULL,
	"trait_name04"	INTEGER NOT NULL,
	"trait_name05"	INTEGER NOT NULL,
	"trait_name06"	INTEGER NOT NULL,
	"trait_name07"	INTEGER NOT NULL,
	"trait_name08"	INTEGER NOT NULL,
	"trait_name09"	INTEGER NOT NULL,
	"trait_name10"	INTEGER NOT NULL,
	"trait_name11"	INTEGER NOT NULL,
	"trait_name12"	INTEGER NOT NULL,
	"trait_name13"	INTEGER NOT NULL,
	"trait_name14"	INTEGER NOT NULL,
	"trait_name15"	INTEGER NOT NULL,
	"trait_units11"	INTEGER NOT NULL,
	"trait_units12"	INTEGER NOT NULL,
	"trait_units13"	INTEGER NOT NULL,
	"trait_units14"	INTEGER NOT NULL,
	"trait_units15"	INTEGER NOT NULL,
	"trait_name16"	INTEGER NOT NULL,
	"trait_name17"	INTEGER NOT NULL,
	"trait_name18"	INTEGER NOT NULL,
	"trait_name19"	INTEGER NOT NULL,
	"trait_name20"	INTEGER NOT NULL,
	"trait_name01_deferred"	INTEGER NOT NULL DEFAULT 0,
	"trait_name02_deferred"	INTEGER NOT NULL DEFAULT 0,
	"trait_name03_deferred"	INTEGER NOT NULL DEFAULT 0,
	"trait_name04_deferred"	INTEGER NOT NULL DEFAULT 0,
	"trait_name05_deferred"	INTEGER NOT NULL DEFAULT 0,
	"trait_name06_deferred"	INTEGER NOT NULL DEFAULT 0,
	"trait_name07_deferred"	INTEGER NOT NULL DEFAULT 0,
	"trait_name08_deferred"	INTEGER NOT NULL DEFAULT 0,
	"trait_name09_deferred"	INTEGER NOT NULL DEFAULT 0,
	"trait_name10_deferred"	INTEGER NOT NULL DEFAULT 0,
	"trait_name11_deferred"	INTEGER NOT NULL DEFAULT 0,
	"trait_name12_deferred"	INTEGER NOT NULL DEFAULT 0,
	"trait_name13_deferred"	INTEGER NOT NULL DEFAULT 0,
	"trait_name14_deferred"	INTEGER NOT NULL DEFAULT 0,
	"trait_name15_deferred"	INTEGER NOT NULL DEFAULT 0,
	"trait_name16_deferred"	INTEGER NOT NULL DEFAULT 0,
	"trait_name17_deferred"	INTEGER NOT NULL DEFAULT 0,
	"trait_name18_deferred"	INTEGER NOT NULL DEFAULT 0,
	"trait_name19_deferred"	INTEGER NOT NULL DEFAULT 0,
	"trait_name20_deferred"	INTEGER NOT NULL DEFAULT 0,
	"trait_name01_optional"	INTEGER NOT NULL DEFAULT 0,
	"trait_name02_optional"	INTEGER NOT NULL DEFAULT 0,
	"trait_name03_optional"	INTEGER NOT NULL DEFAULT 0,
	"trait_name04_optional"	INTEGER NOT NULL DEFAULT 0,
	"trait_name05_optional"	INTEGER NOT NULL DEFAULT 0,
	"trait_name06_optional"	INTEGER NOT NULL DEFAULT 0,
	"trait_name07_optional"	INTEGER NOT NULL DEFAULT 0,
	"trait_name08_optional"	INTEGER NOT NULL DEFAULT 0,
	"trait_name09_optional"	INTEGER NOT NULL DEFAULT 0,
	"trait_name10_optional"	INTEGER NOT NULL DEFAULT 0,
	"trait_name11_optional"	INTEGER NOT NULL DEFAULT 0,
	"trait_name12_optional"	INTEGER NOT NULL DEFAULT 0,
	"trait_name13_optional"	INTEGER NOT NULL DEFAULT 0,
	"trait_name14_optional"	INTEGER NOT NULL DEFAULT 0,
	"trait_name15_optional"	INTEGER NOT NULL DEFAULT 0,
	"trait_name16_optional"	INTEGER NOT NULL DEFAULT 0,
	"trait_name17_optional"	INTEGER NOT NULL DEFAULT 0,
	"trait_name18_optional"	INTEGER NOT NULL DEFAULT 0,
	"trait_name19_optional"	INTEGER NOT NULL DEFAULT 0,
	"trait_name20_optional"	INTEGER NOT NULL DEFAULT 0,
	"add_alert_summary"	INTEGER NOT NULL DEFAULT 0,
	"created"	TEXT NOT NULL,
	"modified"	TEXT NOT NULL,
	"is_system_only"	INTEGER NOT NULL DEFAULT 0,
	PRIMARY KEY("id_savedevaluationstableid"),
	FOREIGN KEY("saved_evaluation_id_companyid") REFERENCES "company_table"("id_companyid"),
	FOREIGN KEY("saved_evaluation_id_contactid") REFERENCES "contact_table"("id_contactid"),
	FOREIGN KEY("trait_name01") REFERENCES "evaluation_trait_table"("id_evaluationtraitid"),
	FOREIGN KEY("trait_name02") REFERENCES "evaluation_trait_table"("id_evaluationtraitid"),
	FOREIGN KEY("trait_name03") REFERENCES "evaluation_trait_table"("id_evaluationtraitid"),
	FOREIGN KEY("trait_name04") REFERENCES "evaluation_trait_table"("id_evaluationtraitid"),
	FOREIGN KEY("trait_name05") REFERENCES "evaluation_trait_table"("id_evaluationtraitid"),
	FOREIGN KEY("trait_name06") REFERENCES "evaluation_trait_table"("id_evaluationtraitid"),
	FOREIGN KEY("trait_name07") REFERENCES "evaluation_trait_table"("id_evaluationtraitid"),
	FOREIGN KEY("trait_name08") REFERENCES "evaluation_trait_table"("id_evaluationtraitid"),
	FOREIGN KEY("trait_name09") REFERENCES "evaluation_trait_table"("id_evaluationtraitid"),
	FOREIGN KEY("trait_name10") REFERENCES "evaluation_trait_table"("id_evaluationtraitid"),
	FOREIGN KEY("trait_name11") REFERENCES "evaluation_trait_table"("id_evaluationtraitid"),
	FOREIGN KEY("trait_name12") REFERENCES "evaluation_trait_table"("id_evaluationtraitid"),
	FOREIGN KEY("trait_name13") REFERENCES "evaluation_trait_table"("id_evaluationtraitid"),
	FOREIGN KEY("trait_name14") REFERENCES "evaluation_trait_table"("id_evaluationtraitid"),
	FOREIGN KEY("trait_name15") REFERENCES "evaluation_trait_table"("id_evaluationtraitid"),
	FOREIGN KEY("trait_name16") REFERENCES "evaluation_trait_table"("id_evaluationtraitid"),
	FOREIGN KEY("trait_name17") REFERENCES "evaluation_trait_table"("id_evaluationtraitid"),
	FOREIGN KEY("trait_name18") REFERENCES "evaluation_trait_table"("id_evaluationtraitid"),
	FOREIGN KEY("trait_name19") REFERENCES "evaluation_trait_table"("id_evaluationtraitid"),
	FOREIGN KEY("trait_name20") REFERENCES "evaluation_trait_table"("id_evaluationtraitid"),
	FOREIGN KEY("trait_units11") REFERENCES "units_table"("id_unitsid"),
	FOREIGN KEY("trait_units12") REFERENCES "units_table"("id_unitsid"),
	FOREIGN KEY("trait_units13") REFERENCES "units_table"("id_unitsid"),
	FOREIGN KEY("trait_units14") REFERENCES "units_table"("id_unitsid"),
	FOREIGN KEY("trait_units15") REFERENCES "units_table"("id_unitsid")
);
CREATE TABLE IF NOT EXISTS "scrapie_flock_table" 
	("id_scrapieflockid" INTEGER PRIMARY KEY
	, "scrapie_flockid" TEXT NOT NULL
	, "owner_id_contactid" INTEGER NOT NULL 
	, "owner_id_companyid" INTEGER NOT NULL
	, "scrapie_flock_display_order" INTEGER NOT NULL
	, "start_scrapie_flock_use" TEXT NOT NULL
	, "end_scrapie_flock_use" TEXT NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (owner_id_contactid) REFERENCES contact_table (id_contactid)
	, FOREIGN KEY (owner_id_companyid) REFERENCES company_table (id_companyid)
	);
CREATE TABLE IF NOT EXISTS "semen_extender_table" (
	"id_semenextenderid" INTEGER PRIMARY KEY
	, "semen_extender_name" TEXT NOT NULL
	, "semen_extender_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	);
CREATE TABLE IF NOT EXISTS "service_type_table" 
	("id_servicetypeid" INTEGER PRIMARY KEY
	, "service_type" TEXT NOT NULL
	, "service_abbrev" TEXT NOT NULL
	, "service_type_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	);
CREATE TABLE IF NOT EXISTS "sex_table" 
	("id_sexid" INTEGER PRIMARY KEY
	, "sex_name" TEXT NOT NULL 
	, "sex_abbrev" TEXT NOT NULL
	, "sex_standard" TEXT NOT NULL
	, "sex_abbrev_standard" TEXT NOT NULL
	, "sex_display_order" INTEGER NOT NULL
	, "id_speciesid" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (id_speciesid) REFERENCES species_table (id_speciesid)
	);
CREATE TABLE IF NOT EXISTS "sheep_ebv_date_ranges_table" 
	("id_sheepebvdaterangesid" INTEGER PRIMARY KEY
	, "age_name" TEXT NOT NULL
	, "lambplan_minimum_days" INTEGER NOT NULL
	, "lambplan_maximum_days" INTEGER NOT NULL
	, "nsip_minimum_days" INTEGER NOT NULL
	, "nsip_maximum_days" INTEGER NOT NULL
	, "user_minimum_days" INTEGER NOT NULL
	, "user_maximum_days" INTEGER NOT NULL
	, "lambplan_optimal_days" INTEGER NOT NULL
	, "nsip_optimal_days" INTEGER NOT NULL
	, "user_optimal_days" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	);
CREATE TABLE IF NOT EXISTS "sheep_ebv_nsip_cross_reference_table" 
	("id_sheepebvnsiplambplancrossreferenceid" INTEGER PRIMARY KEY
	, "animaltrakker_table_name" TEXT NOT NULL
	, "animaltrakker_field_name" TEXT NOT NULL
	, "lambplan_field_name" TEXT NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	);
CREATE TABLE IF NOT EXISTS "sheep_fleece_weight_adjustment_table" 
	("id_sheepfleeceweightadjustmentid" INTEGER PRIMARY KEY
	, "adjustment_name" TEXT NOT NULL
	, "ewe_age_2yr" REAL NOT NULL
	, "ewe_age_3yr" REAL NOT NULL
	, "ewe_age_4_5yr" REAL NOT NULL
	, "ewe_age_6_7yr" REAL NOT NULL
	, "ewe_age_8yr_up" REAL NOT NULL
	, "source_reference" TEXT NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	);
CREATE TABLE IF NOT EXISTS "sheep_lambs_born_adjustment_table" 
	("id_sheeplambsbornadjustmentid" INTEGER PRIMARY KEY
	, "adjustment_name" TEXT NOT NULL
	, "ewe_age_1yr" REAL NOT NULL
	, "ewe_age_2yr" REAL NOT NULL
	, "ewe_age_3yr" REAL NOT NULL
	, "ewe_age_4yr" REAL NOT NULL
	, "ewe_age_5yr" REAL NOT NULL
	, "ewe_age_6yr" REAL NOT NULL
	, "ewe_age_7yr" REAL NOT NULL
	, "ewe_age_8yr" REAL NOT NULL
	, "ewe_age_9yr_up" REAL NOT NULL
	, "source_reference" TEXT NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	);
CREATE TABLE IF NOT EXISTS "sheep_nsip_ebv_table" 
	("id_sheepnsipebvid" INTEGER PRIMARY KEY
	, "id_animalid" INTEGER NOT NULL 
	, "ebv_date" TEXT NOT NULL
	, "usa_maternal_index" REAL NOT NULL
	, "maternal_dollar_index" REAL NOT NULL
	, "maternal_dollar_acc" REAL NOT NULL
	, "ebv_birth_weight" REAL NOT NULL
	, "ebv_birth_weight_acc" REAL NOT NULL
	, "ebv_wean_weight" REAL NOT NULL
	, "ebv_wean_weight_acc" REAL NOT NULL
	, "ebv_maternal_birth_weight" REAL NOT NULL
	, "ebv_maternal_birth_weight_acc" REAL NOT NULL
	, "ebv_maternal_wean_weight" REAL NOT NULL
	, "ebv_maternal_wean_weight_acc" REAL NOT NULL
	, "ebv_post_wean_weight" REAL NOT NULL
	, "ebv_post_wean_weight_acc" REAL NOT NULL
	, "ebv_yearling_weight" REAL NOT NULL
	, "ebv_yearling_weight_acc" REAL NOT NULL
	, "ebv_hogget_weight" REAL NOT NULL
	, "ebv_hogget_weight_acc" REAL NOT NULL
	, "ebv_adult_weight" REAL NOT NULL
	, "ebv_adult_weight_acc" REAL NOT NULL
	, "ebv_wean_fat" REAL NOT NULL
	, "ebv_wean_fat_acc" REAL NOT NULL
	, "ebv_post_wean_fat" REAL NOT NULL
	, "ebv_post_wean_fat_acc" REAL NOT NULL
	, "ebv_yearling_fat" REAL NOT NULL
	, "ebv_yearling_fat_acc" REAL NOT NULL
	, "ebv_hogget_fat" REAL NOT NULL
	, "ebv_hogget_fat_acc" REAL NOT NULL
	, "ebv_wean_emd" REAL,"ebv_wean_emd_acc" REAL NOT NULL
	, "ebv_post_wean_emd" REAL NOT NULL
	, "ebv_post_wean_emd_acc" REAL NOT NULL
	, "ebv_yearling_emd" REAL NOT NULL
	, "ebv_yearling_emd_acc" REAL NOT NULL
	, "ebv_hogget_emd" REAL NOT NULL
	, "ebv_hogget_emd_acc" REAL NOT NULL
	, "ebv_wean_fec" REAL NOT NULL
	, "ebv_wean_fec_acc" REAL NOT NULL
	, "ebv_post_wean_fec" REAL NOT NULL
	, "ebv_post_wean_fec_acc" REAL NOT NULL
	, "ebv_yearling_fec" REAL NOT NULL
	, "ebv_yearling_fec_acc" REAL NOT NULL
	, "ebv_hogget_fec" REAL NOT NULL
	, "ebv_hogget_fec_acc" REAL NOT NULL
	, "ebv_post_wean_scrotal" REAL NOT NULL
	, "ebv_post_wean_scrotal_acc" REAL NOT NULL
	, "ebv_yearling_scrotal" REAL NOT NULL
	, "ebv_yearling_scrotal_acc" REAL NOT NULL
	, "ebv_hogget_scrotal" REAL NOT NULL
	, "ebv_hogget_scrotal_acc" REAL NOT NULL
	, "ebv_number_lambs_born" REAL NOT NULL
	, "ebv_number_lambs_born_acc" REAL NOT NULL
	, "ebv_number_lambs_weaned" REAL NOT NULL
	, "ebv_number_lambs_weaned_acc" REAL NOT NULL
	, "ebv_yearling_fleece_diameter" REAL NOT NULL
	, "ebv_yearling_fleece_diameter_acc" REAL NOT NULL
	, "ebv_hogget_fleece_diameter" REAL NOT NULL
	, "ebv_hogget_fleece_diameter_acc" REAL NOT NULL
	, "ebv_adult_fleece_diameter" REAL NOT NULL
	, "ebv_adult_fleece_diameter_acc" REAL NOT NULL
	, "ebv_yearling_greasy_fleece_weight" REAL NOT NULL
	, "ebv_yearling_greasy_fleece_weight_acc" REAL NOT NULL
	, "ebv_hogget_greasy_fleece_weight" REAL NOT NULL
	, "ebv_hogget_greasy_fleece_weight_acc" REAL NOT NULL
	, "ebv_adult_greasy_fleece_weight" REAL NOT NULL
	, "ebv_adult_greasy_fleece_weight_acc" REAL NOT NULL
	, "ebv_yearling_clean_fleece_weight" REAL NOT NULL
	, "ebv_yearling_clean_fleece_weight_acc" REAL NOT NULL
	, "ebv_hogget_clean_fleece_weight" REAL NOT NULL
	, "ebv_hogget_clean_fleece_weight_acc" REAL NOT NULL
	, "ebv_adult_clean_fleece_weight" REAL NOT NULL
	, "ebv_adult_clean_fleece_weight_acc" REAL NOT NULL
	, "ebv_yearling_fleece_yield" REAL NOT NULL
	, "ebv_yearling_fleece_yield_acc" REAL NOT NULL
	, "ebv_hogget_fleece_yield" REAL NOT NULL
	, "ebv_hogget_fleece_yield_acc" REAL NOT NULL
	, "ebv_adult_fleece_yield" REAL NOT NULL
	, "ebv_adult_fleece_yield_acc" REAL NOT NULL
	, "ebv_yearling_fiber_diameter_variation" REAL NOT NULL
	, "ebv_yearling_fiber_diameter_variation_acc" REAL NOT NULL
	, "ebv_hogget_fiber_diameter_variation" REAL NOT NULL
	, "ebv_hogget_fiber_diameter_variation_acc" REAL NOT NULL
	, "ebv_adult_fiber_diameter_variation" REAL NOT NULL
	, "ebv_adult_fiber_diameter_variation_acc" REAL NOT NULL
	, "ebv_yearling_staple_strength" REAL NOT NULL
	, "ebv_yearling_staple_strength_acc" REAL NOT NULL
	, "ebv_hogget_staple_strength" REAL NOT NULL
	, "ebv_hogget_staple_strength_acc" REAL NOT NULL
	, "ebv_adult_staple_strength" REAL NOT NULL
	, "ebv_adult_staple_strength_acc" REAL NOT NULL
	, "ebv_yearling_staple_length" REAL NOT NULL
	, "ebv_yearling_staple_length_acc" REAL NOT NULL
	, "ebv_hogget_staple_length" REAL NOT NULL
	, "ebv_hogget_staple_length_acc" REAL NOT NULL
	, "ebv_adult_staple_length" REAL NOT NULL
	, "ebv_adult_staple_length_acc" REAL NOT NULL
	, "ebv_yearling_fleece_curvature" REAL NOT NULL
	, "ebv_yearling_fleece_curvature_acc" REAL NOT NULL
	, "ebv_hogget_fleece_curvature" REAL NOT NULL
	, "ebv_hogget_fleece_curvature_acc" REAL NOT NULL
	, "ebv_adult_fleece_curvature" REAL NOT NULL
	, "ebv_adult_fleece_curvature_acc" REAL NOT NULL
	, "ebv_lambease_direct" REAL NOT NULL
	, "ebv_lambease_direct_acc" REAL NOT NULL
	, "ebv_lambease_daughter" REAL NOT NULL
	, "ebv_lambease_daughter_acc" REAL NOT NULL
	, "ebv_gestation_length" REAL NOT NULL
	, "ebv_gestation_length_acc" REAL NOT NULL
	, "ebv_gestation_length_daughter" REAL NOT NULL
	, "ebv_gestation_length_daughter_acc" REAL NOT NULL
	, "self_replacing_carcass_index" REAL NOT NULL
	, "self_replacing_carcass_acc" REAL NOT NULL
	, "self_replacing_carcass_no_repro_index" REAL NOT NULL
	, "self_replacing_carcass_no_repro_acc" REAL NOT NULL
	, "carcass_plus_index" REAL NOT NULL
	, "carcass_plus_acc" REAL NOT NULL
	, "lamb_2020_index" REAL NOT NULL
	, "lamb_2020_acc" REAL NOT NULL
	, "maternal_dollar_no_repro_index" REAL NOT NULL
	, "maternal_dollar_no_repro_acc" REAL NOT NULL
	, "dual_purpose_dollar_index" REAL NOT NULL
	, "dual_purpose_dollar_acc" REAL NOT NULL
	, "dual_purpose_dollar_no_repro_index" REAL NOT NULL
	, "dual_purpose_dollar_no_repro_acc" REAL NOT NULL
	, "which_run" TEXT NOT NULL
	, "ebv_yearling_number_lambs_born" REAL NOT NULL
	, "ebv_yearling_number_lambs_born_acc" REAL NOT NULL
	, "ebv_yearling_number_lambs_weaned" REAL NOT NULL
	, "ebv_yearling_number_lambs_weaned_acc" REAL NOT NULL
	, "border_dollar_index" REAL NOT NULL
	, "border_dollar_acc" REAL NOT NULL
	, "spare_index" REAL NOT NULL
	, "spare_index_acc" REAL NOT NULL
	, "coopworth_dollar_index" REAL NOT NULL
	, "coopworth_dollar_acc" REAL NOT NULL
	, "spare_2_index" REAL NOT NULL
	, "spare_2_index_acc" REAL NOT NULL
	, "export_index" REAL NOT NULL
	, "trade_index" REAL NOT NULL
	, "merino_dp_index" REAL NOT NULL
	, "merino_dp_acc" REAL NOT NULL
	, "merino_dp_plus_index" REAL NOT NULL
	, "merino_dp_plus_acc" REAL NOT NULL
	, "fine_medium_index" REAL NOT NULL
	, "fine_medium_acc" REAL NOT NULL
	, "fine_medium_plus_index" REAL NOT NULL
	, "fine_medium_plus_acc" REAL NOT NULL
	, "samm_index" REAL NOT NULL
	, "samm_acc" REAL NOT NULL
	, "dohne_no_repro_index" REAL NOT NULL
	, "dohne_no_repro_acc" REAL NOT NULL
	, "superfine_index" REAL NOT NULL
	, "superfine_acc" REAL NOT NULL
	, "superfine_plus_index" REAL NOT NULL
	, "superfine_plus_acc" REAL NOT NULL
	, "maternal_greasy_fleece_weight" REAL NOT NULL
	, "maternal_greasy_fleece_weight_acc" REAL NOT NULL
	, "maternal_clean_fleece_weight" REAL NOT NULL
	, "maternal_clean_fleece_weight_acc" REAL NOT NULL
	, "early_breech_wrinkle" REAL NOT NULL
	, "early_breech_wrinkle_acc" REAL NOT NULL
	, "late_breech_wrinkle" REAL NOT NULL
	, "late_breech_wrinkle_acc" REAL NOT NULL
	, "early_body_wrinkle" REAL NOT NULL
	, "early_body_wrinkle_acc" REAL NOT NULL
	, "late_body_wrinkle" REAL NOT NULL
	, "late_body_wrinkle_acc" REAL NOT NULL
	, "late_dag" REAL NOT NULL
	, "late_dag_acc" REAL NOT NULL
	, "ebv_calculation_method" INTEGER NOT NULL
	, "intramuscular_fat" REAL NOT NULL
	, "intramuscular_fat_acc" REAL NOT NULL
	, "carcass_shear_force" REAL NOT NULL
	, "carcass_shear_force_acc" REAL NOT NULL
	, "dressing_percentage" REAL NOT NULL
	, "dressing_percentage_acc" REAL NOT NULL
	, "lean_meat_yield" REAL NOT NULL
	, "lean_meat_yield_acc" REAL NOT NULL
	, "hot_carcass_weight" REAL NOT NULL
	, "hot_carcass_weight_acc" REAL NOT NULL
	, "carcass_fat" REAL NOT NULL
	, "carcass_fat_acc" REAL NOT NULL
	, "carcass_eye_muscle_depth" REAL NOT NULL
	, "carcass_eye_muscle_depth_acc" REAL NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (id_animalid) REFERENCES animal_table(id_animalid)
	);
CREATE TABLE IF NOT EXISTS "sheep_weaning_adjustment_table" 
	("id_sheepweaningadjustmentid" INTEGER PRIMARY KEY
	, "adjustment_name" TEXT NOT NULL
	, "ewe_age_1yr" REAL NOT NULL
	, "ewe_age_2yr" REAL NOT NULL
	, "ewe_age_3_6yr" REAL NOT NULL
	, "ewe_age_over_6yr" REAL NOT NULL
	, "lamb_sex_ram" REAL NOT NULL
	, "lamb_sex_ewe" REAL NOT NULL
	, "lamb_sex_wether" REAL NOT NULL
	, "birth_and_rear_11" REAL NOT NULL
	, "birth_and_rear_12" REAL NOT NULL
	, "birth_and_rear_21" REAL NOT NULL
	, "birth_and_rear_22" REAL NOT NULL
	, "birth_and_rear_31" REAL NOT NULL
	, "birth_and_rear_32" REAL NOT NULL
	, "birth_and_rear_33" REAL NOT NULL
	, "source_reference" TEXT NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	);
CREATE TABLE IF NOT EXISTS "species_table" 
	("id_speciesid" INTEGER PRIMARY KEY
	, "species_common_name" TEXT NOT NULL
	, "species_generic_name" TEXT NOT NULL
	, "species_scientific_family" TEXT NOT NULL
	, "species_scientific_sub_family" TEXT NOT NULL
	, "species_scientific_name" TEXT NOT NULL
	, "early_male_breeding_age_days" INTEGER NOT NULL
	, "early_female_breeding_age_days" INTEGER NOT NULl
	, "early_gestation_length_days" INTEGER NOT NULl
	, "late_gestation_length_days" INTEGER NOT NULl
	, "typical_gestation_length_days" INTEGER NOT NULl
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	);
CREATE TABLE IF NOT EXISTS "state_table" 
	("id_stateid" INTEGER PRIMARY KEY
	, "state_name" TEXT NOT NULL
	, "state_abbrev" TEXT NOT NULL
	, "id_countryid" INTEGER NOT NULL
	, "state_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (id_countryid) REFERENCES country_table (id_countryid)
	);
CREATE TABLE IF NOT EXISTS "temp_registration_cross_ref_table" 
	("id_tempcrossrefid" INTEGER PRIMARY KEY
	, "id_animalid" INTEGER NOT NULL
	, "animal_reg_num" TEXT NOT NULL
	, "sire_reg_num" TEXT NOT NULL
	, "dam_reg_num" TEXT NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (id_animalid) REFERENCES animal_table(id_animalid)
	);
CREATE TABLE IF NOT EXISTS "tissue_sample_container_type_table"
	( "id_tissuesamplecontainertypeid" INTEGER PRIMARY KEY
	, "tissue_sample_container_name" TEXT NOT NULL
	, "tissue_sample_container_abbrev" TEXT NOT NULL
	, "tissue_sample_container_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	);
CREATE TABLE IF NOT EXISTS "tissue_sample_type_table"
	( "id_tissuesampletypeid" INTEGER PRIMARY KEY
	, "tissue_sample_type_name" TEXT NOT NULL
	, "tissue_sample_type_abbrev" TEXT NOT NULL
	, "tissue_sample_type_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	);
CREATE TABLE IF NOT EXISTS tissue_test_table
	( "id_tissuetestid" INTEGER PRIMARY KEY
	, "tissue_test_name" TEXT NOT NULL
	, "tissue_test_abbrev" TEXT NOT NULL
	, "tissue_test_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	);
CREATE TABLE IF NOT EXISTS "transfer_reason_table" 
	("id_transferreasonid" INTEGER PRIMARY KEY
	, "transfer_reason" TEXT NOT NULL
	, "id_registry_id_companyid" INTEGER NOT NULL
	, "transfer_reason_display_order" INTEGER NOT NULL 
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (id_registry_id_companyid) REFERENCES company_table (id_companyid)
	);
CREATE TABLE IF NOT EXISTS "units_table" 
	("id_unitsid" INTEGER PRIMARY KEY
	, "units_name" TEXT NOT NULL
	, "units_abbrev" TEXT NOT NULL
	, "id_unitstypeid" INTEGER NOT NULL
	, "units_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	, FOREIGN KEY (id_unitstypeid) REFERENCES units_type_table (id_unitstypeid)
	);
CREATE TABLE IF NOT EXISTS "units_type_table" 
	("id_unitstypeid" INTEGER PRIMARY KEY
	, "unit_type_name" TEXT NOT NULL
	, "units_type_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL
	, "modified" TEXT NOT NULL
	);
COMMIT;

```