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
-- Version 6.0.0

CREATE TABLE "alert_type_table"
	("id_alerttypeid" TEXT PRIMARY KEY
	, "alert_type_name" TEXT NOT NULL 
	, "alert_type_definition" TEXT NOT NULL 
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	);

CREATE TABLE "animal_alert_table"
	("id_animalalertid" TEXT PRIMARY KEY
	, "id_animalid" TEXT NOT NULL 
	, "alert" TEXT NOT NULL 
	, "alert_date" TEXT NOT NULL CHECK (alert_date IS DATE (alert_date))
	, "alert_time" TEXT CHECK (alert_time IS NULL OR alert_time IS TIME (alert_time))
	, "id_alerttypeid" TEXT NOT NULL 
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (id_animalid) REFERENCES animal_table(id_animalid)
	, FOREIGN KEY (id_alerttypeid) REFERENCES alert_type_table(id_alerttypeid)
	);
	
CREATE TABLE "animal_at_stud_table"
	("id_animalatstudid" TEXT PRIMARY KEY
	, "id_animalid" TEXT NOT NULL 
	, "live_cover" INTEGER  NOT NULL CHECK (live_cover = 0 OR live_cover = 1) -- Boolean 1 = TRUE indicates available live cover
	, "live_cover_price" REAL CHECK (live_cover_price IS NULL OR live_cover_price > 0.0)
	, "live_cover_price_units" TEXT 
	, "fresh_cooled_semen" INTEGER  NOT NULL CHECK (fresh_cooled_semen = 0 OR fresh_cooled_semen = 1) -- Boolean 1 = TRUE indicates available live cover
	, "fresh_cooled_semen_price" REAL CHECK (fresh_cooled_semen_price IS NULL OR fresh_cooled_semen_price > 0.0)
	, "fresh_cooled_semen_price_units" TEXT 
	, "frozen_semen" INTEGER NOT NULL CHECK (frozen_semen = 0 OR frozen_semen = 1) -- Boolean 1 = TRUE indicates frozen semen available
	, "frozen_semen_price" REAL CHECK (frozen_semen_price IS NULL OR frozen_semen_price > 0.0)
	, "frozen_semen_price_units" TEXT
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (id_animalid) REFERENCES animal_table(id_animalid)
	, FOREIGN Key (live_cover_price_units) REFERENCES units_table(id_unitsid)
	, FOREIGN Key (frozen_semen_price_units) REFERENCES units_table(id_unitsid)
	, CHECK ((live_cover = 0 AND live_cover_price IS NULL AND live_cover_price_units IS NULL ) OR (live_cover_price IS NOT NULL AND live_cover_price_units IS NOT NULL))
	, CHECK ((fresh_cooled_semen = 0 AND fresh_cooled_semen_price IS NULL AND fresh_cooled_semen_price_units IS NULL) OR (fresh_cooled_semen_price IS NOT NULL AND fresh_cooled_semen_price_units IS NOT NULL))
	, CHECK ((frozen_semen = 0 AND frozen_semen_price IS NULL AND frozen_semen_price_units IS NULL) OR (frozen_semen_price IS NOT NULL AND frozen_semen_price_units IS NOT NULL))
	);
	
CREATE TABLE "animal_breed_table" (
	"id_animalbreedid" TEXT PRIMARY KEY
	, "id_animalid" TEXT NOT NULL 
	, "id_breedid" TEXT NOT NULL 
	, "breed_percentage" REAL NOT NULL CHECK (breed_percentage > 0.0 AND breed_percentage <= 100.0)
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (id_animalid) REFERENCES animal_table(id_animalid)
	, FOREIGN KEY (id_breedid) REFERENCES breed_table(id_breedid)
	);
	
CREATE TABLE "animal_cluster_table" (
	"id_animalclusterid" TEXT PRIMARY KEY
	, "id_animalid" TEXT NOT NULL 
	, "cluster_date" TEXT NOT NULL CHECK(cluster_date IS DATE (cluster_date))
	, "id_clusternameid" TEXT  NOT NULL 
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (id_animalid) REFERENCES animal_table(id_animalid)
	, FOREIGN KEY (id_clusternameid) REFERENCES cluster_name_table(id_clusternameid)
	);

CREATE TABLE "animal_date_last_seen_table" 
	("id_animalid" TEXT PRIMARY KEY
	, "last_seen_date" TEXT NOT NULL CHECK (last_seen_date IS DATE (last_seen_date))
	, "last_seen_time" TEXT NOT NULL CHECK (last_seen_time IS TIME (last_seen_time))
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (id_animalid) REFERENCES animal_table(id_animalid)
	);
	
CREATE TABLE "animal_drug_table"
	("id_animaldrugid" TEXT PRIMARY KEY
	, "id_animalid" TEXT NOT NULL 
	, "id_druglotid" TEXT NOT NULL 
	, "drug_date_on" TEXT NOT NULL CHECK (drug_date_on IS DATE (drug_date_on))
	, "drug_time_on" TEXT CHECK (drug_time_on IS TIME (drug_time_on))
	, "drug_date_off" TEXT CHECK (drug_date_off IS DATE (drug_date_off))
	, "drug_time_off" TEXT CHECK (drug_time_off IS TIME (drug_time_off))
	, "id_druglocationid" TEXT NOT NULL 
	, "drug_dosage" TEXT NOT NULL 
	, "id_drugofflabelid" TEXT 
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (id_animalid) REFERENCES animal_table(id_animalid)
	, FOREIGN KEY (id_druglotid) REFERENCES drug_lot_table(id_druglotid)
	, FOREIGN KEY (id_druglocationid) REFERENCES drug_location_table(id_druglocationid)
	, FOREIGN KEY (id_drugofflabelid) REFERENCES drug_off_label_table(id_drugofflabelid) 
	, CHECK(drug_time_off IS NULL OR drug_date_off IS NOT NULL)
	);
	
CREATE TABLE "animal_ebv_table"
	("id_animalebvid" TEXT PRIMARY KEY
	, "id_animalid" TEXT NOT NULL 
	, "animal_ebv_id_number" TEXT NOT NULL -- This is the animal individual ID used by a particular EBV calculation method. 
	, "id_ebvcalculationmethodid" TEXT NOT NULL -- This is the pointer into all the possible EBV tables
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (id_animalid) REFERENCES animal_table(id_animalid)
	, FOREIGN KEY (id_ebvcalculationmethodid) REFERENCES ebv_calculation_method_table(id_ebvcalculationmethodid)
	);
	
CREATE TABLE "animal_evaluation_table" 
-- 	trait_name01 through trait_name20 fields are links into the evaluation_trait_table
-- 	trait_score16 through trait_score20 are links into the custom_evaluation_traits_table
	("id_animalevaluationid" TEXT PRIMARY KEY
	, "id_animalid" TEXT NOT NULL 
	, "trait_name01" TEXT
	, "trait_score01" INTEGER CHECK (trait_score01 IS NULL OR (trait_score01 > 0 AND trait_score01 <= 5))
	, "trait_name02" TEXT
	, "trait_score02" INTEGER CHECK (trait_score02 IS NULL OR (trait_score02 > 0 AND trait_score02 <= 5))
	, "trait_name03" TEXT
	, "trait_score03" INTEGER CHECK (trait_score03 IS NULL OR (trait_score03 > 0 AND trait_score03 <= 5))
	, "trait_name04" TEXT
	, "trait_score04" INTEGER CHECK (trait_score04 IS NULL OR (trait_score04 > 0 AND trait_score04 <= 5))
	, "trait_name05" TEXT
	, "trait_score05" INTEGER CHECK (trait_score05 IS NULL OR (trait_score05 > 0 AND trait_score05 <= 5))
	, "trait_name06" TEXT
	, "trait_score06" INTEGER CHECK (trait_score06 IS NULL OR (trait_score06 > 0 AND trait_score06 <= 5))
	, "trait_name07" TEXT
	, "trait_score07" INTEGER CHECK (trait_score07 IS NULL OR (trait_score07 > 0 AND trait_score07 <= 5))
	, "trait_name08" TEXT
	, "trait_score08" INTEGER CHECK (trait_score08 IS NULL OR (trait_score08 > 0 AND trait_score08 <= 5))
	, "trait_name09" TEXT
	, "trait_score09" INTEGER CHECK (trait_score09 IS NULL OR (trait_score09 > 0 AND trait_score09 <= 5))
	, "trait_name10" TEXT
	, "trait_score10" INTEGER CHECK (trait_score10 IS NULL OR (trait_score10 > 0 AND trait_score10 <= 5))
	, "trait_name11" TEXT
	, "trait_score11" REAL
	, "trait_name12" TEXT
	, "trait_score12" REAL
	, "trait_name13" TEXT 
	, "trait_score13" REAL
	, "trait_name14" TEXT
	, "trait_score14" REAL
	, "trait_name15" TEXT
	, "trait_score15" REAL
	, "trait_units11" TEXT
	, "trait_units12" TEXT
	, "trait_units13" TEXT
	, "trait_units14" TEXT
	, "trait_units15" TEXT
	, "trait_name16"TEXT
	, "trait_score16" TEXT
	, "trait_name17" TEXT
	, "trait_score17" TEXT
	, "trait_name18" TEXT
	, "trait_score18"TEXT
	, "trait_name19" TEXT
	, "trait_score19" TEXT
	, "trait_name20" TEXT
	, "trait_score20" TEXT
	, "animal_rank" INTEGER CHECK (animal_rank IS NULL OR (0 < animal_rank AND animal_rank <= number_animals_ranked))
	, "number_animals_ranked" INTEGER CHECK (number_animals_ranked IS NULL OR 0 < number_animals_ranked)
	, "eval_date" TEXT NOT NULL CHECK (eval_date IS DATE (eval_date))
	, "eval_time" TEXT NOT NULL CHECK (eval_time IS TIME (eval_time))
	, "age_in_days" INTEGER NOT NULL CHECK(0 < age_in_days)
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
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
	, FOREIGN KEY (trait_score16) REFERENCES custom_evaluation_traits_table (id_customevaluationtraitsid)
	, FOREIGN KEY (trait_score17) REFERENCES custom_evaluation_traits_table (id_customevaluationtraitsid)
	, FOREIGN KEY (trait_score18) REFERENCES custom_evaluation_traits_table (id_customevaluationtraitsid)
	, FOREIGN KEY (trait_score19) REFERENCES custom_evaluation_traits_table (id_customevaluationtraitsid)
	, FOREIGN KEY (trait_score20) REFERENCES custom_evaluation_traits_table (id_customevaluationtraitsid)
	, CHECK((number_animals_ranked IS NULL AND animal_rank IS NULL) OR (number_animals_ranked IS NOT NULL AND animal_rank IS NOT NULL))
	, CHECK(trait_score01 IS NULL OR trait_name01 IS NOT NULL)
	, CHECK(trait_score02 IS NULL OR trait_name02 IS NOT NULL)
	, CHECK(trait_score03 IS NULL OR trait_name03 IS NOT NULL)
	, CHECK(trait_score04 IS NULL OR trait_name04 IS NOT NULL)
	, CHECK(trait_score05 IS NULL OR trait_name05 IS NOT NULL)
	, CHECK(trait_score06 IS NULL OR trait_name06 IS NOT NULL)
	, CHECK(trait_score07 IS NULL OR trait_name07 IS NOT NULL)
	, CHECK(trait_score08 IS NULL OR trait_name08 IS NOT NULL)
	, CHECK(trait_score09 IS NULL OR trait_name09 IS NOT NULL)
	, CHECK(trait_score10 IS NULL OR trait_name10 IS NOT NULL)
	, CHECK((trait_name11 IS NOT NULL AND trait_units11 IS NOT NULL) OR (trait_name11 IS NULL AND trait_units11 IS NULL AND trait_score11 IS NULL))
	, CHECK((trait_name12 IS NOT NULL AND trait_units12 IS NOT NULL) OR (trait_name12 IS NULL AND trait_units12 IS NULL AND trait_score12 IS NULL))
	, CHECK((trait_name13 IS NOT NULL AND trait_units13 IS NOT NULL) OR (trait_name13 IS NULL AND trait_units13 IS NULL AND trait_score13 IS NULL))
	, CHECK((trait_name14 IS NOT NULL AND trait_units14 IS NOT NULL) OR (trait_name14 IS NULL AND trait_units14 IS NULL AND trait_score14 IS NULL))
	, CHECK((trait_name15 IS NOT NULL AND trait_units15 IS NOT NULL) OR (trait_name15 IS NULL AND trait_units15 IS NULL AND trait_score15 IS NULL))
	, CHECK(trait_score16 IS NULL OR trait_name16 IS NOT NULL)
	, CHECK(trait_score17 IS NULL OR trait_name17 IS NOT NULL)
	, CHECK(trait_score18 IS NULL OR trait_name18 IS NOT NULL)
	, CHECK(trait_score19 IS NULL OR trait_name19 IS NOT NULL)
	, CHECK(trait_score20 IS NULL OR trait_name20 IS NOT NULL)
	);	
	
CREATE TABLE "animal_external_file_table" 
	( "id_animalexternalfileid" TEXT PRIMARY KEY
	, "id_animalid" TEXT NOT NULL
	, "animal_external_file_name" TEXT NOT NULL
	, "animalexternal_file_relative_path" TEXT NOT NULL -- UNIX style names
	, "animalexternal_file_date" TEXT NOT NULL CHECK (animalexternal_file_date IS DATE (animalexternal_file_date))
	, "animalexternal_file_time" TEXT NOT NULL CHECK (animalexternal_file_time IS TIME (animalexternal_file_time))
	, "id_externalfiletypeid" TEXT NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (id_animalid) REFERENCES animal_table(id_animalid)
	, FOREIGN KEY (id_externalfiletypeid) REFERENCES external_file_type_table(id_externalfiletypeid)
	);
	
CREATE TABLE "animal_farm_location_history_table"
	("id_animalfarmlocationhistoryid" TEXT PRIMARY KEY
	, "id_animalid" TEXT NOT NULL 
	, "id_farmlocationid" TEXT NOT NULL 
	, "farm_location_date_in" TEXT NOT NULL CHECK (farm_location_date_in IS DATE (farm_location_date_in))
	, "farm_location_date_out" TEXT CHECK (farm_location_date_out IS NULL OR farm_location_date_out IS DATE (farm_location_date_out))
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (id_animalid) REFERENCES animal_table(id_animalid)
	, FOREIGN KEY (id_farmlocationid) REFERENCES farm_location_table(id_farmlocationid)
	);
	
CREATE TABLE "animal_female_breeding_table" 
	("id_animalfemalebreedingid" TEXT PRIMARY KEY
	, "id_animalid" TEXT NOT NULL -- the mother
	, "birthing_date" TEXT CHECK (birthing_date IS NULL OR birthing_date IS DATE (birthing_date))-- is either date of parturition or date when she was declared barren for this year
	, "birthing_time" TEXT CHECK (birthing_time IS NULL OR birthing_time IS TIME (birthing_time))
	, "birthing_notes" TEXT -- related to her birth notes not the individual offspring notes
	, "number_animals_born" INTEGER NOT NULL CHECK (number_animals_born >= 0)-- total number born including stillborn animals
	, "number_animals_weaned" INTEGER NOT NULL CHECK (number_animals_weaned >= 0)-- total number of animals weaned
	, "gestation_length" INTEGER  CHECK (gestation_length IS NULL OR gestation_length > 0)-- Calculated from first mating date
	, "id_animalmalebreedingid" TEXT -- which mating corresponds to this pregnancy For group matings we cannot determine the sire except with DNA on offspring so no male breeding entry is possible. 
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (id_animalid) REFERENCES animal_table(id_animalid)
	, FOREIGN KEY (number_animals_born) REFERENCES birth_type_table(id_birthtypeid)
	, FOREIGN KEY (number_animals_weaned) REFERENCES birth_type_table(id_birthtypeid)
	, FOREIGN KEY (id_animalmalebreedingid) REFERENCES animal_male_breeding_table(id_animalmalebreedingid)
	);
	
CREATE TABLE "animal_flock_prefix_table"
	("id_animalflockprefixid" TEXT PRIMARY KEY
	, "id_animalid" TEXT NOT NULL 
	, "id_flockprefixid" TEXT NOT NULL
	, "id_registry_id_companyid" TEXT NOT NULL --The particular Registry that this record is referring to. 
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (id_animalid) REFERENCES animal_table(id_animalid)
	, FOREIGN KEY (id_flockprefixid) REFERENCES flock_prefix_table(id_flockprefixid)
	, FOREIGN KEY (id_registry_id_companyid) REFERENCES company_table (id_companyid)
	);
	
CREATE TABLE "animal_for_sale_table"
	("id_animalforsaleid" TEXT PRIMARY KEY
	, "id_animalid" TEXT NOT NULL 
	, "sale_price" REAL CHECK (sale_price IS NULL OR sale_price >= 0.0)
	, "sale_price_id_unitsid" TEXT 
	, "sale_notes" TEXT
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (id_animalid) REFERENCES animal_table(id_animalid)
	, FOREIGN KEY (sale_price_id_unitsid) REFERENCES units_table(id_unitsid)
	, CHECK ((sale_price IS NULL AND sale_price_id_unitsid IS NULL) OR (sale_price IS NOT NULL AND sale_price_id_unitsid IS NOT NULL))
	);
	
CREATE TABLE "animal_genetic_characteristic_table"
-- id_geneticcharacteristicvalueid is a foreign key but what table it is references varies based on the data in id_geneticcharacteristictableid
	("id_animalgeneticcharacteristicid" TEXT PRIMARY KEY
	, "id_animalid" TEXT NOT NULL
	, "id_geneticcharacteristictableid" TEXT NOT NULL
	, "id_geneticcharacteristicvalueid" TEXT NOT NULL
	, "id_geneticcharacteristiccalculationmethodid" TEXT NOT NULL
	, "genetic_characteristic_date" TEXT NOT NULL CHECK (genetic_characteristic_date IS DATE (genetic_characteristic_date))
	, "genetic_characteristic_time" TEXT CHECK (genetic_characteristic_time IS NULL OR genetic_characteristic_time IS TIME (genetic_characteristic_time))
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (id_animalid) REFERENCES animal_table(id_animalid)
	, FOREIGN KEY (id_geneticcharacteristictableid) REFERENCES genetic_characteristic_table(id_geneticcharacteristicid)
	, FOREIGN KEY (id_geneticcharacteristiccalculationmethodid) REFERENCES genetic_characteristic_calculation_method_table(id_geneticcharacteristiccalculationmethodid)
	);
	
CREATE TABLE "animal_id_info_table" 
	("id_animalidinfoid" TEXT PRIMARY KEY 
	, "id_animalid" TEXT NOT NULL 
	, "id_idtypeid" TEXT NOT NULL
	, "id_male_id_idcolorid" TEXT NOT NULL -- Color of the male portion of a 2 part tag. Single part tags have the same color both both of these fields
	, "id_female_id_idcolorid" TEXT NOT NULL -- Color of the female portion of a 2 part tag. Single part tags have the same color both both of these fields
	, "id_idlocationid" TEXT NOT NULL
	, "id_date_on" TEXT NOT NULL CHECK (id_date_on IS DATE (id_date_on))
	, "id_time_on" TEXT NOT NULL CHECK (id_time_on IS TIME (id_time_on))
	, "id_date_off" TEXT CHECK (id_date_off IS DATE (id_date_off))
	, "id_time_off" TEXT CHECK (id_time_off IS TIME (id_time_off))
	, "id_number" TEXT NOT NULL
	, "id_scrapieflockid" TEXT
	, "official_id" INTEGER NOT NULL CHECK (official_id = 0 OR official_id = 1)  -- Boolean 1 = TRUE indicates ID is an official ID
	, "id_idremovereasonid" TEXT
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (id_animalid) REFERENCES animal_table(id_animalid)
	, FOREIGN KEY (id_idtypeid) REFERENCES id_type_table(id_idtypeid)
	, FOREIGN KEY (id_male_id_idcolorid) REFERENCES id_color_table(id_idcolorid)
	, FOREIGN KEY (id_female_id_idcolorid) REFERENCES id_color_table(id_idcolorid)
	, FOREIGN KEY (id_idlocationid) REFERENCES id_location_table(id_idlocationid)
	, FOREIGN KEY (id_scrapieflockid) REFERENCES scrapie_flock_table(id_scrapieflockid)
	, FOREIGN KEY (id_idremovereasonid) REFERENCES id_remove_reason_table(id_idremovereasonid)
	, CHECK ((id_date_off IS NULL AND id_time_off IS NULL) OR (id_date_off IS NOT NULL AND id_time_off IS NOT NULL))
	);
	
CREATE TABLE "animal_inbreeding_table" 
	("id_animalinbreedingid" TEXT PRIMARY KEY
	, "id_animalid" TEXT NOT NULL 
	, "inbreeding" REAL NOT NULL CHECK (inbreeding >=0 AND inbreeding <= 1.0)
	, "inbreeding_date" TEXT NOT NULL CHECK (inbreeding_date IS DATE (inbreeding_date))
	, "id_inbreedingcalculationtypeid" TEXT NOT NULL 
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (id_animalid) REFERENCES animal_table(id_animalid)
	, FOREIGN KEY (id_inbreedingcalculationtypeid) REFERENCES inbreeding_calculation_type_table(id_inbreedingcalculationtypeid)
	);
	
CREATE TABLE "animal_location_history_table" 
-- Animals go from location of null at birth to the location of the dam or surrogate dam when born. 
-- Then the chain continues as they are moved. 
-- When animals die they go from the last location to Null to indicate they are nowhere
	("id_animallocationhistoryid" TEXT PRIMARY KEY
	, "id_animalid" TEXT NOT NULL 
	, "movement_date" TEXT NOT NULL CHECK (movement_date IS DATE (movement_date))
	, "from_id_premiseid" TEXT
	, "to_id_premiseid" TEXT
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (id_animalid) REFERENCES animal_table(id_animalid)
	, FOREIGN KEY (from_id_premiseid) REFERENCES premise_table(id_premiseid)
	, FOREIGN KEY (to_id_premiseid) REFERENCES premise_table(id_premiseid)
	, CHECK (from_id_premiseid IS NOT NULL OR to_id_premiseid IS NOT NULL)
	);
	
CREATE TABLE "animal_male_breeding_table" 
	("id_animalmalebreedingid" TEXT PRIMARY KEY
	, "id_animalid" TEXT NOT NULL
	, "date_male_in" TEXT NOT NULL CHECK (date_male_in IS DATE (date_male_in))
	, "time_male_in" TEXT NOT NULL CHECK (time_male_in IS TIME (time_male_in))
	, "date_male_out" TEXT CHECK (date_male_out IS DATE (date_male_out))
	, "time_male_out" TEXT CHECK (time_male_out IS TIME (time_male_out))
	, "id_servicetypeid" TEXT NOT NULL
	, "id_animalstoredsemenid" TEXT
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (id_animalid) REFERENCES animal_table(id_animalid)
	, FOREIGN KEY (id_servicetypeid) REFERENCES service_type_table(id_servicetypeid)
	, FOREIGN KEY (id_animalstoredsemenid) REFERENCES animal_stored_semen_table(id_animalstoredsemenid)
	);
	
CREATE TABLE "animal_note_table" 
	("id_animalnoteid" TEXT PRIMARY KEY
	, "id_animalid" TEXT NOT NULL 
	, "note_text" TEXT 
	, "note_date" TEXT NOT NULL CHECK (note_date IS DATE (note_date))
	, "note_time" TEXT NOT NULL CHECK (note_time IS TIME (note_time))
	, "id_predefinednotesid" TEXT
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (id_animalid) REFERENCES animal_table(id_animalid)
	, FOREIGN KEY (id_predefinednotesid) REFERENCES predefined_notes_table(id_predefinednotesid)
	, CHECK (note_text IS NOT NULL OR id_predefinednotesid IS NOT NULL)
	);

CREATE TABLE "animal_on_lease_table"
-- Breeding leases also require an acompanying animal_location_history record
	("id_animalonleaseid" TEXT PRIMARY KEY
	, "id_animalid" TEXT NOT NULL 
	, "from_id_contactid" TEXT
	, "to_id_contactid" TEXT 
	, "from_id_companyid" TEXT 
	, "to_id_companyid" TEXT
	, "start_lease_date" TEXT NOT NULL CHECK (start_lease_date IS DATE (start_lease_date))
	, "end_lease_date" TEXT CHECK (end_lease_date IS DATE (end_lease_date))
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (id_animalid) REFERENCES animal_table(id_animalid)
	, FOREIGN KEY (from_id_contactid) REFERENCES contact_table (id_contactid)
	, FOREIGN KEY (to_id_contactid) REFERENCES contact_table (id_contactid)
	, FOREIGN KEY (from_id_companyid) REFERENCES company_table (id_companyid)
	, FOREIGN KEY (to_id_companyid) REFERENCES company_table (id_companyid)
	, CHECK ((from_id_contactid IS NULL AND from_id_companyid IS NOT NULL) OR (from_id_contactid IS NOT NULL AND from_id_companyid IS NULL))
	, CHECK ((to_id_contactid IS NULL AND to_id_companyid IS NOT NULL) OR (to_id_contactid IS NOT NULL AND to_id_companyid IS NULL))
	);
	
CREATE TABLE "animal_ownership_history_table" 
-- Animals go from ownership of NULL at birth to the first owner and then continue with changes as they are transferred. 
-- The last owner is the one who owned the animal at death.
	("id_animalownershiphistoryid" TEXT PRIMARY KEY
	, "id_animalid" TEXT NOT NULL 
	, "transfer_date" TEXT NOT NULL CHECK (transfer_date IS DATE (transfer_date))
	, "from_id_contactid" TEXT
	, "to_id_contactid" TEXT  
	, "from_id_companyid" TEXT 
	, "to_id_companyid" TEXT 
	, "id_transferreasonid" TEXT NOT NULL
	, "sale_price" REAL
	, "sale_price_id_unitsid" TEXT 
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (id_animalid) REFERENCES animal_table (id_animalid)
	, FOREIGN KEY (from_id_contactid) REFERENCES contact_table (id_contactid)
	, FOREIGN KEY (to_id_contactid) REFERENCES contact_table (id_contactid)
	, FOREIGN KEY (from_id_companyid) REFERENCES company_table (id_companyid)
	, FOREIGN KEY (to_id_companyid) REFERENCES company_table (id_companyid)
	, FOREIGN KEY (id_transferreasonid) REFERENCES transfer_reason_table (id_transferreasonid)
	, FOREIGN KEY (sale_price_id_unitsid) REFERENCES units_table (id_unitsid)
	, CHECK ((from_id_contactid IS NULL AND from_id_companyid IS NULL) OR (from_id_contactid IS NULL AND from_id_companyid IS NOT NULL) OR (from_id_contactid IS NOT NULL AND from_id_companyid IS NULL))
	, CHECK ((to_id_contactid IS NULL AND to_id_companyid IS NOT NULL) OR (to_id_contactid IS NOT NULL AND to_id_companyid IS NULL))
	, CHECK ((sale_price IS NULL AND sale_price_id_unitsid IS NULL) OR (sale_price IS NOT NULL AND sale_price_id_unitsid IS NOT NULL))
	);
	
CREATE TABLE "animal_registration_table" 
-- Note that unregistered animals will still have a record in this table so that the breeder can be identified. 
-- For unregistered animals the breeder is the owner of the dam at the time of birth. 
-- Registries may use different rules for who is the breeder of any given animal. 
	("id_animalregistrationid" TEXT PRIMARY KEY
	, "id_animalid" TEXT NOT NULL 
	, "animal_name" TEXT NOT NULL -- Names can vary with the registry so need to be here. It might be a duplicate of the name in the animal table. 
	, "registration_number" TEXT 
	, "id_registry_id_companyid" TEXT -- NULL means the animal is unregistered 
	, "id_animalregistrationtypeid" TEXT 
	, "id_flockbookid" TEXT 
	, "registration_date" TEXT NOT NULL CHECK (registration_date IS DATE (registration_date)) -- birth date for unregistered animals
	, "registration_description" TEXT
	, "id_breeder_id_contactid" TEXT
	, "id_breeder_id_companyid" TEXT
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (id_animalid) REFERENCES animal_table(id_animalid)
	, FOREIGN KEY (id_registry_id_companyid) REFERENCES company_table (id_companyid)
	, FOREIGN KEY (id_animalregistrationtypeid) REFERENCES registration_type_table (id_registrationtypeid)
	, FOREIGN KEY (id_flockbookid) REFERENCES flock_book_table (id_flockbookid)
	, FOREIGN KEY (id_breeder_id_contactid) REFERENCES contact_table (id_contactid)
	, FOREIGN KEY (id_breeder_id_companyid) REFERENCES company_table (id_companyid)
	, CHECK ((id_breeder_id_contactid IS NULL AND id_breeder_id_companyid IS NOT NULL) OR (id_breeder_id_contactid IS NOT NULL AND id_breeder_id_companyid IS NULL))
	, CHECK((registration_number IS NULL AND id_registry_id_companyid IS NULL AND id_animalregistrationtypeid IS NULL AND id_flockbookid IS NULL) OR (registration_number IS NOT NULL AND id_registry_id_companyid IS NOT NULL AND id_animalregistrationtypeid IS NOT NULL AND id_flockbookid IS NOT NULL))
	, UNIQUE (id_registry_id_companyid, id_animalregistrationtypeid, registration_number, id_flockbookid)	
);

CREATE TABLE "animal_stored_embryo_table" 
	("id_animalstoredembryoid" TEXT PRIMARY KEY
	, "sire_id" TEXT NOT NULL
	, "dam_id" TEXT NOT NULL
	, "number_embryos_stored" INTEGER NOT NULL  CHECK (number_embryos_stored >= 0)
	, "number_embryos_used" INTEGER NOT NULL CHECK (number_embryos_used >= 0 AND number_embryos_used <= number_embryos_stored) DEFAULT 0
	, "number_embryos_per_straw" INTEGER NOT NULL CHECK (number_embryos_per_straw >= 1)
	, "goblet_identifier" TEXT NOT NULL
	, "id_locationcollectedid" TEXT NOT NULL
	, "id_locationstoredid" TEXT NOT NULL
	, "date_collected" TEXT NOT NULL CHECK (date_collected IS DATE (date_collected))
	, "time_collected" TEXT CHECK (time_collected IS TIME (time_collected))
	, "date_female_estrus" TEXT CHECK (date_female_estrus IS DATE (date_female_estrus))
	, "id_embryofreezingmethodid" TEXT NOT NULL
	, "id_embryogradeid" TEXT NOT NULL
	, "id_embryostageid" TEXT NOT NULL
	, "id_vetcollectedid" TEXT NOT NULL
	, "id_animalfemalebreedingid" TEXT NOT NULL -- Breeding that produced the embryos
	, "owner_at_collection_id_contactid" TEXT
	, "owner_at_collection_id_companyid" TEXT
	, "owner_id_contactid" TEXT
	, "owner_id_companyid" TEXT
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (sire_id) REFERENCES animal_table(id_animalid)
	, FOREIGN KEY (dam_id) REFERENCES animal_table(id_animalid)
	, FOREIGN KEY (id_locationcollectedid) REFERENCES premise_table (id_premiseid)
	, FOREIGN KEY (id_locationstoredid) REFERENCES premise_table (id_premiseid)
	, FOREIGN KEY (id_embryofreezingmethodid) REFERENCES embryo_freezing_method_table (id_embryofreezingmethodid) 
	, FOREIGN KEY (id_embryogradeid) REFERENCES embryo_grade_table (id_embryogradeid)
	, FOREIGN KEY (id_embryostageid) REFERENCES embryo_stage_table (id_embryostageid)
	, FOREIGN KEY (id_vetcollectedid) REFERENCES contact_veterinarian_table (id_contactveterinarianid)
	, FOREIGN KEY (id_animalfemalebreedingid) REFERENCES animal_female_breeding_table (id_animalfemalebreedingid)
	, FOREIGN KEY (owner_at_collection_id_contactid) REFERENCES contact_table (id_contactid)
	, FOREIGN KEY (owner_at_collection_id_companyid) REFERENCES company_table (id_companyid)
	, FOREIGN KEY (owner_id_contactid) REFERENCES contact_table (id_contactid)
	, FOREIGN KEY (owner_id_companyid) REFERENCES company_table (id_companyid)
	, CHECK ((owner_at_collection_id_contactid IS NULL AND owner_at_collection_id_companyid IS NOT NULL) OR (owner_at_collection_id_contactid IS NOT NULL AND owner_at_collection_id_companyid IS NULL))
	, CHECK ((owner_id_contactid IS NULL AND owner_id_companyid IS NOT NULL) OR (owner_id_contactid IS NOT NULL AND owner_id_companyid IS NULL))	
	);
	
CREATE TABLE "animal_stored_semen_table" 
	("id_animalstoredsemenid" TEXT PRIMARY KEY
	, "id_animalid" TEXT NOT NULL 
	, "number_straws_stored" INTEGER NOT NULL CHECK (number_straws_stored >= 0)
	, "number_straws_used" INTEGER NOT NULL CHECK (number_straws_used >= 0 AND number_straws_used <= number_straws_stored) DEFAULT "0"
	, "straws_per_insemination" REAL NOT NULL CHECK (number_straws_stored >= 0.0)
	, "id_semenextenderid" TEXT NOT NULL
	, "post_thaw_motility" REAL CHECK (post_thaw_motility IS NULL OR post_thaw_motility >= 0.0)
	, "post_thaw_progressive_motility" REAL CHECK (post_thaw_progressive_motility IS NULL OR post_thaw_progressive_motility >= 0.0)
	, "motile_sperm_per_insemination" REAL CHECK (motile_sperm_per_insemination IS NULL OR motile_sperm_per_insemination >= 0.0)
	, "goblet_identifier" TEXT NOT NULL
	, "id_locationcollectedid" TEXT NOT NULL
	, "date_collected" TEXT NOT NULL CHECK (date_collected IS DATE (date_collected))
	, "time_collected" TEXT CHECK (time_collected IS TIME (time_collected))
	, "owner_at_collection_id_contactid" TEXT
	, "owner_at_collection_id_companyid" TEXT
	, "owner_id_contactid" TEXT
	, "owner_id_companyid" TEXT
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (id_animalid) REFERENCES animal_table (id_animalid)
	, FOREIGN KEY (id_semenextenderid) REFERENCES semen_extender_table (id_semenextenderid)
	, FOREIGN KEY (id_locationcollectedid) REFERENCES premise_table (id_premiseid)
	, FOREIGN KEY (owner_at_collection_id_contactid) REFERENCES contact_table (id_contactid)
	, FOREIGN KEY (owner_at_collection_id_companyid) REFERENCES company_table (id_companyid)
	, FOREIGN KEY (owner_id_contactid) REFERENCES contact_table (id_contactid)
	, FOREIGN KEY (owner_id_companyid) REFERENCES company_table (id_companyid)
	, CHECK ((owner_at_collection_id_contactid IS NULL AND owner_at_collection_id_companyid IS NOT NULL) OR (owner_at_collection_id_contactid IS NOT NULL AND owner_at_collection_id_companyid IS NULL))
	, CHECK ((owner_id_contactid IS NULL AND owner_id_companyid IS NOT NULL) OR (owner_id_contactid IS NOT NULL AND owner_id_companyid IS NULL))	
	);
	
CREATE TABLE "animal_table" 
	("id_animalid" TEXT PRIMARY KEY
	, "animal_name" TEXT NOT NULL -- This name is the call or farm name. 
	--Registered animals may have different registered names for each registry they are in.
	--This is the name field that can be queried to locate sheep records on the farm app. 
	--Other registered names may be searchable in the desktop but cannot be searched on the mobile app. 
	, "id_sexid" TEXT NOT NULL -- The current sex of the animal. This will change if the animal is spayed or castrated. 
	, "sex_change_date" TEXT CHECK (sex_change_date IS DATE (sex_change_date))
	, "birth_date" TEXT CHECK (birth_date IS DATE (birth_date)) -- NULL is an Unknown birthdate. If only a year is given we make it 1 January. If a year and month we make it the first of that month so that all dates are considered dates.
	, "birth_time" TEXT CHECK (birth_time IS TIME (birth_time))
	, "id_birthtypeid" TEXT NOT NULL DEFAULT "ba5e9edd-e24a-482a-b629-b496ba1789d7" -- Set to unknown as a default
	, "birth_weight" REAL CHECK (birth_weight IS NULL OR birth_weight > 0.0)
	, "birth_weight_id_unitsid" TEXT
	, "birth_order" INTEGER CHECK (birth_order IS NULL OR birth_order > 0)
	, "rear_type" INTEGER
	, "weaned_date" TEXT CHECK (weaned_date IS DATE (weaned_date))
	, "death_date" TEXT CHECK (death_date IS DATE (death_date))
	, "id_deathreasonid" TEXT 
	, "sire_id" TEXT -- genetic sire
	, "dam_id" TEXT -- genetic dam
	, "foster_dam_id" TEXT -- after birth dam that raised the animal
	, "surrogate_dam_id" TEXT --embryo transfer recipient dam
	, "hand_reared" INTEGER  NOT NULL DEFAULT 0 CHECK (hand_reared = 0 OR hand_reared = 1) -- Boolean 1 = TRUE indicates the animal was hand reared
	, "id_managementgroupid" TEXT
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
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
	, CHECK ((birth_weight IS NULL AND birth_weight_id_unitsid IS NULL) OR (birth_weight IS NOT NULL AND birth_weight_id_unitsid IS NOT NULL))
	, CHECK ((death_date IS NULL AND id_deathreasonid IS NULL) OR (death_date IS NOT NULL AND id_deathreasonid IS NOT NULL))
	);
	
CREATE TABLE "animal_tissue_sample_taken_table"
	( "id_animaltissuesampletakenid" TEXT PRIMARY KEY
	, "id_animalid" TEXT NOT NULL 
	, "id_tissuesampletypeid" TEXT NOT NULL
	, "tissue_sample_date" TEXT NOT NULL CHECK (tissue_sample_date IS DATE (tissue_sample_date))
	, "tissue_sample_time" TEXT CHECK (tissue_sample_time IS TIME (tissue_sample_time))
	, "id_tissuesamplecontainertypeid" TEXT NOT NULL
	, "tissue_sample_container_id" TEXT
	, "tissue_sample_container_exp_date" TEXT CHECK (tissue_sample_container_exp_date IS DATE (tissue_sample_container_exp_date))
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (id_animalid) REFERENCES animal_table (id_animalid)
	, FOREIGN KEY (id_tissuesampletypeid) REFERENCES tissue_sample_type_table (id_tissuesampletypeid)
	, FOREIGN KEY (id_tissuesamplecontainertypeid) REFERENCES tissue_sample_container_type_table (id_tissuesamplecontainertypeid)
	);
	
CREATE TABLE "animal_tissue_test_request_table"
	( "id_animaltissuetestrequestid" TEXT PRIMARY KEY
	, "id_animaltissuesampletakenid" TEXT NOT NULL
	, "id_tissuetestid" TEXT NOT NULL
	, "id_companylaboratoryid" TEXT NOT NULL
	, "tissue_sample_lab_accession_id" TEXT
	, "tissue_test_results" TEXT
	, "tissue_test_results_date" TEXT CHECK (tissue_test_results_date IS DATE (tissue_test_results_date))
	, "tissue_test_results_time" TEXT CHECK (tissue_test_results_time IS TIME (tissue_test_results_time))
	, "id_tissue_test_results_id_animalexternalfileid" TEXT
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (id_animaltissuesampletakenid) REFERENCES animal_tissue_sample_taken_table (id_animaltissuesampletakenid)
	, FOREIGN KEY (id_tissuetestid) REFERENCES tissue_test_table (id_tissuetestid)
	, FOREIGN KEY (id_companylaboratoryid) REFERENCES company_laboratory_table (id_companylaboratoryid)
	, FOREIGN KEY (id_tissue_test_results_id_animalexternalfileid) REFERENCES animal_external_file_table (id_animalexternalfileid)
	);
	
CREATE TABLE "animaltrakker_default_settings_table" 
--	Most of these are pointers into the referenced table
-- All the color fields are pointers into the id_color_table
--	All the location fields are pointers into the id_location_table
-- All the contact and company fields are pointers into the contact or company tables
	("id_animaltrakkerdefaultsettingsid" TEXT PRIMARY KEY
	, "default_settings_name" TEXT NOT NULL UNIQUE
	, "owner_id_contactid" TEXT
	, "owner_id_companyid" TEXT
	, "owner_id_premiseid" TEXT NOT NULL
	, "breeder_id_contactid" TEXT
	, "breeder_id_companyid" TEXT
	, "breeder_id_premiseid" TEXT NOT NULL
	, "vet_id_contactid"TEXT
	, "vet_id_premiseid" TEXT
	, "lab_id_companyid" TEXT
	, "lab_id_premiseid"TEXT
	, "id_registry_id_companyid" TEXT
	, "registry_id_premiseid" TEXT
	, "id_stateid" INTEGER NOT NULL
	, "id_countyid" INTEGER
	, "id_flockprefixid" TEXT
	, "id_breedid" TEXT NOT NULL 
	, "id_sexid" TEXT NOT NULL	
	, "id_idtypeid_primary" TEXT NOT NULL 
	, "id_idtypeid_secondary" TEXT
	, "id_idtypeid_tertiary" TEXT
	, "id_eid_tag_male_color_female_color_same" INTEGER CHECK (id_eid_tag_male_color_female_color_same = 0 OR id_eid_tag_male_color_female_color_same = 1) -- Boolean 1 = true
	, "eid_tag_color_male" TEXT
	, "eid_tag_color_female" TEXT
	, "eid_tag_location" TEXT
	, "id_farm_tag_male_color_female_color_same" INTEGER CHECK (id_farm_tag_male_color_female_color_same = 0 OR id_farm_tag_male_color_female_color_same = 1) -- Boolean 1 = true
	, "farm_tag_based_on_eid_tag" INTEGER CHECK (farm_tag_based_on_eid_tag = 0 OR farm_tag_based_on_eid_tag = 1) -- Boolean 1 = true
	, "farm_tag_number_digits_from_eid" INTEGER
	, "farm_tag_color_male" TEXT
	, "farm_tag_color_female" TEXT
	, "farm_tag_location" TEXT
	, "id_fed_tag_male_color_female_color_same" INTEGER CHECK (id_fed_tag_male_color_female_color_same = 0 OR id_fed_tag_male_color_female_color_same = 1) -- Boolean 1 = true
	, "fed_tag_color_male" TEXT
	, "fed_tag_color_female" TEXT
	, "fed_tag_location" TEXT
	, "id_nues_tag_male_color_female_color_same" INTEGER CHECK (id_nues_tag_male_color_female_color_same = 0 OR id_nues_tag_male_color_female_color_same = 1) -- Boolean 1 = true
	, "nues_tag_color_male" TEXT
	, "nues_tag_color_female" TEXT
	, "nues_tag_location" TEXT
	, "id_trich_tag_male_color_female_color_same" INTEGER CHECK (id_trich_tag_male_color_female_color_same = 0 OR id_trich_tag_male_color_female_color_same = 1) -- Boolean 1 = true
	, "trich_tag_color_male" TEXT
	, "trich_tag_color_female" TEXT
	, "trich_tag_location" TEXT
	, "trich_tag_auto_increment" INTEGER CHECK (trich_tag_auto_increment = 0 OR trich_tag_auto_increment = 1) -- Boolean 1 = true
	, "trich_tag_next_tag_number" INTEGER 
	, "id_bangs_tag_male_color_female_color_same" TEXT CHECK (id_bangs_tag_male_color_female_color_same = 0 OR id_bangs_tag_male_color_female_color_same = 1) -- Boolean 1 = true
	, "bangs_tag_color_male" TEXT
	, "bangs_tag_color_female" TEXT
	, "bangs_tag_location" TEXT
	, "id_sale_order_tag_male_color_female_color_same" INTEGER CHECK (id_sale_order_tag_male_color_female_color_same = 0 OR id_sale_order_tag_male_color_female_color_same = 1) -- Boolean 1 = true
	, "sale_order_tag_color_male" TEXT
	, "sale_order_tag_color_female" TEXT
	, "sale_order_tag_location" TEXT
	, "use_paint_marks" INTEGER CHECK (use_paint_marks = 0 OR use_paint_marks = 1) -- Boolean 1 = true
	, "paint_mark_color" TEXT
	, "paint_mark_location" TEXT
	, "tattoo_color" TEXT
	, "tattoo_location" TEXT
	, "freeze_brand_location" TEXT
	, "id_idremovereasonid" TEXT NOT NULL	
	, "id_tissuesampletypeid" TEXT NOT NULL	
	, "id_tissuetestid" TEXT NOT NULL	
	, "id_tissuesamplecontainertypeid" TEXT NOT NULL	
	, "birth_type" TEXT NOT NULL
	, "rear_type" INTEGER
	, "minimum_birth_weight" REAL NOT NULL
	, "maximum_birth_weight" REAL NOT NULL
	, "birth_weight_id_unitsid" TEXT NOT NULL
	, "weight_id_unitsid" TEXT NOT NULL
	, "sale_price_id_unitsid" TEXT
	, "death_reason_id_contactid"  TEXT -- Which contact to use if you are sharing a death reason table with someone else
	, "death_reason_id_companyid"  TEXT -- Which company to use if you are sharing a death reason table e.g. 700 to use the generic death reasons
	, "id_deathreasonid" TEXT NOT NULL
	, "id_transferreasonid" TEXT NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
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
	, FOREIGN KEY (id_transferreasonid) REFERENCES transfer_reason_table (id_transferreasonid)
	, CHECK ((owner_id_contactid IS NULL AND owner_id_companyid IS NOT NULL) OR (owner_id_contactid IS NOT NULL AND owner_id_companyid IS NULL))
	, CHECK ((breeder_id_contactid IS NULL AND breeder_id_companyid IS NOT NULL) OR (breeder_id_contactid IS NOT NULL AND breeder_id_companyid IS NULL))
	, CHECK ((vet_id_contactid IS NULL AND vet_id_premiseid IS NULL) OR (vet_id_contactid IS NOT NULL AND vet_id_premiseid IS NOT NULL))
	, CHECK ((lab_id_companyid IS NULL AND lab_id_premiseid IS NULL) OR (lab_id_companyid IS NOT NULL AND lab_id_premiseid IS NOT NULL))
	, CHECK ((id_registry_id_companyid IS NULL AND registry_id_premiseid IS NULL) OR (id_registry_id_companyid IS NOT NULL AND registry_id_premiseid IS NOT NULL))
		, CHECK ((farm_tag_based_on_eid_tag IS NULL AND farm_tag_number_digits_from_eid IS NULL) OR (farm_tag_based_on_eid_tag IS NOT NULL AND (farm_tag_number_digits_from_eid IS NOT NULL AND farm_tag_number_digits_from_eid >= 1)))
		, CHECK (id_eid_tag_male_color_female_color_same = 0  OR eid_tag_color_male = eid_tag_color_female)
		, CHECK (id_farm_tag_male_color_female_color_same = 0  OR farm_tag_color_male = farm_tag_color_female)
		, CHECK (id_fed_tag_male_color_female_color_same = 0  OR fed_tag_color_male = fed_tag_color_female)
		, CHECK (id_nues_tag_male_color_female_color_same = 0  OR nues_tag_color_male = nues_tag_color_female)
		, CHECK (id_trich_tag_male_color_female_color_same = 0  OR trich_tag_color_male = trich_tag_color_female)
		, CHECK (id_bangs_tag_male_color_female_color_same = 0  OR bangs_tag_color_male = bangs_tag_color_female)
		, CHECK (id_sale_order_tag_male_color_female_color_same = 0  OR sale_order_tag_color_male = sale_order_tag_color_female)
	);
	
CREATE TABLE "animaltrakker_metadata_table"
	( "id_animaltrakkermetadataid" TEXT PRIMARY KEY
	, "database_version" TEXT NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	);
	
CREATE TABLE "birth_type_table" 
	( "id_birthtypeid" TEXT PRIMARY KEY
	, "birth_type" TEXT NOT NULL UNIQUE
	, "birth_type_abbrev" TEXT NOT NULL UNIQUE
	, "birth_type_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	);
	
CREATE TABLE "breed_table" 
	("id_breedid" TEXT PRIMARY KEY
	, "breed_name" TEXT NOT NULL
	, "breed_abbrev" TEXT NOT NULL
	, "breed_display_order" INTEGER NOT NULL
	, "id_speciesid" TEXT NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, UNIQUE(id_speciesid, breed_name)
	, UNIQUE(id_speciesid, breed_abbrev)
	);
	
CREATE TABLE "cluster_calculation_type_table" 
	( "id_clustercalculationtypeid" TEXT PRIMARY KEY
	, "cluster_calculation_type" TEXT NOT NULL UNIQUE
	, "cluster_calculation_type_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	);

CREATE TABLE "cluster_evaluation_table" 
	( "id_clusterevaluationid" TEXT PRIMARY KEY
	, "description" TEXT NOT NULL
	, "description_abbrev" TEXT NOT NULL
	, "id_clustercalculationtypeid" TEXT NOT NULL
	, "number_cluster_options"  INTEGER NOT NULL
	, "cluster_calculation_id_contactid" TEXT
	, "cluster_calculation_id_companyid" TEXT
	, "date_cluster_calculation"  TEXT NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (id_clustercalculationtypeid) REFERENCES cluster_calculation_type_table (id_clustercalculationtypeid)
	, FOREIGN KEY (cluster_calculation_id_contactid) REFERENCES contact_table (id_contactid)
	, FOREIGN KEY (cluster_calculation_id_companyid) REFERENCES company_table (id_companyid)
	, CHECK ((cluster_calculation_id_contactid IS NULL AND cluster_calculation_id_companyid IS NOT NULL) OR (cluster_calculation_id_contactid IS NOT NULL AND cluster_calculation_id_companyid IS NULL))
	);

CREATE TABLE "cluster_name_table"
	("id_clusternameid" TEXT PRIMARY KEY
	, "cluster_name" TEXT NOT NULL
	, "id_clusterevaluationid" TEXT NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (id_clusterevaluationid) REFERENCES cluster_evaluation_table(id_clusterevaluationid)
	);
	
CREATE TABLE "company_email_table" 
	("id_companyemailid" TEXT PRIMARY KEY
	, "id_companyid" TEXT NOT NULL
	, "id_emailtypeid" TEXT NOT NULL
	, "company_email" TEXT NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (id_companyid) REFERENCES company_table (id_companyid)
	, FOREIGN KEY (id_emailtypeid) REFERENCES email_type_table (id_emailtypeid)
	);
	
CREATE TABLE "company_laboratory_table" 
	("id_companylaboratoryid" TEXT PRIMARY KEY
	, "id_companyid" TEXT NOT NULL
	, "laboratory_display_order" INTEGER NOT NULL
	, "lab_license_number" TEXT
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (id_companyid) REFERENCES company_table (id_companyid)
	);
	
CREATE TABLE "company_note_table" 
	("id_companynoteid" TEXT PRIMARY KEY
	, "id_companyid" TEXT NOT NULL
	, "company_note_date" TEXT NOT NULL CHECK (company_note_date IS DATE (company_note_date))
	, "company_note_time" TEXT NOT NULL CHECK (company_note_time IS TIME (company_note_time))
	, "company_note" TEXT NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (id_companyid) REFERENCES company_table (id_companyid)
	);
	
CREATE TABLE "company_phone_table" 
	("id_companyphoneid" TEXT PRIMARY KEY
	, "id_companyid" TEXT NOT NULL
	, "id_phonetypeid"TEXT NOT NULL
	, "company_phone" TEXT NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (id_companyid) REFERENCES company_table(id_companyid)
	, FOREIGN KEY (id_phonetypeid) REFERENCES phone_type_table(id_phonetypeid)
	);
	
CREATE TABLE "company_premise_table" 
	("id_companypremiseid" TEXT PRIMARY KEY
	, "id_companyid" TEXT NOT NULL
	, "id_premiseid" TEXT NOT NULL
	, "start_premise_use" TEXT NOT NULL CHECK (start_premise_use IS DATE (start_premise_use))
	, "end_premise_use" TEXT CHECK (end_premise_use IS DATE (end_premise_use))
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (id_companyid) REFERENCES company_table (id_companyid)
	, FOREIGN KEY (id_premiseid) REFERENCES premise_table (id_premiseid)
	);
	
CREATE TABLE "company_table" 
	( "id_companyid" TEXT PRIMARY KEY
	, "company" TEXT NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	);
	
CREATE TABLE "company_website_table" 
	("id_companywebsiteid" TEXT PRIMARY KEY
	, "id_companyid" TEXT NOT NULL
	, "company_website" TEXT NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (id_companyid) REFERENCES company_table( id_companyid)
	);
	
CREATE TABLE "contact_company_table" 
	("id_contactcompanyid" TEXT PRIMARY KEY
	, "id_contactid" TEXT NOT NULL
	, "id_companyid" TEXT NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (id_contactid) REFERENCES contact_table (id_contactid)
	, FOREIGN KEY (id_companyid) REFERENCES company_table (id_companyid)
	);
	
CREATE TABLE "contact_email_table" 
	("id_contactemailid" TEXT PRIMARY KEY
	, "id_contactid" TEXT NOT NULL
	, "id_emailtypeid"TEXT NOT NULL
	, "contact_email" TEXT NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (id_contactid) REFERENCES contact_table (id_contactid)
	, FOREIGN KEY (id_emailtypeid) REFERENCES email_type_table (id_emailtypeid)
	);
	
CREATE TABLE "contact_note_table" 
	("id_contactnoteid" TEXT PRIMARY KEY
	, "id_contactid" TEXT NOT NULL
	, "contact_note_date" TEXT NOT NULL CHECK (contact_note_date IS DATE (contact_note_date))
	, "contact_note_time" TEXT NOT NULL CHECK (contact_note_time IS TIME (contact_note_time))
	, "contact_note" TEXT NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (id_contactid) REFERENCES contact_table (id_contactid)
	);
	
CREATE TABLE "contact_phone_table" 
	("id_contactphoneid" TEXT PRIMARY KEY
	, "id_contactid" TEXT NOT NULL
	, "id_phonetypeid" TEXT NOT NULL
	, "contact_phone" TEXT NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (id_contactid) REFERENCES contact_table(id_contactid)
	, FOREIGN KEY (id_phonetypeid) REFERENCES phone_type_table(id_phonetypeid)
	);
	
CREATE TABLE "contact_premise_table" 
	("id_contactpremiseid" TEXT PRIMARY KEY
	, "id_contactid" TEXT NOT NULL
	, "id_premiseid" TEXT NOT NULL
	, "start_premise_use" TEXT NOT NULL CHECK (start_premise_use IS DATE (start_premise_use))
	, "end_premise_use" TEXT CHECK (end_premise_use IS DATE (end_premise_use))
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (id_contactid) REFERENCES contact_table (id_contactid)
	, FOREIGN KEY (id_premiseid) REFERENCES premise_table (id_premiseid)
	);
	
CREATE TABLE "contact_table" 
	("id_contactid" TEXT PRIMARY KEY
	, "contact_last_name" TEXT NOT NULL
	, "contact_first_name" TEXT NOT NULL
	, "contact_middle_name" TEXT
	, "id_contacttitleid" TEXT
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (id_contacttitleid) REFERENCES contact_title_table (id_contacttitleid)
	);
	
CREATE TABLE "contact_title_table" 
	("id_contacttitleid" TEXT PRIMARY KEY
	, "contact_title" TEXT NOT NULL UNIQUE
	, "contact_title_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	);
	
CREATE TABLE "contact_veterinarian_license_table" 
	("id_contactveterinarianlicenseid" TEXT PRIMARY KEY
	, "id_contactid" TEXT NOT NULL
	, "id_contactveterinarianlicensetypeid" TEXT NOT NULL
	, "vet_license_number" TEXT NOT NULL
	, "vet_license_state_submission_status" TEXT NOT NULL
	, "vet_license_state" TEXT NOT NULL
	, "vet_license_expiration_date" TEXT NOT NULL CHECK (vet_license_expiration_date IS DATE (vet_license_expiration_date))
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (id_contactid) REFERENCES contact_table (id_contactid)	
	, FOREIGN KEY (id_contactveterinarianlicensetypeid) REFERENCES contact_veterinarian_license_type_table (id_contactveterinarianlicensetypeid)	
	, FOREIGN KEY (vet_license_state) REFERENCES state_table (id_contactstateid)
	);
	
CREATE TABLE "contact_veterinarian_license_type_table" 
	("id_contactveterinarianlicensetypeid" TEXT PRIMARY KEY
	, "vet_license_type" TEXT NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	);
	
CREATE TABLE "contact_veterinarian_table" 
	("id_contactveterinarianid" TEXT PRIMARY KEY
	, "id_contactid" TEXT NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (id_contactid) REFERENCES contact_table (id_contactid)
	);
	
CREATE TABLE "contact_website_table" 
	("id_contactwebsiteid" TEXT PRIMARY KEY
	, "id_contactid" TEXT NOT NULL
	, "contact_website" TEXT NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (id_contactid) REFERENCES contact_table( id_contactid)
	);
	
CREATE TABLE "country_table" 
	("id_countryid" TEXT PRIMARY KEY
	, "country_name" TEXT NOT NULL UNIQUE
	, "country_abbrev" TEXT NOT NULL UNIQUE
	, "country_eid_prefix" TEXT NOT NULL CHECK (LENGTH (country_eid_prefix) = 3) -- Future consider how to limit to digits only.
	, "country_name_display_order" INTEGER NOT NULL 
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	);
	
CREATE TABLE "county_table" 
	("id_countyid" TEXT PRIMARY KEY
	, "county_name" TEXT NOT NULL
	, "county_abbrev" TEXT NOT NULL
	, "id_stateid"  TEXT NOT NULL
	, "county_name_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (id_stateid) REFERENCES state_table (id_stateid)
	, UNIQUE(id_stateid, county_name)
	, UNIQUE(id_stateid, county_abbrev)
	);
	
CREATE TABLE "custom_evaluation_traits_table" 
	("id_customevaluationtraitsid" TEXT PRIMARY KEY
	, "id_evaluationtraitid" TEXT NOT NULL
	, "custom_evaluation_item" TEXT NOT NULL
	, "custom_evaluation_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (id_evaluationtraitid) REFERENCES evaluation_trait_table (id_evaluationtraitid)
	, UNIQUE(id_evaluationtraitid, custom_evaluation_item)
	);
	
CREATE TABLE "death_reason_table" 
	("id_deathreasonid" TEXT PRIMARY KEY
	, "death_reason" TEXT NOT NULL
	, "id_contactid" TEXT 
	, "id_companyid" TEXT 
	, "death_reason_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (id_contactid) REFERENCES contact_table (id_contactid)
	, FOREIGN KEY (id_companyid) REFERENCES company_table (id_companyid)
	, CHECK ((id_contactid IS NULL AND id_companyid IS NOT NULL) OR (id_contactid IS NOT NULL AND id_companyid IS NULL))
	, UNIQUE(id_contactid, death_reason)
	, UNIQUE(id_companyid, death_reason)
	);
	
CREATE TABLE "drug_location_table" 
	("id_druglocationid" TEXT PRIMARY KEY
	, "drug_location_name" TEXT NOT NULL UNIQUE
	, "drug_location_abbrev" TEXT NOT NULL UNIQUE
	, "drug_location_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	);
	
CREATE TABLE "drug_lot_table" 
	("id_druglotid" TEXT PRIMARY KEY
	, "id_drugid" TEXT NOT NULL
	-- Drug lots with no lot number but we know there should have been one will have Unknown. 
	-- Drugs with no lot number at all will have NULL in the lot number field.
	, "drug_lot" TEXT
	-- Drugs that never expire will have NULL in the drug_expire_date
	-- Drugs where we never got the info but we know they do expire will have Unknown.
	, "drug_expire_date" TEXT
	, "drug_purchase_date" TEXT CHECK(drug_purchase_date IS DATE(drug_purchase_date))
	, "drug_amount_purchased" TEXT
	, "drug_cost" REAL CHECK(0.0 <= drug_cost)
	, "id_drug_cost_id_unitsid" TEXT 
	, "drug_dispose_date" TEXT CHECK(drug_dispose_date IS DATE(drug_dispose_date))
	, "drug_gone" INTEGER NOT NULL DEFAULT 0 CHECK (drug_gone = 0 OR drug_gone = 1) --BOOLEAN TRUE = 1 for all gone
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (id_drug_cost_id_unitsid) REFERENCES units_table (id_unitsid)
	, CHECK ((drug_cost IS NULL AND id_drug_cost_id_unitsid IS NULL) OR (drug_cost IS NOT NULL AND id_drug_cost_id_unitsid IS NOT NULL))
	);

CREATE TABLE "drug_off_label_table"
	("id_drugofflabelid" TEXT PRIMARY KEY
	, "id_drugid" TEXT NOT NULL
	, "id_speciesid" TEXT NOT NULL
	, "off_label_id_contactveterinarianid" TEXT NOT NULL
	, "off_label_drug_dosage" TEXT NOT NULL
	, "start_off_label_use" TEXT NOT NULL CHECK(start_off_label_use IS DATE(start_off_label_use))
	, "end_off_label_use" TEXT CHECK(end_off_label_use IS DATE(end_off_label_use))
	, "off_label_note" TEXT
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (id_drugid) REFERENCES drug_table (id_drugid)
	, FOREIGN KEY (id_speciesid) REFERENCES species_table (id_speciesid)
	, FOREIGN KEY (off_label_id_contactveterinarianid) REFERENCES contact_veterinarian_table (id_contactveterinarianid)		
	);
	
CREATE TABLE "drug_table" 
	("id_drugid" TEXT PRIMARY KEY
	, "id_drugtypeid" TEXT NOT NULL
	, "trade_drug_name" TEXT NOT NULL
	, "generic_drug_name" TEXT NOT NULL
	, "drug_removable" INTEGER  NOT NULL DEFAULT 0 CHECK (drug_removable = 0 OR drug_removable = 1) -- 1 for removable, 0 for not removable
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (id_drugtypeid) REFERENCES drug_type_table (id_drugtypeid)
	);
	
CREATE TABLE "drug_type_table" 
	("id_drugtypeid" TEXT PRIMARY KEY
	, "drug_type" TEXT NOT NULL UNIQUE
	, "drug_type_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	);
	
CREATE TABLE "drug_withdrawal_table"
	("id_drugwithdrawalid" TEXT PRIMARY KEY
	, "id_drugid" TEXT NOT NULL
	, "id_speciesid" TEXT NOT NULL
	, "drug_meat_withdrawal" INTEGER 
	, "id_meat_withdrawal_id_unitsid" TEXT 
	, "user_meat_withdrawal" INTEGER
	, "drug_milk_withdrawal" INTEGER 
	, "id_milk_withdrawal_id_unitsid" TEXT 
	, "user_milk_withdrawal" INTEGER 
	, "official_drug_dosage" TEXT NOT NULL
	, "user_drug_dosage" TEXT NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (id_drugid) REFERENCES drug_table (id_drugid)
	, FOREIGN KEY (id_speciesid) REFERENCES species_table (id_speciesid)
	, FOREIGN KEY (id_meat_withdrawal_id_unitsid) REFERENCES units_table (id_unitsid)
	, FOREIGN KEY (id_milk_withdrawal_id_unitsid) REFERENCES units_table (id_unitsid)
	, CHECK((drug_meat_withdrawal IS NULL AND user_meat_withdrawal IS NULL AND id_meat_withdrawal_id_unitsid IS NULL) OR (drug_meat_withdrawal IS NOT NULL AND user_meat_withdrawal IS NOT NULL AND id_meat_withdrawal_id_unitsid IS NOT NULL AND 0 < drug_meat_withdrawal AND drug_meat_withdrawal <= user_meat_withdrawal))
	, CHECK((drug_milk_withdrawal IS NULL AND user_milk_withdrawal IS NULL AND id_milk_withdrawal_id_unitsid IS NULL) OR (drug_milk_withdrawal IS NOT NULL AND user_milk_withdrawal IS NOT NULL AND id_milk_withdrawal_id_unitsid IS NOT NULL AND 0 < drug_milk_withdrawal AND drug_milk_withdrawal <= user_milk_withdrawal))
	, UNIQUE(id_drugid, id_speciesid)
);

CREATE TABLE "ebv_calculation_method_table"
	("id_ebvcalculationmethodid" TEXT PRIMARY KEY
	, "ebv_table_name" TEXT NOT NULL
	, "ebv_calculation_method_abbreviation" TEXT NOT NULL
	, "ebv_calculation_method_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	);

CREATE TABLE "ebv_date_ranges_table" 
	("id_ebvdaterangesid" TEXT PRIMARY KEY
	, "id_ebvcalculationmethodid" TEXT NOT NULL
	, "age_name" TEXT NOT NULL 
	, "ebv_minimum_days" INTEGER NOT NULL CHECK(0 <= ebv_minimum_days)
	, "ebv_maximum_days" INTEGER NOT NULL CHECK(ebv_minimum_days <= ebv_maximum_days)
	, "ebv_optimal_days" INTEGER 
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (id_ebvcalculationmethodid) REFERENCES ebv_calculation_method_table (id_ebvcalculationmethodid)
	, UNIQUE (id_ebvcalculationmethodid, age_name)
	);
		
CREATE TABLE "email_type_table" 
	("id_emailtypeid" TEXT PRIMARY KEY
	, "email_type" TEXT NOT NULL UNIQUE
	, "email_type_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	);
	
CREATE TABLE "embryo_freezing_method_table" 
	("id_embryofreezingmethodid" TEXT PRIMARY KEY
	, "embryo_freezing_method_name" TEXT NOT NULL UNIQUE
	, "embryo_freezing_method_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	);
	
CREATE TABLE "embryo_grade_table" 
	("id_embryogradeid" TEXT PRIMARY KEY
	, "embryo_grade_name" TEXT NOT NULL UNIQUE 
	, "embryo_grade_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	);
	
CREATE TABLE "embryo_stage_table" 
	("id_embryostageid" TEXT PRIMARY KEY
	, "embryo_stage_name" TEXT NOT NULL UNIQUE
	, "embryo_stage_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	);
	
CREATE TABLE "evaluation_trait_table" 
	("id_evaluationtraitid" TEXT PRIMARY KEY
	, "trait_name" TEXT NOT NULL UNIQUE
	, "id_evaluationtraittypeid" TEXT NOT NULL
	, "evaluation_trait_display_order" INTEGER NOT NULL
	, "id_unitstypeid" TEXT
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (id_evaluationtraittypeid) REFERENCES evaluation_trait_type_table (id_evaluationtraittypeid)
	, FOREIGN KEY (id_unitstypeid) REFERENCES units_type_table (id_unitstypeid)
	--Consider adding CHECK to constrain id_unitstypeid to NOT NULL if of type units trait type.
	);
	
CREATE TABLE "evaluation_trait_type_table" 
	("id_evaluationtraittypeid" TEXT PRIMARY KEY
	, "trait_type" TEXT NOT NULL UNIQUE
	, "trait_type_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	);
	
CREATE TABLE "external_file_root_folder_table"
	( "id_externalfilerootfolderid" TEXT PRIMARY KEY
	, "id_contactid" TEXT
	, "id_companyid" TEXT
	, "absolute_path_root" TEXT NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (id_contactid) REFERENCES contact_table (id_contactid)
	, FOREIGN KEY (id_companyid) REFERENCES company_table (id_companyid)
	, CHECK((id_contactid IS NULL AND id_companyid IS NOT NULL) OR (id_contactid IS NOT NULL AND id_companyid IS NULL))
	);
	
CREATE TABLE "external_file_type_table" 
	("id_externalfiletypeid" TEXT PRIMARY KEY
	, "external_file_type" TEXT NOT NULL
	, "external_file_type_suffix" TEXT NOT NULL
	, "external_file_type_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	);
	
CREATE TABLE "farm_location_table" 
	("id_farmlocationid" TEXT PRIMARY KEY
	, "farm_location_name" TEXT NOT NULL
	, "farm_location_abbreviation" TEXT NOT NULL
	, "id_premiseid" TEXT NOT NULL
	, "farm_location_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (id_premiseid) REFERENCES premise_table (id_premiseid)
	, UNIQUE (id_premiseid, farm_location_name)
	, UNIQUE (id_premiseid, farm_location_abbreviation)
	);
	
CREATE TABLE "flock_book_table" 
	("id_flockbookid" TEXT PRIMARY KEY
	, "registry_id_companyid" TEXT NOT NULL
	, "flock_book_volume_name" TEXT NOT NULL
	, "flock_book_publication_date" TEXT CHECK (flock_book_publication_date IS DATE (flock_book_publication_date))
	, "flock_book_volume_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (registry_id_companyid) REFERENCES company_table (id_companyid)
	, UNIQUE(registry_id_companyid, flock_book_volume_name)
	);
	
CREATE TABLE "flock_prefix_table" 
	("id_flockprefixid" TEXT PRIMARY KEY
	, "flock_prefix" TEXT NOT NULL 
	, "id_prefixowner_id_contactid" TEXT
	, "id_prefixowner_id_companyid" TEXT
	, "id_registry_id_companyid" TEXT NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (id_prefixowner_id_contactid) REFERENCES contact_table (id_contactid)
	, FOREIGN KEY (id_prefixowner_id_companyid) REFERENCES company_table (id_companyid)
	, FOREIGN KEY (id_registry_id_companyid) REFERENCES company_table (id_companyid)	
	, CHECK ((id_prefixowner_id_contactid IS NULL AND id_prefixowner_id_companyid IS NOT NULL) OR (id_prefixowner_id_contactid IS NOT NULL AND id_prefixowner_id_companyid IS NULL))
	);
	
CREATE TABLE "genetic_characteristic_calculation_method_table"
	("id_geneticcharacteristiccalculationmethodid" TEXT PRIMARY KEY
	, "genetic_characteristic_calculation_method" TEXT NOT NULL UNIQUE
	, "genetic_characteristic_calculation_method_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	);
	
CREATE TABLE "genetic_characteristic_table"
	("id_geneticcharacteristicid" TEXT PRIMARY KEY
	, "genetic_characteristic_table_name" TEXT NOT NULL UNIQUE
	, "genetic_characteristic_table_display_name" TEXT NOT NULL UNIQUE
	, "genetic_characteristic_table_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	);
	
CREATE TABLE "genetic_coat_color_table" 
	("id_geneticcoatcolorid" TEXT PRIMARY KEY
	, "id_registry_id_companyid" TEXT NOT NULL 
	, "coat_color" TEXT NOT NULL
	, "coat_color_abbrev" TEXT NOT NULL
	, "coat_color_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (id_registry_id_companyid) REFERENCES company_table (id_companyid)
	, UNIQUE(id_registry_id_companyid, coat_color)
	, UNIQUE(id_registry_id_companyid, coat_color_abbrev)
	);
	
CREATE TABLE "genetic_codon112_table" 
	("id_geneticcodon112id" TEXT PRIMARY KEY
	, "codon112_alleles" TEXT NOT NULL UNIQUE
	, "codon112_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	);
	
CREATE TABLE "genetic_codon136_table" 
	("id_geneticcodon136id" TEXT PRIMARY KEY
	, "codon136_alleles" TEXT NOT NULL UNIQUE
	, "codon136_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	);
	
CREATE TABLE "genetic_codon141_table" 
	("id_geneticcodon141id" TEXT PRIMARY KEY
	, "codon141_alleles" TEXT NOT NULL UNIQUE
	, "codon141_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	);
	
CREATE TABLE "genetic_codon154_table" 
	("id_geneticcodon154id" TEXT PRIMARY KEY
	, "codon154_alleles" TEXT NOT NULL UNIQUE
	, "codon154_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	);
	
CREATE TABLE "genetic_codon171_table" 
	("id_geneticcodon171id" TEXT PRIMARY KEY
	, "codon171_alleles" TEXT NOT NULL UNIQUE
	, "codon171_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	);
	
CREATE TABLE "genetic_horn_type_table" 
	("id_genetichorntypeid" TEXT PRIMARY KEY
	, "id_registry_id_companyid" TEXT NOT NULL 
	, "horn_type" TEXT NOT NULL
	, "horn_type_abbrev" TEXT NOT NULL
	, "horn_type_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (id_registry_id_companyid) REFERENCES company_table (id_companyid)
	, UNIQUE(id_registry_id_companyid, horn_type)
	, UNIQUE(id_registry_id_companyid, horn_type_abbrev)
	);
	
CREATE TABLE "id_color_table" 
	( "id_idcolorid" TEXT PRIMARY KEY
	, "id_color_name" TEXT NOT NULL UNIQUE
	, "id_color_abbrev" TEXT NOT NULL UNIQUE
	, "id_color_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	);
	
CREATE TABLE "id_location_table" 
	("id_idlocationid" TEXT PRIMARY KEY
	, "id_location_name" TEXT NOT NULL UNIQUE
	, "id_location_abbrev" TEXT (2) NOT NULL UNIQUE
	, "id_location_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	);
	
CREATE TABLE "id_remove_reason_table" 
	("id_idremovereasonid" TEXT PRIMARY KEY
	, "id_remove_reason" TEXT NOT NULL UNIQUE
	, "id_remove_reason_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	);
	
CREATE TABLE "id_type_table" 
	("id_idtypeid" TEXT PRIMARY KEY
	, "id_type_name" TEXT NOT NULL UNIQUE
	, "id_type_abbrev" TEXT NOT NULL UNIQUE
	, "id_type_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	);
	
CREATE TABLE "inbreeding_calculation_type_table"
	("id_inbreedingcalculationtypeid" TEXT PRIMARY KEY
	, "inbreeding_calculation_type" TEXT NOT NULL UNIQUE
	, "inbreeding_calculation_type_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	);
	
CREATE TABLE "lab_test_external_submission_form_table" 
	("id_labtestexternalsubmissionformid" TEXT PRIMARY KEY
	, "id_externalfiletypeid" TEXT NOT NULL
	, "id_tissuetestid" TEXT NOT NULL
	, "id_companyid" TEXT NOT NULL -- The lab that uses this specific form
	, "lab_submission_form_filename" TEXT NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (id_externalfiletypeid) REFERENCES external_file_type_table(id_externalfiletypeid)
	, FOREIGN KEY (id_tissuetestid) REFERENCES tissue_test_table(id_tissuetestid)
	, FOREIGN KEY (id_companyid) REFERENCES company_table(id_companyid)
	);
	
CREATE TABLE "management_group_table" 
	("id_managementgroupid" TEXT PRIMARY KEY 
	, "management_group" TEXT NOT NULL
	, "management_group_display_order" INTEGER NOT NULL
	, "id_contactid" TEXT
	, "id_companyid" TEXT
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (id_contactid) REFERENCES contact_table (id_contactid)
	, FOREIGN KEY (id_companyid) REFERENCES company_table (id_companyid)
	, CHECK ((id_contactid IS NULL AND id_companyid IS NOT NULL) OR (id_contactid IS NOT NULL AND id_companyid IS NULL))
	, UNIQUE(id_contactid, management_group)
	, UNIQUE(id_companyid, management_group)
	);
	
CREATE TABLE "owner_note_table" 
-- Similar to the contacts_note_table but this one is for the registrar
--	to enter notes on individual owners
	("id_ownernoteid" TEXT PRIMARY KEY 
	, "id_owner_id_contactid" TEXT
	, "id_owner_id_companyid" TEXT
	, "owner_note_date" TEXT NOT NULL CHECK (owner_note_date IS DATE (owner_note_date))
	, "owner_note_text" TEXT NOT NULL
	, "id_registry_id_companyid" TEXT NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (id_owner_id_contactid) REFERENCES contact_table (id_contactid)
	, FOREIGN KEY (id_owner_id_companyid) REFERENCES company_table (id_companyid)
	, FOREIGN KEY (id_registry_id_companyid) REFERENCES company_table (id_companyid)
	, CHECK ((id_owner_id_contactid IS NULL AND id_owner_id_companyid IS NOT NULL) OR (id_owner_id_contactid IS NOT NULL AND id_owner_id_companyid IS NULL))
	);
	
CREATE TABLE "owner_registration_table" 
	("id_ownerregistrationid" INTEGER PRIMARY KEY
	, "membership_number" TEXT NOT NULL
	, "id_contactid" TEXT
	, "id_companyid" TEXT
	, "id_registry_id_companyid" TEXT NOT NULL 
	, "date_joined" TEXT CHECK (date_joined IS DATE (date_joined))
	, "dues_paid_until" TEXT CHECK (dues_paid_until IS DATE (dues_paid_until))
	, "date_resigned" TEXT CHECK (date_resigned IS TIME (date_resigned))
	, "online_password" TEXT --Note that access to on-line cannot make changes to the real database
	, "id_registrymembershipregionid" TEXT
	, "id_flockprefixid" TEXT
	, "id_registrymembershipstatusid" TEXT
	, "id_registrymembershiptypeid" TEXT
	, "board_member" INTEGER NOT NULL DEFAULT 0 CHECK (board_member = 0 OR board_member = 1) --BOOLEAN TRUE = 1 for members of the Board of Directors of this registry
	, "last_census" TEXT CHECK (last_census IS DATE (last_census))
	, "id_registryprivacyid" TEXT
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (id_contactid) REFERENCES contact_table (id_contactid)
	, FOREIGN KEY (id_companyid) REFERENCES company_table (id_companyid)
	, FOREIGN KEY (id_registry_id_companyid) REFERENCES company_table (id_companyid)
	, FOREIGN KEY (id_registrymembershipregionid) REFERENCES registry_membership_region_table (id_registrymembershipregionid)
	, FOREIGN KEY (id_flockprefixid) REFERENCES flock_prefix_table (id_flockprefixid)
	, FOREIGN KEY (id_registrymembershipstatusid) REFERENCES registry_membership_status_table (id_registrymembershipstatusid)
	, FOREIGN KEY (id_registrymembershiptypeid) REFERENCES registry_membership_type_table (id_registrymembershiptypeid)
	, FOREIGN KEY (id_registryprivacyid) REFERENCES registry_privacy_table (id_registryprivacyid)
	, CHECK ((id_contactid IS NULL AND id_companyid IS NOT NULL) OR (id_contactid IS NOT NULL AND id_companyid IS NULL))
	);
	
CREATE TABLE "phone_type_table" 
	("id_phonetypeid" TEXT PRIMARY KEY
	, "phone_type" TEXT NOT NULL UNIQUE
	, "phone_type_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	);
	
CREATE TABLE "predefined_notes_table" 
	("id_predefinednotesid" TEXT PRIMARY KEY 
	, "predefined_note_text" TEXT NOT NULL
	, "id_contactid" TEXT
	, "id_companyid" TEXT
	, "predefined_note_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (id_contactid) REFERENCES contact_table (id_contactid)
	, FOREIGN KEY (id_companyid) REFERENCES company_table (id_companyid)
	, CHECK ((id_contactid IS NULL AND id_companyid IS NOT NULL) OR (id_contactid IS NOT NULL AND id_companyid IS NULL))
	, UNIQUE(id_contactid, predefined_note_text)
	, UNIQUE(id_companyid, predefined_note_text)
	);
	
CREATE TABLE "premise_jurisdiction_table"
	("id_premisejurisdictionid" TEXT PRIMARY KEY
	, "premise_jurisdiction" TEXT NOT NULL UNIQUE
	, "premise_jurisdiction_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	);
	
CREATE TABLE "premise_table" 
	("id_premiseid" TEXT PRIMARY KEY
	, "id_premisetypeid" TEXT NOT NULL 
	, "id_premisejurisdictionid" TEXT
	, "premise_number" TEXT
	, "premise_lat_long_id_unitsid" TEXT
	, "premise_latitude" REAL
	, "premise_longitude" REAL
	, "premise_address1" TEXT NOT NULL
	, "premise_address2" TEXT
	, "premise_city" TEXT NOT NULL
	, "premise_id_stateid" TEXT NOT NULL 
	, "premise_postcode" TEXT NOT NULL
	, "premise_id_countyid" TEXT
	, "premise_id_countryid" TEXT NOT NULL 
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (id_premisetypeid) REFERENCES premise_type_table (id_premisetypeid)
	, FOREIGN KEY (id_premisejurisdictionid) REFERENCES premise_jurisdiction_table(id_premisejurisdictionid)
	, FOREIGN KEY (premise_lat_long_id_unitsid) REFERENCES units_table (id_unitsid)
	, FOREIGN KEY (premise_id_stateid) REFERENCES state_table (id_stateid)
	, FOREIGN KEY (premise_id_countyid) REFERENCES county_table (id_countyid)
	, FOREIGN KEY (premise_id_countryid) REFERENCES country_table (id_countryid)
	, CHECK ((premise_latitude IS NULL AND premise_longitude IS NULL AND premise_lat_long_id_unitsid IS NULL) OR (premise_latitude IS NOT NULL AND premise_longitude IS NOT NULL AND premise_lat_long_id_unitsid IS NOT NULL))
	);
	
CREATE TABLE "premise_type_table"
	("id_premisetypeid" TEXT PRIMARY KEY
	, "premise_type" TEXT NOT NULL UNIQUE
	, "premise_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	);
	
CREATE TABLE "registration_type_table" 
	("id_registrationtypeid" TEXT PRIMARY KEY
	, "id_registry_id_companyid" TEXT NOT NULL
	, "registration_type" TEXT NOT NULL
	, "registration_type_abbrev" TEXT NOT NULL
	, "registration_number_formula" TEXT
	, "registration_number_calculation"  TEXT
	, "last_registration_number"  TEXT
	, "registration_certificate_file_name" TEXT
	, "registration_certificate_file_path_from_root" TEXT
	, "registration_certificate_file_absolute_path" TEXT
	, "registration_certificate_file_hash" TEXT
	, "registration_certificate_file_date" TEXT
	, "registration_certificate_id_externalfiletypeid" TEXT
	, "registration_type_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY ("id_registry_id_companyid") REFERENCES company_table (id_companyid)
	, FOREIGN KEY ("registration_certificate_id_externalfiletypeid") REFERENCES external_file_type_table(id_externalfiletypeid)
	, UNIQUE (id_registry_id_companyid, registration_type)
	, UNIQUE (id_registry_id_companyid, registration_type_abbrev)
	);
	
CREATE TABLE "registry_certificate_print_table" 
	("id_registrycertificateprintid" TEXT PRIMARY KEY
	, "id_companyid" TEXT NOT NULL
	, "id_animalid" TEXT NOT NULL
	, "id_registrationtypeid" TEXT NOT NULL
	, "printed" INTEGER NOT NULL DEFAULT 0 CHECK (printed = 0 OR printed = 1) --Boolean 1 means registration certificate has been printed 0 means it's ready to print
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (id_companyid) REFERENCES company_table (id_companyid)
	, FOREIGN KEY (id_animalid) REFERENCES animal_table (id_animalid)
	, FOREIGN KEY (id_registrationtypeid) REFERENCES registration_type_table (id_registrationtypeid)
	);

CREATE TABLE "registry_default_settings_table" 
	("id_registrydefaultsettingsid" TEXT PRIMARY KEY
	, "id_companyid" TEXT NOT NULL
	, "current_id_flockbookid" TEXT NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (id_companyid) REFERENCES company_table (id_companyid)
	, FOREIGN KEY (current_id_flockbookid) REFERENCES flock_book_table (id_flockbookid)
	);
	
CREATE TABLE "registry_info_table" 
	("id_registryinfoid" TEXT PRIMARY KEY
	, "id_companyid" TEXT NOT NULL
	, "registry_founded_date" TEXT NOT NULL CHECK (registry_founded_date IS DATE (registry_founded_date))
	, "registry_closed_date" TEXT CHECK (registry_closed_date IS DATE (registry_closed_date))
	, "registry_abbrev" TEXT NOT NULL
	, "id_breedid" TEXT
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (id_companyid) REFERENCES company_table (id_companyid)
	, FOREIGN KEY (id_breedid) REFERENCES breed_table (id_breedid)
	, UNIQUE(id_companyid, registry_abbrev)
	);
	
CREATE TABLE "registry_membership_region_table" 
	("id_registrymembershipregionid" INTEGER PRIMARY KEY
	, "registry_id_companyid" TEXT NOT NULL
	, "membership_region" TEXT NOT NULL
	, "membership_region_number" INTEGER
	, "membership_region_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (registry_id_companyid) REFERENCES company_table (id_companyid)
	, UNIQUE(registry_id_companyid, membership_region)
	, UNIQUE(registry_id_companyid, membership_region_number)
	);
	
CREATE TABLE "registry_membership_status_table" 
	("id_registrymembershipstatusid" TEXT PRIMARY KEY
	, "registry_id_companyid" TEXT NOT NULL
	, "membership_status" TEXT NOT NULL
	, "membership_status_abbrev" TEXT NOT NULL
	, "membership_status_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (registry_id_companyid) REFERENCES company_table (id_companyid)
	, UNIQUE(registry_id_companyid, membership_status)
	, UNIQUE(registry_id_companyid, membership_status_abbrev)
	);
	
CREATE TABLE "registry_membership_type_table"
	("id_registrymembershiptypeid" TEXT PRIMARY KEY
	, "registry_id_companyid" TEXT NOT NULL
	, "membership_type" TEXT NOT NULL
	, "membership_type_abbrev" TEXT NOT NULL
	, "membership_type_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (registry_id_companyid) REFERENCES company_table (registry_id_companyid)
	, UNIQUE(registry_id_companyid, membership_type)
	, UNIQUE(registry_id_companyid, membership_type_abbrev)
	);
	
CREATE TABLE "registry_privacy_table" 
	("id_registryprivacyid" TEXT PRIMARY KEY
	, "registry_id_companyid" TEXT NOT NULL
	, "registry_privacy" TEXT NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (registry_id_companyid) REFERENCES company_table (id_companyid)
	);
	
CREATE TABLE "saved_evaluations_table" (
	"id_savedevaluationsid" TEXT PRIMARY KEY
	, "evaluation_name"	TEXT NOT NULL
	, "saved_evaluation_id_contactid"	TEXT
	, "saved_evaluation_id_companyid"	TEXT
	, "trait_name01"	TEXT
	, "trait_name02"	TEXT
	, "trait_name03"	TEXT
	, "trait_name04"	TEXT
	, "trait_name05"	TEXT
	, "trait_name06"	TEXT
	, "trait_name07"	TEXT
	, "trait_name08"	TEXT
	, "trait_name09"	TEXT
	, "trait_name10"	TEXT
	, "trait_name11"	TEXT
	, "trait_name12"	TEXT
	, "trait_name13"	TEXT
	, "trait_name14"	TEXT
	, "trait_name15"	TEXT
	, "trait_units11"	TEXT
	, "trait_units12"	TEXT
	, "trait_units13"	TEXT
	, "trait_units14"	TEXT
	, "trait_units15"	TEXT
	, "trait_name16"	TEXT
	, "trait_name17"	TEXT
	, "trait_name18"	TEXT
	, "trait_name19"	TEXT
	, "trait_name20"	TEXT
	, "trait_name01_deferred"	INTEGER NOT NULL DEFAULT 0 CHECK (trait_name01_deferred = 0 OR trait_name01_deferred = 1)
	, "trait_name02_deferred"	INTEGER NOT NULL DEFAULT 0 CHECK (trait_name02_deferred = 0 OR trait_name02_deferred = 1)
	, "trait_name03_deferred"	INTEGER NOT NULL DEFAULT 0 CHECK (trait_name03_deferred = 0 OR trait_name03_deferred = 1)
	, "trait_name04_deferred"	INTEGER NOT NULL DEFAULT 0 CHECK (trait_name04_deferred = 0 OR trait_name04_deferred = 1)
	, "trait_name05_deferred"	INTEGER NOT NULL DEFAULT 0 CHECK (trait_name05_deferred = 0 OR trait_name05_deferred = 1)
	, "trait_name06_deferred"	INTEGER NOT NULL DEFAULT 0 CHECK (trait_name06_deferred = 0 OR trait_name06_deferred = 1)
	, "trait_name07_deferred"	INTEGER NOT NULL DEFAULT 0 CHECK (trait_name07_deferred = 0 OR trait_name07_deferred = 1)
	, "trait_name08_deferred"	INTEGER NOT NULL DEFAULT 0 CHECK (trait_name08_deferred = 0 OR trait_name08_deferred = 1)
	, "trait_name09_deferred"	INTEGER NOT NULL DEFAULT 0 CHECK (trait_name09_deferred = 0 OR trait_name09_deferred = 1)
	, "trait_name10_deferred"	INTEGER NOT NULL DEFAULT 0 CHECK (trait_name10_deferred = 0 OR trait_name10_deferred = 1)
	, "trait_name11_deferred"	INTEGER NOT NULL DEFAULT 0 CHECK (trait_name11_deferred = 0 OR trait_name11_deferred = 1)
	, "trait_name12_deferred"	INTEGER NOT NULL DEFAULT 0 CHECK (trait_name12_deferred = 0 OR trait_name12_deferred = 1)
	, "trait_name13_deferred"	INTEGER NOT NULL DEFAULT 0 CHECK (trait_name13_deferred = 0 OR trait_name13_deferred = 1)
	, "trait_name14_deferred"	INTEGER NOT NULL DEFAULT 0 CHECK (trait_name14_deferred = 0 OR trait_name14_deferred = 1)
	, "trait_name15_deferred"	INTEGER NOT NULL DEFAULT 0 CHECK (trait_name15_deferred = 0 OR trait_name15_deferred = 1)
	, "trait_name16_deferred"	INTEGER NOT NULL DEFAULT 0 CHECK (trait_name16_deferred = 0 OR trait_name16_deferred = 1)
	, "trait_name17_deferred"	INTEGER NOT NULL DEFAULT 0 CHECK (trait_name17_deferred = 0 OR trait_name17_deferred = 1)
	, "trait_name18_deferred"	INTEGER NOT NULL DEFAULT 0 CHECK (trait_name18_deferred = 0 OR trait_name18_deferred = 1)
	, "trait_name19_deferred"	INTEGER NOT NULL DEFAULT 0 CHECK (trait_name19_deferred = 0 OR trait_name19_deferred = 1)
	, "trait_name20_deferred"	INTEGER NOT NULL DEFAULT 0 CHECK (trait_name20_deferred = 0 OR trait_name20_deferred = 1)
	, "trait_name01_optional"	INTEGER NOT NULL DEFAULT 0 CHECK (trait_name01_optional = 0 OR trait_name01_optional = 1)
	, "trait_name02_optional"	INTEGER NOT NULL DEFAULT 0 CHECK (trait_name02_optional = 0 OR trait_name02_optional = 1)
	, "trait_name03_optional"	INTEGER NOT NULL DEFAULT 0 CHECK (trait_name03_optional = 0 OR trait_name03_optional = 1)
	, "trait_name04_optional"	INTEGER NOT NULL DEFAULT 0 CHECK (trait_name04_optional = 0 OR trait_name04_optional = 1)
	, "trait_name05_optional"	INTEGER NOT NULL DEFAULT 0 CHECK (trait_name05_optional = 0 OR trait_name05_optional = 1)
	, "trait_name06_optional"	INTEGER NOT NULL DEFAULT 0 CHECK (trait_name06_optional = 0 OR trait_name06_optional = 1)
	, "trait_name07_optional"	INTEGER NOT NULL DEFAULT 0 CHECK (trait_name07_optional = 0 OR trait_name07_optional = 1)
	, "trait_name08_optional"	INTEGER NOT NULL DEFAULT 0 CHECK (trait_name08_optional = 0 OR trait_name08_optional = 1)
	, "trait_name09_optional"	INTEGER NOT NULL DEFAULT 0 CHECK (trait_name09_optional = 0 OR trait_name09_optional = 1)
	, "trait_name10_optional"	INTEGER NOT NULL DEFAULT 0 CHECK (trait_name10_optional = 0 OR trait_name10_optional = 1)
	, "trait_name11_optional"	INTEGER NOT NULL DEFAULT 0 CHECK (trait_name11_optional = 0 OR trait_name11_optional = 1)
	, "trait_name12_optional"	INTEGER NOT NULL DEFAULT 0 CHECK (trait_name12_optional = 0 OR trait_name12_optional = 1)
	, "trait_name13_optional"	INTEGER NOT NULL DEFAULT 0 CHECK (trait_name13_optional = 0 OR trait_name13_optional = 1)
	, "trait_name14_optional"	INTEGER NOT NULL DEFAULT 0 CHECK (trait_name14_optional = 0 OR trait_name14_optional = 1)
	, "trait_name15_optional"	INTEGER NOT NULL DEFAULT 0 CHECK (trait_name15_optional = 0 OR trait_name15_optional = 1)
	, "trait_name16_optional"	INTEGER NOT NULL DEFAULT 0 CHECK (trait_name16_optional = 0 OR trait_name16_optional = 1)
	, "trait_name17_optional"	INTEGER NOT NULL DEFAULT 0 CHECK (trait_name17_optional = 0 OR trait_name17_optional = 1)
	, "trait_name18_optional"	INTEGER NOT NULL DEFAULT 0 CHECK (trait_name18_optional = 0 OR trait_name18_optional = 1)
	, "trait_name19_optional"	INTEGER NOT NULL DEFAULT 0 CHECK (trait_name19_optional = 0 OR trait_name19_optional = 1)
	, "trait_name20_optional"	INTEGER NOT NULL DEFAULT 0 CHECK (trait_name20_optional = 0 OR trait_name20_optional = 1)
	, "add_alert_summary"	INTEGER NOT NULL DEFAULT 0 CHECK (add_alert_summary = 0 OR add_alert_summary = 1) -- Boolean 1 = TRUE Add an alert with the data form the evaluation
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, "is_system_only"	INTEGER NOT NULL DEFAULT 0 CHECK (is_system_only = 0 OR is_system_only = 1)
	, FOREIGN KEY("saved_evaluation_id_companyid") REFERENCES "company_table"("id_companyid")
	, FOREIGN KEY("saved_evaluation_id_contactid") REFERENCES "contact_table"("id_contactid")
	, FOREIGN KEY("trait_name01") REFERENCES "evaluation_trait_table"("id_evaluationtraitid")
	, FOREIGN KEY("trait_name02") REFERENCES "evaluation_trait_table"("id_evaluationtraitid")
	, FOREIGN KEY("trait_name03") REFERENCES "evaluation_trait_table"("id_evaluationtraitid")
	, FOREIGN KEY("trait_name04") REFERENCES "evaluation_trait_table"("id_evaluationtraitid")
	, FOREIGN KEY("trait_name05") REFERENCES "evaluation_trait_table"("id_evaluationtraitid")
	, FOREIGN KEY("trait_name06") REFERENCES "evaluation_trait_table"("id_evaluationtraitid")
	, FOREIGN KEY("trait_name07") REFERENCES "evaluation_trait_table"("id_evaluationtraitid")
	, FOREIGN KEY("trait_name08") REFERENCES "evaluation_trait_table"("id_evaluationtraitid")
	, FOREIGN KEY("trait_name09") REFERENCES "evaluation_trait_table"("id_evaluationtraitid")
	, FOREIGN KEY("trait_name10") REFERENCES "evaluation_trait_table"("id_evaluationtraitid")
	, FOREIGN KEY("trait_name11") REFERENCES "evaluation_trait_table"("id_evaluationtraitid")
	, FOREIGN KEY("trait_name12") REFERENCES "evaluation_trait_table"("id_evaluationtraitid")
	, FOREIGN KEY("trait_name13") REFERENCES "evaluation_trait_table"("id_evaluationtraitid")
	, FOREIGN KEY("trait_name14") REFERENCES "evaluation_trait_table"("id_evaluationtraitid")
	, FOREIGN KEY("trait_name15") REFERENCES "evaluation_trait_table"("id_evaluationtraitid")
	, FOREIGN KEY("trait_name16") REFERENCES "evaluation_trait_table"("id_evaluationtraitid")
	, FOREIGN KEY("trait_name17") REFERENCES "evaluation_trait_table"("id_evaluationtraitid")
	, FOREIGN KEY("trait_name18") REFERENCES "evaluation_trait_table"("id_evaluationtraitid")
	, FOREIGN KEY("trait_name19") REFERENCES "evaluation_trait_table"("id_evaluationtraitid")
	, FOREIGN KEY("trait_name20") REFERENCES "evaluation_trait_table"("id_evaluationtraitid")
	, FOREIGN KEY("trait_units11") REFERENCES "units_table"("id_unitsid")
	, FOREIGN KEY("trait_units12") REFERENCES "units_table"("id_unitsid")
	, FOREIGN KEY("trait_units13") REFERENCES "units_table"("id_unitsid")
	, FOREIGN KEY("trait_units14") REFERENCES "units_table"("id_unitsid")
	, FOREIGN KEY("trait_units15") REFERENCES "units_table"("id_unitsid")
	, CHECK ((saved_evaluation_id_contactid IS NULL AND saved_evaluation_id_companyid IS NOT NULL) OR (saved_evaluation_id_contactid IS NOT NULL AND saved_evaluation_id_companyid IS NULL))
	, CHECK((trait_name11 IS NULL AND trait_units11 IS NULL) OR (trait_name11 IS NOT NULL AND trait_units11 IS NOT NULL))
	, CHECK((trait_name12 IS NULL AND trait_units12 IS NULL) OR (trait_name12 IS NOT NULL AND trait_units12 IS NOT NULL))
	, CHECK((trait_name13 IS NULL AND trait_units13 IS NULL) OR (trait_name13 IS NOT NULL AND trait_units13 IS NOT NULL))
	, CHECK((trait_name14 IS NULL AND trait_units14 IS NULL) OR (trait_name14 IS NOT NULL AND trait_units14 IS NOT NULL))
	, CHECK((trait_name15 IS NULL AND trait_units15 IS NULL) OR (trait_name15 IS NOT NULL AND trait_units15 IS NOT NULL))
	, UNIQUE(saved_evaluation_id_contactid, saved_evaluation_id_companyid, evaluation_name)
);

CREATE TABLE "scrapie_flock_number_table" 
	("id_scrapieflocknumberid" TEXT PRIMARY KEY
	, "scrapie_flockid" TEXT NOT NULL UNIQUE
	, "scrapie_flock_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
		);

CREATE TABLE "scrapie_flock_owner_table" 
	("id_scrapieflockownerid" TEXT PRIMARY KEY
	, "owner_id_contactid" TEXT
	, "owner_id_companyid" TEXT
	, "owner_scrapie_flock_note" TEXT -- Used for underage owners who use their parents scrapie flock ID.
	, "id_scrapieflocknumberid" TEXT NOT NULL
	, "start_scrapie_flock_use" TEXT NOT NULL CHECK (start_scrapie_flock_use IS DATE (start_scrapie_flock_use))
	, "end_scrapie_flock_use" TEXT CHECK (end_scrapie_flock_use IS DATE (end_scrapie_flock_use))
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (owner_id_contactid) REFERENCES contact_table (id_contactid)
	, FOREIGN KEY (owner_id_companyid) REFERENCES company_table (id_companyid)
	, CHECK ((owner_id_contactid IS NULL AND owner_id_companyid IS NOT NULL) OR (owner_id_contactid IS NOT NULL AND owner_id_companyid IS NULL))
	);

CREATE TABLE "semen_extender_table" (
	"id_semenextenderid" TEXT PRIMARY KEY
	, "semen_extender_name" TEXT NOT NULL UNIQUE
	, "semen_extender_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	);
	
CREATE TABLE "service_type_table" 
	("id_servicetypeid" TEXT PRIMARY KEY
	, "service_type" TEXT NOT NULL UNIQUE
	, "service_abbrev" TEXT NOT NULL UNIQUE
	, "service_type_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	);
	
CREATE TABLE "sex_table" 
	("id_sexid" TEXT PRIMARY KEY
	, "sex_name" TEXT NOT NULL 
	, "sex_abbrev" TEXT NOT NULL
	, "sex_standard" TEXT NOT NULL
	, "sex_abbrev_standard" TEXT NOT NULL
	, "sex_display_order" INTEGER NOT NULL
	, "id_speciesid" TEXT NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (id_speciesid) REFERENCES species_table (id_speciesid)
	);
	
CREATE TABLE "sheep_ebv_nsip_lambplan_cross_reference_table" 
	("id_sheepebvnsiplambplancrossreferenceid" TEXT PRIMARY KEY
	, "animaltrakker_table_name" TEXT NOT NULL
	, "animaltrakker_field_name" TEXT NOT NULL
	, "lambplan_field_name" TEXT NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	);
	
CREATE TABLE "sheep_fleece_weight_adjustment_table" 
	("id_sheepfleeceweightadjustmentid" TEXT PRIMARY KEY
	, "adjustment_name" TEXT NOT NULL UNIQUE
	, "ewe_age_2yr" REAL NOT NULL CHECK(0.0 < ewe_age_2yr)
	, "ewe_age_3yr" REAL NOT NULL CHECK(0.0 < ewe_age_3yr)
	, "ewe_age_4_5yr" REAL NOT NULL CHECK(0.0 < ewe_age_4_5yr)
	, "ewe_age_6_7yr" REAL NOT NULL CHECK(0.0 < ewe_age_6_7yr)
	, "ewe_age_8yr_up" REAL NOT NULL CHECK(0.0 < ewe_age_8yr_up)
	, "source_reference" TEXT NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	);
	
CREATE TABLE "sheep_lambs_born_adjustment_table" 
	("id_sheeplambsbornadjustmentid" TEXT PRIMARY KEY
	, "adjustment_name" TEXT NOT NULL UNIQUE
	, "ewe_age_1yr" REAL NOT NULL CHECK(0.0 < ewe_age_1yr)
	, "ewe_age_2yr" REAL NOT NULL CHECK(0.0 < ewe_age_2yr)
	, "ewe_age_3yr" REAL NOT NULL CHECK(0.0 < ewe_age_3yr)
	, "ewe_age_4yr" REAL NOT NULL CHECK(0.0 < ewe_age_4yr)
	, "ewe_age_5yr" REAL NOT NULL CHECK(0.0 < ewe_age_5yr)
	, "ewe_age_6yr" REAL NOT NULL CHECK(0.0 < ewe_age_6yr)
	, "ewe_age_7yr" REAL NOT NULL CHECK(0.0 < ewe_age_7yr)
	, "ewe_age_8yr" REAL NOT NULL CHECK(0.0 < ewe_age_8yr)
	, "ewe_age_9yr_up" REAL NOT NULL CHECK(0.0 < ewe_age_9yr_up)
	, "source_reference" TEXT NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	);
	
CREATE TABLE "sheep_nsip_ebv_table" 
	("id_sheepnsipebvid" TEXT PRIMARY KEY
	, "id_animalid" TEXT NOT NULL
	, "ebv_date" TEXT NOT NULL CHECK (ebv_date IS DATE (ebv_date))
	, "usa_maternal_index" REAL
	, "maternal_dollar_index" REAL
	, "maternal_dollar_acc" REAL
	, "ebv_birth_weight" REAL
	, "ebv_birth_weight_acc" REAL
	, "ebv_wean_weight" REAL
	, "ebv_wean_weight_acc" REAL
	, "ebv_maternal_birth_weight" REAL
	, "ebv_maternal_birth_weight_acc" REAL
	, "ebv_maternal_wean_weight" REAL
	, "ebv_maternal_wean_weight_acc" REAL
	, "ebv_post_wean_weight" REAL
	, "ebv_post_wean_weight_acc" REAL
	, "ebv_yearling_weight" REAL
	, "ebv_yearling_weight_acc" REAL
	, "ebv_hogget_weight" REAL
	, "ebv_hogget_weight_acc" REAL
	, "ebv_adult_weight" REAL 
	, "ebv_adult_weight_acc" REAL
	, "ebv_wean_fat" REAL
	, "ebv_wean_fat_acc" REAL 
	, "ebv_post_wean_fat" REAL
	, "ebv_post_wean_fat_acc" REAL
	, "ebv_yearling_fat" REAL
	, "ebv_yearling_fat_acc" REAL
	, "ebv_hogget_fat" REAL
	, "ebv_hogget_fat_acc" REAL
	, "ebv_wean_emd" REAL
	, "ebv_wean_emd_acc" REAL
	, "ebv_post_wean_emd" REAL
	, "ebv_post_wean_emd_acc" REAL
	, "ebv_yearling_emd" REAL
	, "ebv_yearling_emd_acc" REAL
	, "ebv_hogget_emd" REAL
	, "ebv_hogget_emd_acc" REAL
	, "ebv_wean_fec" REAL
	, "ebv_wean_fec_acc" REAL
	, "ebv_post_wean_fec" REAL
	, "ebv_post_wean_fec_acc" REAL
	, "ebv_yearling_fec" REAL
	, "ebv_yearling_fec_acc" REAL
	, "ebv_hogget_fec" REAL
	, "ebv_hogget_fec_acc" REAL
	, "ebv_post_wean_scrotal" REAL
	, "ebv_post_wean_scrotal_acc" REAL
	, "ebv_yearling_scrotal" REAL
	, "ebv_yearling_scrotal_acc" REAL
	, "ebv_hogget_scrotal" REAL
	, "ebv_hogget_scrotal_acc" REAL
	, "ebv_number_lambs_born" REAL
	, "ebv_number_lambs_born_acc" REAL
	, "ebv_number_lambs_weaned" REAL
	, "ebv_number_lambs_weaned_acc" REAL
	, "ebv_yearling_fleece_diameter" REAL
	, "ebv_yearling_fleece_diameter_acc" REAL
	, "ebv_hogget_fleece_diameter" REAL
	, "ebv_hogget_fleece_diameter_acc" REAL
	, "ebv_adult_fleece_diameter" REAL
	, "ebv_adult_fleece_diameter_acc" REAL
	, "ebv_yearling_greasy_fleece_weight" REAL
	, "ebv_yearling_greasy_fleece_weight_acc" REAL
	, "ebv_hogget_greasy_fleece_weight" REAL
	, "ebv_hogget_greasy_fleece_weight_acc" REAL
	, "ebv_adult_greasy_fleece_weight" REAL
	, "ebv_adult_greasy_fleece_weight_acc" REAL
	, "ebv_yearling_clean_fleece_weight" REAL
	, "ebv_yearling_clean_fleece_weight_acc" REAL
	, "ebv_hogget_clean_fleece_weight" REAL
	, "ebv_hogget_clean_fleece_weight_acc" REAL
	, "ebv_adult_clean_fleece_weight" REAL
	, "ebv_adult_clean_fleece_weight_acc" REAL
	, "ebv_yearling_fleece_yield" REAL
	, "ebv_yearling_fleece_yield_acc" REAL
	, "ebv_hogget_fleece_yield" REAL
	, "ebv_hogget_fleece_yield_acc" REAL
	, "ebv_adult_fleece_yield" REAL
	, "ebv_adult_fleece_yield_acc" REAL
	, "ebv_yearling_fiber_diameter_variation" REAL
	, "ebv_yearling_fiber_diameter_variation_acc" REAL
	, "ebv_hogget_fiber_diameter_variation" REAL
	, "ebv_hogget_fiber_diameter_variation_acc" REAL
	, "ebv_adult_fiber_diameter_variation" REAL
	, "ebv_adult_fiber_diameter_variation_acc" REAL
	, "ebv_yearling_staple_strength" REAL
	, "ebv_yearling_staple_strength_acc" REAL
	, "ebv_hogget_staple_strength" REAL
	, "ebv_hogget_staple_strength_acc" REAL
	, "ebv_adult_staple_strength" REAL
	, "ebv_adult_staple_strength_acc" REAL
	, "ebv_yearling_staple_length" REAL
	, "ebv_yearling_staple_length_acc" REAL
	, "ebv_hogget_staple_length" REAL
	, "ebv_hogget_staple_length_acc" REAL
	, "ebv_adult_staple_length" REAL
	, "ebv_adult_staple_length_acc" REAL
	, "ebv_yearling_fleece_curvature" REAL
	, "ebv_yearling_fleece_curvature_acc" REAL
	, "ebv_hogget_fleece_curvature" REAL
	, "ebv_hogget_fleece_curvature_acc" REAL
	, "ebv_adult_fleece_curvature" REAL
	, "ebv_adult_fleece_curvature_acc" REAL
	, "ebv_lambease_direct" REAL
	, "ebv_lambease_direct_acc" REAL
	, "ebv_lambease_daughter" REAL
	, "ebv_lambease_daughter_acc" REAL
	, "ebv_gestation_length" REAL
	, "ebv_gestation_length_acc" REAL
	, "ebv_gestation_length_daughter" REAL
	, "ebv_gestation_length_daughter_acc" REAL
	, "self_replacing_carcass_index" REAL
	, "self_replacing_carcass_acc" REAL
	, "self_replacing_carcass_no_repro_index" REAL
	, "self_replacing_carcass_no_repro_acc" REAL
	, "carcass_plus_index" REAL
	, "carcass_plus_acc" REAL
	, "lamb_2020_index" REAL
	, "lamb_2020_acc" REAL
	, "maternal_dollar_no_repro_index" REAL
	, "maternal_dollar_no_repro_acc" REAL
	, "dual_purpose_dollar_index" REAL
	, "dual_purpose_dollar_acc" REAL
	, "dual_purpose_dollar_no_repro_index" REAL
	, "dual_purpose_dollar_no_repro_acc" REAL
	, "which_run" TEXT NOT NULL
	, "ebv_yearling_number_lambs_born" REAL
	, "ebv_yearling_number_lambs_born_acc" REAL
	, "ebv_yearling_number_lambs_weaned" REAL
	, "ebv_yearling_number_lambs_weaned_acc" REAL
	, "border_dollar_index" REAL
	, "border_dollar_acc" REAL
	, "spare_index" REAL
	, "spare_index_acc" REAL
	, "coopworth_dollar_index" REAL
	, "coopworth_dollar_acc" REAL
	, "spare_2_index" REAL
	, "spare_2_index_acc" REAL
	, "export_index" REAL
	, "trade_index" REAL
	, "merino_dp_index" REAL
	, "merino_dp_acc" REAL
	, "merino_dp_plus_index" REAL
	, "merino_dp_plus_acc" REAL
	, "fine_medium_index" REAL
	, "fine_medium_acc" REAL
	, "fine_medium_plus_index" REAL
	, "fine_medium_plus_acc" REAL
	, "samm_index" REAL
	, "samm_acc" REAL
	, "dohne_no_repro_index" REAL
	, "dohne_no_repro_acc" REAL
	, "superfine_index" REAL
	, "superfine_acc" REAL
	, "superfine_plus_index" REAL
	, "superfine_plus_acc" REAL
	, "maternal_greasy_fleece_weight" REAL
	, "maternal_greasy_fleece_weight_acc" REAL
	, "maternal_clean_fleece_weight" REAL
	, "maternal_clean_fleece_weight_acc" REAL
	, "early_breech_wrinkle" REAL
	, "early_breech_wrinkle_acc" REAL
	, "late_breech_wrinkle" REAL
	, "late_breech_wrinkle_acc" REAL
	, "early_body_wrinkle" REAL
	, "early_body_wrinkle_acc" REAL
	, "late_body_wrinkle" REAL
	, "late_body_wrinkle_acc" REAL
	, "late_dag" REAL
	, "late_dag_acc" REAL
	, "id_ebvcalculationmethodid" TEXT NOT NULL
	, "intramuscular_fat" REAL
	, "intramuscular_fat_acc" REAL
	, "carcass_shear_force" REAL
	, "carcass_shear_force_acc" REAL
	, "dressing_percentage" REAL
	, "dressing_percentage_acc" REAL
	, "lean_meat_yield" REAL
	, "lean_meat_yield_acc" REAL
	, "hot_carcass_weight" REAL
	, "hot_carcass_weight_acc" REAL
	, "carcass_fat" REAL
	, "carcass_fat_acc" REAL
	, "carcass_eye_muscle_depth" REAL
	, "carcass_eye_muscle_depth_acc" REAL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (id_animalid) REFERENCES animal_table(id_animalid)
	, FOREIGN KEY (id_ebvcalculationmethodid) REFERENCES ebv_calculation_method_table(id_ebvcalculationmethodid)
	);
	
CREATE TABLE "sheep_weaning_adjustment_table" 
	("id_sheepweaningadjustmentid" TEXT PRIMARY KEY
	, "adjustment_name" TEXT NOT NULL UNIQUE
	, "ewe_age_1yr" REAL NOT NULL CHECK(0.0 < ewe_age_1yr)
	, "ewe_age_2yr" REAL NOT NULL CHECK(0.0 < ewe_age_2yr)
	, "ewe_age_3_6yr" REAL NOT NULL CHECK(0.0 < ewe_age_3_6yr)
	, "ewe_age_over_6yr" REAL NOT NULL CHECK(0.0 < ewe_age_over_6yr)
	, "lamb_sex_ram" REAL NOT NULL CHECK(0.0 < lamb_sex_ram)
	, "lamb_sex_ewe" REAL NOT NULL CHECK(0.0 < lamb_sex_ewe)
	, "lamb_sex_wether" REAL NOT NULL CHECK(0.0 < lamb_sex_wether)
	, "birth_and_rear_11" REAL NOT NULL CHECK(0.0 < birth_and_rear_11)
	, "birth_and_rear_12" REAL NOT NULL CHECK(0.0 < birth_and_rear_12)
	, "birth_and_rear_21" REAL NOT NULL CHECK(0.0 < birth_and_rear_21)
	, "birth_and_rear_22" REAL NOT NULL CHECK(0.0 < birth_and_rear_22)
	, "birth_and_rear_31" REAL NOT NULL CHECK(0.0 < birth_and_rear_31)
	, "birth_and_rear_32" REAL NOT NULL CHECK(0.0 < birth_and_rear_32)
	, "birth_and_rear_33" REAL NOT NULL CHECK(0.0 < birth_and_rear_33)
	, "source_reference" TEXT NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, UNIQUE (adjustment_name, source_reference)
	);
	
CREATE TABLE "species_table" 
	("id_speciesid" TEXT PRIMARY KEY
	, "species_common_name" TEXT NOT NULL
	, "species_generic_name" TEXT NOT NULL
	, "species_scientific_family" TEXT NOT NULL
	, "species_scientific_sub_family" TEXT
	, "species_scientific_name" TEXT NOT NULL
	, "early_male_breeding_age_days" INTEGER NOT NULL CHECK(0 < early_male_breeding_age_days)
	, "early_female_breeding_age_days" INTEGER NOT NULL CHECK(0 < early_female_breeding_age_days)
	, "early_gestation_length_days" INTEGER NOT NULL CHECK(0 < early_gestation_length_days)
	, "late_gestation_length_days" INTEGER NOT NULL CHECK(0 < late_gestation_length_days)
	, "typical_gestation_length_days" INTEGER NOT NULL CHECK(0 < typical_gestation_length_days)
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, CHECK(early_gestation_length_days < late_gestation_length_days)
	, CHECK(early_gestation_length_days <= typical_gestation_length_days AND typical_gestation_length_days <= late_gestation_length_days)
	);	
	
CREATE TABLE "state_table" 
	("id_stateid" TEXT PRIMARY KEY
	, "state_name" TEXT NOT NULL
	, "state_abbrev" TEXT NOT NULL
	, "id_countryid" TEXT NOT NULL
	, "state_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (id_countryid) REFERENCES country_table (id_countryid)
	, UNIQUE(id_countryid, state_name)
	, UNIQUE(id_countryid, state_abbrev)
	);
	
CREATE TABLE "tissue_sample_container_type_table"
	( "id_tissuesamplecontainertypeid" TEXT PRIMARY KEY
	, "tissue_sample_container_name" TEXT NOT NULL UNIQUE
	, "tissue_sample_container_abbrev" TEXT NOT NULL UNIQUE
	, "tissue_sample_container_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	);
	
CREATE TABLE "tissue_sample_type_table"
	( "id_tissuesampletypeid" TEXT PRIMARY KEY
	, "tissue_sample_type_name" TEXT NOT NULL UNIQUE
	, "tissue_sample_type_abbrev" TEXT NOT NULL UNIQUE
	, "tissue_sample_type_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	);
	
CREATE TABLE "tissue_test_table"
	( "id_tissuetestid" TEXT PRIMARY KEY
	, "tissue_test_name" TEXT NOT NULL UNIQUE
	, "tissue_test_abbrev" TEXT NOT NULL UNIQUE
	, "tissue_test_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	);
	
CREATE TABLE "transfer_reason_table" 
	("id_transferreasonid" TEXT PRIMARY KEY
	, "transfer_reason" TEXT NOT NULL
	, "id_registry_id_companyid" TEXT NOT NULL
	, "transfer_reason_display_order" INTEGER NOT NULL 
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (id_registry_id_companyid) REFERENCES company_table (id_companyid)
	, UNIQUE(id_registry_id_companyid, transfer_reason)
	);
	
CREATE TABLE "units_table" 
	("id_unitsid" TEXT PRIMARY KEY
	, "units_name" TEXT NOT NULL
	, "units_abbrev" TEXT NOT NULL
	, "id_unitstypeid" TEXT NOT NULL
	, "units_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CHECK(created IS DATETIME(created))
	, "modified" TEXT NOT NULL CHECK(modified IS DATETIME(modified))
	, FOREIGN KEY (id_unitstypeid) REFERENCES units_type_table (id_unitstypeid)
	);
	
CREATE TABLE "units_type_table" 
	("id_unitstypeid" TEXT PRIMARY KEY
	, "unit_type_name" TEXT NOT NULL UNIQUE
	, "units_type_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	);

-- Insert Statements to fill the seed database with required data. 

INSERT INTO alert_type_table (id_alerttypeid, alert_type_name, alert_type_definition, created, modified) VALUES ('04dd0220-4f12-4000-adb0-369fd8e9f8e9', 'User Defined', 'Put definition here', '2024-10-29 13:02:40', '2024-10-29 13:02:40');
INSERT INTO alert_type_table (id_alerttypeid, alert_type_name, alert_type_definition, created, modified) VALUES ('4694d5ee-89c4-47e2-b3c0-3d1b93cf3fb3', 'Drug Withdrawal', '{
  "$schema": "https://json-schema.org/draft/2020-12/schema",
  "title": "DrugWithdrawal",
  "type": "object",
  "properties": {
    "type": {
      "type": "string",
      "enum": ["meat","milk"]
    },
    "drugId": {
      "type": "integer",
      "description": "ID of the drug that was applied."
    },
    "drugName": {
      "type": "string",
      "description": "Name of the drug that was applied."
    },
    "drugLot": {
      "type": "string",
      "description": "The lot from which the drug that was applied was taken."
    },
    "withdrawalUnitsId": {
      "type": "integer",
      "description": "ID of the temporal units of the withdrawal period."
    },
    "withdrawalDate": {
      "type": "string",
      "description": "The date on which the withdrawal period ends in yyyy-MM-dd format."
    }
  }
}', '2024-10-29 13:02:40', '2024-10-29 13:02:40');
INSERT INTO alert_type_table (id_alerttypeid, alert_type_name, alert_type_definition, created, modified) VALUES ('a73fe149-d9a9-42a5-91b8-2e35e31d8bfd', 'Evaluation', '{
  "$schema": "https://json-schema.org/draft/2020-12/schema",
  "title": "EvaluationSummary",
  "type": "object",
  "properties": {
    "animalEvaluationId": {
      "type": "integer",
      "description": "ID of the results of an evaluation performed on an animal."
    },
    "evaluationId": {
      "type": "integer",
      "description": "ID of the evaluation that was performed on the animal."
    },
    "evaluationName": {
      "type": "string",
      "description": "Name of the evaluation that was performed on the animal."
    },
    "evaluationTraits": {
      "type": "array",
      "items": {
        "type": "object",
        "properties": {
          "id": {
            "type": "integer",
            "description": "ID of the evaluation trait."
          },
          "typeId": {
            "type": "integer",
            "description": "ID of the type of evaluation trait."
          },
          "name": {
            "type": "string",
            "description": "Name of the evaluation trait."
          },
          "value": {
            "type": "string",
            "description": "Value captured for the evaluation trait, including units if applicable."
          }
        }
      }
    }
  }
}
', '2024-10-29 13:02:40', '2024-10-29 13:02:40');

INSERT INTO animal_breed_table (id_animalbreedid, id_animalid, id_breedid, breed_percentage, created, modified) VALUES ('0d326d9f-68e3-41a9-a67f-423a5d1cc5df', '1a97246f-9539-423e-9a63-8cfefa2cbf14', 'd85a6e2f-7058-490b-a0b8-a5813239559f', '100', '2024-05-14 10:09:13', '2024-05-14 10:09:13');
INSERT INTO animal_breed_table (id_animalbreedid, id_animalid, id_breedid, breed_percentage, created, modified) VALUES ('df07d553-fb4d-43b8-8b4b-c76b06150b40', 'bc63874d-e98a-4d19-8411-2282a9db42cd', 'd85a6e2f-7058-490b-a0b8-a5813239559f', '100', '2024-05-14 10:09:13', '2024-05-14 10:09:13');
INSERT INTO animal_breed_table (id_animalbreedid, id_animalid, id_breedid, breed_percentage, created, modified) VALUES ('54e15727-a9e8-4fc6-b933-96fa9a5d9c4b', 'a1541ba6-34da-46f3-9d8c-e5370fb9fbcb', '7db2fe6a-eb9f-4341-b3ff-87d011498423', '100', '2024-05-14 10:09:13', '2024-05-14 10:09:13');
INSERT INTO animal_breed_table (id_animalbreedid, id_animalid, id_breedid, breed_percentage, created, modified) VALUES ('a1fa31e2-a501-49ce-97d9-f9eda80f7544', '55bdcb61-bec1-43a2-8f9c-3161614043b3', '7db2fe6a-eb9f-4341-b3ff-87d011498423', '100', '2024-05-14 10:09:13', '2024-05-14 10:09:13');
INSERT INTO animal_breed_table (id_animalbreedid, id_animalid, id_breedid, breed_percentage, created, modified) VALUES ('f2133ce4-0bb6-4619-bdc1-1d1e67e91570', 'b201b137-3c68-4d3e-a6da-82d3d6b5bd1d', '1e853030-d65e-42de-b7f2-5c281571be50', '100', '2024-05-14 10:09:13', '2024-05-14 10:09:13');
INSERT INTO animal_breed_table (id_animalbreedid, id_animalid, id_breedid, breed_percentage, created, modified) VALUES ('798a4d3f-cfab-4dd8-b96c-254ee9c61051', 'f2be46bd-4d0d-46c3-8207-91fdaa3030f5', '1e853030-d65e-42de-b7f2-5c281571be50', '100', '2024-05-14 10:09:13', '2024-05-14 10:09:13');
INSERT INTO animal_breed_table (id_animalbreedid, id_animalid, id_breedid, breed_percentage, created, modified) VALUES ('3b35d4c6-4603-46ff-923a-3708fc0e64d6', '1ae1135a-1faa-4a6e-bcf5-fa17cbffb9a0', '00174388-98d3-45cb-8f92-89097756828b', '100', '2024-05-14 10:09:13', '2024-05-14 10:09:13');
INSERT INTO animal_breed_table (id_animalbreedid, id_animalid, id_breedid, breed_percentage, created, modified) VALUES ('84c50c5b-9865-4c9a-aea6-2aa8703169d4', '4f24e784-bc54-42ea-8fc2-af1cbd8b179a', '00174388-98d3-45cb-8f92-89097756828b', '100', '2024-05-14 10:09:13', '2024-05-14 10:09:13');
INSERT INTO animal_breed_table (id_animalbreedid, id_animalid, id_breedid, breed_percentage, created, modified) VALUES ('f85f6dff-f62a-477b-86b6-62680811cd2f', 'a2287ebc-8289-4d23-8065-20f7a82609ec', '97687be8-5041-4280-9211-7c9063c82488', '100', '2024-05-14 10:09:13', '2024-05-14 10:09:13');
INSERT INTO animal_breed_table (id_animalbreedid, id_animalid, id_breedid, breed_percentage, created, modified) VALUES ('f437917b-38ed-44ef-96b4-76ee6b53a2cc', '49c8e135-0424-483e-9f62-9ce65b9b80ed', '97687be8-5041-4280-9211-7c9063c82488', '100', '2024-05-14 10:09:13', '2024-05-14 10:09:13');
INSERT INTO animal_breed_table (id_animalbreedid, id_animalid, id_breedid, breed_percentage, created, modified) VALUES ('36118fa6-fa6f-4345-a7f7-812e65eea435', '78d28f7d-a22e-46fc-bba3-c96043d250c5', '01423d53-501b-4822-b910-a1dc44787c34', '100', '2024-05-14 10:09:13', '2024-05-14 10:09:13');
INSERT INTO animal_breed_table (id_animalbreedid, id_animalid, id_breedid, breed_percentage, created, modified) VALUES ('d9e4c6fe-3636-4d7f-b976-6cbdeb2b4feb', '87923aac-7259-435c-8e96-c8dced8483b7', '01423d53-501b-4822-b910-a1dc44787c34', '100', '2024-05-14 10:09:13', '2024-05-14 10:09:13');



INSERT INTO animal_table (id_animalid, animal_name, id_sexid, sex_change_date, birth_date, birth_time, id_birthtypeid, birth_weight, birth_weight_id_unitsid, birth_order, rear_type, weaned_date, death_date, id_deathreasonid, sire_id, dam_id, foster_dam_id, surrogate_dam_id, hand_reared, id_managementgroupid, created, modified) VALUES ('1a97246f-9539-423e-9a63-8cfefa2cbf14', 'Unknown-Sheep Ram', '23c415a7-b60f-4231-8cfc-c205a79faef3', '', '', '', 'ba5e9edd-e24a-482a-b629-b496ba1789d7', '', '', '', '', '', '', '', '', '', '', '', '0', '', '2024-03-23 13:01:54', '2024-03-23 13:01:54');
INSERT INTO animal_table (id_animalid, animal_name, id_sexid, sex_change_date, birth_date, birth_time, id_birthtypeid, birth_weight, birth_weight_id_unitsid, birth_order, rear_type, weaned_date, death_date, id_deathreasonid, sire_id, dam_id, foster_dam_id, surrogate_dam_id, hand_reared, id_managementgroupid, created, modified) VALUES ('bc63874d-e98a-4d19-8411-2282a9db42cd', 'Unknown-Sheep Ewe', 'ef27e059-b9db-4fe5-8017-8b1e10acf59f', '', '', '', 'ba5e9edd-e24a-482a-b629-b496ba1789d7', '', '', '', '', '', '', '', '', '', '', '', '0', '', '2024-03-23 13:01:54', '2024-03-23 13:01:54');
INSERT INTO animal_table (id_animalid, animal_name, id_sexid, sex_change_date, birth_date, birth_time, id_birthtypeid, birth_weight, birth_weight_id_unitsid, birth_order, rear_type, weaned_date, death_date, id_deathreasonid, sire_id, dam_id, foster_dam_id, surrogate_dam_id, hand_reared, id_managementgroupid, created, modified) VALUES ('a1541ba6-34da-46f3-9d8c-e5370fb9fbcb', 'Unknown-Goat Buck', '125d0f5e-05bf-4b91-b5f2-d0bb2ea4b32e', '', '', '', 'ba5e9edd-e24a-482a-b629-b496ba1789d7', '', '', '', '', '', '', '', '', '', '', '', '0', '', '2024-05-14 10:09:13', '2024-05-14 10:09:13');
INSERT INTO animal_table (id_animalid, animal_name, id_sexid, sex_change_date, birth_date, birth_time, id_birthtypeid, birth_weight, birth_weight_id_unitsid, birth_order, rear_type, weaned_date, death_date, id_deathreasonid, sire_id, dam_id, foster_dam_id, surrogate_dam_id, hand_reared, id_managementgroupid, created, modified) VALUES ('55bdcb61-bec1-43a2-8f9c-3161614043b3', 'Unknown-Goat Doe', '9a725f0a-2979-4063-9602-136a49fec454', '', '', '', 'ba5e9edd-e24a-482a-b629-b496ba1789d7', '', '', '', '', '', '', '', '', '', '', '', '0', '', '2024-05-14 10:09:13', '2024-05-14 10:09:13');
INSERT INTO animal_table (id_animalid, animal_name, id_sexid, sex_change_date, birth_date, birth_time, id_birthtypeid, birth_weight, birth_weight_id_unitsid, birth_order, rear_type, weaned_date, death_date, id_deathreasonid, sire_id, dam_id, foster_dam_id, surrogate_dam_id, hand_reared, id_managementgroupid, created, modified) VALUES ('b201b137-3c68-4d3e-a6da-82d3d6b5bd1d', 'Unknown-Cattle Bull', '9363482e-341c-453c-977b-a4f2898fbaf1', '', '', '', 'ba5e9edd-e24a-482a-b629-b496ba1789d7', '', '', '', '', '', '', '', '', '', '', '', '0', '', '2024-05-14 10:09:13', '2024-05-14 10:09:13');
INSERT INTO animal_table (id_animalid, animal_name, id_sexid, sex_change_date, birth_date, birth_time, id_birthtypeid, birth_weight, birth_weight_id_unitsid, birth_order, rear_type, weaned_date, death_date, id_deathreasonid, sire_id, dam_id, foster_dam_id, surrogate_dam_id, hand_reared, id_managementgroupid, created, modified) VALUES ('f2be46bd-4d0d-46c3-8207-91fdaa3030f5', 'Unknown-Cattle Cow', 'd89896da-5f58-4e3f-a8ce-23e5a104508b', '', '', '', 'ba5e9edd-e24a-482a-b629-b496ba1789d7', '', '', '', '', '', '', '', '', '', '', '', '0', '', '2024-05-14 10:09:13', '2024-05-14 10:09:13');
INSERT INTO animal_table (id_animalid, animal_name, id_sexid, sex_change_date, birth_date, birth_time, id_birthtypeid, birth_weight, birth_weight_id_unitsid, birth_order, rear_type, weaned_date, death_date, id_deathreasonid, sire_id, dam_id, foster_dam_id, surrogate_dam_id, hand_reared, id_managementgroupid, created, modified) VALUES ('1ae1135a-1faa-4a6e-bcf5-fa17cbffb9a0', 'Unknown-Horse Stallion', 'f8482618-57e7-4dc2-beac-a1974338713f', '', '', '', 'ba5e9edd-e24a-482a-b629-b496ba1789d7', '', '', '', '', '', '', '', '', '', '', '', '0', '', '2024-05-14 10:09:13', '2024-05-14 10:09:13');
INSERT INTO animal_table (id_animalid, animal_name, id_sexid, sex_change_date, birth_date, birth_time, id_birthtypeid, birth_weight, birth_weight_id_unitsid, birth_order, rear_type, weaned_date, death_date, id_deathreasonid, sire_id, dam_id, foster_dam_id, surrogate_dam_id, hand_reared, id_managementgroupid, created, modified) VALUES ('4f24e784-bc54-42ea-8fc2-af1cbd8b179a', 'Unknown-Horse Mare', '3a53ad48-05bd-4e99-8261-70e412772000', '', '', '', 'ba5e9edd-e24a-482a-b629-b496ba1789d7', '', '', '', '', '', '', '', '', '', '', '', '0', '', '2024-05-14 10:09:13', '2024-05-14 10:09:13');
INSERT INTO animal_table (id_animalid, animal_name, id_sexid, sex_change_date, birth_date, birth_time, id_birthtypeid, birth_weight, birth_weight_id_unitsid, birth_order, rear_type, weaned_date, death_date, id_deathreasonid, sire_id, dam_id, foster_dam_id, surrogate_dam_id, hand_reared, id_managementgroupid, created, modified) VALUES ('a2287ebc-8289-4d23-8065-20f7a82609ec', 'Unknown-Donkey Jack', 'f7d2d691-e880-4907-bdcb-033f9fa55a3f', '', '', '', 'ba5e9edd-e24a-482a-b629-b496ba1789d7', '', '', '', '', '', '', '', '', '', '', '', '0', '', '2024-05-14 10:09:13', '2024-05-14 10:09:13');
INSERT INTO animal_table (id_animalid, animal_name, id_sexid, sex_change_date, birth_date, birth_time, id_birthtypeid, birth_weight, birth_weight_id_unitsid, birth_order, rear_type, weaned_date, death_date, id_deathreasonid, sire_id, dam_id, foster_dam_id, surrogate_dam_id, hand_reared, id_managementgroupid, created, modified) VALUES ('49c8e135-0424-483e-9f62-9ce65b9b80ed', 'Unknown-Donkey Jenny', 'eb885c80-59ea-4656-aa2d-9a7c27de7a75', '', '', '', 'ba5e9edd-e24a-482a-b629-b496ba1789d7', '', '', '', '', '', '', '', '', '', '', '', '0', '', '2024-05-14 10:09:13', '2024-05-14 10:09:13');
INSERT INTO animal_table (id_animalid, animal_name, id_sexid, sex_change_date, birth_date, birth_time, id_birthtypeid, birth_weight, birth_weight_id_unitsid, birth_order, rear_type, weaned_date, death_date, id_deathreasonid, sire_id, dam_id, foster_dam_id, surrogate_dam_id, hand_reared, id_managementgroupid, created, modified) VALUES ('78d28f7d-a22e-46fc-bba3-c96043d250c5', 'Unknown-Pig Boar', '8ff2b1e9-82a4-4a5d-b005-2e2ea406e22d', '', '', '', 'ba5e9edd-e24a-482a-b629-b496ba1789d7', '', '', '', '', '', '', '', '', '', '', '', '0', '', '2024-05-14 10:09:13', '2024-05-14 10:09:13');
INSERT INTO animal_table (id_animalid, animal_name, id_sexid, sex_change_date, birth_date, birth_time, id_birthtypeid, birth_weight, birth_weight_id_unitsid, birth_order, rear_type, weaned_date, death_date, id_deathreasonid, sire_id, dam_id, foster_dam_id, surrogate_dam_id, hand_reared, id_managementgroupid, created, modified) VALUES ('87923aac-7259-435c-8e96-c8dced8483b7', 'Unknown-Pig Sow', '24f10675-75e5-45da-83c9-37b72656c67a', '', '', '', 'ba5e9edd-e24a-482a-b629-b496ba1789d7', '', '', '', '', '', '', '', '', '', '', '', '0', '', '2024-05-14 10:09:13', '2024-05-14 10:09:13');

INSERT INTO animaltrakker_default_settings_table (id_animaltrakkerdefaultsettingsid, default_settings_name, owner_id_contactid, owner_id_companyid, owner_id_premiseid, breeder_id_contactid, breeder_id_companyid, breeder_id_premiseid, vet_id_contactid, vet_id_premiseid, lab_id_companyid, lab_id_premiseid, id_registry_id_companyid, registry_id_premiseid, id_stateid, id_countyid, id_flockprefixid, id_speciesid, id_breedid, id_sexid, id_idtypeid_primary, id_idtypeid_secondary, id_idtypeid_tertiary, id_eid_tag_male_color_female_color_same, eid_tag_color_male, eid_tag_color_female, eid_tag_location, id_farm_tag_male_color_female_color_same, farm_tag_based_on_eid_tag, farm_tag_number_digits_from_eid, farm_tag_color_male, farm_tag_color_female, farm_tag_location, id_fed_tag_male_color_female_color_same, fed_tag_color_male, fed_tag_color_female, fed_tag_location, id_nues_tag_male_color_female_color_same, nues_tag_color_male, nues_tag_color_female, nues_tag_location, id_trich_tag_male_color_female_color_same, trich_tag_color_male, trich_tag_color_female, trich_tag_location, trich_tag_auto_increment, trich_tag_next_tag_number, id_bangs_tag_male_color_female_color_same, bangs_tag_color_male, bangs_tag_color_female, bangs_tag_location, id_sale_order_tag_male_color_female_color_same, sale_order_tag_color_male, sale_order_tag_color_female, sale_order_tag_location, use_paint_marks, paint_mark_color, paint_mark_location, tattoo_color, tattoo_location, freeze_brand_location, id_idremovereasonid, id_tissuesampletypeid, id_tissuetestid, id_tissuesamplecontainertypeid, birth_type, rear_type, minimum_birth_weight, maximum_birth_weight, birth_weight_id_unitsid, weight_id_unitsid, sale_price_id_unitsid, death_reason_id_contactid, death_reason_id_companyid, id_deathreasonid, transfer_reason_id_contactid, transfer_reason_id_companyid, id_transferreasonid, created, modified) VALUES ('29753af4-2b46-49b3-854c-4644d8919db6', 'Standard Settings', '', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', '06a2f695-5c34-41d3-b20c-49386749119b', '', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', '4a04fcfe-889f-4cd9-8abe-bdd59807ad07', '7b8bfd81-3021-401a-a174-9ec109a36e2e', '4a04fcfe-889f-4cd9-8abe-bdd59807ad07', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', '4a04fcfe-889f-4cd9-8abe-bdd59807ad07', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', '4a04fcfe-889f-4cd9-8abe-bdd59807ad07', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '', '', '3ca0b500-3f96-4342-8620-bfda6e900222', '15cfc5bb-60da-43e0-93c5-a01288d3c6ae', 'ef27e059-b9db-4fe5-8017-8b1e10acf59f', '50f1c64f-e56e-420e-8150-9347fe51c0c1', '6af3845e-0abc-4afa-bcb4-4eea96f2ecc2', '', '1', '076f1e27-7867-45f8-b910-bcddda5085f5', '076f1e27-7867-45f8-b910-bcddda5085f5', '107da4a3-fec3-4ba3-97ae-898b387bfc7f', '1', '1', '5', '068afcf5-a71b-4281-9cde-698b09e23176', '068afcf5-a71b-4281-9cde-698b09e23176', '7969cccf-0c6f-49ab-ba1d-9a9b7f2012b1', '1', '5194a02a-fd87-4573-8231-493ccb129c0c', '5194a02a-fd87-4573-8231-493ccb129c0c', '7969cccf-0c6f-49ab-ba1d-9a9b7f2012b1', '0', '', '', '', '', '', '', '', '', '', '1', '068afcf5-a71b-4281-9cde-698b09e23176', '068afcf5-a71b-4281-9cde-698b09e23176', '7969cccf-0c6f-49ab-ba1d-9a9b7f2012b1', '', '', '', '', '1', '068afcf5-a71b-4281-9cde-698b09e23176', '2e4170b9-eacc-433c-bb58-897db91051cc', '', '', '', 'be98c69d-e7c5-4b0b-b2c3-d2bed29a9362', 'ae1e540e-4b62-4a15-9e9b-d1ff1bdf6675', 'c83904b7-fcbb-4437-9a16-14a78bbd61f5', 'cd94c4de-0bf6-4577-8908-00f5ed66cc47', 'f515801a-673d-4231-8a0d-297950f991d1', 'f515801a-673d-4231-8a0d-297950f991d1', '0.0', '15.0', 'fe4678ef-c2a0-470e-950b-b25088867ed6', 'fe4678ef-c2a0-470e-950b-b25088867ed6', '9b023940-1cc1-455a-996e-166700750650', '', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', '0e241a7f-35dc-4d77-96cf-e9d8fb40149f', '', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', '2d3e0aed-84c9-48e8-b11f-00fad83288c6', '2024-05-07 10:48:49', '2024-05-07 10:48:49');

INSERT INTO animaltrakker_metadata_table (id_animaltrakkermetadataid, database_version, created, modified) VALUES ('dd7ce5d0-4aa5-44cd-bfe4-97e35259430f', '6.0.0', '2024-07-23 10:15:53', '2024-09-29 07:29:35');

INSERT INTO birth_type_table (id_birthtypeid, birth_type, birth_type_abbrev, birth_type_display_order, created, modified) VALUES ('508b8ccb-2fc5-46c9-a32f-019e3923aa9a', 'Single', 'S', '1', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO birth_type_table (id_birthtypeid, birth_type, birth_type_abbrev, birth_type_display_order, created, modified) VALUES ('f515801a-673d-4231-8a0d-297950f991d1', 'Twin', 'T', '2', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO birth_type_table (id_birthtypeid, birth_type, birth_type_abbrev, birth_type_display_order, created, modified) VALUES ('9fe71b23-acd8-451b-a85f-1d0bc8c8bd25', 'Triplet', 'Tr', '3', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO birth_type_table (id_birthtypeid, birth_type, birth_type_abbrev, birth_type_display_order, created, modified) VALUES ('a9ba7a12-94ba-438c-b437-18b53f3c9f64', 'Quadruplet', '4', '4', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO birth_type_table (id_birthtypeid, birth_type, birth_type_abbrev, birth_type_display_order, created, modified) VALUES ('dad78304-1e94-491d-a5b0-f3c1f841f457', 'Quintuplet', '5', '5', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO birth_type_table (id_birthtypeid, birth_type, birth_type_abbrev, birth_type_display_order, created, modified) VALUES ('ac54075e-f641-471e-a0be-e66f60be2296', 'Sextuplet', '6', '6', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO birth_type_table (id_birthtypeid, birth_type, birth_type_abbrev, birth_type_display_order, created, modified) VALUES ('747762bd-a3ce-4812-a1ae-5b29d0acb8d9', 'Seven', '7', '7', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO birth_type_table (id_birthtypeid, birth_type, birth_type_abbrev, birth_type_display_order, created, modified) VALUES ('5b25f5eb-d4c4-4012-a172-1b051cfefd16', 'Eight', '8', '8', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO birth_type_table (id_birthtypeid, birth_type, birth_type_abbrev, birth_type_display_order, created, modified) VALUES ('de695769-7fd5-439e-a2d0-1b2ab165b3de', 'Nine', '9', '9', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO birth_type_table (id_birthtypeid, birth_type, birth_type_abbrev, birth_type_display_order, created, modified) VALUES ('a63ce9b0-04c7-423f-806f-8b1b98550eab', 'Ten', '10', '10', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO birth_type_table (id_birthtypeid, birth_type, birth_type_abbrev, birth_type_display_order, created, modified) VALUES ('5fd28229-752f-4ee6-a352-c57dcd7d7e3a', 'Eleven', '11', '11', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO birth_type_table (id_birthtypeid, birth_type, birth_type_abbrev, birth_type_display_order, created, modified) VALUES ('b6a4c9a6-cbb9-4d91-9d1f-bedc387e6a11', 'Twelve', '12', '12', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO birth_type_table (id_birthtypeid, birth_type, birth_type_abbrev, birth_type_display_order, created, modified) VALUES ('0908f257-10a5-4c86-b2bf-f5584fee6973', 'Thirteen', '13', '13', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO birth_type_table (id_birthtypeid, birth_type, birth_type_abbrev, birth_type_display_order, created, modified) VALUES ('f524b44b-4e3e-4c29-9eb8-949c981455d3', 'Fourteen', '14', '14', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO birth_type_table (id_birthtypeid, birth_type, birth_type_abbrev, birth_type_display_order, created, modified) VALUES ('88a70089-1fce-44e3-a64c-aa2b3b89c718', 'Fifteen', '15', '15', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO birth_type_table (id_birthtypeid, birth_type, birth_type_abbrev, birth_type_display_order, created, modified) VALUES ('556376b4-cd33-45d5-8d6c-78da6372b863', 'Sixteen', '16', '16', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO birth_type_table (id_birthtypeid, birth_type, birth_type_abbrev, birth_type_display_order, created, modified) VALUES ('ba5e9edd-e24a-482a-b629-b496ba1789d7', 'Unknown', 'U', '42', '2024-02-18 14:37:57', '2024-02-18 14:37:57');

INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('15cfc5bb-60da-43e0-93c5-a01288d3c6ae', 'Black Welsh Mountain', 'BW', '12', '3ca0b500-3f96-4342-8620-bfda6e900222', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('01bdcb95-b895-4836-86f5-fa42b3b695fb', 'Crossbred', 'X', '8', '3ca0b500-3f96-4342-8620-bfda6e900222', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('811e87cb-1537-46d8-ad27-6555c3be1949', 'Shetland', 'SL', '53', '3ca0b500-3f96-4342-8620-bfda6e900222', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('8e78842a-f5f7-4cfe-ac07-90647c682b9e', 'Chocolate Welsh Mountain', 'CH', '13', '3ca0b500-3f96-4342-8620-bfda6e900222', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('971464a0-b0a2-4cd1-acb2-c2e795a117b9', 'White Welsh Mountain', 'WW', '14', '3ca0b500-3f96-4342-8620-bfda6e900222', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('d85a6e2f-7058-490b-a0b8-a5813239559f', 'Unknown', 'UNK', '10', '3ca0b500-3f96-4342-8620-bfda6e900222', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('1f780c1a-b7dc-43a5-91c6-db58a97c53f5', 'Black Welsh Mountain-UK', 'BW-UK', '15', '3ca0b500-3f96-4342-8620-bfda6e900222', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('6b878f28-ce9f-4cc4-9266-dda0036fc550', 'Black Angus', 'AN', '1', '93d8dd69-8d85-44e3-a757-9d215b4295be', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('d6019d14-7e2a-4c58-84ec-8651f620d06e', 'Red Angus', 'AR', '2', '93d8dd69-8d85-44e3-a757-9d215b4295be', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('15f5640b-7a72-4851-b71a-f33a63ee512f', 'Charolais', 'CH', '3', '93d8dd69-8d85-44e3-a757-9d215b4295be', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('d9e869a2-4223-4066-9644-dae362728330', 'Gelbvieh', 'GV', '4', '93d8dd69-8d85-44e3-a757-9d215b4295be', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('40db1f91-227f-4690-aae6-5ca7046f371f', 'Hereford Polled', 'HP', '5', '93d8dd69-8d85-44e3-a757-9d215b4295be', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('23138f7a-1c88-4a21-b189-b63d692a2bb7', 'Holstein', 'HO', '6', '93d8dd69-8d85-44e3-a757-9d215b4295be', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('c8a1b3e8-6914-46d7-b40b-ba1447b54ecb', 'Simmental', 'SM', '7', '93d8dd69-8d85-44e3-a757-9d215b4295be', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('13fec134-8613-4282-adf8-f513d7d595c1', 'Limousin', 'LM', '8', '93d8dd69-8d85-44e3-a757-9d215b4295be', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('81ef1284-8362-451d-af14-b78888f8beb2', 'Black Baldy', 'Bk Baldy', '9', '93d8dd69-8d85-44e3-a757-9d215b4295be', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('15a72be1-383f-4492-9b76-20450f719b90', 'Composite', 'Comp', '10', '93d8dd69-8d85-44e3-a757-9d215b4295be', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('c71d340f-aaa1-4734-a200-4f8983963c86', 'Balancer', 'Bal', '11', '93d8dd69-8d85-44e3-a757-9d215b4295be', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('1e853030-d65e-42de-b7f2-5c281571be50', 'Unknown', 'UNK', '12', '93d8dd69-8d85-44e3-a757-9d215b4295be', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('b2efb814-1a4b-4b47-82b5-4cb12f29115d', 'Pinzgauer', 'PZ', '13', '93d8dd69-8d85-44e3-a757-9d215b4295be', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('6f51c404-056c-4639-b954-604d0b887a3e', 'Crossbred', 'XX', '14', '93d8dd69-8d85-44e3-a757-9d215b4295be', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('608388fc-e317-41b8-8d28-c86b836e3464', 'Canadienne', 'Can', '15', '93d8dd69-8d85-44e3-a757-9d215b4295be', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('1ed7fea6-5540-43f9-9513-dbac3d871098', 'Milking Devon', 'DE', '16', '93d8dd69-8d85-44e3-a757-9d215b4295be', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('36145d5c-2c79-49a3-96d9-80031d10f88a', 'Randall Lineback', 'RL', '17', '93d8dd69-8d85-44e3-a757-9d215b4295be', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('daad1d4e-be71-4207-8d17-07f8cdbd2808', 'Texas Longhorn', 'TL', '18', '93d8dd69-8d85-44e3-a757-9d215b4295be', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('1818bb5c-1e80-4b14-9eef-630a2af06ead', 'Florida Cracker', 'FC', '19', '93d8dd69-8d85-44e3-a757-9d215b4295be', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('3485f57f-e3eb-4b47-893c-eee77c7f4f8e', 'Pineywoods', 'PN', '20', '93d8dd69-8d85-44e3-a757-9d215b4295be', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('4e452f04-d813-406d-9015-314aebea096a', 'Dutch Belted', 'DL', '21', '93d8dd69-8d85-44e3-a757-9d215b4295be', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('3c509915-2365-4a96-baaa-e893c401f0d2', 'Shorthorn Beef', 'SS', '22', '93d8dd69-8d85-44e3-a757-9d215b4295be', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('5737a6b9-3478-4379-91e0-d8795834a7c5', 'Red Poll', 'RP', '23', '93d8dd69-8d85-44e3-a757-9d215b4295be', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('a89d7374-1bb4-40e7-aa68-62ddf2b8a1c8', 'Guernsey', 'GU', '24', '93d8dd69-8d85-44e3-a757-9d215b4295be', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('e2449fa1-1cfb-40f5-bebe-af5fb2ce5668', 'Dexter', 'DR', '25', '93d8dd69-8d85-44e3-a757-9d215b4295be', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('0acb5583-1204-4276-94ed-97f2d68c5e67', 'Red Devon', 'RV', '26', '93d8dd69-8d85-44e3-a757-9d215b4295be', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('3f2ed94a-ed3e-4077-8c76-dd5ae768164b', 'Kerry', 'KR', '27', '93d8dd69-8d85-44e3-a757-9d215b4295be', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('7c15b347-fa30-4cb0-8f1a-5c1203ce30e5', 'Lincoln Red', 'LR', '28', '93d8dd69-8d85-44e3-a757-9d215b4295be', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('1d2d0903-2023-452f-8ec4-f9ae05cc5cc5', 'Ancient White Park', 'WP', '29', '93d8dd69-8d85-44e3-a757-9d215b4295be', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('b0e8a824-53e3-4e70-9712-304f688a2143', 'Belted Galloway', 'BG', '30', '93d8dd69-8d85-44e3-a757-9d215b4295be', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('790f0be1-50cb-4a84-9f31-ee95c8ffc95d', 'Ankole-Watusi', 'AW', '31', '93d8dd69-8d85-44e3-a757-9d215b4295be', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('489c7668-8d99-4721-ac86-2c801a4b8cd7', 'Florida Cracker', 'FC', '30', '3ca0b500-3f96-4342-8620-bfda6e900222', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('38e76874-650d-4a80-8363-3495fdde74f5', 'Gulf Coast', 'GC', '31', '3ca0b500-3f96-4342-8620-bfda6e900222', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('553de1da-0100-4e11-92bc-ad6d44dfa4bc', 'Hog Island', 'HG', '32', '3ca0b500-3f96-4342-8620-bfda6e900222', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('e011dfa2-e5f9-4b46-890e-21c7a30f219f', 'Navajo Churro', 'NV', '43', '3ca0b500-3f96-4342-8620-bfda6e900222', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('4bc190a1-7a00-4361-a46f-b848b65eb049', 'Santa Cruz', 'SZ', '51', '3ca0b500-3f96-4342-8620-bfda6e900222', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('5a9c6abe-1c7b-4bba-bb53-3c87751db932', 'Jacob', 'JA', '35', '3ca0b500-3f96-4342-8620-bfda6e900222', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('7228955e-4c5d-490d-af18-170691cea6fb', 'Karakul', 'KK', '36', '3ca0b500-3f96-4342-8620-bfda6e900222', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('46e75196-a943-43a2-bd49-401e9e900048', 'Romedale/CVM', 'RD', '48', '3ca0b500-3f96-4342-8620-bfda6e900222', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('6e5257c8-1059-4c60-a105-75eecbec6eb1', 'Barbados Blackbelly', 'LY', '16', '3ca0b500-3f96-4342-8620-bfda6e900222', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('f87dc668-25b1-4c2f-b435-487af12a9f36', 'St. Croix', 'SX', '57', '3ca0b500-3f96-4342-8620-bfda6e900222', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('9d5b216c-b0cc-429b-bbed-227de6ffcc64', 'Tunis', 'TU', '61', '3ca0b500-3f96-4342-8620-bfda6e900222', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('487c3f3b-a370-4f67-9ca8-082fd5e48b14', 'Cotswold', 'CW', '24', '3ca0b500-3f96-4342-8620-bfda6e900222', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('7fc1cedb-290e-405e-8706-a5a46cd16a09', 'Dorset Horn', 'DH', '26', '3ca0b500-3f96-4342-8620-bfda6e900222', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('0e7a9c45-e140-4efd-bef5-c77f073738d1', 'Lincoln', 'LI', '41', '3ca0b500-3f96-4342-8620-bfda6e900222', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('c733df5d-12e3-4233-8951-754aa3ac5c57', 'Oxford', 'OX', '45', '3ca0b500-3f96-4342-8620-bfda6e900222', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('dc7589fa-1856-4201-b901-cf7ae39f3cee', 'Shropshire', 'SR', '54', '3ca0b500-3f96-4342-8620-bfda6e900222', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('834ac290-d559-4281-933b-81b550e3d070', 'Southdown', 'ST', '56', '3ca0b500-3f96-4342-8620-bfda6e900222', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('9105504c-fbda-4092-bea9-72cd57408f01', 'Teeswater', 'TW', '59', '3ca0b500-3f96-4342-8620-bfda6e900222', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('89221415-a4d4-448d-95f6-faa731e3eab2', 'Soay', 'SY', '55', '3ca0b500-3f96-4342-8620-bfda6e900222', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('f618d76f-d8fc-4e0b-8a88-681e70dda5cf', 'Clun Forest', 'CF', '21', '3ca0b500-3f96-4342-8620-bfda6e900222', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('0d96e935-ed1a-4aea-a03c-21b491cfb0c3', 'Wiltshire Horn', 'WH', '62', '3ca0b500-3f96-4342-8620-bfda6e900222', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('377e4977-3d47-4b59-b5d6-f8336650f7dc', 'Blue Faced Leister', 'BF', '17', '3ca0b500-3f96-4342-8620-bfda6e900222', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('c5d326a1-981d-4b8e-b278-5a82a79f8655', 'Border Cheviot', 'BC', '18', '3ca0b500-3f96-4342-8620-bfda6e900222', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('19c3247b-cd83-4d34-a9dd-02c2b8a3d690', 'Charollais', 'CO', '20', '3ca0b500-3f96-4342-8620-bfda6e900222', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('8ca1e44b-36b6-48c8-a6eb-c162519718ac', 'Columbia', 'CL', '1', '3ca0b500-3f96-4342-8620-bfda6e900222', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('a6ee7678-220f-4517-a32b-73303d7065a2', 'Coopworth', 'CP', '22', '3ca0b500-3f96-4342-8620-bfda6e900222', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('48e707e3-894a-4d09-a087-b50a8a569719', 'Corriedale', 'CR', '23', '3ca0b500-3f96-4342-8620-bfda6e900222', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('e79b7d23-5f5e-418f-bd23-c73062000dce', 'Dorper', 'DO', '25', '3ca0b500-3f96-4342-8620-bfda6e900222', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('59d6a9c7-9f76-4e99-9d77-acf5194da087', 'Drysdale', 'DY', '27', '3ca0b500-3f96-4342-8620-bfda6e900222', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('d70ec361-4d76-49bf-a708-457d91074ced', 'East Friesian', 'EF', '28', '3ca0b500-3f96-4342-8620-bfda6e900222', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('b6fad0fc-c6f1-4708-a73f-05bd86964118', 'Finnish Landrace', 'FN', '29', '3ca0b500-3f96-4342-8620-bfda6e900222', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('3e018f8a-4841-43f5-986f-e9ea01bee357', 'Hampshire', 'HS', '6', '3ca0b500-3f96-4342-8620-bfda6e900222', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('06fde81d-ff01-49c6-ab98-7b0e1da9887f', 'Icelandic', 'IL', '33', '3ca0b500-3f96-4342-8620-bfda6e900222', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('b3050b85-f5aa-479a-b0e5-e9bc0f32179a', 'Ile de France', 'IF', '34', '3ca0b500-3f96-4342-8620-bfda6e900222', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('527ff7d5-29bf-48d2-87b6-8a6f44377aa1', 'Leicester Longwool', 'LL', '40', '3ca0b500-3f96-4342-8620-bfda6e900222', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('ae6743eb-2c3e-48c9-9153-289c156374ab', 'Katahdin', 'KA', '37', '3ca0b500-3f96-4342-8620-bfda6e900222', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('7fc6c4d9-fab1-4cf9-9120-8f8c82aa4ab0', 'Kerry Hill', 'KH', '38', '3ca0b500-3f96-4342-8620-bfda6e900222', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('07b19e6c-bfd2-4751-b81f-592ca4fbe823', 'Lacaune Dairy Sheep', 'CU', '39', '3ca0b500-3f96-4342-8620-bfda6e900222', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('4f1edf36-2e89-4799-852a-01261e82c46c', 'Border Leicester', 'BL', '19', '3ca0b500-3f96-4342-8620-bfda6e900222', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('a2d2f758-8462-42ca-a6d1-c2551a7293bb', 'Merino', 'MM', '3', '3ca0b500-3f96-4342-8620-bfda6e900222', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('181b95ce-6cf5-4cbf-93f0-211a6bd9f46d', 'Merino Polled', 'MP', '4', '3ca0b500-3f96-4342-8620-bfda6e900222', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('c87a8f6f-cf27-4f4d-b82a-0a433ee18390', 'Montadale', 'MT', '42', '3ca0b500-3f96-4342-8620-bfda6e900222', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('68be8713-dde4-47bf-a0ef-0a256ddd9107', 'North Country Cheviot', 'NC', '44', '3ca0b500-3f96-4342-8620-bfda6e900222', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('57ee058f-bbb1-44c6-8143-b66bdf5eda27', 'Perendale', 'PE', '46', '3ca0b500-3f96-4342-8620-bfda6e900222', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('4316fe2a-58ac-4e08-89be-856292f092c6', 'Polypay', 'PP', '11', '3ca0b500-3f96-4342-8620-bfda6e900222', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('7c64d1c0-1d2b-4e03-a22a-40151a46b263', 'Rambouillet', 'RG', '2', '3ca0b500-3f96-4342-8620-bfda6e900222', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('d76e41a1-0fb4-4c7d-989a-e782fad25d27', 'Romanov', 'RV', '47', '3ca0b500-3f96-4342-8620-bfda6e900222', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('de6ac4a7-5e03-45d7-8fb0-e8e30e07f3f7', 'Romney', 'RY', '49', '3ca0b500-3f96-4342-8620-bfda6e900222', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('1b417b88-830e-4ed8-bada-ffa05e2185fc', 'Ryeland', 'RL', '50', '3ca0b500-3f96-4342-8620-bfda6e900222', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('80f19bd5-46b6-46f4-be13-2012866db2f7', 'Scottish Blackface', 'SC', '52', '3ca0b500-3f96-4342-8620-bfda6e900222', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('913ad8ce-8a5b-42fa-990b-6f95a76fcd39', 'Suffolk', 'SU', '7', '3ca0b500-3f96-4342-8620-bfda6e900222', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('e359f8a9-cb3a-4e96-bfa4-e0b44ea35283', 'Targhee', 'TA', '58', '3ca0b500-3f96-4342-8620-bfda6e900222', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('30ef08e5-8365-4293-8bc4-d4a6df5ab898', 'Texel', 'TX', '60', '3ca0b500-3f96-4342-8620-bfda6e900222', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('c6dea2f1-4a10-4fc5-83f4-cf2bb9ade1e1', 'Ayrshire', 'AY', '32', '93d8dd69-8d85-44e3-a757-9d215b4295be', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('3e731c19-d9bc-4dd3-b47f-ef9fd55b80d0', 'Beefalo', 'BE', '33', '93d8dd69-8d85-44e3-a757-9d215b4295be', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('baecd775-cac2-4c2e-a026-960f9765e672', 'Beefmaster', 'BM', '34', '93d8dd69-8d85-44e3-a757-9d215b4295be', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('c70e5a20-878a-4a34-8bcd-2423f9821531', 'Belgian Blue', 'BB', '35', '93d8dd69-8d85-44e3-a757-9d215b4295be', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('3b2fc226-87de-4c03-ae80-179375b10cb9', 'Brahman', 'BR', '36', '93d8dd69-8d85-44e3-a757-9d215b4295be', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('6d30e57d-c2d6-413d-8551-0fba79caccd8', 'Brangus', 'BN', '37', '93d8dd69-8d85-44e3-a757-9d215b4295be', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('13281c23-b59c-4787-8445-b95fb5f1217f', 'Brown Swiss', 'BS', '38', '93d8dd69-8d85-44e3-a757-9d215b4295be', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('bfc16873-57f5-405b-a63e-0b81b19d2d67', 'Chianina', 'CA', '39', '93d8dd69-8d85-44e3-a757-9d215b4295be', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('0003a592-e369-491f-91bf-50a47d458d41', 'Hereford Horned', 'HH', '40', '93d8dd69-8d85-44e3-a757-9d215b4295be', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('7aedfda7-7ba1-47e5-a937-ee9949378f18', 'Highland Scotch', 'SH', '41', '93d8dd69-8d85-44e3-a757-9d215b4295be', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('12a8c806-5a55-4d63-8718-31f9f536aee8', 'Jersey', 'JE', '42', '93d8dd69-8d85-44e3-a757-9d215b4295be', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('6572dc8b-cd94-4fc0-9838-c081063a5f0e', 'Mexican Corriente', 'MC', '43', '93d8dd69-8d85-44e3-a757-9d215b4295be', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('97c8d9f2-0976-4805-ad87-4e785f3c1415', 'Murray Grey', 'MG', '44', '93d8dd69-8d85-44e3-a757-9d215b4295be', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('3376c859-5fd2-4476-b802-9521806ead20', 'Normande', 'NM', '45', '93d8dd69-8d85-44e3-a757-9d215b4295be', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('27f50810-3f80-484c-bfbc-762845949ff5', 'Norwegian Red', 'NR', '46', '93d8dd69-8d85-44e3-a757-9d215b4295be', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('c90c1fb1-11b2-437b-826d-32ac3a3b9c04', 'Piedmontese', 'PI', '47', '93d8dd69-8d85-44e3-a757-9d215b4295be', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('08aaec53-ffef-479a-8f8f-8cf94be21ea7', 'Red Holstein', 'WW', '48', '93d8dd69-8d85-44e3-a757-9d215b4295be', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('b90ae45a-7d37-4e79-905e-1f1b2a5c5102', 'Salers', 'SA', '49', '93d8dd69-8d85-44e3-a757-9d215b4295be', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('8220cb4a-5267-461e-bcfc-9154e376146b', 'Santa Gertrudis', 'SG', '50', '93d8dd69-8d85-44e3-a757-9d215b4295be', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('5c7f4889-6341-41e6-bb57-9d66406f4bcb', 'Alpine', 'AI', '1', '3ea774ba-9103-410e-a904-d91a22b38276', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('175bf8db-8dcd-4106-95d4-58ad596cf1fc', 'Angora', 'AG', '2', '3ea774ba-9103-410e-a904-d91a22b38276', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('a8e1758f-4802-4ec5-8ea2-8fe8b0e9c57d', 'Arapawa', 'AR', '3', '3ea774ba-9103-410e-a904-d91a22b38276', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('24269cc8-fbf5-4e7f-99c0-b6ec7d666f0d', 'Boer', 'BZ', '4', '3ea774ba-9103-410e-a904-d91a22b38276', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('7a31af09-6ccf-4b95-8d9e-2e64468c60e7', 'Cashmere', 'CS', '5', '3ea774ba-9103-410e-a904-d91a22b38276', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('c8b5b76e-e536-4f31-af63-f83ff657658e', 'La Mancha', 'LN', '6', '3ea774ba-9103-410e-a904-d91a22b38276', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('f4a0ebf6-d1cc-48c6-8def-bc0e61bb86f6', 'Myotonic', 'MY', '7', '3ea774ba-9103-410e-a904-d91a22b38276', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('9019138b-ba78-42d1-ad49-828d1bca3441', 'Nigerian Dwarf', 'ND', '8', '3ea774ba-9103-410e-a904-d91a22b38276', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('64ccb627-5b3b-408c-ad51-1b2435c6223d', 'Nubian', 'NU', '9', '3ea774ba-9103-410e-a904-d91a22b38276', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('d1e96df4-c207-4764-81f6-1824213bda74', 'Oberhasli', 'OH', '10', '3ea774ba-9103-410e-a904-d91a22b38276', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('e8ea8696-6481-4b08-842e-2e82fa517abb', 'Pygmy', 'PY', '11', '3ea774ba-9103-410e-a904-d91a22b38276', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('44027d94-da28-4fbb-a443-5675dcd9c19f', 'Saanen', 'EN', '12', '3ea774ba-9103-410e-a904-d91a22b38276', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('4094aee8-0977-444a-a7f7-4d32dd232941', 'San Clemente Island', 'SC', '13', '3ea774ba-9103-410e-a904-d91a22b38276', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('b4080b86-2725-4839-bd64-17b91845e570', 'Spanish', 'SP', '14', '3ea774ba-9103-410e-a904-d91a22b38276', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('5d4ea865-04fc-4375-bf06-4b625c00d9c3', 'Toggenburg', 'TO', '15', '3ea774ba-9103-410e-a904-d91a22b38276', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('be38fe1d-858d-46dc-b300-55362cbda3ff', 'Berkshire', 'BK', '1', 'ce4876de-69c7-4e11-b123-c333d557eece', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('ccd0f112-b366-48af-8ef7-16ebc178214e', 'Chester White', 'CW', '2', 'ce4876de-69c7-4e11-b123-c333d557eece', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('94ae2638-8f09-4903-ba7d-7f6bec3d81c3', 'Choctaw', 'CH', '3', 'ce4876de-69c7-4e11-b123-c333d557eece', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('7cfabdaf-7112-47cf-b404-4f11198dc994', 'Duroc', 'DU', '4', 'ce4876de-69c7-4e11-b123-c333d557eece', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('cc2af615-3246-450f-9bd4-def96e3c2856', 'Gloucestershire Old Spots', 'GS', '5', 'ce4876de-69c7-4e11-b123-c333d557eece', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('18483b55-3d44-4a20-aef3-a6d3198d0039', 'Guinea Hog', 'GH', '6', 'ce4876de-69c7-4e11-b123-c333d557eece', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('f8df149c-6d70-44ba-95a5-9033f54ab5e5', 'Hampshire', 'HA', '7', 'ce4876de-69c7-4e11-b123-c333d557eece', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('27dc42c8-46a2-43ee-9b3f-a0765c438e46', 'Hereford', 'HE', '8', 'ce4876de-69c7-4e11-b123-c333d557eece', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('6a97147d-7644-4e6c-89e6-e2204859ff42', 'Lacombe', 'LC', '9', 'ce4876de-69c7-4e11-b123-c333d557eece', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('001887a5-3b91-4cfa-bd5a-7d689e8da803', 'Landrace', 'LA', '10', 'ce4876de-69c7-4e11-b123-c333d557eece', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('eb970fa2-607b-4413-a404-e2eb3cacabd0', 'Large Black', 'LB', '11', 'ce4876de-69c7-4e11-b123-c333d557eece', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('34718979-7cb6-4487-aa19-5850417f3887', 'Large White', 'LW', '12', 'ce4876de-69c7-4e11-b123-c333d557eece', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('53d3c8d7-8009-4bd0-a441-67031a785546', 'Meishan', 'MS', '13', 'ce4876de-69c7-4e11-b123-c333d557eece', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('39d693f8-6b03-437a-8cc5-be649c284677', 'Mulefoot', 'MF', '14', 'ce4876de-69c7-4e11-b123-c333d557eece', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('8b1f9a49-7c79-4167-a221-25ce6d595ea4', 'Ossabaw Island', 'OI', '15', 'ce4876de-69c7-4e11-b123-c333d557eece', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('1b2f1e95-00a4-4eda-8aff-397b9eefa840', 'Pietrain', 'PE', '16', 'ce4876de-69c7-4e11-b123-c333d557eece', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('2010b374-04c6-478e-b255-e847ef4d90ee', 'Poland China', 'PC', '17', 'ce4876de-69c7-4e11-b123-c333d557eece', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('e17fe02d-66c4-4428-a4d3-2861d4725c7f', 'Red Wattle', 'RW', '18', 'ce4876de-69c7-4e11-b123-c333d557eece', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('24e8dd81-0e01-4743-9e7d-dbad1a8126f2', 'Saddleback', 'SB', '19', 'ce4876de-69c7-4e11-b123-c333d557eece', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('2c44beb5-be8a-44ec-b094-44381b4780bb', 'Spotted', 'SO', '20', 'ce4876de-69c7-4e11-b123-c333d557eece', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('2cd80e60-a766-45f8-9669-9498ec52a550', 'Tamworth', 'TM', '21', 'ce4876de-69c7-4e11-b123-c333d557eece', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('7c3f9f03-67da-4bf5-b55b-321cb427591c', 'Wessex Saddleback', 'WS', '22', 'ce4876de-69c7-4e11-b123-c333d557eece', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('f5f24ec7-15e5-4109-b149-b17d6127b136', 'Yorkshire', 'YO', '23', 'ce4876de-69c7-4e11-b123-c333d557eece', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('c08b6a01-7492-4a04-9b41-a37d38928907', 'American Mammoth', 'AMD', '1', '67966e17-2e3d-44e3-9401-a2c6112fdbb4', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('70ae293b-b5b4-4bcf-bf90-d040c8c05960', 'Poitou', 'POD', '2', '67966e17-2e3d-44e3-9401-a2c6112fdbb4', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('1e7b8335-8921-4b0c-b846-99553c31ec98', 'Miniature', 'MND', '3', '67966e17-2e3d-44e3-9401-a2c6112fdbb4', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('637a2ae6-8aa9-4881-9998-0abc5e6f8e83', 'Standard', 'DOK', '4', '67966e17-2e3d-44e3-9401-a2c6112fdbb4', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('f53b729e-2af9-40f5-9dab-d2794db4431a', 'Wild Burro', 'WDB', '5', '67966e17-2e3d-44e3-9401-a2c6112fdbb4', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('0acd6e15-119f-460a-a750-350afc1cf253', 'Mule', 'MUL', '6', '67966e17-2e3d-44e3-9401-a2c6112fdbb4', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('cca439af-cd23-4586-ace9-6158bad95ec9', 'Akhal-Teke', 'AKT', '1', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('d543f9d4-c5d2-47ea-bd1d-419960fd6c35', 'American Bashkir Curley', 'ABC', '2', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('2b60c204-2ac7-4a2e-9e32-a933d52371f9', 'American Cream', 'CD', '3', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('d6cd2c7a-92df-4a04-99a5-014b7c15aec4', 'American Miniature', 'AMH', '4', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('0d10cf49-47dd-4e73-83df-8a8f5d986536', 'American Saddlebred', 'AS', '5', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('e05fd7f4-e695-4058-9f70-3e8e4c3bd58b', 'Andalusian', 'AA', '6', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('38c2292b-d9c9-40c5-b4fa-cf920bcd1961', 'Appaloosa', 'AP', '7', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('a94d7751-ab7d-44d6-87b5-5e4980c750eb', 'Arabian', 'AD', '8', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('83e776f7-0145-4c86-807e-3b43dada169a', 'Banker', 'BAK', '9', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('fe401fe8-1891-4cb5-995f-82f0bad89f1a', 'Barb', 'BAR', '10', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('edd84ff7-b5da-49a6-b9a8-c09fbfb2c533', 'Bashkir Curly', 'BAC', '11', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('ec1cb33d-2823-4e2a-bbf2-6f0d9296fe6c', 'Bavarian Warmblood', 'BY', '12', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('09e62610-ae8c-4a2f-8f31-bb58590738a0', 'Belgian', 'GI', '13', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('e0161a70-cf50-43c8-a4d3-3682d98545b9', 'Brabant', 'BB', '14', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('3ad37598-3d1b-48c2-8c87-b5bca849c742', 'Canadian', 'CI', '15', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('e620734f-61a4-45b9-9aaa-5c9054e28fae', 'Caspian', 'CAS', '16', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('33583260-8333-4c4a-9c7d-2589a778855c', 'Chincoteague Pony', 'CHP', '17', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('d8f29dc9-685d-4c92-910f-710d73ea729e', 'Cleveland Bay', 'CV', '18', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('903a66a3-a86c-43d4-bc3f-657b54e4c3f5', 'Clydesdale', 'CY', '19', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('8c2dbd90-2457-4815-b84e-365ac3a0d9a3', 'Colonial Spanish', 'CS', '20', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('a9777f52-8819-4b16-bc9e-870127a89065', 'Colorado Ranger Horse', 'CRH', '21', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('6334dc57-2255-4925-b6e7-d3a4ee53e688', 'Connemara Pony', 'CM', '22', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('0199bdc0-8d45-49c9-b1ec-543dd0a39aed', 'Dales Pony', 'DAP', '23', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('0cf0691c-410a-44f1-9390-7e1bdb84ff02', 'Danish Warmblood', 'DW', '24', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('a837c7bd-8559-4c5f-ac96-5b33bbf40cda', 'Dartmoor', 'DT', '25', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('1a2d0841-3d0d-4de3-bc10-91dfc1bb7f78', 'Dutch Warmblood', 'DWB', '26', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('c02d5e31-dcee-46af-9354-714193a370ec', 'Exmoor', 'EX', '27', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('ff5ed296-e276-4638-a315-749ad65a72ee', 'Fell Pony', 'FE', '28', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('8c43fb80-cca4-4e9b-ae06-6f86049d7e51', 'Finnhhorse', 'FIN', '29', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('13a81677-08aa-4d00-9c0f-8c7932da9018', 'Fjord', 'FJ', '30', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('0d7bec64-7dfa-4cbc-9895-da84a2332a9c', 'Florida Cracker', 'FLC', '31', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('37232297-67a1-4d9f-8f0c-28ee00582256', 'Friesan', 'FR', '32', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('dabb1563-ea2a-45c4-8f14-24254d42459b', 'Galiceno', 'GAL', '33', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('d06deefc-9622-45dd-9b55-21fbcbc1914a', 'German Warmblood', 'GER', '34', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('80f957e9-e4e9-44ea-8ad8-6289edc1ffd2', 'Gotland', 'GOT', '35', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('d1a585db-cb6b-4321-909a-a4c757155764', 'Hackney Horse', 'HN', '36', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('8bc05356-6538-43a5-a78d-0973588c2972', 'Hackney Pony', 'HK', '37', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('9c124303-6467-4de9-9784-b52b2b71a939', 'Haflinger', 'HF', '38', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('79d356e3-3514-466f-a2a8-648433ecca94', 'Hanoverian', 'HV', '39', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('117cc50b-9c02-4345-959d-2247f6040cbc', 'Highland Pony', 'HG', '40', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('8539cd03-4320-472a-ae25-41de727ffa55', 'Icelandic', 'IC', '41', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('7253e91b-fb30-45d5-95c2-ce8e3d6cafea', 'Irish Draught', 'IRD', '42', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('fb9ce3ce-aef1-428d-8ebc-7a4623a4fd9e', 'Jutland', 'JUT', '43', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('f5b03aa2-5b15-4c23-9d6b-7449ebbb4506', 'Lipizzan', 'LZ', '44', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('fe39fb51-c429-47b0-b310-a147f28c9b5a', 'Lusitano', 'LUS', '45', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('eba7ed7e-3011-4162-a550-138578088ba2', 'Marsh Tacky', 'MT', '46', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('fa4cf293-f84d-4277-b6c3-9365f2c92cfc', 'Miniature Horse', 'MNH', '47', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('05efbfb9-8068-4952-a159-bc7349ad0869', 'Morab', 'MOB', '48', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('8059e654-714a-4c22-8f06-6fdfee897488', 'Morgan', 'MND', '49', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('251ec9da-b6aa-4280-a41a-5598fc0efbde', 'National Show Horse', 'NAT', '50', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('4b3c27ff-0bd6-4a28-b033-d2147a543172', 'New Forest Pony', 'NF', '51', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('90d64591-b5d3-43bf-a52e-20c323257046', 'Newfoundland Pony', 'NFP', '52', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('497846d8-353a-487d-b473-dee5dc0dd976', 'Oldenburg', 'OB', '53', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('349957bc-734e-4132-8fd6-4030e2437669', 'Orlov Trotter', 'ORT', '54', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('ecd5d0b7-f70b-41e3-b17c-ad94825028e5', 'Paint', 'PAI', '55', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('6a9641b2-9bca-4334-9994-aef47dd297d1', 'Palomino', 'PL', '56', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('e4364301-6ff2-4f3b-b064-6e947f9078a5', 'Paso Fino', 'PF', '57', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('bd1ea43d-732d-461e-936a-6664759fc9d4', 'Percheron', 'PH', '58', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('1a115762-f0c1-4454-ae71-2b289ad85f07', 'Peruvian Paso', 'PV', '59', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('819e441a-f423-4e26-adf1-fd5978c50e4f', 'Pinto', 'PN', '60', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('25c10585-b363-4c9e-aa8b-64075132243d', 'Polish Warmblood', 'PW', '61', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('4ce376f7-29b2-46d8-8050-b7c53a64e740', 'Pony', 'PO', '62', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('ec9d1df2-5621-4e8e-ab43-06ba0177ecb0', 'Quarter Horse', 'QH', '64', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('d63511f4-a929-4c47-944a-7110e04a6559', 'Quarter Pony', 'QHP', '65', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('a20cbf4f-1ba2-42b0-ae56-ce1ede2889e5', 'Racking Horse', 'RAK', '66', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('51e3e7cc-6eed-4e2d-9390-3f8c51f6a808', 'Rocky Mountain', 'RM', '67', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('50511969-8e6d-4433-9362-407c33503b5c', 'Shetland', 'SE', '68', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('c7c1ba96-dbf6-4c1c-bb92-3abf74550a13', 'Shire', 'SY', '69', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('4b26dd80-6f22-4064-8eef-bc99539767d2', 'Spanish Baca Chica', 'SBC', '70', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('63cc9ea0-244f-480e-94a4-37c98ce6bf27', 'Spanish Choctaw', 'SCH', '71', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('e6364582-65b8-4b3f-bd23-9c48c8f53861', 'Spanish Santa Cruz', 'SSC', '72', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('ff76bc60-bea8-425e-bdb4-e2d38cb701c5', 'Spanish Sulphur', 'SS', '73', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('fde5b4e6-8759-4e28-b7fd-29abe914a334', 'Spanish Wilbur-Cruce', 'SWC', '74', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('91808dd5-7e66-4e02-92a4-0933b5ebb27d', 'Standardbred', 'SN', '75', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('2f5533bc-09a9-4e7b-b020-81cf25c47536', 'Suffolk', 'SF', '76', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('296e4df7-af0f-43a0-9a57-3c24c61fbdea', 'Swedish Warmblood', 'IW', '77', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('437f4b71-aaf5-4f7c-ab3d-da03ee2ee718', 'Tennessee Walker', 'TW', '78', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('631c16e1-a43c-4424-a0f2-7ad2cae89bf2', 'Thoroughbred', 'TH', '79', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('e42b2393-e653-4f0f-8ea6-90b41f8107df', 'Trakehner', 'TR', '80', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('062e1071-4739-4bdd-9797-2cf5e5f7bd8b', 'Welsh Pony', 'WP', '81', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('66af69bc-4808-408b-b3e5-d0334a2e6a48', 'Black Face Cross', 'BFXB', '9', '3ca0b500-3f96-4342-8620-bfda6e900222', '2023-02-26 16:36:39', '2023-02-26 16:36:39');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('7faa58ea-f5e9-4a31-b0db-696adff8a28c', 'Dohne Merino', 'DM', '5', '3ca0b500-3f96-4342-8620-bfda6e900222', '2023-09-16 14:33:15', '2023-09-16 14:33:15');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('2258968b-35c9-4a3d-8087-878484ebb6df', 'White Face Cross', 'WFXB', '8', '3ca0b500-3f96-4342-8620-bfda6e900222', '2023-09-20 11:00:00', '2023-09-20 11:00:00');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('7db2fe6a-eb9f-4341-b3ff-87d011498423', 'Unknown', 'UNK', '16', '3ea774ba-9103-410e-a904-d91a22b38276', '2024-03-23 13:01:54', '2024-03-23 13:01:54');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('00174388-98d3-45cb-8f92-89097756828b', 'Unknown', 'UNK', '82', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2024-03-23 13:01:54', '2024-03-23 13:01:54');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('97687be8-5041-4280-9211-7c9063c82488', 'Unknown', 'UNK', '7', '67966e17-2e3d-44e3-9401-a2c6112fdbb4', '2024-03-23 13:01:54', '2024-03-23 13:01:54');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('01423d53-501b-4822-b910-a1dc44787c34', 'Unknown', 'UNK', '24', 'ce4876de-69c7-4e11-b123-c333d557eece', '2024-03-23 13:01:54', '2024-03-23 13:01:54');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('539bbebc-424d-426a-aa8e-ad18bfab19ad', 'Hair Sheep Cross', 'HSC', '243', '3ca0b500-3f96-4342-8620-bfda6e900222', '2024-12-22 09:15:24', '2024-12-22 09:15:24');
INSERT INTO breed_table (id_breedid, breed_name, breed_abbrev, breed_display_order, id_speciesid, created, modified) VALUES ('201f8bba-6417-435e-ac76-e9a5d424cb94', 'Pony of the Americas', 'POA', '63', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-02-26 16:36:39', '2023-02-26 16:36:39');

INSERT INTO cluster_calculation_type_table (id_clustercalculationtypeid, cluster_calculation_type, cluster_calculation_type_display_order, created, modified) VALUES ('88b591c4-28b4-4d7c-bde7-73519b960ed3', 'Wards Analysis', '1', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO cluster_calculation_type_table (id_clustercalculationtypeid, cluster_calculation_type, cluster_calculation_type_display_order, created, modified) VALUES ('dc23e18f-8a96-4828-b579-cd60331cd750', 'Pedigree Deduction', '2', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO cluster_calculation_type_table (id_clustercalculationtypeid, cluster_calculation_type, cluster_calculation_type_display_order, created, modified) VALUES ('cfa3f759-9faa-4860-a946-fa163842cd1b', 'Founder Percentage', '3', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO cluster_calculation_type_table (id_clustercalculationtypeid, cluster_calculation_type, cluster_calculation_type_display_order, created, modified) VALUES ('971eba76-6f6b-4a06-95ee-67e83014542c', 'Owner Defined', '4', '2024-02-18 14:37:57', '2024-02-18 14:37:57');

INSERT INTO company_email_table (id_companyemailid, id_companyid, id_emailtypeid, company_email, created, modified) VALUES ('a1c6a059-77ea-405f-8be1-c8a2b715705e', 'e76333d0-4787-4aa0-b816-0ddbf273a634', '351dfa5c-be92-4d8f-97e2-ec0fbebfdd4b', 'geri.parsons@optimalag.com', '2024-02-25 12:39:36', '2024-02-25 12:39:36');
INSERT INTO company_email_table (id_companyemailid, id_companyid, id_emailtypeid, company_email, created, modified) VALUES ('9f467a45-79b8-4f7d-acbb-9262cc216b0a', '690885da-41bd-47bb-9daa-2671bcef08a8', '351dfa5c-be92-4d8f-97e2-ec0fbebfdd4b', 'support@animaltrakker.com', '2024-02-25 12:39:36', '2024-02-25 12:39:36');
INSERT INTO company_email_table (id_companyemailid, id_companyid, id_emailtypeid, company_email, created, modified) VALUES ('58d8d46e-5252-409f-a509-66056962b656', '665016c8-5ca8-4d32-8033-d7ba96c92871', '351dfa5c-be92-4d8f-97e2-ec0fbebfdd4b', 'dlab@colostate.edu', '2024-02-25 12:39:36', '2024-02-25 12:39:36');
INSERT INTO company_email_table (id_companyemailid, id_companyid, id_emailtypeid, company_email, created, modified) VALUES ('62b382ea-8ef3-4439-ac11-84d8487afab4', '6fe592a6-06db-45b9-aa4f-262fc0131568', '351dfa5c-be92-4d8f-97e2-ec0fbebfdd4b', 'cvmbs-vdl_rockyford@colostate.edu', '2024-02-25 12:39:36', '2024-02-25 12:39:36');
INSERT INTO company_email_table (id_companyemailid, id_companyid, id_emailtypeid, company_email, created, modified) VALUES ('d37a0977-554c-4b35-b4b2-f6c09eb737af', 'f8680404-08d0-4b5d-8454-b3f1f88916b8', '351dfa5c-be92-4d8f-97e2-ec0fbebfdd4b', 'vdl_western_slope@colostate.edu', '2024-02-25 12:39:36', '2024-02-25 12:39:36');
INSERT INTO company_email_table (id_companyemailid, id_companyid, id_emailtypeid, company_email, created, modified) VALUES ('56585b49-8117-4b74-bc2d-62d65fd5352c', '9917e913-4c44-432a-b946-bce5d9d5575f', '351dfa5c-be92-4d8f-97e2-ec0fbebfdd4b', 'genecheck@genecheck.com', '2024-02-25 12:39:36', '2024-02-25 12:39:36');
INSERT INTO company_email_table (id_companyemailid, id_companyid, id_emailtypeid, company_email, created, modified) VALUES ('bb02133a-0ad8-4890-9a34-f133f3a7ea08', 'c46a6034-0d65-490f-a7db-ba7cdb5ba22f', '351dfa5c-be92-4d8f-97e2-ec0fbebfdd4b', 'Karissa.Isaacs@SuperiorFarms.com', '2024-02-25 12:39:36', '2024-02-25 12:39:36');
INSERT INTO company_email_table (id_companyemailid, id_companyid, id_emailtypeid, company_email, created, modified) VALUES ('8e898735-cc06-48d2-b793-81cc57e48276', '77070f4b-decc-4b9d-a705-0c561c7b6c6c', '351dfa5c-be92-4d8f-97e2-ec0fbebfdd4b', 'info@nsip.org', '2024-09-30 14:08:10', '2024-09-30 14:08:10');

INSERT INTO company_laboratory_table (id_companylaboratoryid, id_companyid, laboratory_display_order, lab_license_number, created, modified) VALUES ('ed9d3404-316b-48bf-94ae-faa48b223acb', '322eb922-5a7a-44e0-9c53-159b9ea63878', '1', '', '2023-04-02 21:24:16', '2023-04-02 21:24:16');
INSERT INTO company_laboratory_table (id_companylaboratoryid, id_companyid, laboratory_display_order, lab_license_number, created, modified) VALUES ('f6779d1a-d3de-441e-99ae-694fc1ceaab2', '665016c8-5ca8-4d32-8033-d7ba96c92871', '2', '', '2023-04-02 21:24:16', '2023-04-02 21:24:16');
INSERT INTO company_laboratory_table (id_companylaboratoryid, id_companyid, laboratory_display_order, lab_license_number, created, modified) VALUES ('3cd6572e-6f95-4fb6-adc9-f5b4b1dade56', '6fe592a6-06db-45b9-aa4f-262fc0131568', '3', '', '2023-04-02 21:24:16', '2023-04-02 21:24:16');
INSERT INTO company_laboratory_table (id_companylaboratoryid, id_companyid, laboratory_display_order, lab_license_number, created, modified) VALUES ('b3870961-8f6a-46de-88bb-dfd1ee8bdc13', 'f8680404-08d0-4b5d-8454-b3f1f88916b8', '4', '', '2023-04-02 21:24:16', '2023-04-02 21:24:16');
INSERT INTO company_laboratory_table (id_companylaboratoryid, id_companyid, laboratory_display_order, lab_license_number, created, modified) VALUES ('c1b6c80a-60e1-4644-bbb9-0b0fa5a4f667', '9917e913-4c44-432a-b946-bce5d9d5575f', '6', '', '2023-04-02 21:24:16', '2023-04-02 21:24:16');
INSERT INTO company_laboratory_table (id_companylaboratoryid, id_companyid, laboratory_display_order, lab_license_number, created, modified) VALUES ('659adeb2-efde-4453-9bba-f3e5546b5e6e', 'c46a6034-0d65-490f-a7db-ba7cdb5ba22f', '7', '', '2023-04-02 21:24:16', '2023-04-02 21:24:16');
INSERT INTO company_laboratory_table (id_companylaboratoryid, id_companyid, laboratory_display_order, lab_license_number, created, modified) VALUES ('8dec1883-7af7-45e2-9788-07c99721ec5b', 'e76333d0-4787-4aa0-b816-0ddbf273a634', '5', '', '2023-04-02 21:24:16', '2023-04-02 21:24:16');
INSERT INTO company_laboratory_table (id_companylaboratoryid, id_companyid, laboratory_display_order, lab_license_number, created, modified) VALUES ('667ec358-697c-426e-91ed-7dcbcb01fdc9', '7d3e2fa2-c8da-4dba-910d-e0d2d29ca3e7', '8', '', '2024-07-22 07:51:18', '2024-07-22 07:51:18');
INSERT INTO company_laboratory_table (id_companylaboratoryid, id_companyid, laboratory_display_order, lab_license_number, created, modified) VALUES ('a7543b81-fc42-4fbb-8d03-7d2f4b5ffe55', 'd2eb2274-865e-44f7-b2a0-9c85ac24664c', '9', '', '2024-07-22 07:51:18', '2024-07-22 07:51:18');
INSERT INTO company_laboratory_table (id_companylaboratoryid, id_companyid, laboratory_display_order, lab_license_number, created, modified) VALUES ('30bfd0ff-6797-4de3-b9e5-5ee7fdc460b3', '54cd4831-14b4-4cdd-81a5-c816a6da1503', '10', '', '2024-07-22 07:51:18', '2024-07-22 07:51:18');
INSERT INTO company_laboratory_table (id_companylaboratoryid, id_companyid, laboratory_display_order, lab_license_number, created, modified) VALUES ('14d79f9b-d5d7-44f4-90b5-31a8047d1a61', '169d93f1-7725-4904-be97-fcc4b417c1bd', '11', '', '2024-09-30 14:08:10', '2024-09-30 14:08:10');
INSERT INTO company_laboratory_table (id_companylaboratoryid, id_companyid, laboratory_display_order, lab_license_number, created, modified) VALUES ('ab7aead8-2093-404e-96f8-aca52177c3f1', '77070f4b-decc-4b9d-a705-0c561c7b6c6c', '12', '', '2024-09-30 14:08:10', '2024-09-30 14:08:10');

INSERT INTO company_phone_table (id_companyphoneid, id_companyid, id_phonetypeid, company_phone, created, modified) VALUES ('65b8f724-cf8a-4e41-9d8b-b7270daec4eb', '690885da-41bd-47bb-9daa-2671bcef08a8', '691ecec8-75dc-426a-af38-8666efe22409', '970-527-3573', '2023-04-14 21:02:27', '2023-04-14 21:02:27');
INSERT INTO company_phone_table (id_companyphoneid, id_companyid, id_phonetypeid, company_phone, created, modified) VALUES ('a37d9acf-d5c8-4444-9b28-29b521a8872b', '7d3e2fa2-c8da-4dba-910d-e0d2d29ca3e7', '691ecec8-75dc-426a-af38-8666efe22409', '515-337-7514', '2024-07-22 07:51:18', '2024-07-22 07:51:18');
INSERT INTO company_phone_table (id_companyphoneid, id_companyid, id_phonetypeid, company_phone, created, modified) VALUES ('bc4ebeaa-e472-418c-8fd9-0b24daf4a20f', 'd2eb2274-865e-44f7-b2a0-9c85ac24664c', '691ecec8-75dc-426a-af38-8666efe22409', '515-294-2038', '2024-07-22 07:51:18', '2024-07-22 07:51:18');
INSERT INTO company_phone_table (id_companyphoneid, id_companyid, id_phonetypeid, company_phone, created, modified) VALUES ('a4d6790d-cb2c-40e4-bd86-f218143b1fc6', '54cd4831-14b4-4cdd-81a5-c816a6da1503', '691ecec8-75dc-426a-af38-8666efe22409', '706-224-9445', '2024-07-22 07:51:18', '2024-07-22 07:51:18');
INSERT INTO company_phone_table (id_companyphoneid, id_companyid, id_phonetypeid, company_phone, created, modified) VALUES ('0298da36-2a79-4bca-a293-ff4b898af7d7', '77070f4b-decc-4b9d-a705-0c561c7b6c6c', '691ecec8-75dc-426a-af38-8666efe22409', '734-301-6931', '2024-09-30 14:08:10', '2024-09-30 14:08:10');

INSERT INTO company_premise_table (id_companypremiseid, id_companyid, id_premiseid, start_premise_use, end_premise_use, created, modified) VALUES ('c59d5594-769b-42cf-ad32-7c6768632d37', 'e76333d0-4787-4aa0-b816-0ddbf273a634', 'ea386787-b020-4b62-bb82-d5606d953834', '2000-01-01', '2023-12-21', '2023-02-25 14:29:36', '2023-02-25 14:29:36');
INSERT INTO company_premise_table (id_companypremiseid, id_companyid, id_premiseid, start_premise_use, end_premise_use, created, modified) VALUES ('88082956-c985-4437-a63f-7e833f1a9c17', '322eb922-5a7a-44e0-9c53-159b9ea63878', '7f69ed4d-dd08-42db-b9e2-5bfd904ac4ab', '2000-01-01', '', '2024-02-22 13:21:35', '2024-02-22 13:21:35');
INSERT INTO company_premise_table (id_companypremiseid, id_companyid, id_premiseid, start_premise_use, end_premise_use, created, modified) VALUES ('832f34ca-671b-4d6a-afe9-62a94aeccf07', '665016c8-5ca8-4d32-8033-d7ba96c92871', '06a2f695-5c34-41d3-b20c-49386749119b', '2000-01-01', '', '2024-02-22 13:21:35', '2024-02-22 13:21:35');
INSERT INTO company_premise_table (id_companypremiseid, id_companyid, id_premiseid, start_premise_use, end_premise_use, created, modified) VALUES ('d1c0c334-5b43-4911-86d6-e9bf4efbf0b8', '6fe592a6-06db-45b9-aa4f-262fc0131568', '1784dc32-b1c7-47a4-a3cf-15f41bd5cb13', '2000-01-01', '', '2024-02-22 13:21:35', '2024-02-22 13:21:35');
INSERT INTO company_premise_table (id_companypremiseid, id_companyid, id_premiseid, start_premise_use, end_premise_use, created, modified) VALUES ('a2337cde-d48a-4f36-a2d0-867f7f1184d4', 'f8680404-08d0-4b5d-8454-b3f1f88916b8', '2e2c2107-87ca-4287-9c97-a38a53eb7a78', '2000-01-01', '', '2024-02-22 13:21:35', '2024-02-22 13:21:35');
INSERT INTO company_premise_table (id_companypremiseid, id_companyid, id_premiseid, start_premise_use, end_premise_use, created, modified) VALUES ('d26ca84a-315a-46df-89dc-4d7c2502b57b', '9917e913-4c44-432a-b946-bce5d9d5575f', 'e50d7be2-79af-41ea-b88a-17ced6a87087', '2000-01-01', '', '2024-02-22 13:21:35', '2024-02-22 13:21:35');
INSERT INTO company_premise_table (id_companypremiseid, id_companyid, id_premiseid, start_premise_use, end_premise_use, created, modified) VALUES ('146a3461-666a-4616-b42b-f4558e234eda', 'c46a6034-0d65-490f-a7db-ba7cdb5ba22f', '6cffd0ba-642c-47d0-8d55-2dbc2a2fcc67', '2000-01-01', '', '2024-02-22 13:21:35', '2024-02-22 13:21:35');
INSERT INTO company_premise_table (id_companypremiseid, id_companyid, id_premiseid, start_premise_use, end_premise_use, created, modified) VALUES ('059b78ce-40db-4147-bd84-28c33117e07e', '690885da-41bd-47bb-9daa-2671bcef08a8', '5212bfa2-2a75-47c7-9a04-975dc5d0cec2', '2000-10-19', '', '2024-02-22 13:21:35', '2024-02-22 13:21:35');
INSERT INTO company_premise_table (id_companypremiseid, id_companyid, id_premiseid, start_premise_use, end_premise_use, created, modified) VALUES ('51341943-a880-456e-9177-8269595909a0', '7d3e2fa2-c8da-4dba-910d-e0d2d29ca3e7', 'f85f9438-02c5-4845-9c7a-37f2d53c0e75', '2000-01-01', '', '2024-07-22 07:51:18', '2024-07-22 07:51:18');
INSERT INTO company_premise_table (id_companypremiseid, id_companyid, id_premiseid, start_premise_use, end_premise_use, created, modified) VALUES ('3bdf6ab1-70e4-42ca-b195-249bcbff7d72', 'd2eb2274-865e-44f7-b2a0-9c85ac24664c', '80a5f0ac-de36-4eae-8b6c-a5bbb3cf01c2', '2000-01-01', '', '2024-07-22 07:51:18', '2024-07-22 07:51:18');
INSERT INTO company_premise_table (id_companypremiseid, id_companyid, id_premiseid, start_premise_use, end_premise_use, created, modified) VALUES ('83eeb47f-0e78-439e-a7aa-f584c82793ce', '54cd4831-14b4-4cdd-81a5-c816a6da1503', '1687e6c7-83bd-4465-bf1b-79019f709807', '2000-01-01', '', '2024-07-22 07:51:18', '2024-07-22 07:51:18');
INSERT INTO company_premise_table (id_companypremiseid, id_companyid, id_premiseid, start_premise_use, end_premise_use, created, modified) VALUES ('2301e4e8-82bb-46d2-8b96-8a019200ab11', '77070f4b-decc-4b9d-a705-0c561c7b6c6c', 'f55e0fc8-26af-45db-8078-92d0256e846c', '2024-08-01', '', '2024-09-30 14:08:10', '2024-09-30 14:08:10');
INSERT INTO company_premise_table (id_companypremiseid, id_companyid, id_premiseid, start_premise_use, end_premise_use, created, modified) VALUES ('f4bef4ae-2a2b-4d68-9d02-314264be9ef1', 'e76333d0-4787-4aa0-b816-0ddbf273a634', 'a03d6eb9-8dc0-4de6-81ea-f12593d1f1a0', '2023-12-21', '', '2024-12-15 08:25:24', '2024-12-15 08:25:24');
INSERT INTO company_premise_table (id_companypremiseid, id_companyid, id_premiseid, start_premise_use, end_premise_use, created, modified) VALUES ('b48893f3-a86a-4a8a-b66a-f6d14b9aa6e1', '169d93f1-7725-4904-be97-fcc4b417c1bd', '06a2f695-5c34-41d3-b20c-49386749119b', '1999-10-01', '', '2023-02-25 14:29:36', '2023-02-25 14:29:36');
INSERT INTO company_premise_table (id_companypremiseid, id_companyid, id_premiseid, start_premise_use, end_premise_use, created, modified) VALUES ('be22758b-ee80-4954-967c-32db2bb64fa7', '3a7e2399-17fd-4a8f-af43-d66fde9e0539', '8f6adf49-cf66-4cb5-affd-135c4dd67189', '1998-01-01', '2000-10-18', '2023-02-25 14:29:36', '2023-02-25 14:29:36');
INSERT INTO company_premise_table (id_companypremiseid, id_companyid, id_premiseid, start_premise_use, end_premise_use, created, modified) VALUES ('c233e98b-bf77-4a20-979d-279ac56e71c8', 'dc9ffa44-049c-4b34-8430-61a442bbe025', '8f6adf49-cf66-4cb5-affd-135c4dd67189', '1998-01-01', '2000-10-18', '2023-02-25 14:29:36', '2023-02-25 14:29:36');
INSERT INTO company_premise_table (id_companypremiseid, id_companyid, id_premiseid, start_premise_use, end_premise_use, created, modified) VALUES ('b9dee056-c700-4917-abb3-b678d31c3785', 'd2122a99-b1c1-419f-8e18-28e1112dc7a8', '8f6adf49-cf66-4cb5-affd-135c4dd67189', '1998-01-01', '2000-10-18', '2023-02-25 14:29:36', '2023-02-25 14:29:36');
INSERT INTO company_premise_table (id_companypremiseid, id_companyid, id_premiseid, start_premise_use, end_premise_use, created, modified) VALUES ('a28e4661-04cf-4616-b678-7d9d29e65ae0', '3a7e2399-17fd-4a8f-af43-d66fde9e0539', 'eb932824-53a9-4d07-b24d-3900b66cde70', '2000-10-19', '', '2023-02-25 14:29:36', '2023-02-25 14:29:36');
INSERT INTO company_premise_table (id_companypremiseid, id_companyid, id_premiseid, start_premise_use, end_premise_use, created, modified) VALUES ('612fdeda-6477-48f0-8d41-f52edafa4b50', 'dc9ffa44-049c-4b34-8430-61a442bbe025', 'eb932824-53a9-4d07-b24d-3900b66cde70', '2000-10-19', '', '2023-02-25 14:29:36', '2023-02-25 14:29:36');
INSERT INTO company_premise_table (id_companypremiseid, id_companyid, id_premiseid, start_premise_use, end_premise_use, created, modified) VALUES ('e401cef4-818d-418d-a250-e8c3ea8376c3', 'd2122a99-b1c1-419f-8e18-28e1112dc7a8', 'eb932824-53a9-4d07-b24d-3900b66cde70', '2000-10-19', '', '2023-02-25 14:29:36', '2023-02-25 14:29:36');

INSERT INTO company_table (id_companyid,company,created,modified, null, null, null, null) VALUES ('e76333d0-4787-4aa0-b816-0ddbf273a634','Optimal Livestock','2023-02-24 21:42:29','2023-02-24 21:42:29');
INSERT INTO company_table (id_companyid,company,created,modified, null, null, null, null) VALUES ('ed382247-5cef-48ea-b7fe-b09491dc9ad6','Generic','2023-05-13 16:52:03','2023-05-13 16:52:03');
INSERT INTO company_table (id_companyid,company,created,modified, null, null, null, null) VALUES ('690885da-41bd-47bb-9daa-2671bcef08a8','Weyr Associates LLC','2024-02-20 10:53:12','2024-02-20 10:53:12');
INSERT INTO company_table (id_companyid,company,created,modified, null, null, null, null) VALUES ('322eb922-5a7a-44e0-9c53-159b9ea63878','CO Animal Health Laboratory','2023-04-02 21:24:16','2023-04-02 21:24:16');
INSERT INTO company_table (id_companyid,company,created,modified, null, null, null, null) VALUES ('665016c8-5ca8-4d32-8033-d7ba96c92871','CSU Fort Collins Laboratory','2023-04-02 21:24:16','2023-04-02 21:24:16');
INSERT INTO company_table (id_companyid,company,created,modified, null, null, null, null) VALUES ('6fe592a6-06db-45b9-aa4f-262fc0131568','Rocky Ford Vet Diag. Lab','2023-04-02 21:24:16','2023-04-02 21:24:16');
INSERT INTO company_table (id_companyid,company,created,modified, null, null, null, null) VALUES ('f8680404-08d0-4b5d-8454-b3f1f88916b8','CSU Western Slope Vet.Diag. Lab','2023-04-02 21:24:16','2023-04-02 21:24:16');
INSERT INTO company_table (id_companyid,company,created,modified, null, null, null, null) VALUES ('9917e913-4c44-432a-b946-bce5d9d5575f','Gene Check Inc.','2023-04-02 21:24:16','2023-04-02 21:24:16');
INSERT INTO company_table (id_companyid,company,created,modified, null, null, null, null) VALUES ('c46a6034-0d65-490f-a7db-ba7cdb5ba22f','Flock 54 Superior Farms','2023-04-02 21:24:16','2023-04-02 21:24:16');
INSERT INTO company_table (id_companyid,company,created,modified, null, null, null, null) VALUES ('7d3e2fa2-c8da-4dba-910d-e0d2d29ca3e7','National Veterinary Services Laboratories-Ames','2024-07-22 07:51:18','2024-07-22 07:51:18');
INSERT INTO company_table (id_companyid,company,created,modified, null, null, null, null) VALUES ('d2eb2274-865e-44f7-b2a0-9c85ac24664c','Iowa State University','2024-07-22 07', '51', '18,2024-07-22 07', '51', '18');
INSERT INTO company_table (id_companyid,company,created,modified, null, null, null, null) VALUES ('54cd4831-14b4-4cdd-81a5-c816a6da1503','LSU School of Veterinary Medicine','2024-07-22 07:51:18','2024-07-22 07:51:18');
INSERT INTO company_table (id_companyid,company,created,modified, null, null, null, null) VALUES ('77070f4b-decc-4b9d-a705-0c561c7b6c6c','National Sheep Improvement Program','2024-09-30 14:08:10','2024-09-30 14:08:10');
INSERT INTO company_table (id_companyid,company,created,modified, null, null, null, null) VALUES ('169d93f1-7725-4904-be97-fcc4b417c1bd','NAGP','2023-02-24 21:42:29','2023-02-24 21:42:29');
INSERT INTO company_table (id_companyid,company,created,modified, null, null, null, null) VALUES ('408318f9-0134-4f5e-b30a-e00120e661d0','Desert Weyr, LLC','2023-02-24 21:42:29','2023-02-24 21:42:29');
INSERT INTO company_table (id_companyid,company,created,modified, null, null, null, null) VALUES ('3a7e2399-17fd-4a8f-af43-d66fde9e0539','American Black Welsh Mountain Sheep Association','2023-02-24 21:42:29','2023-02-24 21:42:29');
INSERT INTO company_table (id_companyid,company,created,modified, null, null, null, null) VALUES ('dc9ffa44-049c-4b34-8430-61a442bbe025','American Chocolate Welsh Mountain Sheep Association','2023-02-24 21:42:29','2023-02-24 21:42:29');
INSERT INTO company_table (id_companyid,company,created,modified, null, null, null, null) VALUES ('d2122a99-b1c1-419f-8e18-28e1112dc7a8','American White Welsh Mountain Sheep Association','2023-02-24 21:42:29','2023-02-24 21:42:29');

INSERT INTO company_website_table (id_companywebsiteid, id_companyid, company_website, created, modified) VALUES ('95bd7784-0772-474b-b611-84a14deae6f2', 'e76333d0-4787-4aa0-b816-0ddbf273a634', 'optimallivestock.com', '2023-04-14 14:52:45', '2023-04-14 14:52:45');
INSERT INTO company_website_table (id_companywebsiteid, id_companyid, company_website, created, modified) VALUES ('88896973-6b62-4da5-8a59-388a0fcdfe1f', '690885da-41bd-47bb-9daa-2671bcef08a8', 'www.AnimalTrakker.com', '2023-04-14 14:52:45', '2023-04-14 14:52:45');
INSERT INTO company_website_table (id_companywebsiteid, id_companyid, company_website, created, modified) VALUES ('7fbd39bd-fef5-49b7-b38e-6361e3e9573a', '9917e913-4c44-432a-b946-bce5d9d5575f', 'www.GeneCheck.com', '2023-04-14 14:52:45', '2023-04-14 14:52:45');
INSERT INTO company_website_table (id_companywebsiteid, id_companyid, company_website, created, modified) VALUES ('44360650-4c11-489b-8601-d384f4f0d43d', 'c46a6034-0d65-490f-a7db-ba7cdb5ba22f', 'www.flock54.com', '2023-04-14 14:52:45', '2023-04-14 14:52:45');

INSERT INTO contact_company_table (id_contactcompanyid, id_contactid, id_companyid, created, modified) VALUES ('01e03f9d-5ced-475e-bb2f-f119050dcf89', 'cf384ce6-ff40-4e83-b898-67f9159717f3', '408318f9-0134-4f5e-b30a-e00120e661d0', '2023-02-24 14:42:28', '2023-02-24 14:42:28');
INSERT INTO contact_company_table (id_contactcompanyid, id_contactid, id_companyid, created, modified) VALUES ('116cab32-78b1-4564-a14f-a5d177e1a8a6', '0b597046-751d-4429-aefb-370dff913425', 'e76333d0-4787-4aa0-b816-0ddbf273a634', '2023-02-24 14:42:28', '2023-02-24 14:42:28');
INSERT INTO contact_company_table (id_contactcompanyid, id_contactid, id_companyid, created, modified) VALUES ('13fe4ddd-7ab7-4422-bfa5-219b632ded5f', 'cf384ce6-ff40-4e83-b898-67f9159717f3', '690885da-41bd-47bb-9daa-2671bcef08a8', '2023-02-24 14:42:28', '2023-02-24 14:42:28');
INSERT INTO contact_company_table (id_contactcompanyid, id_contactid, id_companyid, created, modified) VALUES ('1f37fdf3-fcac-41f8-ac08-bca9ab708de4', '515f2074-45aa-4e95-aa7b-c785fb6b290c', '322eb922-5a7a-44e0-9c53-159b9ea63878', '2024-06-07 14:40:09', '2024-06-07 14:40:09');
INSERT INTO contact_company_table (id_contactcompanyid, id_contactid, id_companyid, created, modified) VALUES ('224b07d8-3aa8-4117-980c-3cd74b329e86', '5044b591-4931-4522-bc92-bb4f7d19f629', 'c46a6034-0d65-490f-a7db-ba7cdb5ba22f', '2024-06-07 14:40:09', '2024-06-07 14:40:09');
INSERT INTO contact_company_table (id_contactcompanyid, id_contactid, id_companyid, created, modified) VALUES ('832644f2-b31b-4a62-871a-218324677350', 'cb84e893-1c3a-4198-94e5-abede5df9d87', 'd2eb2274-865e-44f7-b2a0-9c85ac24664c', '2024-07-22 07:51:18', '2024-07-22 07:51:18');
INSERT INTO contact_company_table (id_contactcompanyid, id_contactid, id_companyid, created, modified) VALUES ('f3f5990e-96c3-40ef-9796-8d0409935cf6', '9a70430e-d65a-4a82-b5d1-4ac85a201995', '54cd4831-14b4-4cdd-81a5-c816a6da1503', '2024-07-22 07:51:18', '2024-07-22 07:51:18');

INSERT INTO contact_email_table (id_contactemailid, id_contactid, id_emailtypeid, contact_email, created, modified) VALUES ('9d416241-06a1-40a5-ad79-b427d40decab', '0b597046-751d-4429-aefb-370dff913425', 'af3408ba-d8dd-4189-9091-21c17f374ea1', 'geri.parsons@optimalag.com', '2024-02-25 12:39:36', '2024-02-25 12:39:36');
INSERT INTO contact_email_table (id_contactemailid, id_contactid, id_emailtypeid, contact_email, created, modified) VALUES ('65a0462c-760a-4875-863a-91bfb12b82fa', '914b5b57-bfdc-4cff-b15e-c7f9cf57fddf', '351dfa5c-be92-4d8f-97e2-ec0fbebfdd4b', 'support@animaltrakker.com', '2024-02-25 12:39:36', '2024-02-25 12:39:36');
INSERT INTO contact_email_table (id_contactemailid, id_contactid, id_emailtypeid, contact_email, created, modified) VALUES ('be8dc247-9eb3-4ec0-8b14-4928c189aa27', '5044b591-4931-4522-bc92-bb4f7d19f629', 'af3408ba-d8dd-4189-9091-21c17f374ea1', 'karissa.isaacs@superiorfarms.com', '2024-02-25 12:39:36', '2024-02-25 12:39:36');

INSERT INTO contact_premise_table (id_contactpremiseid, id_contactid, id_premiseid, start_premise_use, end_premise_use, created, modified) VALUES ('875bd006-2899-40fa-b178-fc41362813d3', 'cf384ce6-ff40-4e83-b898-67f9159717f3', '5212bfa2-2a75-47c7-9a04-975dc5d0cec2', '2000-10-19', '', '2024-02-22 13:21:35', '2024-02-22 13:21:35');
INSERT INTO contact_premise_table (id_contactpremiseid, id_contactid, id_premiseid, start_premise_use, end_premise_use, created, modified) VALUES ('75aeb476-35ed-42bb-8285-c60a2411106f', '0b597046-751d-4429-aefb-370dff913425', 'ea386787-b020-4b62-bb82-d5606d953834', '2020-01-01', '2023-12-21', '2023-02-26 10:58:51', '2023-06-17 13:40:59');
INSERT INTO contact_premise_table (id_contactpremiseid, id_contactid, id_premiseid, start_premise_use, end_premise_use, created, modified) VALUES ('64e81927-cf92-4715-8b1c-e1346d1379c4', '515f2074-45aa-4e95-aa7b-c785fb6b290c', '7f69ed4d-dd08-42db-b9e2-5bfd904ac4ab', '2020-01-01', '', '2023-02-26 10:58:51', '2023-02-26 10:58:51');
INSERT INTO contact_premise_table (id_contactpremiseid, id_contactid, id_premiseid, start_premise_use, end_premise_use, created, modified) VALUES ('704785bb-cfe6-43bd-8317-9a031df8c862', '5044b591-4931-4522-bc92-bb4f7d19f629', '6cffd0ba-642c-47d0-8d55-2dbc2a2fcc67', '2020-01-01', '', '2023-02-26 10:58:51', '2023-02-26 10:58:51');
INSERT INTO contact_premise_table (id_contactpremiseid, id_contactid, id_premiseid, start_premise_use, end_premise_use, created, modified) VALUES ('a5bf1580-0f19-4026-9409-1a8dfd78fcaf', '0b597046-751d-4429-aefb-370dff913425', 'a03d6eb9-8dc0-4de6-81ea-f12593d1f1a0', '2023-12-21', '', '2024-12-15 08:25:24', '2024-12-15 08:25:24');

INSERT INTO contact_table (id_contactid, contact_last_name, contact_first_name, contact_middle_name, id_contacttitleid, created, modified) VALUES ('cf384ce6-ff40-4e83-b898-67f9159717f3', 'McGuire', 'Kenyon and Eugenie', '', '', '2023-02-24 21:47:50', '2023-02-24 21:47:50');
INSERT INTO contact_table (id_contactid, contact_last_name, contact_first_name, contact_middle_name, id_contacttitleid, created, modified) VALUES ('7b8bfd81-3021-401a-a174-9ec109a36e2e', 'Unknown', '', '', '', '2023-02-24 21:47:50', '2023-02-24 21:47:50');
INSERT INTO contact_table (id_contactid, contact_last_name, contact_first_name, contact_middle_name, id_contacttitleid, created, modified) VALUES ('0b597046-751d-4429-aefb-370dff913425', 'Parsons', 'Geri', '', '', '2023-02-24 21:47:50', '2023-02-24 21:47:50');
INSERT INTO contact_table (id_contactid, contact_last_name, contact_first_name, contact_middle_name, id_contacttitleid, created, modified) VALUES ('515f2074-45aa-4e95-aa7b-c785fb6b290c', 'Brigner', 'Tiffany', '', '', '2023-04-02 21:30:27', '2023-04-02 21:30:27');
INSERT INTO contact_table (id_contactid, contact_last_name, contact_first_name, contact_middle_name, id_contacttitleid, created, modified) VALUES ('5044b591-4931-4522-bc92-bb4f7d19f629', 'Isaacs', 'Karissa', '', '', '2023-04-02 21:30:27', '2023-04-02 21:30:27');
INSERT INTO contact_table (id_contactid, contact_last_name, contact_first_name, contact_middle_name, id_contacttitleid, created, modified) VALUES ('cb84e893-1c3a-4198-94e5-abede5df9d87', 'Zhang', 'Qijing', '', 'c0e24183-c1c5-4a68-aea9-5a339fdee58b', '2024-07-22 07:51:18', '2024-07-22 07:51:18');
INSERT INTO contact_table (id_contactid, contact_last_name, contact_first_name, contact_middle_name, id_contacttitleid, created, modified) VALUES ('9a70430e-d65a-4a82-b5d1-4ac85a201995', 'Vatta', 'Adriano', '', 'c0e24183-c1c5-4a68-aea9-5a339fdee58b', '2024-07-22 07:51:18', '2024-07-22 07:51:18');
INSERT INTO contact_table (id_contactid, contact_last_name, contact_first_name, contact_middle_name, id_contacttitleid, created, modified) VALUES ('914b5b57-bfdc-4cff-b15e-c7f9cf57fddf', 'McGuire', 'Oogie', '', '', '2023-09-20 10:47:00', '2023-09-20 10:47:00');

INSERT INTO contact_title_table (id_contacttitleid, contact_title, contact_title_display_order, created, modified) VALUES ('765cd7d9-3f8f-49c5-bffe-7aa736937f60', 'Mr.', '3', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO contact_title_table (id_contacttitleid, contact_title, contact_title_display_order, created, modified) VALUES ('4e5a66c5-a942-4d33-9cf4-102ae6745b92', 'Ms.', '1', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO contact_title_table (id_contacttitleid, contact_title, contact_title_display_order, created, modified) VALUES ('edb24383-74d1-457d-88da-5b50dbbd690a', 'Mrs.', '2', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO contact_title_table (id_contacttitleid, contact_title, contact_title_display_order, created, modified) VALUES ('11d94a75-f9ee-4f87-9459-dd25dd3aa64e', 'Mr. and Mrs.', '4', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO contact_title_table (id_contacttitleid, contact_title, contact_title_display_order, created, modified) VALUES ('c0e24183-c1c5-4a68-aea9-5a339fdee58b', 'Dr.', '5', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO contact_title_table (id_contacttitleid, contact_title, contact_title_display_order, created, modified) VALUES ('254102b9-04fc-4a56-9ebc-306587b67c2f', 'Unknown', '6', '2024-02-18 14:37:57', '2024-02-18 14:37:57');

INSERT INTO country_table (id_countryid, country_name, country_abbrev, country_eid_prefix, country_name_display_order, created, modified) VALUES ('b41f2392-2517-459d-b074-464d6915fafa', 'United States', 'US', '840', '1', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO country_table (id_countryid, country_name, country_abbrev, country_eid_prefix, country_name_display_order, created, modified) VALUES ('f3db0f74-b3b6-472f-9a6c-53e0a42bdd59', 'Canada', 'CAN', '124', '2', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO country_table (id_countryid, country_name, country_abbrev, country_eid_prefix, country_name_display_order, created, modified) VALUES ('3cbe355a-b195-4ec2-aad6-e5ec3b5a12a7', 'United Kingdom', 'UK', '826', '3', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO country_table (id_countryid, country_name, country_abbrev, country_eid_prefix, country_name_display_order, created, modified) VALUES ('e262d3eb-ca54-4204-a817-1fccbc1c70ec', 'Mexico', 'MEX', '484', '4', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO country_table (id_countryid, country_name, country_abbrev, country_eid_prefix, country_name_display_order, created, modified) VALUES ('a25f7635-694c-4430-9d2e-5fdeb113bd82', 'Australia', 'AUS', '036', '5', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO country_table (id_countryid, country_name, country_abbrev, country_eid_prefix, country_name_display_order, created, modified) VALUES ('288da6f7-292c-4f2d-8863-784c02878379', 'New Zealand', 'NZL', '554', '6', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO country_table (id_countryid, country_name, country_abbrev, country_eid_prefix, country_name_display_order, created, modified) VALUES ('6fad67f9-26ff-40cf-9f22-f3dd7fe8525c', 'Switzerland', 'CH', '756', '7', '2024-05-20 05:15:57', '2024-05-20 05:15:57');

INSERT INTO county_table (id_countyid, county_name, county_abbrev, id_stateid, county_name_display_order, created, modified) VALUES ('224ebd68-b3bf-4cd0-a5ac-8f2f5052ab2f', 'Adams', 'AD', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '1', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO county_table (id_countyid, county_name, county_abbrev, id_stateid, county_name_display_order, created, modified) VALUES ('16338ad2-434c-48b3-905c-774b00f4466c', 'Alamosa', 'AL', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '2', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO county_table (id_countyid, county_name, county_abbrev, id_stateid, county_name_display_order, created, modified) VALUES ('b3ea6e79-c23c-4bad-9e72-0dfbd9094f82', 'Arapahoe', 'AR', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '3', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO county_table (id_countyid, county_name, county_abbrev, id_stateid, county_name_display_order, created, modified) VALUES ('6eed4174-1b22-4473-af14-072c472aa18e', 'Archuleta', 'AU', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '4', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO county_table (id_countyid, county_name, county_abbrev, id_stateid, county_name_display_order, created, modified) VALUES ('c98abb4f-ea5d-4ebf-8035-4d124abdb4c8', 'Baca', 'BC', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '5', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO county_table (id_countyid, county_name, county_abbrev, id_stateid, county_name_display_order, created, modified) VALUES ('3f85898b-a96a-4433-b7de-d729bc12ebb8', 'Bent', 'BN', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '6', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO county_table (id_countyid, county_name, county_abbrev, id_stateid, county_name_display_order, created, modified) VALUES ('3bae9fcf-1f45-47ad-95ea-bb4ec414261c', 'Boulder', 'BL', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '7', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO county_table (id_countyid, county_name, county_abbrev, id_stateid, county_name_display_order, created, modified) VALUES ('2c0ccac2-ef8e-418b-86ce-e366e4e8fee6', 'Broomfield', 'BR', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '8', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO county_table (id_countyid, county_name, county_abbrev, id_stateid, county_name_display_order, created, modified) VALUES ('5ee1aa5d-e06d-4656-a296-94a87fc1963e', 'Chaffee', 'CF', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '9', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO county_table (id_countyid, county_name, county_abbrev, id_stateid, county_name_display_order, created, modified) VALUES ('7203a87c-2f17-4cec-967b-f74e9473b962', 'Cheyenne', 'CY', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '10', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO county_table (id_countyid, county_name, county_abbrev, id_stateid, county_name_display_order, created, modified) VALUES ('1a977a02-8845-4ad4-bda5-6d79272aeaa6', 'Clear Creek', 'CC', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '11', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO county_table (id_countyid, county_name, county_abbrev, id_stateid, county_name_display_order, created, modified) VALUES ('178f7bae-72cf-4387-a5ae-2d6c253b9713', 'Conejos', 'CN', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '12', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO county_table (id_countyid, county_name, county_abbrev, id_stateid, county_name_display_order, created, modified) VALUES ('e3966e0b-a51e-4ec4-bd00-16c71434f3da', 'Costilla', 'CS', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '13', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO county_table (id_countyid, county_name, county_abbrev, id_stateid, county_name_display_order, created, modified) VALUES ('d4eebb63-b944-425b-b988-6b23d3c1042c', 'Crowley', 'CR', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '14', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO county_table (id_countyid, county_name, county_abbrev, id_stateid, county_name_display_order, created, modified) VALUES ('e2edb56a-3601-43d0-adaa-9153ee94ab5c', 'Custer', 'CT', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '15', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO county_table (id_countyid, county_name, county_abbrev, id_stateid, county_name_display_order, created, modified) VALUES ('d27cd52c-d066-4338-86d1-3252b6a2c132', 'Delta', 'DL', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '16', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO county_table (id_countyid, county_name, county_abbrev, id_stateid, county_name_display_order, created, modified) VALUES ('8feed707-5b1f-4efe-848a-c95cd03124a6', 'Denver', 'DN', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '17', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO county_table (id_countyid, county_name, county_abbrev, id_stateid, county_name_display_order, created, modified) VALUES ('31d51af0-9a21-4056-91b0-1cdbb35962be', 'Dolores', 'DO', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '18', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO county_table (id_countyid, county_name, county_abbrev, id_stateid, county_name_display_order, created, modified) VALUES ('454624f5-d8d0-490f-9c11-52f9d26a56f6', 'Douglas', 'DG', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '19', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO county_table (id_countyid, county_name, county_abbrev, id_stateid, county_name_display_order, created, modified) VALUES ('9f030be6-01f4-48ca-908f-e17d3cd3c08f', 'Eagle', 'EG', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '20', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO county_table (id_countyid, county_name, county_abbrev, id_stateid, county_name_display_order, created, modified) VALUES ('fcace27a-fc8e-4c5a-bb53-5c3af6b1795c', 'El Paso', 'EP', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '21', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO county_table (id_countyid, county_name, county_abbrev, id_stateid, county_name_display_order, created, modified) VALUES ('5a9d3176-1047-4cf6-8666-443c0dcfa35f', 'Elbert', 'EL', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '22', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO county_table (id_countyid, county_name, county_abbrev, id_stateid, county_name_display_order, created, modified) VALUES ('c99b3e30-bb29-4dc8-b2a7-de2b0cc10ccb', 'Fremont', 'FR', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '23', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO county_table (id_countyid, county_name, county_abbrev, id_stateid, county_name_display_order, created, modified) VALUES ('b783e180-38ad-4ba8-9879-9420e9bfbd20', 'Garfield', 'GF', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '24', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO county_table (id_countyid, county_name, county_abbrev, id_stateid, county_name_display_order, created, modified) VALUES ('3c57432b-9985-404c-a9c0-239eadbf21e1', 'Gilpin', 'GP', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '25', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO county_table (id_countyid, county_name, county_abbrev, id_stateid, county_name_display_order, created, modified) VALUES ('d957e3c5-4ca9-47ee-903e-ca8b78d97a0c', 'Grand', 'GR', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '26', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO county_table (id_countyid, county_name, county_abbrev, id_stateid, county_name_display_order, created, modified) VALUES ('cb1f8d2f-701d-4c2e-b649-41bd892664da', 'Gunnison', 'GU', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '27', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO county_table (id_countyid, county_name, county_abbrev, id_stateid, county_name_display_order, created, modified) VALUES ('f29e668f-8154-4ae8-8e10-5235d080b951', 'Hinsdale', 'HN', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '28', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO county_table (id_countyid, county_name, county_abbrev, id_stateid, county_name_display_order, created, modified) VALUES ('67de8bc0-ea8a-4af5-bf13-44c93198fdfe', 'Huerfano', 'HF', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '29', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO county_table (id_countyid, county_name, county_abbrev, id_stateid, county_name_display_order, created, modified) VALUES ('9fd05372-a4be-401f-910a-84abc7fe7e7d', 'Jackson', 'JL', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '30', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO county_table (id_countyid, county_name, county_abbrev, id_stateid, county_name_display_order, created, modified) VALUES ('8056580e-f3e3-4206-82e0-16ccee5388af', 'Jefferson', 'JF', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '31', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO county_table (id_countyid, county_name, county_abbrev, id_stateid, county_name_display_order, created, modified) VALUES ('1e7c82a9-1f87-4d7c-b148-f33e2af10eb2', 'Kiowa', 'KI', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '32', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO county_table (id_countyid, county_name, county_abbrev, id_stateid, county_name_display_order, created, modified) VALUES ('fa00421f-9e7e-4f80-a049-9464ff8337a1', 'Kit Carson', 'KC', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '33', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO county_table (id_countyid, county_name, county_abbrev, id_stateid, county_name_display_order, created, modified) VALUES ('3548d6d2-d6d5-43ab-8e47-75a77d25c4bb', 'La Plata', 'LP', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '40', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO county_table (id_countyid, county_name, county_abbrev, id_stateid, county_name_display_order, created, modified) VALUES ('f8b13552-7b1c-47fc-b078-530b51efbee5', 'Lake', 'LK', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '35', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO county_table (id_countyid, county_name, county_abbrev, id_stateid, county_name_display_order, created, modified) VALUES ('82a984fa-855d-4864-a77e-3c87449d5653', 'Larimer', 'LR', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '36', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO county_table (id_countyid, county_name, county_abbrev, id_stateid, county_name_display_order, created, modified) VALUES ('992fee7b-1802-43f1-abaa-f99c03585b0b', 'Las Animas', 'LA', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '37', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO county_table (id_countyid, county_name, county_abbrev, id_stateid, county_name_display_order, created, modified) VALUES ('44741d01-f2b0-49ed-8881-7f10709c4362', 'Lincoln', 'LN', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '38', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO county_table (id_countyid, county_name, county_abbrev, id_stateid, county_name_display_order, created, modified) VALUES ('649acbda-4430-4803-8e7d-4874237ea8c8', 'Logan', 'LO', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '39', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO county_table (id_countyid, county_name, county_abbrev, id_stateid, county_name_display_order, created, modified) VALUES ('f8d1aab1-628e-4f48-a938-6b172da88dca', 'Mesa', 'ME', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '40', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO county_table (id_countyid, county_name, county_abbrev, id_stateid, county_name_display_order, created, modified) VALUES ('b7b481dc-68c7-4b62-8801-26e7f221ed16', 'Mineral', 'MN', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '41', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO county_table (id_countyid, county_name, county_abbrev, id_stateid, county_name_display_order, created, modified) VALUES ('09e96715-9a2d-4e5c-9088-6e884fa4923a', 'Moffat', 'MF', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '42', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO county_table (id_countyid, county_name, county_abbrev, id_stateid, county_name_display_order, created, modified) VALUES ('9c4ce0b2-0f15-4260-adb5-01d0a808ee80', 'Montezuma', 'MZ', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '43', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO county_table (id_countyid, county_name, county_abbrev, id_stateid, county_name_display_order, created, modified) VALUES ('e678ddf8-5062-4c8c-8f64-1c313e6a54e6', 'Montrose', 'MO', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '44', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO county_table (id_countyid, county_name, county_abbrev, id_stateid, county_name_display_order, created, modified) VALUES ('0bc1d66d-a851-4bb8-9e07-19dc253bbfbe', 'Morgan', 'MR', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '45', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO county_table (id_countyid, county_name, county_abbrev, id_stateid, county_name_display_order, created, modified) VALUES ('0f6731c9-39a1-4eb4-aefd-c3c733fd40da', 'Otero', 'OT', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '46', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO county_table (id_countyid, county_name, county_abbrev, id_stateid, county_name_display_order, created, modified) VALUES ('1dc19f3c-5071-42d8-91eb-e5c405de5ac2', 'Ouray', 'OU', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '47', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO county_table (id_countyid, county_name, county_abbrev, id_stateid, county_name_display_order, created, modified) VALUES ('2d720f8a-2e99-408f-8a42-4fcb5f2d0d0f', 'Park', 'PK', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '48', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO county_table (id_countyid, county_name, county_abbrev, id_stateid, county_name_display_order, created, modified) VALUES ('6f5821e7-13ae-4eb8-8525-e35b16ee5b97', 'Phillips', 'PH', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '49', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO county_table (id_countyid, county_name, county_abbrev, id_stateid, county_name_display_order, created, modified) VALUES ('aca12972-00cb-407c-823d-92128ac6742a', 'Pitkin', 'PT', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '50', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO county_table (id_countyid, county_name, county_abbrev, id_stateid, county_name_display_order, created, modified) VALUES ('cf43897e-5594-4b6b-ae80-f51bfb73cc0c', 'Prowers', 'PR', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '51', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO county_table (id_countyid, county_name, county_abbrev, id_stateid, county_name_display_order, created, modified) VALUES ('ff407a6b-9b2b-4eba-b72b-258af78b7308', 'Pueblo', 'PB', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '52', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO county_table (id_countyid, county_name, county_abbrev, id_stateid, county_name_display_order, created, modified) VALUES ('992eb214-1f3c-4ef5-a90d-5c9c7880d185', 'Rio Blanco', 'RB', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '53', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO county_table (id_countyid, county_name, county_abbrev, id_stateid, county_name_display_order, created, modified) VALUES ('668ebba7-ecd7-46db-af0e-4dc4754f97de', 'Rio Grande', 'RG', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '54', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO county_table (id_countyid, county_name, county_abbrev, id_stateid, county_name_display_order, created, modified) VALUES ('420e818f-f395-4f3d-b03f-22f740000205', 'Routt', 'RT', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '55', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO county_table (id_countyid, county_name, county_abbrev, id_stateid, county_name_display_order, created, modified) VALUES ('08f9db8b-2282-4713-8967-fa7bd2fdb7d4', 'Saguache', 'SA', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '56', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO county_table (id_countyid, county_name, county_abbrev, id_stateid, county_name_display_order, created, modified) VALUES ('0fca6681-7b68-475f-bd22-32a5208a9abe', 'San Juan', 'SJ', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '57', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO county_table (id_countyid, county_name, county_abbrev, id_stateid, county_name_display_order, created, modified) VALUES ('9645275b-428f-4cc5-8cc9-fc566efaacf8', 'San Miguel', 'SM', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '58', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO county_table (id_countyid, county_name, county_abbrev, id_stateid, county_name_display_order, created, modified) VALUES ('7492eaf5-a702-456f-8d72-0fd910affdf1', 'Sedgwick', 'SE', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '59', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO county_table (id_countyid, county_name, county_abbrev, id_stateid, county_name_display_order, created, modified) VALUES ('59337ac3-9e1b-480b-adc1-9e1da1330ffd', 'Summit', 'ST', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '60', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO county_table (id_countyid, county_name, county_abbrev, id_stateid, county_name_display_order, created, modified) VALUES ('fa1d5efe-22fc-4ab2-b544-75136fd1457c', 'Teller', 'TL', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '61', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO county_table (id_countyid, county_name, county_abbrev, id_stateid, county_name_display_order, created, modified) VALUES ('f003f324-a17d-4780-b4b3-475187d29302', 'Washington', 'WA', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '62', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO county_table (id_countyid, county_name, county_abbrev, id_stateid, county_name_display_order, created, modified) VALUES ('89c517ef-f0b8-44e4-bde5-50d66be90b1b', 'Weld', 'WE', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '63', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO county_table (id_countyid, county_name, county_abbrev, id_stateid, county_name_display_order, created, modified) VALUES ('3513393d-fb5e-44f3-b6fc-9170036c3629', 'Yuma', 'YU', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '64', '2023-09-17 10:26:51', '2023-09-17 10:26:51');

INSERT INTO custom_evaluation_traits_table (id_customevaluationtraitsid, id_evaluationtraitid, custom_evaluation_item, custom_evaluation_order, created, modified) VALUES ('8a67915a-7f98-4809-ae3c-419dde1dffe7', 'f8e01215-e228-45d7-ac1a-cd7b1ff8419f', 'Engorged Vulva', '2', '2023-04-14 21:22:42', '2023-04-14 21:22:42');
INSERT INTO custom_evaluation_traits_table (id_customevaluationtraitsid, id_evaluationtraitid, custom_evaluation_item, custom_evaluation_order, created, modified) VALUES ('7525268b-3847-4cb0-8328-bcc85f3346de', 'f8e01215-e228-45d7-ac1a-cd7b1ff8419f', 'Mucus Present', '3', '2023-04-14 21:22:42', '2023-04-14 21:22:42');
INSERT INTO custom_evaluation_traits_table (id_customevaluationtraitsid, id_evaluationtraitid, custom_evaluation_item, custom_evaluation_order, created, modified) VALUES ('98830d78-d1f1-451d-83e3-2c05a45add9e', 'f8e01215-e228-45d7-ac1a-cd7b1ff8419f', 'Both Engorged Vulva & Mucus', '4', '2023-04-14 21:22:42', '2023-04-14 21:22:42');
INSERT INTO custom_evaluation_traits_table (id_customevaluationtraitsid, id_evaluationtraitid, custom_evaluation_item, custom_evaluation_order, created, modified) VALUES ('53ce5393-f389-47ec-808c-832837f72f19', 'f8e01215-e228-45d7-ac1a-cd7b1ff8419f', 'None', '1', '2023-04-14 21:22:42', '2023-04-14 21:22:42');
INSERT INTO custom_evaluation_traits_table (id_customevaluationtraitsid, id_evaluationtraitid, custom_evaluation_item, custom_evaluation_order, created, modified) VALUES ('62da608e-47fc-43e3-a40d-cd11b8fa50bd', '72a721eb-9738-4023-b910-93af6e33386d', 'Pregnant', '1', '2023-04-14 21:22:42', '2023-04-14 21:22:42');
INSERT INTO custom_evaluation_traits_table (id_customevaluationtraitsid, id_evaluationtraitid, custom_evaluation_item, custom_evaluation_order, created, modified) VALUES ('684d3420-d62d-4529-a738-7a9d70270e54', '72a721eb-9738-4023-b910-93af6e33386d', 'Unsure', '2', '2023-04-14 21:22:42', '2023-04-14 21:22:42');
INSERT INTO custom_evaluation_traits_table (id_customevaluationtraitsid, id_evaluationtraitid, custom_evaluation_item, custom_evaluation_order, created, modified) VALUES ('5749d153-d1cf-41d3-9696-2bfa984d6e9a', '72a721eb-9738-4023-b910-93af6e33386d', 'Not Pregnant', '3', '2023-04-14 21:22:42', '2023-04-14 21:22:42');
INSERT INTO custom_evaluation_traits_table (id_customevaluationtraitsid, id_evaluationtraitid, custom_evaluation_item, custom_evaluation_order, created, modified) VALUES ('0335479a-56d1-4425-b9fa-b2f569b099ed', '72a721eb-9738-4023-b910-93af6e33386d', 'Not Scanned', '4', '2023-04-14 21:22:42', '2023-04-14 21:22:42');
INSERT INTO custom_evaluation_traits_table (id_customevaluationtraitsid, id_evaluationtraitid, custom_evaluation_item, custom_evaluation_order, created, modified) VALUES ('fa4b9e07-68a1-449f-bc19-a69a7a3bd30d', '5e372585-ce1d-4bb6-893a-c765b915b882', 'Unassisted', '1', '2023-04-14 21:22:42', '2023-04-14 21:22:42');
INSERT INTO custom_evaluation_traits_table (id_customevaluationtraitsid, id_evaluationtraitid, custom_evaluation_item, custom_evaluation_order, created, modified) VALUES ('49b61002-6d12-4a88-ab1d-5f77fb52a8c8', '5e372585-ce1d-4bb6-893a-c765b915b882', 'Easy Pull', '2', '2023-04-14 21:22:42', '2023-04-14 21:22:42');
INSERT INTO custom_evaluation_traits_table (id_customevaluationtraitsid, id_evaluationtraitid, custom_evaluation_item, custom_evaluation_order, created, modified) VALUES ('5549d370-19ea-4371-a1ca-e4555a0a2995', '5e372585-ce1d-4bb6-893a-c765b915b882', 'Hard Pull', '3', '2023-04-14 21:22:42', '2023-04-14 21:22:42');
INSERT INTO custom_evaluation_traits_table (id_customevaluationtraitsid, id_evaluationtraitid, custom_evaluation_item, custom_evaluation_order, created, modified) VALUES ('f3415ee7-2acc-4c98-86d6-837395cd601b', '5e372585-ce1d-4bb6-893a-c765b915b882', 'Malpresentation', '4', '2023-04-14 21:22:42', '2023-04-14 21:22:42');
INSERT INTO custom_evaluation_traits_table (id_customevaluationtraitsid, id_evaluationtraitid, custom_evaluation_item, custom_evaluation_order, created, modified) VALUES ('8d6f488a-b8b4-4e30-bb70-38d09e2fe825', '5e372585-ce1d-4bb6-893a-c765b915b882', 'Veterinary Assistance', '5', '2023-04-14 21:22:42', '2023-04-14 21:22:42');
INSERT INTO custom_evaluation_traits_table (id_customevaluationtraitsid, id_evaluationtraitid, custom_evaluation_item, custom_evaluation_order, created, modified) VALUES ('bd51ab7b-98e6-4116-b7e7-229f925531cc', 'bafda80d-d004-400b-9fca-f97d609fd62c', 'No Udder', '1', '2023-04-14 21:22:42', '2023-04-14 21:22:42');
INSERT INTO custom_evaluation_traits_table (id_customevaluationtraitsid, id_evaluationtraitid, custom_evaluation_item, custom_evaluation_order, created, modified) VALUES ('0f657f75-210e-4e15-a98e-78dc23f9db8d', 'bafda80d-d004-400b-9fca-f97d609fd62c', 'Small Udder', '2', '2023-04-14 21:22:42', '2023-04-14 21:22:42');
INSERT INTO custom_evaluation_traits_table (id_customevaluationtraitsid, id_evaluationtraitid, custom_evaluation_item, custom_evaluation_order, created, modified) VALUES ('555c75b1-660d-4a6d-a00f-2ac12130e322', 'bafda80d-d004-400b-9fca-f97d609fd62c', 'Medium Udder', '3', '2023-04-14 21:22:42', '2023-04-14 21:22:42');
INSERT INTO custom_evaluation_traits_table (id_customevaluationtraitsid, id_evaluationtraitid, custom_evaluation_item, custom_evaluation_order, created, modified) VALUES ('42d87e9d-be41-4296-bd2f-fb7e36030f2b', 'bafda80d-d004-400b-9fca-f97d609fd62c', 'Large Udder', '4', '2023-04-14 21:22:42', '2023-04-14 21:22:42');
INSERT INTO custom_evaluation_traits_table (id_customevaluationtraitsid, id_evaluationtraitid, custom_evaluation_item, custom_evaluation_order, created, modified) VALUES ('ff497d06-c288-4978-b75b-5862451796c5', 'c00505e5-9d8b-48d6-b6fd-84cdb3c65127', 'Not Tested', '1', '2023-04-14 21:22:42', '2023-04-14 21:22:42');
INSERT INTO custom_evaluation_traits_table (id_customevaluationtraitsid, id_evaluationtraitid, custom_evaluation_item, custom_evaluation_order, created, modified) VALUES ('ccd30208-c613-4fea-80ee-37f801e1a0f4', 'c00505e5-9d8b-48d6-b6fd-84cdb3c65127', 'No Suck', '2', '2023-04-14 21:22:42', '2023-04-14 21:22:42');
INSERT INTO custom_evaluation_traits_table (id_customevaluationtraitsid, id_evaluationtraitid, custom_evaluation_item, custom_evaluation_order, created, modified) VALUES ('299a716c-4597-4dff-8a88-7980e7ce36d0', 'c00505e5-9d8b-48d6-b6fd-84cdb3c65127', 'Poor Suck', '3', '2023-04-14 21:22:42', '2023-04-14 21:22:42');
INSERT INTO custom_evaluation_traits_table (id_customevaluationtraitsid, id_evaluationtraitid, custom_evaluation_item, custom_evaluation_order, created, modified) VALUES ('7080f1e1-8ab4-44fd-9134-d9226708d66b', 'c00505e5-9d8b-48d6-b6fd-84cdb3c65127', 'Great Suck', '5', '2023-04-14 21:22:42', '2023-04-14 21:22:42');
INSERT INTO custom_evaluation_traits_table (id_customevaluationtraitsid, id_evaluationtraitid, custom_evaluation_item, custom_evaluation_order, created, modified) VALUES ('5363286e-ea26-4c31-89d0-5543ebaec427', 'c00505e5-9d8b-48d6-b6fd-84cdb3c65127', 'Good Suck', '4', '2023-04-14 21:22:42', '2023-04-14 21:22:42');
INSERT INTO custom_evaluation_traits_table (id_customevaluationtraitsid, id_evaluationtraitid, custom_evaluation_item, custom_evaluation_order, created, modified) VALUES ('40989080-2601-4c3d-b782-98d330cf5510', 'd8127b75-6dfe-49c5-9cef-77d79d44e07d', 'Satisfactory', '1', '2023-04-14 21:22:42', '2023-04-14 21:22:42');
INSERT INTO custom_evaluation_traits_table (id_customevaluationtraitsid, id_evaluationtraitid, custom_evaluation_item, custom_evaluation_order, created, modified) VALUES ('4a489a4f-7586-4105-a243-35fca93f2535', '08505284-9304-4f14-b3c5-6811d3fef54c', 'Unsatisfactory', '2', '2023-04-14 21:22:42', '2023-04-14 21:22:42');
INSERT INTO custom_evaluation_traits_table (id_customevaluationtraitsid, id_evaluationtraitid, custom_evaluation_item, custom_evaluation_order, created, modified) VALUES ('e3339ffe-3448-417c-9576-bb1f36551d99', 'd8127b75-6dfe-49c5-9cef-77d79d44e07d', 'Recheck', '3', '2023-04-14 21:22:42', '2023-04-14 21:22:42');
INSERT INTO custom_evaluation_traits_table (id_customevaluationtraitsid, id_evaluationtraitid, custom_evaluation_item, custom_evaluation_order, created, modified) VALUES ('64b79ac7-6eb0-4332-8246-c7e7ea9003df', '2d79d6c3-a096-40db-ae4a-2dfa18d05482', 'Excellent', '1', '2023-08-26 08:50:50', '2023-08-26 08:50:50');
INSERT INTO custom_evaluation_traits_table (id_customevaluationtraitsid, id_evaluationtraitid, custom_evaluation_item, custom_evaluation_order, created, modified) VALUES ('06200319-4807-49fa-a6c9-4b48305cc059', '2d79d6c3-a096-40db-ae4a-2dfa18d05482', 'Satisfactory', '2', '2023-08-26 08:50:50', '2023-08-26 08:50:50');
INSERT INTO custom_evaluation_traits_table (id_customevaluationtraitsid, id_evaluationtraitid, custom_evaluation_item, custom_evaluation_order, created, modified) VALUES ('2a6647e6-b29e-4240-8363-58fd008fbd6b', '2d79d6c3-a096-40db-ae4a-2dfa18d05482', 'Questionable', '3', '2023-08-26 08:50:50', '2023-08-26 08:50:50');
INSERT INTO custom_evaluation_traits_table (id_customevaluationtraitsid, id_evaluationtraitid, custom_evaluation_item, custom_evaluation_order, created, modified) VALUES ('0a56cbee-b55d-45ee-9e7b-68c287f62d4e', '2d79d6c3-a096-40db-ae4a-2dfa18d05482', 'Unsatisfactory', '4', '2023-08-26 08:50:50', '2023-08-26 08:50:50');
INSERT INTO custom_evaluation_traits_table (id_customevaluationtraitsid, id_evaluationtraitid, custom_evaluation_item, custom_evaluation_order, created, modified) VALUES ('aac8b648-ceac-451b-87ee-69582e778af3', 'a11275e7-0eeb-4e9f-b7dd-2adbb361ccfb', 'Keep', '1', '2023-08-26 08:50:50', '2023-08-26 08:50:50');
INSERT INTO custom_evaluation_traits_table (id_customevaluationtraitsid, id_evaluationtraitid, custom_evaluation_item, custom_evaluation_order, created, modified) VALUES ('13c72929-b2fb-4873-b95f-78d689deffb6', 'a11275e7-0eeb-4e9f-b7dd-2adbb361ccfb', 'Ship', '2', '2023-08-26 08:50:50', '2023-08-26 08:50:50');
INSERT INTO custom_evaluation_traits_table (id_customevaluationtraitsid, id_evaluationtraitid, custom_evaluation_item, custom_evaluation_order, created, modified) VALUES ('11459d3b-a712-4e31-bc80-0acc85301bcf', 'a11275e7-0eeb-4e9f-b7dd-2adbb361ccfb', 'Cull', '3', '2023-09-13 15:58:00', '2023-09-13 15:58:00');
INSERT INTO custom_evaluation_traits_table (id_customevaluationtraitsid, id_evaluationtraitid, custom_evaluation_item, custom_evaluation_order, created, modified) VALUES ('3aafef14-46f5-4f92-949a-57110101d19f', 'a11275e7-0eeb-4e9f-b7dd-2adbb361ccfb', 'Other', '4', '2023-09-13 15:58:00', '2023-09-13 15:58:00');
INSERT INTO custom_evaluation_traits_table (id_customevaluationtraitsid, id_evaluationtraitid, custom_evaluation_item, custom_evaluation_order, created, modified) VALUES ('e8f24d07-50e9-448f-a44d-95ca2656f679', '0c96e6f7-eb2e-406f-b639-d7d505f7ee3a', 'Satisfactory', '1', '2024-07-14 09:41:16', '2024-07-14 09:41:16');
INSERT INTO custom_evaluation_traits_table (id_customevaluationtraitsid, id_evaluationtraitid, custom_evaluation_item, custom_evaluation_order, created, modified) VALUES ('d061f696-bcf4-4e1e-93f1-ea3029011f44', '0c96e6f7-eb2e-406f-b639-d7d505f7ee3a', 'Unsatisfactory', '2', '2024-07-14 09:41:16', '2024-07-14 09:41:16');
INSERT INTO custom_evaluation_traits_table (id_customevaluationtraitsid, id_evaluationtraitid, custom_evaluation_item, custom_evaluation_order, created, modified) VALUES ('2731f09a-e2ea-42c0-8206-07d3acf29176', '0c96e6f7-eb2e-406f-b639-d7d505f7ee3a', 'Not Checked', '3', '2024-07-14 09:41:16', '2024-07-14 09:41:16');

INSERT INTO death_reason_table (id_deathreasonid, death_reason, id_contactid, id_companyid, death_reason_display_order, created, modified) VALUES ('0e241a7f-35dc-4d77-96cf-e9d8fb40149f', 'Died Unknown', '', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', '12', '2023-08-13 15:10:58', '2023-08-13 15:10:58');
INSERT INTO death_reason_table (id_deathreasonid, death_reason, id_contactid, id_companyid, death_reason_display_order, created, modified) VALUES ('10f19ba7-58da-4e98-811c-0c48f7be1ddb', 'Died Old Age', '', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', '8', '2023-08-13 15:10:58', '2023-08-13 15:10:58');
INSERT INTO death_reason_table (id_deathreasonid, death_reason, id_contactid, id_companyid, death_reason_display_order, created, modified) VALUES ('14f2c2bc-8391-42e2-8ac1-cd94eaff5c0d', 'Died Predator Unknown', '', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', '13', '2023-08-13 15:10:58', '2023-08-13 15:10:58');
INSERT INTO death_reason_table (id_deathreasonid, death_reason, id_contactid, id_companyid, death_reason_display_order, created, modified) VALUES ('5520adc0-2557-4576-b119-f0a96272a6bb', 'Died Illness', '', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', '5', '2023-08-13 15:10:58', '2023-08-13 15:10:58');
INSERT INTO death_reason_table (id_deathreasonid, death_reason, id_contactid, id_companyid, death_reason_display_order, created, modified) VALUES ('5a5a0d77-5970-424d-a721-9c42997775a6', 'Died Injury', '', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', '7', '2023-08-13 15:10:58', '2023-08-13 15:10:58');
INSERT INTO death_reason_table (id_deathreasonid, death_reason, id_contactid, id_companyid, death_reason_display_order, created, modified) VALUES ('9f56e134-508f-4320-b27d-da3ee6c51c52', 'Died Stillborn', '', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', '11', '2023-08-13 15:10:58', '2023-08-13 15:10:58');
INSERT INTO death_reason_table (id_deathreasonid, death_reason, id_contactid, id_companyid, death_reason_display_order, created, modified) VALUES ('6efd9f5e-92ff-4dd6-8045-bf3d0fec180b', 'Died Birth Defect', '', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', '1', '2023-08-13 15:10:58', '2023-08-13 15:10:58');
INSERT INTO death_reason_table (id_deathreasonid, death_reason, id_contactid, id_companyid, death_reason_display_order, created, modified) VALUES ('f50533ee-2f61-4d8e-91b5-b22d0aced72f', 'Died Meat', '', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', '9', '2023-08-13 15:10:58', '2023-08-13 15:10:58');
INSERT INTO death_reason_table (id_deathreasonid, death_reason, id_contactid, id_companyid, death_reason_display_order, created, modified) VALUES ('4a99aed0-3231-4af6-a007-72eb7f162724', 'Died Euthanized', '', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', '4', '2023-08-13 15:10:58', '2023-08-13 15:10:58');
INSERT INTO death_reason_table (id_deathreasonid, death_reason, id_contactid, id_companyid, death_reason_display_order, created, modified) VALUES ('0194fbc9-abfd-4119-942c-9f5ce8072490', 'Died Dystocia', '', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', '3', '2023-08-13 15:10:58', '2023-08-13 15:10:58');
INSERT INTO death_reason_table (id_deathreasonid, death_reason, id_contactid, id_companyid, death_reason_display_order, created, modified) VALUES ('3aad85dc-593b-4bda-92b4-a54e1b9cceb2', 'Died Other', '', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', '10', '2023-08-13 15:10:58', '2023-08-13 15:10:58');
INSERT INTO death_reason_table (id_deathreasonid, death_reason, id_contactid, id_companyid, death_reason_display_order, created, modified) VALUES ('58193fa7-4dfd-49ad-bd4d-24a5725bfe61', 'Died Culled', '', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', '2', '2023-08-13 15:10:58', '2023-08-13 15:10:58');
INSERT INTO death_reason_table (id_deathreasonid, death_reason, id_contactid, id_companyid, death_reason_display_order, created, modified) VALUES ('79a4aa7a-1177-43b8-ac13-ddca02932092', 'Died Administrative', '', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', '22', '2023-08-13 15:10:58', '2023-08-13 15:10:58');
INSERT INTO death_reason_table (id_deathreasonid, death_reason, id_contactid, id_companyid, death_reason_display_order, created, modified) VALUES ('3c7b71bb-f9b6-4f66-9016-3a00f09c63d7', 'Died Predator Dog', '', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', '14', '2024-06-06 15:37:02', '2024-06-06 15:37:02');
INSERT INTO death_reason_table (id_deathreasonid, death_reason, id_contactid, id_companyid, death_reason_display_order, created, modified) VALUES ('dcae5d5c-e446-49b6-a6bb-38b1e594f7e8', 'Died Predator Fox', '', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', '15', '2024-06-06 15:37:02', '2024-06-06 15:37:02');
INSERT INTO death_reason_table (id_deathreasonid, death_reason, id_contactid, id_companyid, death_reason_display_order, created, modified) VALUES ('b3a5d704-6729-45a4-b54c-de46b36f588b', 'Died Predator Coyote', '', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', '16', '2024-06-06 15:37:02', '2024-06-06 15:37:02');
INSERT INTO death_reason_table (id_deathreasonid, death_reason, id_contactid, id_companyid, death_reason_display_order, created, modified) VALUES ('d0f6ddd8-bfc4-445a-811b-dfacef26d7f2', 'Died Predator Wolf', '', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', '17', '2024-06-06 15:37:02', '2024-06-06 15:37:02');
INSERT INTO death_reason_table (id_deathreasonid, death_reason, id_contactid, id_companyid, death_reason_display_order, created, modified) VALUES ('b5095d6f-3428-4b71-8be4-4d05a6f011e1', 'Died Predator Bobcat', '', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', '18', '2024-06-06 15:37:02', '2024-06-06 15:37:02');
INSERT INTO death_reason_table (id_deathreasonid, death_reason, id_contactid, id_companyid, death_reason_display_order, created, modified) VALUES ('e3e806e9-9147-4167-8af8-f5b52b7bfc45', 'Died Predator Mountain Lion', '', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', '19', '2024-06-06 15:37:02', '2024-06-06 15:37:02');
INSERT INTO death_reason_table (id_deathreasonid, death_reason, id_contactid, id_companyid, death_reason_display_order, created, modified) VALUES ('4b50daf4-0baf-49f2-9d8c-1489120966c1', 'Died Predator Black Bear', '', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', '20', '2024-06-06 15:37:02', '2024-06-06 15:37:02');
INSERT INTO death_reason_table (id_deathreasonid, death_reason, id_contactid, id_companyid, death_reason_display_order, created, modified) VALUES ('b070d6fb-a8bb-4dd7-8d6a-47bb7443f232', 'Died Predator Grizzly Bear', '', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', '21', '2024-06-06 15:37:02', '2024-06-06 15:37:02');
INSERT INTO death_reason_table (id_deathreasonid, death_reason, id_contactid, id_companyid, death_reason_display_order, created, modified) VALUES ('beb250ea-d14e-4507-a81c-9a687303b1f2', 'Died Parasites', '', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', '6', '2024-11-11 11:23:45', '2024-11-11 11:23:45');

INSERT INTO drug_location_table (id_druglocationid, drug_location_name, drug_location_abbrev, drug_location_display_order, created, modified) VALUES ('0cca3925-7eaa-4f24-90f6-4a53f1b32bb7', 'Subcutaneous Right Side Armpit', 'SQ RS Armpit', '3', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO drug_location_table (id_druglocationid, drug_location_name, drug_location_abbrev, drug_location_display_order, created, modified) VALUES ('22b3eb9c-8291-4d10-9ee9-bd275cb45b5a', 'Subcutaneous Left Side Armpit', 'SQ LS Armpit', '4', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO drug_location_table (id_druglocationid, drug_location_name, drug_location_abbrev, drug_location_display_order, created, modified) VALUES ('f1f0c386-91b7-44c5-bbfa-d84378a1e154', 'Intermuscular Neck', 'IM Neck', '2', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO drug_location_table (id_druglocationid, drug_location_name, drug_location_abbrev, drug_location_display_order, created, modified) VALUES ('4d3cafdf-6bd9-430f-b2bf-8a150db6b684', 'Vagina', 'V', '11', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO drug_location_table (id_druglocationid, drug_location_name, drug_location_abbrev, drug_location_display_order, created, modified) VALUES ('04456b80-0a3c-407c-9cd7-28b35314cde4', 'Mouth Drench', 'Mouth', '9', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO drug_location_table (id_druglocationid, drug_location_name, drug_location_abbrev, drug_location_display_order, created, modified) VALUES ('4c3392cd-7a85-4e24-82e3-8d1af36bd962', 'Intermuscular Leg', 'IM Leg', '1', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO drug_location_table (id_druglocationid, drug_location_name, drug_location_abbrev, drug_location_display_order, created, modified) VALUES ('4c060413-fa33-4780-88b9-cafde929a5bf', 'Subcutaneous Right Side Neck', 'SQ RS Neck', '7', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO drug_location_table (id_druglocationid, drug_location_name, drug_location_abbrev, drug_location_display_order, created, modified) VALUES ('97dc6b5e-53aa-4473-a8b4-36f139206ccf', 'Subcutaneous Left Side Neck', 'SQ LS Neck', '8', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO drug_location_table (id_druglocationid, drug_location_name, drug_location_abbrev, drug_location_display_order, created, modified) VALUES ('587dd709-7e73-4a6c-96d5-4a20f4527e08', 'Intravenous', 'IV', '10', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO drug_location_table (id_druglocationid, drug_location_name, drug_location_abbrev, drug_location_display_order, created, modified) VALUES ('7704a435-8cc0-497e-8368-c853cd6c521a', 'Subcutaneous Right Side Behind Ear', 'SQ RS Ear', '5', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO drug_location_table (id_druglocationid, drug_location_name, drug_location_abbrev, drug_location_display_order, created, modified) VALUES ('c6d082bb-54ee-4439-866f-0a3e7078e38f', 'Subcutaneous Left Side Behind Ear', 'SQ LS Ear', '6', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO drug_location_table (id_druglocationid, drug_location_name, drug_location_abbrev, drug_location_display_order, created, modified) VALUES ('57f070d9-59ef-45d0-af59-76d72287d25d', 'Eye', 'Eye', '12', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO drug_location_table (id_druglocationid, drug_location_name, drug_location_abbrev, drug_location_display_order, created, modified) VALUES ('535b12fa-74bf-431a-988f-a8dc6b091a86', 'Subcutaneous Neck', 'SQ Neck', '13', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO drug_location_table (id_druglocationid, drug_location_name, drug_location_abbrev, drug_location_display_order, created, modified) VALUES ('283d31b3-d121-45d1-a662-569e83dcd438', 'Unknown', 'Unk', '14', '2024-09-25 09:55:24', '2024-09-25 09:55:24');
INSERT INTO drug_location_table (id_druglocationid, drug_location_name, drug_location_abbrev, drug_location_display_order, created, modified) VALUES ('14c8bf81-a7d9-4f55-97ba-8a7e39390e38', 'Pour On Back', 'Pour On', '15', '2024-10-06 20:44:05', '2024-10-06 20:44:05');

INSERT INTO drug_table (id_drugid, id_drugtypeid, trade_drug_name, generic_drug_name, drug_removable, created, modified) VALUES ('cc67900f-21c1-4795-9f4b-48ccbe99bd99', 'a735484d-d54d-45cf-aba6-4467b0484cad', 'Acepromazine', 'Acepromazine Maleate', '0', '2024-08-10 10:36:05', '2024-11-12 11:41:47');
INSERT INTO drug_table (id_drugid, id_drugtypeid, trade_drug_name, generic_drug_name, drug_removable, created, modified) VALUES ('f113f522-1049-4891-bae2-e1b4ab38623d', 'cd2c3b02-1335-4449-9563-bd76b7f0a915', 'Albon', 'Sulfadimethoxine', '0', '2024-08-10 10:36:05', '2024-11-12 11:41:47');
INSERT INTO drug_table (id_drugid, id_drugtypeid, trade_drug_name, generic_drug_name, drug_removable, created, modified) VALUES ('90e8a9aa-40b6-4c76-a6c3-7149451766ff', 'b280065e-fdde-4973-80dd-efe282e260a3', 'Ammonium Chloride', 'Ammonium Chloride', '0', '2024-08-10 10:36:05', '2024-11-12 11:41:47');
INSERT INTO drug_table (id_drugid, id_drugtypeid, trade_drug_name, generic_drug_name, drug_removable, created, modified) VALUES ('15f5599f-ce20-438a-89b9-10e0ec683bb7', '02f9ccfc-6165-48b8-bcd2-f026bfd651a2', 'Atroban', 'permethrin', '0', '2024-11-27 06:57:17', '2024-11-27 06:57:17');
INSERT INTO drug_table (id_drugid, id_drugtypeid, trade_drug_name, generic_drug_name, drug_removable, created, modified) VALUES ('f934ba8a-8995-4b73-8f73-d2e18db8ef54', 'a735484d-d54d-45cf-aba6-4467b0484cad', 'Banamine', 'Flunixin Meglumine', '0', '2024-08-10 10:36:05', '2024-11-12 11:41:47');
INSERT INTO drug_table (id_drugid, id_drugtypeid, trade_drug_name, generic_drug_name, drug_removable, created, modified) VALUES ('e846fdf6-c1c1-483d-8186-f3249db062e0', '5a249b9b-dad9-4836-aa7e-3629e4e74d2d', 'Bar-Vac 7', 'Bar-Vac 7', '0', '2024-08-10 10:36:05', '2024-11-12 11:41:47');
INSERT INTO drug_table (id_drugid, id_drugtypeid, trade_drug_name, generic_drug_name, drug_removable, created, modified) VALUES ('1132008f-31f0-49d9-9a15-a32f8ac35b28', '5a249b9b-dad9-4836-aa7e-3629e4e74d2d', 'Bar-Vac CD&T', 'Bar-Vac CD&T', '0', '2024-11-21 14:03:35', '2024-11-21 14:03:35');
INSERT INTO drug_table (id_drugid, id_drugtypeid, trade_drug_name, generic_drug_name, drug_removable, created, modified) VALUES ('f68e0c64-4d61-4b5d-9655-f9d20008d4dc', '5a249b9b-dad9-4836-aa7e-3629e4e74d2d', 'Baycox', 'Toltrazuril', '0', '2024-08-10 10:36:05', '2024-11-12 11:41:47');
INSERT INTO drug_table (id_drugid, id_drugtypeid, trade_drug_name, generic_drug_name, drug_removable, created, modified) VALUES ('c86dc0e7-0981-4687-b9db-da08e8d73355', 'cd2c3b02-1335-4449-9563-bd76b7f0a915', 'Bio-Mycin 200', 'Oxytetracycline', '0', '2024-08-10 10:36:05', '2024-11-12 11:41:47');
INSERT INTO drug_table (id_drugid, id_drugtypeid, trade_drug_name, generic_drug_name, drug_removable, created, modified) VALUES ('7b61cb4d-0930-4eea-8aaf-3b57d2dc7138', '02f9ccfc-6165-48b8-bcd2-f026bfd651a2', 'Boss', 'permethrin', '0', '2024-11-21 14:03:35', '2024-11-21 14:03:35');
INSERT INTO drug_table (id_drugid, id_drugtypeid, trade_drug_name, generic_drug_name, drug_removable, created, modified) VALUES ('9d050060-e00f-44f2-8e09-21092e5b4eea', 'a735484d-d54d-45cf-aba6-4467b0484cad', 'Bute', 'Phenylbutazone', '0', '2024-08-10 10:36:05', '2024-11-12 11:41:47');
INSERT INTO drug_table (id_drugid, id_drugtypeid, trade_drug_name, generic_drug_name, drug_removable, created, modified) VALUES ('1a8e05c7-0c5f-42cc-9b0f-865c2b8cc22f', 'bf7eb835-99ff-43a7-b63e-4b089f034b11', 'Chrono-Gest Sponges', 'Progesterone', '1', '2024-08-10 10:36:05', '2024-11-12 11:41:47');
INSERT INTO drug_table (id_drugid, id_drugtypeid, trade_drug_name, generic_drug_name, drug_removable, created, modified) VALUES ('49d388c0-94e6-4f8d-9166-2bcaaf8f69af', '5a249b9b-dad9-4836-aa7e-3629e4e74d2d', 'Clostridium A 14522-01', 'Clostridium Type A', '0', '2024-08-10 10:36:05', '2024-11-12 11:41:47');
INSERT INTO drug_table (id_drugid, id_drugtypeid, trade_drug_name, generic_drug_name, drug_removable, created, modified) VALUES ('e435531f-d3f9-447c-b94e-23d5e89ce6a1', '5a249b9b-dad9-4836-aa7e-3629e4e74d2d', 'Clostridium C&D Antitoxin', 'Clostridium Type C&D Antitoxin', '0', '2024-08-10 10:36:05', '2024-11-12 11:41:47');
INSERT INTO drug_table (id_drugid, id_drugtypeid, trade_drug_name, generic_drug_name, drug_removable, created, modified) VALUES ('82682fef-2f03-44a0-9003-13c0c08b8b24', 'cd2c3b02-1335-4449-9563-bd76b7f0a915', 'Combi-Pen-48', 'Penicillin', '0', '2024-08-10 10:36:05', '2024-11-12 11:41:47');
INSERT INTO drug_table (id_drugid, id_drugtypeid, trade_drug_name, generic_drug_name, drug_removable, created, modified) VALUES ('7bca26c3-4f74-4882-b042-5942d78793bf', 'd37f46c5-4a9d-492a-b5eb-eb2f2f2bb4b6', 'Corid', 'Amprolium', '0', '2024-08-10 10:36:05', '2024-11-12 11:41:47');
INSERT INTO drug_table (id_drugid, id_drugtypeid, trade_drug_name, generic_drug_name, drug_removable, created, modified) VALUES ('1982707f-d69f-44c0-9065-d3ee657bb7d9', '5a249b9b-dad9-4836-aa7e-3629e4e74d2d', 'Covexin 8', 'Covexin 8', '0', '2024-08-10 10:36:05', '2024-11-12 11:41:47');
INSERT INTO drug_table (id_drugid, id_drugtypeid, trade_drug_name, generic_drug_name, drug_removable, created, modified) VALUES ('96e6b5fb-3083-4104-afaf-2e66e4508d3d', '6976a1e8-2bff-4e36-9a5e-0e3ee58d5dea', 'Cydectin', 'Moxidectin', '0', '2024-08-10 10:36:05', '2024-11-12 11:41:47');
INSERT INTO drug_table (id_drugid, id_drugtypeid, trade_drug_name, generic_drug_name, drug_removable, created, modified) VALUES ('daa0e40b-851d-4966-b700-3ea48e749f42', 'a735484d-d54d-45cf-aba6-4467b0484cad', 'Dexamethasone', 'Dexamethasone', '0', '2024-08-10 10:36:05', '2024-11-12 11:41:47');
INSERT INTO drug_table (id_drugid, id_drugtypeid, trade_drug_name, generic_drug_name, drug_removable, created, modified) VALUES ('eac31274-1cf7-4763-a27a-c84f648e27ea', 'cd2c3b02-1335-4449-9563-bd76b7f0a915', 'Duramycin 72-200', 'Oxytetracycline', '0', '2024-08-10 10:36:05', '2024-11-12 11:41:47');
INSERT INTO drug_table (id_drugid, id_drugtypeid, trade_drug_name, generic_drug_name, drug_removable, created, modified) VALUES ('8be71a9c-5a47-46fa-8f5b-a7dc8a0329c3', 'bf7eb835-99ff-43a7-b63e-4b089f034b11', 'Eazi-Breed CIDR Sheep and Goat', 'Progesterone', '1', '2024-08-10 10:36:05', '2024-11-12 11:41:47');
INSERT INTO drug_table (id_drugid, id_drugtypeid, trade_drug_name, generic_drug_name, drug_removable, created, modified) VALUES ('efdd0bea-f006-4292-9e80-9050f16eac18', 'a735484d-d54d-45cf-aba6-4467b0484cad', 'Epinephrine', 'Epinephrine', '0', '2024-08-10 10:36:05', '2024-11-12 11:41:47');
INSERT INTO drug_table (id_drugid, id_drugtypeid, trade_drug_name, generic_drug_name, drug_removable, created, modified) VALUES ('93fcdf3c-8a1e-46e8-b312-3eb7896f13bd', '6976a1e8-2bff-4e36-9a5e-0e3ee58d5dea', 'Equi-Phat ProTal', 'Pyrantel pamoate', '0', '2024-08-10 10:36:05', '2024-11-12 11:41:47');
INSERT INTO drug_table (id_drugid, id_drugtypeid, trade_drug_name, generic_drug_name, drug_removable, created, modified) VALUES ('caa7332c-1b1b-4f9b-a78f-09f46ae2711e', 'cd2c3b02-1335-4449-9563-bd76b7f0a915', 'Erythromycin Eye Ointment', 'Erythromycin Eye Ointment', '0', '2024-08-10 10:36:05', '2024-11-12 11:41:47');
INSERT INTO drug_table (id_drugid, id_drugtypeid, trade_drug_name, generic_drug_name, drug_removable, created, modified) VALUES ('794c7ef5-94bc-4d7d-97a7-ef92df1225ff', 'bf7eb835-99ff-43a7-b63e-4b089f034b11', 'Estrumate', 'Cloprostenol Sodium', '0', '2024-08-10 10:36:05', '2024-11-12 11:41:47');
INSERT INTO drug_table (id_drugid, id_drugtypeid, trade_drug_name, generic_drug_name, drug_removable, created, modified) VALUES ('b95fe9b8-039c-40ea-bbf5-bcde0f7c98e1', 'cd2c3b02-1335-4449-9563-bd76b7f0a915', 'Excede', 'Ceftiofur', '0', '2024-08-10 10:36:05', '2024-11-12 11:41:47');
INSERT INTO drug_table (id_drugid, id_drugtypeid, trade_drug_name, generic_drug_name, drug_removable, created, modified) VALUES ('80a6ea75-af52-43f8-b88d-88adfc9f8bc9', 'bf7eb835-99ff-43a7-b63e-4b089f034b11', 'Folligon PMSG', 'PMSG', '0', '2024-11-21 14:03:35', '2024-11-21 14:03:35');
INSERT INTO drug_table (id_drugid, id_drugtypeid, trade_drug_name, generic_drug_name, drug_removable, created, modified) VALUES ('e58176ad-ee6a-49c0-9cd7-5798d45e060e', 'b280065e-fdde-4973-80dd-efe282e260a3', 'GastroGuard', 'Omeprazole', '0', '2024-08-10 10:36:05', '2024-11-12 11:41:47');
INSERT INTO drug_table (id_drugid, id_drugtypeid, trade_drug_name, generic_drug_name, drug_removable, created, modified) VALUES ('54f3abfe-3bac-48ff-93ee-af47493dced5', '5a249b9b-dad9-4836-aa7e-3629e4e74d2d', 'Glanvac 6', 'Glanvac 6', '0', '2024-08-10 10:36:05', '2024-11-12 11:41:47');
INSERT INTO drug_table (id_drugid, id_drugtypeid, trade_drug_name, generic_drug_name, drug_removable, created, modified) VALUES ('b30b433e-1636-4123-9bbc-d6b7d8ced2a1', '6976a1e8-2bff-4e36-9a5e-0e3ee58d5dea', 'Ivermectin', 'Ivermectin', '0', '2024-08-10 10:36:05', '2024-11-12 11:41:47');
INSERT INTO drug_table (id_drugid, id_drugtypeid, trade_drug_name, generic_drug_name, drug_removable, created, modified) VALUES ('d7166798-0552-4e7f-b47f-4646474b94b5', '6976a1e8-2bff-4e36-9a5e-0e3ee58d5dea', 'Ivomec', 'Ivermectin', '0', '2024-08-10 10:36:05', '2024-11-12 11:41:47');
INSERT INTO drug_table (id_drugid, id_drugtypeid, trade_drug_name, generic_drug_name, drug_removable, created, modified) VALUES ('1c3510b8-4fa2-4a4d-806a-8bcd038ef423', 'cd2c3b02-1335-4449-9563-bd76b7f0a915', 'Liquamycin LA-200', 'Oxytetracycline', '0', '2024-08-10 10:36:05', '2024-11-12 11:41:47');
INSERT INTO drug_table (id_drugid, id_drugtypeid, trade_drug_name, generic_drug_name, drug_removable, created, modified) VALUES ('88b63f12-fa0d-43e6-b689-784597e19e3c', 'bf7eb835-99ff-43a7-b63e-4b089f034b11', 'Lutalyse', 'dinoprost trometamol', '0', '2024-11-21 14:03:35', '2024-11-21 14:03:35');
INSERT INTO drug_table (id_drugid, id_drugtypeid, trade_drug_name, generic_drug_name, drug_removable, created, modified) VALUES ('fb732815-2517-4d0e-9324-a07ec1318257', 'a735484d-d54d-45cf-aba6-4467b0484cad', 'Meloxicam', 'Meloxicam', '0', '2024-08-10 10:36:05', '2024-11-12 11:41:47');
INSERT INTO drug_table (id_drugid, id_drugtypeid, trade_drug_name, generic_drug_name, drug_removable, created, modified) VALUES ('11f14152-767e-474e-aeab-6aaa149a73e7', 'cd2c3b02-1335-4449-9563-bd76b7f0a915', 'Naxcel', 'Naxcel', '0', '2024-08-10 10:36:05', '2024-11-12 11:41:47');
INSERT INTO drug_table (id_drugid, id_drugtypeid, trade_drug_name, generic_drug_name, drug_removable, created, modified) VALUES ('fb054437-d64f-4f72-a78c-6af0717f083a', 'cd2c3b02-1335-4449-9563-bd76b7f0a915', 'Nuflor', 'Florfenicol', '0', '2024-08-10 10:36:05', '2024-11-12 11:41:47');
INSERT INTO drug_table (id_drugid, id_drugtypeid, trade_drug_name, generic_drug_name, drug_removable, created, modified) VALUES ('f378ed38-ed2b-4508-88bb-99d10dbd82a1', 'bf7eb835-99ff-43a7-b63e-4b089f034b11', 'PG 600', 'PMSG and HCG', '0', '2024-08-10 10:36:05', '2024-11-12 11:41:47');
INSERT INTO drug_table (id_drugid, id_drugtypeid, trade_drug_name, generic_drug_name, drug_removable, created, modified) VALUES ('ea50386c-fc6c-4f9a-b1a4-66285047b502', 'bf7eb835-99ff-43a7-b63e-4b089f034b11', 'PMSG', 'PMSG', '0', '2024-11-21 14:03:35', '2024-11-21 14:03:35');
INSERT INTO drug_table (id_drugid, id_drugtypeid, trade_drug_name, generic_drug_name, drug_removable, created, modified) VALUES ('d6f9e7b9-d531-4dae-8f82-735007988cae', '6976a1e8-2bff-4e36-9a5e-0e3ee58d5dea', 'Panacur', 'Fenbendazole', '0', '2024-08-10 10:36:05', '2024-11-12 11:41:47');
INSERT INTO drug_table (id_drugid, id_drugtypeid, trade_drug_name, generic_drug_name, drug_removable, created, modified) VALUES ('b058702a-c3f3-4221-8bb3-0679ef712afe', 'cd2c3b02-1335-4449-9563-bd76b7f0a915', 'PenOne Pro', 'Penicillin', '0', '2024-08-10 10:36:05', '2024-11-12 11:41:47');
INSERT INTO drug_table (id_drugid, id_drugtypeid, trade_drug_name, generic_drug_name, drug_removable, created, modified) VALUES ('b05cd66d-6732-4b86-b385-4ba93aefcf60', 'bf7eb835-99ff-43a7-b63e-4b089f034b11', 'Pregnecol PMSG', 'PMSG', '0', '2024-08-10 10:36:05', '2024-11-12 11:41:47');
INSERT INTO drug_table (id_drugid, id_drugtypeid, trade_drug_name, generic_drug_name, drug_removable, created, modified) VALUES ('2b181fa8-38a8-42e3-904b-a57b2567db45', 'a735484d-d54d-45cf-aba6-4467b0484cad', 'Prevail Banamine', 'Flunixin Meglumine', '0', '2024-08-10 10:36:05', '2024-11-12 11:41:47');
INSERT INTO drug_table (id_drugid, id_drugtypeid, trade_drug_name, generic_drug_name, drug_removable, created, modified) VALUES ('00fa39f7-c1fb-4dab-bc8d-4c75a943c4ed', '6976a1e8-2bff-4e36-9a5e-0e3ee58d5dea', 'Privermectin', 'Ivermectin', '0', '2024-08-10 10:36:05', '2024-11-12 11:41:47');
INSERT INTO drug_table (id_drugid, id_drugtypeid, trade_drug_name, generic_drug_name, drug_removable, created, modified) VALUES ('249436de-0568-4463-8d77-2664ffb9ac17', 'b280065e-fdde-4973-80dd-efe282e260a3', 'Probios Granules', 'Lactic Acid Bacteria', '0', '2024-08-10 10:36:05', '2024-11-12 11:41:47');
INSERT INTO drug_table (id_drugid, id_drugtypeid, trade_drug_name, generic_drug_name, drug_removable, created, modified) VALUES ('d21348ac-29bc-479c-bcad-e16dfb6b60f8', 'b280065e-fdde-4973-80dd-efe282e260a3', 'Probios Paste', 'Lactic Acid Bacteria', '0', '2024-08-10 10:36:05', '2024-11-12 11:41:47');
INSERT INTO drug_table (id_drugid, id_drugtypeid, trade_drug_name, generic_drug_name, drug_removable, created, modified) VALUES ('8584a3de-c03f-4b46-9eea-1425206e6c1f', '6976a1e8-2bff-4e36-9a5e-0e3ee58d5dea', 'Prohibit Levamisole', 'Levamisole Hydrochloride', '0', '2024-08-10 10:36:05', '2024-11-12 11:41:47');
INSERT INTO drug_table (id_drugid, id_drugtypeid, trade_drug_name, generic_drug_name, drug_removable, created, modified) VALUES ('9a482940-2190-4707-842c-111c7052cd66', '5a249b9b-dad9-4836-aa7e-3629e4e74d2d', 'Rabies Imrab 3', 'Rabies', '0', '2024-08-10 10:36:05', '2024-11-12 11:41:47');
INSERT INTO drug_table (id_drugid, id_drugtypeid, trade_drug_name, generic_drug_name, drug_removable, created, modified) VALUES ('fe6988e0-eb1d-4d58-b4b8-031211911292', 'cd2c3b02-1335-4449-9563-bd76b7f0a915', 'SMZ Tablets', '800mg sulfamethazine and 160mg trimethoprim', '0', '2024-08-10 10:36:05', '2024-11-12 11:41:47');
INSERT INTO drug_table (id_drugid, id_drugtypeid, trade_drug_name, generic_drug_name, drug_removable, created, modified) VALUES ('ab30af47-c058-474b-b88f-dd2236619f93', '6976a1e8-2bff-4e36-9a5e-0e3ee58d5dea', 'Safeguard', 'Fenbendazole', '0', '2024-08-10 10:36:05', '2024-11-12 11:41:47');
INSERT INTO drug_table (id_drugid, id_drugtypeid, trade_drug_name, generic_drug_name, drug_removable, created, modified) VALUES ('299efc82-7fcd-4350-bd20-08e9d273b8cc', 'bf7eb835-99ff-43a7-b63e-4b089f034b11', 'Serum Gonadotrophin', 'PMSG', '0', '2024-08-10 10:36:05', '2024-11-12 11:41:47');
INSERT INTO drug_table (id_drugid, id_drugtypeid, trade_drug_name, generic_drug_name, drug_removable, created, modified) VALUES ('fe843f14-f96a-49eb-b668-166d8197f3aa', 'cd2c3b02-1335-4449-9563-bd76b7f0a915', 'Spectramast LC', 'Ceftiofur', '0', '2024-08-10 10:36:05', '2024-11-12 11:41:47');
INSERT INTO drug_table (id_drugid, id_drugtypeid, trade_drug_name, generic_drug_name, drug_removable, created, modified) VALUES ('c8b545a7-b69d-40ae-9c4d-117d2424ac99', '5a249b9b-dad9-4836-aa7e-3629e4e74d2d', 'Super Tet', 'Tetanus Toxoid', '0', '2024-11-21 14:03:35', '2024-11-21 14:03:35');
INSERT INTO drug_table (id_drugid, id_drugtypeid, trade_drug_name, generic_drug_name, drug_removable, created, modified) VALUES ('60915b60-25da-4682-a0a9-c60f11393396', '5a249b9b-dad9-4836-aa7e-3629e4e74d2d', 'Tetanus Toxoid', 'Tetanus Toxoid', '0', '2024-08-10 10:36:05', '2024-11-12 11:41:47');
INSERT INTO drug_table (id_drugid, id_drugtypeid, trade_drug_name, generic_drug_name, drug_removable, created, modified) VALUES ('024eedda-3f13-4fe9-a158-13c629112f52', 'b280065e-fdde-4973-80dd-efe282e260a3', 'Therabloat', 'Poloxalene', '0', '2024-08-10 10:36:05', '2024-11-12 11:41:47');
INSERT INTO drug_table (id_drugid, id_drugtypeid, trade_drug_name, generic_drug_name, drug_removable, created, modified) VALUES ('d946312a-654a-4ba1-9b0a-22217f767fc2', '5a249b9b-dad9-4836-aa7e-3629e4e74d2d', 'Ultrabac 8', 'Ultrabac 8', '0', '2024-11-21 14:03:35', '2024-11-21 14:03:35');
INSERT INTO drug_table (id_drugid, id_drugtypeid, trade_drug_name, generic_drug_name, drug_removable, created, modified) VALUES ('0ce2e93e-a3f1-4ae1-bde3-89e1644638fc', '6976a1e8-2bff-4e36-9a5e-0e3ee58d5dea', 'Valbazen', 'Albendazole', '0', '2024-08-10 10:36:05', '2024-11-12 11:41:47');
INSERT INTO drug_table (id_drugid, id_drugtypeid, trade_drug_name, generic_drug_name, drug_removable, created, modified) VALUES ('b2c1a9f1-b3e1-4a25-913c-1fcb30a940e8', 'cd2c3b02-1335-4449-9563-bd76b7f0a915', 'VetriPen G', 'Penicillin', '0', '2024-08-10 10:36:05', '2024-11-12 11:41:47');
INSERT INTO drug_table (id_drugid, id_drugtypeid, trade_drug_name, generic_drug_name, drug_removable, created, modified) VALUES ('175e089e-bd62-4c14-bd3c-f24a56cff534', '5a249b9b-dad9-4836-aa7e-3629e4e74d2d', 'Vision 8', 'Vision 8', '0', '2024-11-21 14:03:35', '2024-11-21 14:03:35');
INSERT INTO drug_table (id_drugid, id_drugtypeid, trade_drug_name, generic_drug_name, drug_removable, created, modified) VALUES ('17eb6124-50a7-440d-af0e-b4b9aafd2baf', '5a249b9b-dad9-4836-aa7e-3629e4e74d2d', 'Vision CD&T', 'Vision CD&T', '0', '2024-11-21 14:03:35', '2024-11-21 14:03:35');
INSERT INTO drug_table (id_drugid, id_drugtypeid, trade_drug_name, generic_drug_name, drug_removable, created, modified) VALUES ('815322fb-a07d-4d70-a0f2-3571aa2b0a91', 'b280065e-fdde-4973-80dd-efe282e260a3', 'Vitamine E-AD', 'd-alpha Tocopherol w/ AD', '0', '2024-08-10 10:36:05', '2024-11-12 11:41:47');

INSERT INTO drug_type_table (id_drugtypeid, drug_type, drug_type_display_order, created, modified) VALUES ('6976a1e8-2bff-4e36-9a5e-0e3ee58d5dea', 'Dewormer', '7', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO drug_type_table (id_drugtypeid, drug_type, drug_type_display_order, created, modified) VALUES ('5a249b9b-dad9-4836-aa7e-3629e4e74d2d', 'Vaccine', '6', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO drug_type_table (id_drugtypeid, drug_type, drug_type_display_order, created, modified) VALUES ('cd2c3b02-1335-4449-9563-bd76b7f0a915', 'Antibiotic', '2', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO drug_type_table (id_drugtypeid, drug_type, drug_type_display_order, created, modified) VALUES ('bf7eb835-99ff-43a7-b63e-4b089f034b11', 'Hormone', '5', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO drug_type_table (id_drugtypeid, drug_type, drug_type_display_order, created, modified) VALUES ('d37f46c5-4a9d-492a-b5eb-eb2f2f2bb4b6', 'Coccidiostat', '3', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO drug_type_table (id_drugtypeid, drug_type, drug_type_display_order, created, modified) VALUES ('b280065e-fdde-4973-80dd-efe282e260a3', 'Feed Supplement', '4', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO drug_type_table (id_drugtypeid, drug_type, drug_type_display_order, created, modified) VALUES ('a735484d-d54d-45cf-aba6-4467b0484cad', 'Analgesic', '1', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO drug_type_table (id_drugtypeid, drug_type, drug_type_display_order, created, modified) VALUES ('02f9ccfc-6165-48b8-bcd2-f026bfd651a2', 'Insecticide', '8', '2024-10-07 07:05:42', '2024-10-07 07:05:42');

INSERT INTO ebv_calculation_method_table (id_ebvcalculationmethodid, ebv_table_name, ebv_calculation_method_abbreviation, ebv_calculation_method_display_order, created, modified) VALUES ('a270098c-bb01-4549-97f8-346aa1867939', 'sheep_nsip_ebv_table', 'NSIP', '3', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO ebv_calculation_method_table (id_ebvcalculationmethodid, ebv_table_name, ebv_calculation_method_abbreviation, ebv_calculation_method_display_order, created, modified) VALUES ('41863de3-9fa7-434c-b384-afe03b09fdb2', 'sheep_lambplan_ebv_table', 'LambPlan', '2', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO ebv_calculation_method_table (id_ebvcalculationmethodid, ebv_table_name, ebv_calculation_method_abbreviation, ebv_calculation_method_display_order, created, modified) VALUES ('ce84deb3-fb13-45ad-9f0f-8d7604a8a711', 'sheep_bvest_ebv_table', 'BVest', '1', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO ebv_calculation_method_table (id_ebvcalculationmethodid, ebv_table_name, ebv_calculation_method_abbreviation, ebv_calculation_method_display_order, created, modified) VALUES ('eab27252-85e9-48b0-b58f-587cb1fefa05', 'sheep_signet_ebv_table', 'Signet', '4', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO ebv_calculation_method_table (id_ebvcalculationmethodid, ebv_table_name, ebv_calculation_method_abbreviation, ebv_calculation_method_display_order, created, modified) VALUES ('1c9b5969-bd4a-4cdd-9c9f-984a2add2d30', 'sheep_merinoselect_ebv_table', 'MerinoSelect', '5', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO ebv_calculation_method_table (id_ebvcalculationmethodid, ebv_table_name, ebv_calculation_method_abbreviation, ebv_calculation_method_display_order, created, modified) VALUES ('7ead4f14-95d3-4c0c-8647-ee2f5e10ed78', 'goat_kidplan_ebv_table', 'KidPlan', '6', '2024-02-18 14:37:57', '2024-02-18 14:37:57');

INSERT INTO ebv_date_ranges_table (id_ebvdaterangesid, id_ebvcalculationmethodid, age_name, ebv_minimum_days, ebv_maximum_days, ebv_optimal_days, created, modified) VALUES ('73e866c5-d5ea-47b0-9163-eed7dad5a81d', 'a270098c-bb01-4549-97f8-346aa1867939', 'Birth', '0', '1', '1', '2024-12-28 12:04:57', '2024-12-28 12:04:57');
INSERT INTO ebv_date_ranges_table (id_ebvdaterangesid, id_ebvcalculationmethodid, age_name, ebv_minimum_days, ebv_maximum_days, ebv_optimal_days, created, modified) VALUES ('3d285533-212c-48e9-b008-02121f5475b1', 'a270098c-bb01-4549-97f8-346aa1867939', 'Weaning', '40', '120', '60', '2024-12-28 12:04:57', '2024-12-28 12:04:57');
INSERT INTO ebv_date_ranges_table (id_ebvdaterangesid, id_ebvcalculationmethodid, age_name, ebv_minimum_days, ebv_maximum_days, ebv_optimal_days, created, modified) VALUES ('646f2db3-9657-4b75-af6b-c58932687bfa', 'a270098c-bb01-4549-97f8-346aa1867939', 'Early Post Weaning', '120', '210', '', '2024-12-28 12:04:57', '2024-12-28 12:04:57');
INSERT INTO ebv_date_ranges_table (id_ebvdaterangesid, id_ebvcalculationmethodid, age_name, ebv_minimum_days, ebv_maximum_days, ebv_optimal_days, created, modified) VALUES ('c534677f-cb7b-4c26-867a-9ee6b0a4ca84', 'a270098c-bb01-4549-97f8-346aa1867939', 'Postweaning', '160', '340', '', '2024-12-28 12:04:57', '2024-12-28 12:04:57');
INSERT INTO ebv_date_ranges_table (id_ebvdaterangesid, id_ebvcalculationmethodid, age_name, ebv_minimum_days, ebv_maximum_days, ebv_optimal_days, created, modified) VALUES ('afc387d0-2f0c-496d-a83f-167861b09dca', 'a270098c-bb01-4549-97f8-346aa1867939', 'Yearling', '290', '430', '', '2024-12-28 12:04:57', '2024-12-28 12:04:57');
INSERT INTO ebv_date_ranges_table (id_ebvdaterangesid, id_ebvcalculationmethodid, age_name, ebv_minimum_days, ebv_maximum_days, ebv_optimal_days, created, modified) VALUES ('8e99e843-1d09-4686-8822-6beee10bffd7', 'a270098c-bb01-4549-97f8-346aa1867939', 'Hogget', '410', '550', '', '2024-12-28 12:04:57', '2024-12-28 12:04:57');
INSERT INTO ebv_date_ranges_table (id_ebvdaterangesid, id_ebvcalculationmethodid, age_name, ebv_minimum_days, ebv_maximum_days, ebv_optimal_days, created, modified) VALUES ('24bd00d7-88e4-4e50-b938-26b62c1340fd', 'a270098c-bb01-4549-97f8-346aa1867939', 'Adult', '421', '1107', '', '2024-12-28 12:04:57', '2024-12-28 12:04:57');
INSERT INTO ebv_date_ranges_table (id_ebvdaterangesid, id_ebvcalculationmethodid, age_name, ebv_minimum_days, ebv_maximum_days, ebv_optimal_days, created, modified) VALUES ('6fa2258f-0630-46b2-b890-b25753321037', 'a270098c-bb01-4549-97f8-346aa1867939', 'Adult3', '655', '1549', '', '2024-12-28 12:04:57', '2024-12-28 12:04:57');
INSERT INTO ebv_date_ranges_table (id_ebvdaterangesid, id_ebvcalculationmethodid, age_name, ebv_minimum_days, ebv_maximum_days, ebv_optimal_days, created, modified) VALUES ('9a1948c5-045a-402b-b7df-5776860b52e1', 'a270098c-bb01-4549-97f8-346aa1867939', 'Adult4', '918', '1990', '', '2024-12-28 12:04:57', '2024-12-28 12:04:57');
INSERT INTO ebv_date_ranges_table (id_ebvdaterangesid, id_ebvcalculationmethodid, age_name, ebv_minimum_days, ebv_maximum_days, ebv_optimal_days, created, modified) VALUES ('bb710891-3ce4-4848-a5cb-05a7660b4a12', 'a270098c-bb01-4549-97f8-346aa1867939', 'Adult5', '1181', '2553', '', '2024-12-28 12:04:57', '2024-12-28 12:04:57');
INSERT INTO ebv_date_ranges_table (id_ebvdaterangesid, id_ebvcalculationmethodid, age_name, ebv_minimum_days, ebv_maximum_days, ebv_optimal_days, created, modified) VALUES ('3e167f00-7001-44ea-bf1b-4d0c95e59cab', '41863de3-9fa7-434c-b384-afe03b09fdb2', 'Birth', '0', '1', '1', '2024-12-28 12:04:57', '2024-12-28 12:04:57');
INSERT INTO ebv_date_ranges_table (id_ebvdaterangesid, id_ebvcalculationmethodid, age_name, ebv_minimum_days, ebv_maximum_days, ebv_optimal_days, created, modified) VALUES ('345e0de5-d103-4c83-a56d-b666f95193aa', '41863de3-9fa7-434c-b384-afe03b09fdb2', 'Weaning', '42', '120', '80', '2024-12-28 12:04:57', '2024-12-28 12:04:57');
INSERT INTO ebv_date_ranges_table (id_ebvdaterangesid, id_ebvcalculationmethodid, age_name, ebv_minimum_days, ebv_maximum_days, ebv_optimal_days, created, modified) VALUES ('de4187b1-7cf9-4408-9136-f77f4d33a227', '41863de3-9fa7-434c-b384-afe03b09fdb2', 'Early Post Weaning', '120', '210', '', '2024-12-28 12:04:57', '2024-12-28 12:04:57');
INSERT INTO ebv_date_ranges_table (id_ebvdaterangesid, id_ebvcalculationmethodid, age_name, ebv_minimum_days, ebv_maximum_days, ebv_optimal_days, created, modified) VALUES ('68395e95-0b94-49e6-9685-4c1818944042', '41863de3-9fa7-434c-b384-afe03b09fdb2', 'Postweaning', '210', '300', '', '2024-12-28 12:04:57', '2024-12-28 12:04:57');
INSERT INTO ebv_date_ranges_table (id_ebvdaterangesid, id_ebvcalculationmethodid, age_name, ebv_minimum_days, ebv_maximum_days, ebv_optimal_days, created, modified) VALUES ('3cc46e1f-7ebb-4de5-afd3-092d5bf9173f', '41863de3-9fa7-434c-b384-afe03b09fdb2', 'Yearling', '300', '400', '', '2024-12-28 12:04:57', '2024-12-28 12:04:57');
INSERT INTO ebv_date_ranges_table (id_ebvdaterangesid, id_ebvcalculationmethodid, age_name, ebv_minimum_days, ebv_maximum_days, ebv_optimal_days, created, modified) VALUES ('d5b8900a-7521-42f9-bd05-2e7c1a0e7691', '41863de3-9fa7-434c-b384-afe03b09fdb2', 'Hogget', '400', '540', '', '2024-12-28 12:04:57', '2024-12-28 12:04:57');
INSERT INTO ebv_date_ranges_table (id_ebvdaterangesid, id_ebvcalculationmethodid, age_name, ebv_minimum_days, ebv_maximum_days, ebv_optimal_days, created, modified) VALUES ('d7425fae-01bc-418e-918e-b88a0e00080a', '41863de3-9fa7-434c-b384-afe03b09fdb2', 'Adult', '421', '1107', '', '2024-12-28 12:04:57', '2024-12-28 12:04:57');
INSERT INTO ebv_date_ranges_table (id_ebvdaterangesid, id_ebvcalculationmethodid, age_name, ebv_minimum_days, ebv_maximum_days, ebv_optimal_days, created, modified) VALUES ('bdc1126a-d340-40f5-b72b-697af3b3bcaf', '41863de3-9fa7-434c-b384-afe03b09fdb2', 'Adult3', '655', '1549', '', '2024-12-28 12:04:57', '2024-12-28 12:04:57');
INSERT INTO ebv_date_ranges_table (id_ebvdaterangesid, id_ebvcalculationmethodid, age_name, ebv_minimum_days, ebv_maximum_days, ebv_optimal_days, created, modified) VALUES ('30736cec-d9eb-42ef-b999-0263fdfc1140', '41863de3-9fa7-434c-b384-afe03b09fdb2', 'Adult4', '918', '1990', '', '2024-12-28 12:04:57', '2024-12-28 12:04:57');
INSERT INTO ebv_date_ranges_table (id_ebvdaterangesid, id_ebvcalculationmethodid, age_name, ebv_minimum_days, ebv_maximum_days, ebv_optimal_days, created, modified) VALUES ('57cd62c5-69fb-4e2a-92a9-ba528961c232', '41863de3-9fa7-434c-b384-afe03b09fdb2', 'Adult5', '1181', '2553', '', '2024-12-28 12:04:57', '2024-12-28 12:04:57');

INSERT INTO email_type_table (id_emailtypeid, email_type, email_type_display_order, created, modified) VALUES ('af3408ba-d8dd-4189-9091-21c17f374ea1', 'Primary', '1', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO email_type_table (id_emailtypeid, email_type, email_type_display_order, created, modified) VALUES ('351dfa5c-be92-4d8f-97e2-ec0fbebfdd4b', 'Work', '2', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO email_type_table (id_emailtypeid, email_type, email_type_display_order, created, modified) VALUES ('42c84696-aef4-4cf8-9eae-741351727371', 'Home', '3', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO email_type_table (id_emailtypeid, email_type, email_type_display_order, created, modified) VALUES ('0ee1a7dc-706f-4d87-bbe1-579003dfcbfc', 'Personal', '4', '2023-11-26 11:54:58', '2023-11-26 11:54:58');

INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('aedb6197-7e31-4cdb-975e-1ba0605a85fb', 'Teeth Alignment', '79f17211-ea5d-44a5-a462-8607a5743b08', '2', '', '2022-02-23 09:15:10', '2022-02-23 09:15:10');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('08505284-9304-4f14-b3c5-6811d3fef54c', 'Missing Teeth', '79f17211-ea5d-44a5-a462-8607a5743b08', '3', '', '2022-02-23 09:15:10', '2022-02-23 09:15:10');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('3100171d-1e6e-4db6-9316-b9188e75cc8a', 'White on Nose', '79f17211-ea5d-44a5-a462-8607a5743b08', '4', '', '2022-02-23 09:15:10', '2022-02-23 09:15:10');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('127b277f-558a-435c-b323-a4b740bea3e8', 'Head', '79f17211-ea5d-44a5-a462-8607a5743b08', '5', '', '2022-02-23 09:15:10', '2022-02-23 09:15:10');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('d2e20574-0c8e-44d7-9234-7861c8474a55', 'Horn Shape', '79f17211-ea5d-44a5-a462-8607a5743b08', '6', '', '2022-02-23 09:15:10', '2022-02-23 09:15:10');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('a301e64d-55b2-4af8-8ba8-abe7998102b4', 'Body', '79f17211-ea5d-44a5-a462-8607a5743b08', '8', '', '2022-02-23 09:15:10', '2022-02-23 09:15:10');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('d1c3e8d7-87a9-42d5-8971-3ae8529e5022', 'Legs', '79f17211-ea5d-44a5-a462-8607a5743b08', '9', '', '2022-02-23 09:15:10', '2022-02-23 09:15:10');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('81085936-f338-421d-9e16-e2dab0aee9d2', 'Udder Lumps', '79f17211-ea5d-44a5-a462-8607a5743b08', '10', '', '2022-02-23 09:15:10', '2022-02-23 09:15:10');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('7bd2a8af-faa5-414d-ac3c-12bd7a94b748', 'White in Britch or Body', '79f17211-ea5d-44a5-a462-8607a5743b08', '11', '', '2022-02-23 09:15:10', '2022-02-23 09:15:10');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('3456c7f5-e293-4525-a1a1-b8a05d52e911', 'Mothering Ability', '79f17211-ea5d-44a5-a462-8607a5743b08', '12', '', '2022-02-23 09:15:10', '2022-02-23 09:15:10');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('8f111fe6-39d4-4532-a19d-9ca4625dfce5', 'Fleece Quality', '79f17211-ea5d-44a5-a462-8607a5743b08', '13', '', '2022-02-23 09:15:10', '2022-02-23 09:15:10');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('1425fe44-d99b-485d-a8ea-af627431ad5c', 'Fleece Soft', '79f17211-ea5d-44a5-a462-8607a5743b08', '14', '', '2022-02-23 09:15:10', '2022-02-23 09:15:10');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('275ddfba-a1c4-4b0a-b171-5a30142d9b9d', 'Fleece Length', '7079e750-9fc2-41e1-b46c-8505cdb8e67f', '14', 'b7bc82f7-c97d-4cbc-8c9f-bd5388f3e8a5', '2022-02-23 09:15:10', '2024-09-29 07:29:35');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('f0dba60a-19c2-414b-a78d-1a2648c2f974', 'Fleece Weight', '7079e750-9fc2-41e1-b46c-8505cdb8e67f', '15', '26a0a6c1-01a9-42f4-9601-53e9e03bde71', '2022-02-23 09:15:10', '2024-09-29 07:29:35');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('be459431-f1b7-4c99-a044-d3baff3e3c46', 'Scrotal Circumference', '7079e750-9fc2-41e1-b46c-8505cdb8e67f', '23', 'b7bc82f7-c97d-4cbc-8c9f-bd5388f3e8a5', '2022-02-23 09:15:10', '2024-09-29 07:29:35');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('44d307ab-5c32-44c7-bb06-e65c11269716', 'Weight', '7079e750-9fc2-41e1-b46c-8505cdb8e67f', '26', '26a0a6c1-01a9-42f4-9601-53e9e03bde71', '2022-02-23 09:15:10', '2024-09-29 07:29:35');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('6331f806-ff2a-4a12-b2e1-243723e3022d', 'Horn Buds', '79f17211-ea5d-44a5-a462-8607a5743b08', '7', '', '2022-02-23 09:15:10', '2022-02-23 09:15:10');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('ee2d69d4-40d9-4bee-9248-eb439308788e', 'Temperament', '79f17211-ea5d-44a5-a462-8607a5743b08', '17', '', '2022-02-23 09:15:10', '2022-02-23 09:15:10');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('6a0f4c54-06e7-49a6-9715-6624e2faf1ea', 'Fleece Crimp', '79f17211-ea5d-44a5-a462-8607a5743b08', '15', '', '2022-02-23 09:15:10', '2022-02-23 09:15:10');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('84f35d50-d8e9-44e8-a62c-9c41f7394a40', 'Insemination Depth', '7079e750-9fc2-41e1-b46c-8505cdb8e67f', '19', 'b7bc82f7-c97d-4cbc-8c9f-bd5388f3e8a5', '2022-02-23 09:15:10', '2024-09-29 07:29:35');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('f8e01215-e228-45d7-ac1a-cd7b1ff8419f', 'Estrus Characteristics', 'abfb56ad-52a4-4e3e-99f5-19e8582f228f', '8', '', '2022-02-23 09:15:10', '2022-02-23 09:15:10');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('72a721eb-9738-4023-b910-93af6e33386d', 'Pregnancy Status', 'abfb56ad-52a4-4e3e-99f5-19e8582f228f', '4', '', '2022-02-23 09:15:10', '2022-02-23 09:15:10');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('2046720b-c03b-4640-8e57-2eaf31e05b53', 'Number of Lambs Expected', '79f17211-ea5d-44a5-a462-8607a5743b08', '19', '', '2022-02-23 09:15:10', '2022-02-23 09:15:10');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('5e372585-ce1d-4bb6-893a-c765b915b882', 'LambEase', 'abfb56ad-52a4-4e3e-99f5-19e8582f228f', '6', '', '2022-02-23 09:15:10', '2022-02-23 09:15:10');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('bafda80d-d004-400b-9fca-f97d609fd62c', 'Udder Status', 'abfb56ad-52a4-4e3e-99f5-19e8582f228f', '5', '', '2022-02-23 09:15:10', '2022-02-23 09:15:10');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('1f603321-a363-4f03-ad4c-a4d8b4e592b2', 'Carcass Weight', '7079e750-9fc2-41e1-b46c-8505cdb8e67f', '4', '26a0a6c1-01a9-42f4-9601-53e9e03bde71', '2022-02-23 09:15:10', '2024-09-29 07:29:35');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('780386a4-33ce-4e62-92d7-9372c15471f4', 'Tail Length', '79f17211-ea5d-44a5-a462-8607a5743b08', '16', '', '2022-02-23 09:15:10', '2022-02-23 09:15:10');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('e0b238d5-e740-4662-8284-b4573c3570c1', 'Blood LH via ELISA Test', '7079e750-9fc2-41e1-b46c-8505cdb8e67f', '1', '49638d1d-b964-48bd-86ac-498930612bc8', '2022-02-23 09:15:10', '2024-09-29 07:29:35');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('10953cf8-c67f-4b85-b2dd-441d57fe33dd', 'Loin Eye Muscle Depth Ultrasound', '7079e750-9fc2-41e1-b46c-8505cdb8e67f', '21', 'b7bc82f7-c97d-4cbc-8c9f-bd5388f3e8a5', '2022-02-23 09:15:10', '2024-09-29 07:29:35');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('d071c11a-a4cc-4462-b50c-33bcee244759', 'Loin Fat Depth Ultrasound', '7079e750-9fc2-41e1-b46c-8505cdb8e67f', '22', 'b7bc82f7-c97d-4cbc-8c9f-bd5388f3e8a5', '2022-02-23 09:15:10', '2024-09-29 07:29:35');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('837ee73d-c608-4c00-881d-a92d372402e5', 'Heartgirth', '7079e750-9fc2-41e1-b46c-8505cdb8e67f', '18', 'b7bc82f7-c97d-4cbc-8c9f-bd5388f3e8a5', '2022-02-23 09:15:10', '2024-09-29 07:29:35');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('0a39b244-7a44-4b1a-9211-5bbc07ced654', 'Body Length Poll to Pin Bone', '7079e750-9fc2-41e1-b46c-8505cdb8e67f', '3', 'b7bc82f7-c97d-4cbc-8c9f-bd5388f3e8a5', '2022-02-23 09:15:10', '2024-09-29 07:29:35');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('d382fd09-ebb5-41d9-8e06-ae7a8e72e372', 'Width Hip to Hip Across Back', '7079e750-9fc2-41e1-b46c-8505cdb8e67f', '27', 'b7bc82f7-c97d-4cbc-8c9f-bd5388f3e8a5', '2022-02-23 09:15:10', '2024-09-29 07:29:35');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('0e42c5ac-51ba-4b72-909e-62e4c835aaeb', 'Body Length Point of Shoulder to Point of Hip', '7079e750-9fc2-41e1-b46c-8505cdb8e67f', '2', 'b7bc82f7-c97d-4cbc-8c9f-bd5388f3e8a5', '2022-02-23 09:15:10', '2024-09-29 07:29:35');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('3092dd2e-43e7-49da-b583-bdbb164f6ab5', 'Loin Eye Area Ultrasound', '7079e750-9fc2-41e1-b46c-8505cdb8e67f', '20', 'a026b938-b873-4b04-bae7-e7dcf1100a29', '2022-02-23 09:15:10', '2024-09-29 07:29:35');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('c00505e5-9d8b-48d6-b6fd-84cdb3c65127', 'Suck Reflex', 'abfb56ad-52a4-4e3e-99f5-19e8582f228f', '7', '', '2022-02-23 09:15:10', '2022-02-23 09:15:10');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('e6fc96d2-c97e-4bb4-9a61-cbbc01b86ec0', 'FEC', '7079e750-9fc2-41e1-b46c-8505cdb8e67f', '5', '46101d80-0359-4c1c-a9f0-aa001fc29647', '2022-02-23 09:15:10', '2024-09-29 07:29:35');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('68117b62-e712-4155-beb4-39404fc3f2be', 'FEC Strongyles', '7079e750-9fc2-41e1-b46c-8505cdb8e67f', '11', '46101d80-0359-4c1c-a9f0-aa001fc29647', '2022-02-23 09:15:10', '2024-09-29 07:29:35');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('44e3efbb-33ca-42e5-9ec1-c891b15e1273', 'FEC Nematodirus', '7079e750-9fc2-41e1-b46c-8505cdb8e67f', '9', '46101d80-0359-4c1c-a9f0-aa001fc29647', '2022-02-23 09:15:10', '2024-09-29 07:29:35');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('46236c86-979d-4ee9-a52c-21e8f95c382c', 'FEC Trichuris', '7079e750-9fc2-41e1-b46c-8505cdb8e67f', '13', '46101d80-0359-4c1c-a9f0-aa001fc29647', '2022-02-23 09:15:10', '2024-09-29 07:29:35');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('cd3116a3-0a67-4a75-8b3e-0df038afed50', 'FEC Capillarid', '7079e750-9fc2-41e1-b46c-8505cdb8e67f', '6', '46101d80-0359-4c1c-a9f0-aa001fc29647', '2022-02-23 09:15:10', '2024-09-29 07:29:35');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('b5225cb9-a8c2-4440-ab93-b289b9c66230', 'FEC Moniezia', '7079e750-9fc2-41e1-b46c-8505cdb8e67f', '8', '46101d80-0359-4c1c-a9f0-aa001fc29647', '2022-02-23 09:15:10', '2024-09-29 07:29:35');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('0d9b98a3-6632-4bc6-9566-8fb4362c6c3d', 'FEC Eimeria', '7079e750-9fc2-41e1-b46c-8505cdb8e67f', '7', '46101d80-0359-4c1c-a9f0-aa001fc29647', '2022-02-23 09:15:10', '2024-09-29 07:29:35');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('cc477384-19c8-42f1-bbac-2a4ad24898f4', 'FEC Other', '7079e750-9fc2-41e1-b46c-8505cdb8e67f', '10', '46101d80-0359-4c1c-a9f0-aa001fc29647', '2022-02-23 09:15:10', '2024-09-29 07:29:35');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('d8127b75-6dfe-49c5-9cef-77d79d44e07d', 'Breeding Soundness Exam', 'abfb56ad-52a4-4e3e-99f5-19e8582f228f', '1', '', '2022-02-23 09:15:10', '2022-02-23 09:15:10');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('fa366b50-1980-409b-9934-f92bc1ffdead', 'Sperm Motility % Motile', '7079e750-9fc2-41e1-b46c-8505cdb8e67f', '25', '2532d531-bea9-4315-80f0-f2ab0c088d90', '2022-02-23 09:15:10', '2024-09-29 07:29:35');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('4e462d47-c7a3-427c-a424-f9271918ac16', 'Sperm Morphology % Normal', '7079e750-9fc2-41e1-b46c-8505cdb8e67f', '24', '2532d531-bea9-4315-80f0-f2ab0c088d90', '2022-02-23 09:15:10', '2024-09-29 07:29:35');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('3cf30d5f-8c59-4a44-8b0c-3fb162718532', 'Gestation Days Early', '7079e750-9fc2-41e1-b46c-8505cdb8e67f', '16', '2e55da17-1bd4-4178-a83b-5c1f2034d59e', '2022-02-23 09:15:10', '2024-09-29 07:29:35');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('81498ee6-d640-4fa3-a0ee-6820708bc4a3', 'Gestation Days Late', '7079e750-9fc2-41e1-b46c-8505cdb8e67f', '17', '2e55da17-1bd4-4178-a83b-5c1f2034d59e', '2022-02-23 09:15:10', '2024-09-29 07:29:35');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('b5865a35-f213-4b8a-9077-5472cd8a25b3', 'Body Condition Score', '7079e750-9fc2-41e1-b46c-8505cdb8e67f', '2', '49638d1d-b964-48bd-86ac-498930612bc8', '2022-02-23 09:15:10', '2024-09-29 07:29:35');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('367b7b4c-fd4a-4363-bc64-7b4a6045a918', 'FEC Strongyloides', '7079e750-9fc2-41e1-b46c-8505cdb8e67f', '12', '46101d80-0359-4c1c-a9f0-aa001fc29647', '2022-02-23 09:15:10', '2024-09-29 07:29:35');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('2d79d6c3-a096-40db-ae4a-2dfa18d05482', 'Optimal Livestock Ram Test', 'abfb56ad-52a4-4e3e-99f5-19e8582f228f', '2', '', '2022-02-23 09:15:10', '2022-02-23 09:15:10');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('a11275e7-0eeb-4e9f-b7dd-2adbb361ccfb', 'Simple Sort', 'abfb56ad-52a4-4e3e-99f5-19e8582f228f', '3', '', '2022-02-23 09:15:10', '2022-02-23 09:15:10');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('e49cb696-41ec-462e-9bd1-7ed0e1960d79', 'Male Animals Born', '79f17211-ea5d-44a5-a462-8607a5743b08', '27', '', '2022-02-23 09:15:10', '2022-02-23 09:15:10');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('391b2b69-4976-426d-ba3b-2911bc5a8f2a', 'Female Animals Born', '79f17211-ea5d-44a5-a462-8607a5743b08', '28', '', '2022-02-23 09:15:10', '2022-02-23 09:15:10');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('7065f88c-ee13-4682-8795-c9c14a65b1f4', 'Unknown Sex Animals Born', '79f17211-ea5d-44a5-a462-8607a5743b08', '29', '', '2022-02-23 09:15:10', '2022-02-23 09:15:10');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('8a2a31ee-8b85-4ca5-9ca5-176766e3ee71', 'Stillborn Animals', '79f17211-ea5d-44a5-a462-8607a5743b08', '30', '', '2022-02-23 09:15:10', '2022-02-23 09:15:10');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('262de734-24fe-4fb4-9026-a444f1c94e1d', 'Scrotal Palpation Scored', '79f17211-ea5d-44a5-a462-8607a5743b08', '18', '', '2022-02-23 09:15:10', '2024-05-02 14:13:28');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('968eae00-3c84-43bd-ab91-ce19246c2f79', 'Ram Lambs Born', '79f17211-ea5d-44a5-a462-8607a5743b08', '20', '', '2023-04-02 16:18:34', '2023-04-02 16:18:34');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('bd0925b6-bf1d-4ac8-a275-7ba6da122d41', 'Wether Lambs Born', '79f17211-ea5d-44a5-a462-8607a5743b08', '21', '', '2023-04-02 16:18:34', '2023-04-02 16:18:34');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('923ee982-d1b4-4968-a9f0-9aed7126abc2', 'Ewe Lambs Born', '79f17211-ea5d-44a5-a462-8607a5743b08', '22', '', '2023-04-02 16:18:34', '2023-04-02 16:18:34');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('601f910c-33fa-4894-87ae-9eff9f7d4b9e', 'Unknown Sex Lambs Born', '79f17211-ea5d-44a5-a462-8607a5743b08', '23', '', '2023-08-11 11:06:33', '2023-08-11 11:06:33');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('5f6f1a22-756c-4b12-8be3-4e2fd7d17fb5', 'Stillborn Lambs', '79f17211-ea5d-44a5-a462-8607a5743b08', '24', '', '2023-04-02 16:18:34', '2023-04-02 16:18:34');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('8644a896-c70c-463e-a3bd-12e7ae0e0a38', 'Aborted Lambs', '79f17211-ea5d-44a5-a462-8607a5743b08', '25', '', '2023-07-18 10:37:19', '2023-07-18 10:37:19');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('2b5e739c-06c8-4e24-915f-ba2484ffaa8e', 'Adopted Lambs', '79f17211-ea5d-44a5-a462-8607a5743b08', '26', '', '2023-08-11 11:06:33', '2023-08-11 11:06:33');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('a38a8c05-9c4c-46a5-8bb5-c3398b8b8c94', 'Fleece Color', 'abfb56ad-52a4-4e3e-99f5-19e8582f228f', '9', '', '2023-08-14 12:59:43', '2023-08-14 12:59:43');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('3cc02aad-abd0-4061-a26e-f60799656853', 'b. ovis S/P ratios', '7079e750-9fc2-41e1-b46c-8505cdb8e67f', '79', '49638d1d-b964-48bd-86ac-498930612bc8', '2023-10-01 15:30:00', '2024-09-29 07:29:35');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('0c96e6f7-eb2e-406f-b639-d7d505f7ee3a', 'Scrotal Palpation Custom', 'abfb56ad-52a4-4e3e-99f5-19e8582f228f', '1', '', '2024-08-24 11:36:27', '2024-08-24 11:36:27');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('e6651a9e-bf91-45eb-93d6-e2b36d1edfec', 'Retail Meat Breast', '7079e750-9fc2-41e1-b46c-8505cdb8e67f', '81', '26a0a6c1-01a9-42f4-9601-53e9e03bde71', '2024-08-24 11:36:27', '2024-09-29 07:29:35');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('d8fd75d7-5c04-418c-aaae-51e842014d42', 'Retail Meat French Rack', '7079e750-9fc2-41e1-b46c-8505cdb8e67f', '83', '26a0a6c1-01a9-42f4-9601-53e9e03bde71', '2024-08-24 11:36:27', '2024-09-29 07:29:35');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('e67e64f1-e01c-4e40-b605-36e18800c860', 'Retail Meat Ground', '7079e750-9fc2-41e1-b46c-8505cdb8e67f', '84', '26a0a6c1-01a9-42f4-9601-53e9e03bde71', '2024-08-24 11:36:27', '2024-09-29 07:29:35');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('37ac151b-10b6-46e8-8242-5a190a360c90', 'Retail Meat Leg Bone In', '7079e750-9fc2-41e1-b46c-8505cdb8e67f', '85', '26a0a6c1-01a9-42f4-9601-53e9e03bde71', '2024-08-24 11:36:27', '2024-09-29 07:29:35');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('c3c4df7f-151a-4bbc-8321-b4b23addd21f', 'Retail Meat Leg Boneless', '7079e750-9fc2-41e1-b46c-8505cdb8e67f', '86', '26a0a6c1-01a9-42f4-9601-53e9e03bde71', '2024-08-24 11:36:27', '2024-09-29 07:29:35');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('f969cb36-7bad-41f5-bb5c-a7564d9aba5a', 'Retail Meat Loin', '7079e750-9fc2-41e1-b46c-8505cdb8e67f', '87', '26a0a6c1-01a9-42f4-9601-53e9e03bde71', '2024-08-24 11:36:27', '2024-09-29 07:29:35');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('c374d1cd-1b0b-4155-9638-360327ffcc5f', 'Retail Meat Neck', '7079e750-9fc2-41e1-b46c-8505cdb8e67f', '88', '26a0a6c1-01a9-42f4-9601-53e9e03bde71', '2024-08-24 11:36:27', '2024-09-29 07:29:35');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('d2fd22bc-6040-416b-adec-83426256d1cc', 'Retail Meat Rib Chops', '7079e750-9fc2-41e1-b46c-8505cdb8e67f', '89', '26a0a6c1-01a9-42f4-9601-53e9e03bde71', '2024-08-24 11:36:27', '2024-09-29 07:29:35');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('daa5a4f0-b89b-4dfc-9da3-94df0e7882ab', 'Retail Meat Ribs', '7079e750-9fc2-41e1-b46c-8505cdb8e67f', '90', '26a0a6c1-01a9-42f4-9601-53e9e03bde71', '2024-08-24 11:36:27', '2024-09-29 07:29:35');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('a3ed0fbf-7056-49d4-8eb8-8a6ff7a9768e', 'Retail Meat Sausage Kolbasi', '7079e750-9fc2-41e1-b46c-8505cdb8e67f', '91', '26a0a6c1-01a9-42f4-9601-53e9e03bde71', '2024-08-24 11:36:27', '2024-09-29 07:29:35');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('d54fc12d-9c53-4ef4-9f53-8b13a633ed61', 'Retail Meat Sausage Sweet Italian', '7079e750-9fc2-41e1-b46c-8505cdb8e67f', '92', '26a0a6c1-01a9-42f4-9601-53e9e03bde71', '2024-08-24 11:36:27', '2024-09-29 07:29:35');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('a7e459ae-1175-4acc-8ea6-981ef4b80772', 'Retail Meat Shank', '7079e750-9fc2-41e1-b46c-8505cdb8e67f', '93', '26a0a6c1-01a9-42f4-9601-53e9e03bde71', '2024-08-24 11:36:27', '2024-09-29 07:29:35');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('c8809b52-14d8-4c97-a61d-2e52fc5a787b', 'Retail Meat Shoulder Boneless', '7079e750-9fc2-41e1-b46c-8505cdb8e67f', '94', '26a0a6c1-01a9-42f4-9601-53e9e03bde71', '2024-08-24 11:36:27', '2024-09-29 07:29:35');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('845ddab0-702e-4ba6-b3f7-ce791faa90d9', 'Retail Meat Stew', '7079e750-9fc2-41e1-b46c-8505cdb8e67f', '95', '26a0a6c1-01a9-42f4-9601-53e9e03bde71', '2024-08-24 11:36:27', '2024-09-29 07:29:35');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('920bce6b-cbe7-49e0-859b-9dcdb0a24d49', 'Retail Meat Total Weight', '7079e750-9fc2-41e1-b46c-8505cdb8e67f', '96', '26a0a6c1-01a9-42f4-9601-53e9e03bde71', '2024-08-24 11:36:27', '2024-09-29 07:29:35');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('9984d8dd-5d2e-45e9-ac92-576630cb01fc', 'FAMACHA', '79f17211-ea5d-44a5-a462-8607a5743b08', '1', '', '2024-09-07 10:47:47', '2024-09-07 10:47:47');
INSERT INTO evaluation_trait_table (id_evaluationtraitid, trait_name, id_evaluationtraittypeid, evaluation_trait_display_order, id_unitstypeid, created, modified) VALUES ('bb128c1e-de2d-4d33-aeca-9994f63ab427', 'Rectal Temperature', '7079e750-9fc2-41e1-b46c-8505cdb8e67f', '98', '8e827095-d519-4db8-ac18-56e502c34431', '2024-09-13 11:16:18', '2024-09-29 07:29:35');

INSERT INTO evaluation_trait_type_table (id_evaluationtraittypeid, trait_type, trait_type_display_order, created, modified) VALUES ('79f17211-ea5d-44a5-a462-8607a5743b08', 'Score 1 to 5', '1', '2024-12-28 12:49:05', '2024-12-28 12:49:05');
INSERT INTO evaluation_trait_type_table (id_evaluationtraittypeid, trait_type, trait_type_display_order, created, modified) VALUES ('7079e750-9fc2-41e1-b46c-8505cdb8e67f', 'Real Value', '2', '2024-12-28 12:49:05', '2024-12-28 12:49:05');
INSERT INTO evaluation_trait_type_table (id_evaluationtraittypeid, trait_type, trait_type_display_order, created, modified) VALUES ('abfb56ad-52a4-4e3e-99f5-19e8582f228f', 'User List', '3', '2024-12-28 12:49:05', '2024-12-28 12:49:05');

INSERT INTO genetic_characteristic_calculation_method_table (id_geneticcharacteristiccalculationmethodid, genetic_characteristic_calculation_method, genetic_characteristic_calculation_method_display_order, created, modified) VALUES ('84de97c8-2d48-4b59-9493-4c6e8cd22882', 'DNA Sample', '1', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO genetic_characteristic_calculation_method_table (id_geneticcharacteristiccalculationmethodid, genetic_characteristic_calculation_method, genetic_characteristic_calculation_method_display_order, created, modified) VALUES ('7f1f4686-06ec-4639-ac31-ed67393cc520', 'Pedigree Deduction', '2', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO genetic_characteristic_calculation_method_table (id_geneticcharacteristiccalculationmethodid, genetic_characteristic_calculation_method, genetic_characteristic_calculation_method_display_order, created, modified) VALUES ('601f072a-1685-49e1-b38a-3e76a7f07a16', 'Observation', '3', '2024-02-18 14:37:57', '2024-02-18 14:37:57');

INSERT INTO genetic_characteristic_table (id_geneticcharacteristicid, genetic_characteristic_table_name, genetic_characteristic_table_display_name, genetic_characteristic_table_display_order, created, modified) VALUES ('8566125f-fa24-417b-987a-8c5419ef7a39', 'genetic_codon112_table', 'Codon 112', '1', '2023-05-13 17:13:22', '2023-05-13 17:13:22');
INSERT INTO genetic_characteristic_table (id_geneticcharacteristicid, genetic_characteristic_table_name, genetic_characteristic_table_display_name, genetic_characteristic_table_display_order, created, modified) VALUES ('6b6a4bff-f7e8-4599-8e50-493dca33fe4e', 'genetic_codon136_table', 'Codon 136', '2', '2023-05-13 17:13:22', '2023-05-13 17:13:22');
INSERT INTO genetic_characteristic_table (id_geneticcharacteristicid, genetic_characteristic_table_name, genetic_characteristic_table_display_name, genetic_characteristic_table_display_order, created, modified) VALUES ('6d9bb724-db02-4290-8836-1b6091abad43', 'genetic_codon141_table', 'Codon 141', '3', '2023-05-13 17:13:22', '2023-05-13 17:13:22');
INSERT INTO genetic_characteristic_table (id_geneticcharacteristicid, genetic_characteristic_table_name, genetic_characteristic_table_display_name, genetic_characteristic_table_display_order, created, modified) VALUES ('bf387cd7-8fbb-42a5-b14f-e19f7d042fd0', 'genetic_codon154_table', 'Codon 154', '4', '2023-05-13 17:13:22', '2023-05-13 17:13:22');
INSERT INTO genetic_characteristic_table (id_geneticcharacteristicid, genetic_characteristic_table_name, genetic_characteristic_table_display_name, genetic_characteristic_table_display_order, created, modified) VALUES ('765be6d4-856b-4ce7-8c09-ffbf3a9e028f', 'genetic_codon171_table', 'Codon 171', '5', '2023-05-13 17:13:22', '2023-05-13 17:13:22');
INSERT INTO genetic_characteristic_table (id_geneticcharacteristicid, genetic_characteristic_table_name, genetic_characteristic_table_display_name, genetic_characteristic_table_display_order, created, modified) VALUES ('773a899d-8993-4b92-90c7-5e083a4007ad', 'genetic_horn_type_table', 'Horn Type', '6', '2023-05-13 17:13:22', '2023-05-13 17:13:22');

INSERT INTO genetic_characteristic_table (id_geneticcharacteristicid, genetic_characteristic_table_name, genetic_characteristic_table_display_name, genetic_characteristic_table_display_order, created, modified) VALUES ('c14ecfb4-8672-4a43-aadc-0d4e00aa658c', 'genetic_coat_color_table', 'Coat Color', '7', '2023-05-13 17:13:22', '2023-05-13 17:13:22');
INSERT INTO genetic_coat_color_table (id_geneticcoatcolorid, id_registry_id_companyid, coat_color, coat_color_abbrev, coat_color_display_order, created, modified) VALUES ('50193a4b-d9bb-48f7-9c7e-bb8fc514491c', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', 'Black', 'Blk', '1', '2023-02-26 17:02:07', '2023-02-26 17:02:07');
INSERT INTO genetic_coat_color_table (id_geneticcoatcolorid, id_registry_id_companyid, coat_color, coat_color_abbrev, coat_color_display_order, created, modified) VALUES ('db764a08-e367-49fd-bb44-f875508aabc6', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', 'Red', 'Red', '2', '2023-02-26 17:02:07', '2023-02-26 17:02:07');
INSERT INTO genetic_coat_color_table (id_geneticcoatcolorid, id_registry_id_companyid, coat_color, coat_color_abbrev, coat_color_display_order, created, modified) VALUES ('bae8e808-e8b4-4c9b-8582-6569dc58fc3a', '3a7e2399-17fd-4a8f-af43-d66fde9e0539', 'Chocolate', 'Choc', '3', '2023-02-26 17:02:07', '2023-02-26 17:02:07');
INSERT INTO genetic_coat_color_table (id_geneticcoatcolorid, id_registry_id_companyid, coat_color, coat_color_abbrev, coat_color_display_order, created, modified) VALUES ('45540a02-c230-410b-839e-8d95c86cd0f3', '3a7e2399-17fd-4a8f-af43-d66fde9e0539', 'White', 'W', '4', '2023-02-26 17:02:07', '2023-02-26 17:02:07');
INSERT INTO genetic_coat_color_table (id_geneticcoatcolorid, id_registry_id_companyid, coat_color, coat_color_abbrev, coat_color_display_order, created, modified) VALUES ('e664b838-ecc6-4060-8765-9becd19395c9', '3a7e2399-17fd-4a8f-af43-d66fde9e0539', 'Badger Face', 'BF', '5', '2023-04-13 07:00:51', '2023-04-13 07:00:51');
INSERT INTO genetic_coat_color_table (id_geneticcoatcolorid, id_registry_id_companyid, coat_color, coat_color_abbrev, coat_color_display_order, created, modified) VALUES ('aced00b4-a0bc-42be-ace2-44823a56d0e2', '3a7e2399-17fd-4a8f-af43-d66fde9e0539', 'Black', 'Blk', '1', '2023-02-26 17:02:07', '2023-02-26 17:02:07');

INSERT INTO genetic_codon112_table (id_geneticcodon112id, codon112_alleles, codon112_display_order, created, modified) VALUES ('921fc3ac-1361-410f-b917-0d9b80bfb558', '??', '1', '2023-05-13 18:29:00', '2023-05-13 18:29:00');
INSERT INTO genetic_codon112_table (id_geneticcodon112id, codon112_alleles, codon112_display_order, created, modified) VALUES ('36db01e5-b888-47fb-9265-71ee54375860', 'M?', '2', '2023-05-13 18:29:00', '2023-05-13 18:29:00');
INSERT INTO genetic_codon112_table (id_geneticcodon112id, codon112_alleles, codon112_display_order, created, modified) VALUES ('293410f4-3f93-4b28-a833-9cbffa0a36bd', 'MM', '3', '2023-05-13 18:29:00', '2023-05-13 18:29:00');
INSERT INTO genetic_codon112_table (id_geneticcodon112id, codon112_alleles, codon112_display_order, created, modified) VALUES ('f62d6bbb-1eca-453e-a531-83c863d9e50d', 'MT', '4', '2023-05-13 18:29:00', '2023-05-13 18:29:00');
INSERT INTO genetic_codon112_table (id_geneticcodon112id, codon112_alleles, codon112_display_order, created, modified) VALUES ('0e173ae1-2d99-4101-b5ed-ccdf6c595425', 'T?', '5', '2023-05-13 18:29:00', '2023-05-13 18:29:00');
INSERT INTO genetic_codon112_table (id_geneticcodon112id, codon112_alleles, codon112_display_order, created, modified) VALUES ('12b5996f-d3ea-4ae2-9c8b-d06b62a01c3a', 'TT', '6', '2023-05-13 18:29:00', '2023-05-13 18:29:00');

INSERT INTO genetic_codon136_table (id_geneticcodon136id, codon136_alleles, codon136_display_order, created, modified) VALUES ('958afe50-839b-4eb0-bf76-7a7cf4adb0a3', 'AA', '1', '2023-05-15 14:35:00', '2023-05-15 14:35:00');
INSERT INTO genetic_codon136_table (id_geneticcodon136id, codon136_alleles, codon136_display_order, created, modified) VALUES ('f731a757-218e-4a10-beb6-a1efe8c06fd6', 'A?', '2', '2023-05-15 14:35:00', '2023-05-15 14:35:00');
INSERT INTO genetic_codon136_table (id_geneticcodon136id, codon136_alleles, codon136_display_order, created, modified) VALUES ('f51d2824-f610-4874-ab62-02b128fc95b7', 'AV', '3', '2023-05-15 14:35:00', '2023-05-15 14:35:00');
INSERT INTO genetic_codon136_table (id_geneticcodon136id, codon136_alleles, codon136_display_order, created, modified) VALUES ('bf9120d5-3ca3-4ee8-b704-17a271da1f7f', 'V?', '4', '2023-05-15 14:35:00', '2023-05-15 14:35:00');
INSERT INTO genetic_codon136_table (id_geneticcodon136id, codon136_alleles, codon136_display_order, created, modified) VALUES ('83d977c4-8c11-4a17-804a-0c36acf45874', 'VV', '5', '2023-05-15 14:35:00', '2023-05-15 14:35:00');
INSERT INTO genetic_codon136_table (id_geneticcodon136id, codon136_alleles, codon136_display_order, created, modified) VALUES ('13bf745b-54b4-4984-a6b1-c0ebe42ff1c9', '??', '6', '2023-05-15 14:35:00', '2023-05-15 14:35:00');

INSERT INTO genetic_codon141_table (id_geneticcodon141id, codon141_alleles, codon141_display_order, created, modified) VALUES ('7fced698-2423-4e7b-a76f-c81020fd7e7d', '??', '1', '2023-05-15 14:35:00', '2023-05-15 14:35:00');
INSERT INTO genetic_codon141_table (id_geneticcodon141id, codon141_alleles, codon141_display_order, created, modified) VALUES ('fcee911c-c02c-440c-86b3-57b3e7acb37c', 'FF', '2', '2023-05-15 14:35:00', '2023-05-15 14:35:00');
INSERT INTO genetic_codon141_table (id_geneticcodon141id, codon141_alleles, codon141_display_order, created, modified) VALUES ('4bebf603-cad1-48e3-9cef-a12c206a5f71', 'F?', '3', '2023-05-15 14:35:00', '2023-05-15 14:35:00');
INSERT INTO genetic_codon141_table (id_geneticcodon141id, codon141_alleles, codon141_display_order, created, modified) VALUES ('1473c15d-fac7-40d5-8d14-d031b90c4e63', 'FL', '4', '2023-05-15 14:35:00', '2023-05-15 14:35:00');
INSERT INTO genetic_codon141_table (id_geneticcodon141id, codon141_alleles, codon141_display_order, created, modified) VALUES ('d8d00be2-9130-4662-8655-761aa6d38de6', 'L?', '5', '2023-05-15 14:35:00', '2023-05-15 14:35:00');
INSERT INTO genetic_codon141_table (id_geneticcodon141id, codon141_alleles, codon141_display_order, created, modified) VALUES ('52ecfe0f-3d92-435f-97e1-fe3ac9d9ed36', 'LL', '6', '2023-05-15 14:35:00', '2023-05-15 14:35:00');

INSERT INTO genetic_codon154_table (id_geneticcodon154id, codon154_alleles, codon154_display_order, created, modified) VALUES ('47b5f808-fc53-4109-852a-255018c44d3f', '??', '1', '2023-05-15 14:35:00', '2023-05-15 14:35:00');
INSERT INTO genetic_codon154_table (id_geneticcodon154id, codon154_alleles, codon154_display_order, created, modified) VALUES ('33bdd49b-2b4b-4416-bc4e-4bf7a9dabf21', 'RR', '2', '2023-05-15 14:35:00', '2023-05-15 14:35:00');
INSERT INTO genetic_codon154_table (id_geneticcodon154id, codon154_alleles, codon154_display_order, created, modified) VALUES ('46820079-1b8f-42b8-899e-b322a1ef1f4d', 'RH', '3', '2023-05-15 14:35:00', '2023-05-15 14:35:00');
INSERT INTO genetic_codon154_table (id_geneticcodon154id, codon154_alleles, codon154_display_order, created, modified) VALUES ('2f024c56-569f-4f0d-88d1-caf566c3b2cc', 'R?', '4', '2023-05-15 14:35:00', '2023-05-15 14:35:00');
INSERT INTO genetic_codon154_table (id_geneticcodon154id, codon154_alleles, codon154_display_order, created, modified) VALUES ('3bdc3eda-f9c5-432c-b5a9-03cc71ecae44', 'HH', '5', '2023-05-15 14:35:00', '2023-05-15 14:35:00');
INSERT INTO genetic_codon154_table (id_geneticcodon154id, codon154_alleles, codon154_display_order, created, modified) VALUES ('8bd563e0-7194-4d6f-bbe7-a6e616b4f6c2', 'H?', '6', '2023-05-15 14:35:00', '2023-05-15 14:35:00');

INSERT INTO genetic_codon171_table (id_geneticcodon171id, codon171_alleles, codon171_display_order, created, modified) VALUES ('c86f74c5-0067-48b3-b615-33413eff106c', 'QQ', '1', '2023-05-15 14:35:00', '2023-05-15 14:35:00');
INSERT INTO genetic_codon171_table (id_geneticcodon171id, codon171_alleles, codon171_display_order, created, modified) VALUES ('0c806814-fc9b-43d4-b0b1-2301c04806cf', 'Q?', '5', '2023-05-15 14:35:00', '2023-05-15 14:35:00');
INSERT INTO genetic_codon171_table (id_geneticcodon171id, codon171_alleles, codon171_display_order, created, modified) VALUES ('c0e4f03b-a5e8-428e-a17f-b0fc22634cea', 'QR', '2', '2023-05-15 14:35:00', '2023-05-15 14:35:00');
INSERT INTO genetic_codon171_table (id_geneticcodon171id, codon171_alleles, codon171_display_order, created, modified) VALUES ('8b462515-a919-4304-b32a-8fc5a79dbb0d', 'R?', '9', '2023-05-15 14:35:00', '2023-05-15 14:35:00');
INSERT INTO genetic_codon171_table (id_geneticcodon171id, codon171_alleles, codon171_display_order, created, modified) VALUES ('82dd3e92-3217-43a2-93e3-3df7c091332a', 'RR', '6', '2023-05-15 14:35:00', '2023-05-15 14:35:00');
INSERT INTO genetic_codon171_table (id_geneticcodon171id, codon171_alleles, codon171_display_order, created, modified) VALUES ('f1ba4762-9710-4429-8262-7ded031209dd', '??', '15', '2023-05-15 14:35:00', '2023-05-15 14:35:00');
INSERT INTO genetic_codon171_table (id_geneticcodon171id, codon171_alleles, codon171_display_order, created, modified) VALUES ('5d670917-e891-4d54-b3b8-2013aca9e384', 'HH', '10', '2023-05-15 14:35:00', '2023-05-15 14:35:00');
INSERT INTO genetic_codon171_table (id_geneticcodon171id, codon171_alleles, codon171_display_order, created, modified) VALUES ('11722820-cfb8-463c-a311-28ec36a2cf07', 'QH', '3', '2023-05-15 14:35:00', '2023-05-15 14:35:00');
INSERT INTO genetic_codon171_table (id_geneticcodon171id, codon171_alleles, codon171_display_order, created, modified) VALUES ('a6269b8e-4667-4daa-970f-8413dbb69960', 'H?', '12', '2023-05-15 14:35:00', '2023-05-15 14:35:00');
INSERT INTO genetic_codon171_table (id_geneticcodon171id, codon171_alleles, codon171_display_order, created, modified) VALUES ('249465e9-f87e-40d8-bbc9-832c7fbcd714', 'RH', '7', '2023-05-15 14:35:00', '2023-05-15 14:35:00');
INSERT INTO genetic_codon171_table (id_geneticcodon171id, codon171_alleles, codon171_display_order, created, modified) VALUES ('f9d7c8e3-92c8-485c-a944-f5128dc33f4e', 'KK', '13', '2023-05-15 14:35:00', '2023-05-15 14:35:00');
INSERT INTO genetic_codon171_table (id_geneticcodon171id, codon171_alleles, codon171_display_order, created, modified) VALUES ('ef0f0afa-bc76-41d3-84ff-84d49bb26f34', 'QK', '4', '2023-05-15 14:35:00', '2023-05-15 14:35:00');
INSERT INTO genetic_codon171_table (id_geneticcodon171id, codon171_alleles, codon171_display_order, created, modified) VALUES ('3e17e50a-8e0b-48dc-9034-529e363fa99e', 'RK', '8', '2023-05-15 14:35:00', '2023-05-15 14:35:00');
INSERT INTO genetic_codon171_table (id_geneticcodon171id, codon171_alleles, codon171_display_order, created, modified) VALUES ('145eff41-ffb0-4e0a-b386-23c638b97746', 'K?', '14', '2023-05-15 14:35:00', '2023-05-15 14:35:00');
INSERT INTO genetic_codon171_table (id_geneticcodon171id, codon171_alleles, codon171_display_order, created, modified) VALUES ('40673eee-bde4-4e16-8618-4edb616b448a', 'HK', '11', '2023-05-15 14:35:00', '2023-05-15 14:35:00');

INSERT INTO genetic_horn_type_table (id_genetichorntypeid, id_registry_id_companyid, horn_type, horn_type_abbrev, horn_type_display_order, created, modified) VALUES ('00b5641d-85d8-46ce-8186-9eaa675290fc', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', 'Polled', 'P', '1', '2024-04-01 09:25:42', '2024-04-01 09:25:42');
INSERT INTO genetic_horn_type_table (id_genetichorntypeid, id_registry_id_companyid, horn_type, horn_type_abbrev, horn_type_display_order, created, modified) VALUES ('c8d2302a-0c43-4362-81c5-f0ccfd3f51b4', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', 'Horned', 'H', '2', '2024-04-01 09:25:42', '2024-04-01 09:25:42');
INSERT INTO genetic_horn_type_table (id_genetichorntypeid, id_registry_id_companyid, horn_type, horn_type_abbrev, horn_type_display_order, created, modified) VALUES ('bcb954a7-7bae-4ca1-82cf-edff05ecdfc7', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', 'Scurred', 'S', '3', '2024-04-01 09:25:42', '2024-04-01 09:25:42');

INSERT INTO id_color_table (id_idcolorid, id_color_name, id_color_abbrev, id_color_display_order, created, modified) VALUES ('076f1e27-7867-45f8-b910-bcddda5085f5', 'Yellow', 'Y', '2', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO id_color_table (id_idcolorid, id_color_name, id_color_abbrev, id_color_display_order, created, modified) VALUES ('ecc32e9b-2320-437c-84a7-4009bd286218', 'Purple', 'PR', '9', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO id_color_table (id_idcolorid, id_color_name, id_color_abbrev, id_color_display_order, created, modified) VALUES ('5194a02a-fd87-4573-8231-493ccb129c0c', 'White', 'W', '1', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO id_color_table (id_idcolorid, id_color_name, id_color_abbrev, id_color_display_order, created, modified) VALUES ('5e70884c-48c5-4d49-87fe-24d33af31797', 'Mint', 'MI', '8', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO id_color_table (id_idcolorid, id_color_name, id_color_abbrev, id_color_display_order, created, modified) VALUES ('068afcf5-a71b-4281-9cde-698b09e23176', 'Orange', 'O', '3', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO id_color_table (id_idcolorid, id_color_name, id_color_abbrev, id_color_display_order, created, modified) VALUES ('ae45ad4a-dd62-406d-a8b9-29d38758c03a', 'Pink', 'P', '4', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO id_color_table (id_idcolorid, id_color_name, id_color_abbrev, id_color_display_order, created, modified) VALUES ('947bdd1b-f02d-4598-b2f9-0bea7ce6316d', 'Brown', 'BR', '10', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO id_color_table (id_idcolorid, id_color_name, id_color_abbrev, id_color_display_order, created, modified) VALUES ('cba513ca-86c7-4ba5-9689-adb3739156ae', 'Red', 'R', '5', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO id_color_table (id_idcolorid, id_color_name, id_color_abbrev, id_color_display_order, created, modified) VALUES ('d28cede8-e3a9-4ce8-b3c7-e61c480e4791', 'Green', 'G', '6', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO id_color_table (id_idcolorid, id_color_name, id_color_abbrev, id_color_display_order, created, modified) VALUES ('23a2df30-bd4a-4105-a415-08ab8c1e1d43', 'Blue', 'B', '7', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO id_color_table (id_idcolorid, id_color_name, id_color_abbrev, id_color_display_order, created, modified) VALUES ('f834d42a-9585-4846-a06b-be901b821d65', 'Black', 'BK', '12', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO id_color_table (id_idcolorid, id_color_name, id_color_abbrev, id_color_display_order, created, modified) VALUES ('44a3cdb2-8358-438c-aeb2-6aec77c058ab', 'Grey', 'GY', '11', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO id_color_table (id_idcolorid, id_color_name, id_color_abbrev, id_color_display_order, created, modified) VALUES ('37e599c3-a0c7-4601-b0fb-d1a9324ca434', 'Metal', 'M', '13', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO id_color_table (id_idcolorid, id_color_name, id_color_abbrev, id_color_display_order, created, modified) VALUES ('a0feeb35-569e-4b16-b862-fb9d5562818d', 'Unknown', 'U', '14', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO id_color_table (id_idcolorid, id_color_name, id_color_abbrev, id_color_display_order, created, modified) VALUES ('1f8c5a6c-713f-48bf-8ca6-1988d917de60', 'Not Applicable', 'NA', '15', '2023-09-17 10:26:51', '2023-09-17 10:26:51');

INSERT INTO id_location_table (id_idlocationid, id_location_name, id_location_abbrev, id_location_display_order, created, modified) VALUES ('7969cccf-0c6f-49ab-ba1d-9a9b7f2012b1', 'Right Ear', 'R', '1', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO id_location_table (id_idlocationid, id_location_name, id_location_abbrev, id_location_display_order, created, modified) VALUES ('107da4a3-fec3-4ba3-97ae-898b387bfc7f', 'Left Ear', 'L', '2', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO id_location_table (id_idlocationid, id_location_name, id_location_abbrev, id_location_display_order, created, modified) VALUES ('59ef6b4a-8182-4539-9771-00e1a7cd7ccc', 'Right Flank', 'RF', '3', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO id_location_table (id_idlocationid, id_location_name, id_location_abbrev, id_location_display_order, created, modified) VALUES ('dea3e82e-3f09-4ed6-8d1b-7ecb6a5661ef', 'Left Flank', 'LF', '4', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO id_location_table (id_idlocationid, id_location_name, id_location_abbrev, id_location_display_order, created, modified) VALUES ('2e4170b9-eacc-433c-bb58-897db91051cc', 'Side', 'S', '5', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO id_location_table (id_idlocationid, id_location_name, id_location_abbrev, id_location_display_order, created, modified) VALUES ('f022b548-7daf-470a-9299-a61be69d059e', 'Unknown', 'U', '7', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO id_location_table (id_idlocationid, id_location_name, id_location_abbrev, id_location_display_order, created, modified) VALUES ('243da604-5341-4a94-9db0-7f1323630e23', 'Tail Web', 'TW', '6', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO id_location_table (id_idlocationid, id_location_name, id_location_abbrev, id_location_display_order, created, modified) VALUES ('fdd37ecc-d8d0-410a-ab82-32825c85e699', 'Right Neck', 'RN', '8', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO id_location_table (id_idlocationid, id_location_name, id_location_abbrev, id_location_display_order, created, modified) VALUES ('c6e2d2eb-2c22-45bc-8a18-830f22813629', 'Left Neck', 'LN', '9', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO id_location_table (id_idlocationid, id_location_name, id_location_abbrev, id_location_display_order, created, modified) VALUES ('8491e41b-60d5-49c4-a80e-025cdaa67f46', 'Neck', 'N', '10', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO id_location_table (id_idlocationid, id_location_name, id_location_abbrev, id_location_display_order, created, modified) VALUES ('95957011-64cd-4b10-970d-3f6d52cdf7f8', 'Not Applicable', 'NA', '11', '2024-08-24 11:36:27', '2024-08-24 11:36:27');

INSERT INTO id_remove_reason_table (id_idremovereasonid, id_remove_reason, id_remove_reason_display_order, created, modified) VALUES ('be98c69d-e7c5-4b0b-b2c3-d2bed29a9362', 'Lost', '1', '2023-03-14 14:49:12', '2023-03-14 14:49:12');
INSERT INTO id_remove_reason_table (id_idremovereasonid, id_remove_reason, id_remove_reason_display_order, created, modified) VALUES ('668b9bdf-77ac-4f44-a37a-fd37e0e3c57f', 'Unreadable', '2', '2023-03-14 14:49:12', '2023-03-14 14:49:12');
INSERT INTO id_remove_reason_table (id_idremovereasonid, id_remove_reason, id_remove_reason_display_order, created, modified) VALUES ('d8f979f2-1c2f-4f96-ab65-4b22408d06ea', 'Infection', '3', '2023-03-14 14:49:12', '2023-03-14 14:49:12');
INSERT INTO id_remove_reason_table (id_idremovereasonid, id_remove_reason, id_remove_reason_display_order, created, modified) VALUES ('b757f6c8-a172-42e3-9be2-2b58bc3b9929', 'Malfunction', '4', '2023-03-14 14:49:12', '2023-03-14 14:49:12');
INSERT INTO id_remove_reason_table (id_idremovereasonid, id_remove_reason, id_remove_reason_display_order, created, modified) VALUES ('62de9aea-807d-4646-80a0-e9cd8cd0f397', 'Incompatible with Management System', '5', '2023-03-14 14:49:12', '2023-03-14 14:49:12');
INSERT INTO id_remove_reason_table (id_idremovereasonid, id_remove_reason, id_remove_reason_display_order, created, modified) VALUES ('abe06f29-4250-460f-84e4-28ee8e7fcc3e', 'Wore Off', '6', '2023-03-14 14:49:12', '2023-03-14 14:49:12');
INSERT INTO id_remove_reason_table (id_idremovereasonid, id_remove_reason, id_remove_reason_display_order, created, modified) VALUES ('1e548000-988d-4d33-9671-afd219590895', 'Replaced', '7', '2023-03-14 14:49:12', '2023-03-14 14:49:12');
INSERT INTO id_remove_reason_table (id_idremovereasonid, id_remove_reason, id_remove_reason_display_order, created, modified) VALUES ('8658866c-2e00-4367-aea4-9a3998066cc0', 'Correct Tag Data', '8', '2023-03-14 14:49:12', '2023-03-14 14:49:12');

INSERT INTO id_type_table (id_idtypeid, id_type_name, id_type_abbrev, id_type_display_order, created, modified) VALUES ('d13a17a0-33c9-4590-850c-63a07d504993', 'Federal Scrapie', 'Fed', '4', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO id_type_table (id_idtypeid, id_type_name, id_type_abbrev, id_type_display_order, created, modified) VALUES ('50f1c64f-e56e-420e-8150-9347fe51c0c1', 'Electronic', 'EID', '1', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO id_type_table (id_idtypeid, id_type_name, id_type_abbrev, id_type_display_order, created, modified) VALUES ('7255aaf5-b62f-4ff9-a7b3-78cf28e2b0e2', 'Paint', 'Pnt', '6', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO id_type_table (id_idtypeid, id_type_name, id_type_abbrev, id_type_display_order, created, modified) VALUES ('6af3845e-0abc-4afa-bcb4-4eea96f2ecc2', 'Farm', 'Farm', '2', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO id_type_table (id_idtypeid, id_type_name, id_type_abbrev, id_type_display_order, created, modified) VALUES ('1f66a23f-8d3e-4a3c-8df5-6ba185df5a04', 'Tattoo', 'Tat', '9', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO id_type_table (id_idtypeid, id_type_name, id_type_abbrev, id_type_display_order, created, modified) VALUES ('e63c8c31-d186-4220-9756-9630a95773bc', 'Split', 'Sp', '8', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO id_type_table (id_idtypeid, id_type_name, id_type_abbrev, id_type_display_order, created, modified) VALUES ('175ebcc9-b142-438d-8e2c-474b0945ea8d', 'Notch', 'Nch', '7', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO id_type_table (id_idtypeid, id_type_name, id_type_abbrev, id_type_display_order, created, modified) VALUES ('1e57ea5b-b388-4b64-8d75-2ed87be998bd', 'Name', 'Name', '5', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO id_type_table (id_idtypeid, id_type_name, id_type_abbrev, id_type_display_order, created, modified) VALUES ('e3c57ebe-6310-448f-9327-8eb0412bf0cc', 'Freeze Brand', 'Fz', '10', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO id_type_table (id_idtypeid, id_type_name, id_type_abbrev, id_type_display_order, created, modified) VALUES ('59bef26c-ee6b-4dfa-9068-7fd45588fb75', 'Trich', 'Tr', '3', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO id_type_table (id_idtypeid, id_type_name, id_type_abbrev, id_type_display_order, created, modified) VALUES ('98cc5d2e-b8cc-4b6f-a051-fb5078ee9ce5', 'NUES', 'NUES', '11', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO id_type_table (id_idtypeid, id_type_name, id_type_abbrev, id_type_display_order, created, modified) VALUES ('cd6e881f-b6e9-4339-816d-a8ed1a3be1c9', 'Sale Order', 'Sale', '12', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO id_type_table (id_idtypeid, id_type_name, id_type_abbrev, id_type_display_order, created, modified) VALUES ('d0c59f03-78ee-4c11-9cb2-232406d1ecaf', 'Bangs', 'Bangs', '13', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO id_type_table (id_idtypeid, id_type_name, id_type_abbrev, id_type_display_order, created, modified) VALUES ('d8519b7a-be8d-4151-b0eb-6740ff015089', 'Unknown', 'Unk', '14', '2023-07-05 14:14:55', '2023-07-05 14:14:55');
INSERT INTO id_type_table (id_idtypeid, id_type_name, id_type_abbrev, id_type_display_order, created, modified) VALUES ('9e5a4712-224b-4cff-ae07-c6b8d6ef7b3f', 'Carcass Lot', 'Carcass', '15', '2023-07-05 14:14:55', '2023-07-05 14:14:55');
INSERT INTO id_type_table (id_idtypeid, id_type_name, id_type_abbrev, id_type_display_order, created, modified) VALUES ('3d2795d9-d0bf-46e6-8cef-3ff23bd0a7e1', 'Canadian Federal', 'Can Fed', '16', '2023-10-14 13:18:00', '2023-10-14 13:18:00');

INSERT INTO inbreeding_calculation_type_table (id_inbreedingcalculationtypeid, inbreeding_calculation_type, inbreeding_calculation_type_display_order, created, modified) VALUES ('7aeedae6-f152-4242-9349-a63734895361', '8 Generation Path', '1', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO inbreeding_calculation_type_table (id_inbreedingcalculationtypeid, inbreeding_calculation_type, inbreeding_calculation_type_display_order, created, modified) VALUES ('42e4986c-9975-4344-93af-6c81ba096aa8', '8 Generation Wright', '2', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO inbreeding_calculation_type_table (id_inbreedingcalculationtypeid, inbreeding_calculation_type, inbreeding_calculation_type_display_order, created, modified) VALUES ('70fc1d3f-0401-4377-818b-1bdae1a61f99', 'Full Path', '3', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO inbreeding_calculation_type_table (id_inbreedingcalculationtypeid, inbreeding_calculation_type, inbreeding_calculation_type_display_order, created, modified) VALUES ('654c4b17-d3d1-4adf-a776-9ea5cb096e7b', 'Genomic Inbreeding', '4', '2024-02-18 14:37:57', '2024-02-18 14:37:57');

INSERT INTO phone_type_table (id_phonetypeid, phone_type, phone_type_display_order, created, modified) VALUES ('691ecec8-75dc-426a-af38-8666efe22409', 'Primary', '1', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO phone_type_table (id_phonetypeid, phone_type, phone_type_display_order, created, modified) VALUES ('449b7c89-452c-4561-9b5c-2ce1604e9530', 'Work', '2', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO phone_type_table (id_phonetypeid, phone_type, phone_type_display_order, created, modified) VALUES ('fbf00605-71cd-415f-8a20-0a8247fb718f', 'Home', '3', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO phone_type_table (id_phonetypeid, phone_type, phone_type_display_order, created, modified) VALUES ('34c7d72a-993c-4147-bbe0-36235d925442', 'Mobile', '4', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO phone_type_table (id_phonetypeid, phone_type, phone_type_display_order, created, modified) VALUES ('9dd9b963-ca07-40d7-b942-c82d4b18ae05', 'Home Fax', '5', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO phone_type_table (id_phonetypeid, phone_type, phone_type_display_order, created, modified) VALUES ('46a9bd26-3015-4bae-8d01-3c3640238c43', 'Work Fax', '6', '2024-02-18 14:37:57', '2024-02-18 14:37:57');

INSERT INTO predefined_notes_table (id_predefinednotesid, predefined_note_text, id_contactid, id_companyid, predefined_note_display_order, created, modified) VALUES ('30d1290f-f7f9-4fa0-99b9-e2f9378b77d7', 'Behavior Good', '', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', '5', '2023-02-24 10:48:04', '2023-02-24 10:48:04');
INSERT INTO predefined_notes_table (id_predefinednotesid, predefined_note_text, id_contactid, id_companyid, predefined_note_display_order, created, modified) VALUES ('375e8362-b53b-4ddb-92dd-5a071cb4c647', 'Behavior Bad', '', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', '4', '2023-02-24 10:48:04', '2023-02-24 10:48:04');
INSERT INTO predefined_notes_table (id_predefinednotesid, predefined_note_text, id_contactid, id_companyid, predefined_note_display_order, created, modified) VALUES ('c121adae-2e80-4d77-81cb-0c41be09be8f', 'Horn Saw Right', '', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', '36', '2023-02-24 10:48:04', '2023-02-24 10:48:04');
INSERT INTO predefined_notes_table (id_predefinednotesid, predefined_note_text, id_contactid, id_companyid, predefined_note_display_order, created, modified) VALUES ('ec49680e-b3f1-432e-93ef-3206e44c3a61', 'Horn Saw Left', '', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', '35', '2023-02-24 10:48:04', '2023-02-24 10:48:04');
INSERT INTO predefined_notes_table (id_predefinednotesid, predefined_note_text, id_contactid, id_companyid, predefined_note_display_order, created, modified) VALUES ('982b1a17-394d-4db0-b2d0-2b9b78fec148', 'Horn Bad Right', '', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', '33', '2023-02-24 10:48:04', '2023-02-24 10:48:04');
INSERT INTO predefined_notes_table (id_predefinednotesid, predefined_note_text, id_contactid, id_companyid, predefined_note_display_order, created, modified) VALUES ('2d843148-bb71-494f-8845-5bbe91112848', 'Horn Bad Left', '', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', '32', '2023-02-24 10:48:04', '2023-02-24 10:48:04');
INSERT INTO predefined_notes_table (id_predefinednotesid, predefined_note_text, id_contactid, id_companyid, predefined_note_display_order, created, modified) VALUES ('8d0b96bc-fe8e-41db-b94b-76f54f2b5bc3', 'Horn Buds', '', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', '34', '2023-02-24 10:48:04', '2023-02-24 10:48:04');
INSERT INTO predefined_notes_table (id_predefinednotesid, predefined_note_text, id_contactid, id_companyid, predefined_note_display_order, created, modified) VALUES ('d09cdc60-ec42-4aa8-8e9a-31e1e717ebfe', 'Trim Hooves', '', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', '52', '2023-02-24 10:48:04', '2023-02-24 10:48:04');
INSERT INTO predefined_notes_table (id_predefinednotesid, predefined_note_text, id_contactid, id_companyid, predefined_note_display_order, created, modified) VALUES ('d99a7bef-ba7d-4b36-bdb6-149766d62b6e', 'Shorn', '', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', '51', '2023-02-24 10:48:04', '2023-02-24 10:48:04');
INSERT INTO predefined_notes_table (id_predefinednotesid, predefined_note_text, id_contactid, id_companyid, predefined_note_display_order, created, modified) VALUES ('b6d6f521-c15c-443e-a62e-84ec8eea4b54', 'Horns Good', '', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', '38', '2023-02-24 10:48:04', '2023-02-24 10:48:04');
INSERT INTO predefined_notes_table (id_predefinednotesid, predefined_note_text, id_contactid, id_companyid, predefined_note_display_order, created, modified) VALUES ('0fd32af5-31f7-4858-b557-8dac871026de', 'Horns Bad', '', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', '37', '2023-02-24 10:48:04', '2023-02-24 10:48:04');
INSERT INTO predefined_notes_table (id_predefinednotesid, predefined_note_text, id_contactid, id_companyid, predefined_note_display_order, created, modified) VALUES ('c6369416-cf40-4bdc-9a1e-604ff40c5f1c', 'Shod', '', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', '152', '2024-09-22 09:32:02', '2024-09-22 09:32:02');
INSERT INTO predefined_notes_table (id_predefinednotesid, predefined_note_text, id_contactid, id_companyid, predefined_note_display_order, created, modified) VALUES ('b594b66f-8694-424d-8292-e13f7074f29b', 'Trim Left Front Hoof', '', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', '153', '2024-09-22 09:32:02', '2024-09-22 09:32:02');
INSERT INTO predefined_notes_table (id_predefinednotesid, predefined_note_text, id_contactid, id_companyid, predefined_note_display_order, created, modified) VALUES ('cc556913-6be8-4667-92d4-4ca45ff5e27b', 'Trim Right Front Hoof', '', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', '154', '2024-09-22 09:32:02', '2024-09-22 09:32:02');
INSERT INTO predefined_notes_table (id_predefinednotesid, predefined_note_text, id_contactid, id_companyid, predefined_note_display_order, created, modified) VALUES ('ddf459a2-0537-49e8-9745-8548b83a9da7', 'Trim Left Hind Hoof', '', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', '155', '2024-09-22 09:32:02', '2024-09-22 09:32:02');
INSERT INTO predefined_notes_table (id_predefinednotesid, predefined_note_text, id_contactid, id_companyid, predefined_note_display_order, created, modified) VALUES ('bfb7ebd1-321d-4bdb-a66f-5814b94180aa', 'Trim Right Hind Hoof', '', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', '156', '2024-09-22 09:32:02', '2024-09-22 09:32:02');
INSERT INTO predefined_notes_table (id_predefinednotesid, predefined_note_text, id_contactid, id_companyid, predefined_note_display_order, created, modified) VALUES ('a0783def-fa45-47a9-bf6b-845d646aae06', 'Weaned', '', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', '157', '2024-09-30 21:22:48', '2024-09-30 21:22:48');
INSERT INTO predefined_notes_table (id_predefinednotesid, predefined_note_text, id_contactid, id_companyid, predefined_note_display_order, created, modified) VALUES ('1d8e1cea-6551-4c56-b5ee-ce856816807a', 'Foot Scald all hooves', '', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', '158', '2024-10-30 12:16:29', '2024-10-30 12:16:29');
INSERT INTO predefined_notes_table (id_predefinednotesid, predefined_note_text, id_contactid, id_companyid, predefined_note_display_order, created, modified) VALUES ('3f33be5c-2878-4f33-a150-170802096e24', 'Foot Scald  Left Front Hoof', '', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', '159', '2024-10-30 12:16:29', '2024-10-30 12:16:29');
INSERT INTO predefined_notes_table (id_predefinednotesid, predefined_note_text, id_contactid, id_companyid, predefined_note_display_order, created, modified) VALUES ('29b7fef9-4488-4963-8540-cb8f379795d6', 'Foot Scald  Right Front Hoof', '', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', '160', '2024-10-30 12:16:29', '2024-10-30 12:16:29');
INSERT INTO predefined_notes_table (id_predefinednotesid, predefined_note_text, id_contactid, id_companyid, predefined_note_display_order, created, modified) VALUES ('84c3c550-c7a1-4e42-b4ea-d7ddd4e0e035', 'Foot Scald  Left Hind Hoof', '', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', '161', '2024-10-30 12:16:29', '2024-10-30 12:16:29');
INSERT INTO predefined_notes_table (id_predefinednotesid, predefined_note_text, id_contactid, id_companyid, predefined_note_display_order, created, modified) VALUES ('87af910a-2d1e-4318-b5fe-b18d7c3ac053', 'Foot Scald Right Hind Hoof', '', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', '162', '2024-10-30 12:16:29', '2024-10-30 12:16:29');
INSERT INTO predefined_notes_table (id_predefinednotesid, predefined_note_text, id_contactid, id_companyid, predefined_note_display_order, created, modified) VALUES ('d6909e5e-3194-4736-8833-6ea66f700ded', 'Foot Rot all hooves', '', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', '163', '2024-10-30 12:16:29', '2024-10-30 12:16:29');
INSERT INTO predefined_notes_table (id_predefinednotesid, predefined_note_text, id_contactid, id_companyid, predefined_note_display_order, created, modified) VALUES ('1ee1b5b4-f433-49cb-a69c-59524e7f0206', 'Foot Rot Left Front Hoof', '', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', '164', '2024-10-30 12:16:29', '2024-10-30 12:16:29');
INSERT INTO predefined_notes_table (id_predefinednotesid, predefined_note_text, id_contactid, id_companyid, predefined_note_display_order, created, modified) VALUES ('4f695fb4-3de7-4903-b544-92a90a249534', 'Foot Rot Right Front Hoof', '', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', '165', '2024-10-30 12:16:29', '2024-10-30 12:16:29');
INSERT INTO predefined_notes_table (id_predefinednotesid, predefined_note_text, id_contactid, id_companyid, predefined_note_display_order, created, modified) VALUES ('884e8b70-1f67-4123-a191-1476eb61b7c5', 'Foot Rot Left Hind Hoof', '', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', '166', '2024-10-30 12:16:29', '2024-10-30 12:16:29');
INSERT INTO predefined_notes_table (id_predefinednotesid, predefined_note_text, id_contactid, id_companyid, predefined_note_display_order, created, modified) VALUES ('7a4212fa-34b4-40df-b083-21e21a578c12', 'Foot Rot Right Hind Hoof', '', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', '167', '2024-10-30 12:16:29', '2024-10-30 12:16:29');

INSERT INTO premise_jurisdiction_table (id_premisejurisdictionid, premise_jurisdiction, premise_jurisdiction_display_order, created, modified) VALUES ('7982a3e1-cbd1-46ac-a74c-1c5d0a08e918', 'State', '1', '2023-03-10 17:32:47', '2023-03-10 17:32:47');
INSERT INTO premise_jurisdiction_table (id_premisejurisdictionid, premise_jurisdiction, premise_jurisdiction_display_order, created, modified) VALUES ('c351ae2d-a6e8-4829-9e0e-9ffe913fb25f', 'US Federal', '2', '2023-03-10 17:32:47', '2023-03-10 17:32:47');
INSERT INTO premise_jurisdiction_table (id_premisejurisdictionid, premise_jurisdiction, premise_jurisdiction_display_order, created, modified) VALUES ('b7e32f97-8e2c-4962-acc2-a4ba156bca5f', 'Canada Federal', '3', '2023-12-11 08:52:31', '2023-12-11 08:52:31');

INSERT INTO premise_table (id_premiseid, id_premisetypeid, id_premisejurisdictionid, premise_number, premise_lat_long_id_unitsid, premise_latitude, premise_longitude, premise_address1, premise_address2, premise_city, premise_id_stateid, premise_postcode, premise_id_countyid, premise_id_countryid, created, modified) VALUES ('5212bfa2-2a75-47c7-9a04-975dc5d0cec2', '28e2b327-5ced-4f39-bc60-90450bc719c6', 'c351ae2d-a6e8-4829-9e0e-9ffe913fb25f', '00BTHWG', '26', '38.89631', '-107.5762', '16870 Garvin Mesa Rd.', '', 'Paonia', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '81428', 'd27cd52c-d066-4338-86d1-3252b6a2c132', 'b41f2392-2517-459d-b074-464d6915fafa', '2023-02-28 10:48:22', '2023-02-28 10:48:22');
INSERT INTO premise_table (id_premiseid, id_premisetypeid, id_premisejurisdictionid, premise_number, premise_lat_long_id_unitsid, premise_latitude, premise_longitude, premise_address1, premise_address2, premise_city, premise_id_stateid, premise_postcode, premise_id_countyid, premise_id_countryid, created, modified) VALUES ('ea386787-b020-4b62-bb82-d5606d953834', '25ddcb3e-10a5-4afc-b4a0-4d1fafe8a7f2', '', '', '', '', '', '001-A East Harmony Rd', 'Number 522', 'Ft. Collins', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '80525', '82a984fa-855d-4864-a77e-3c87449d5653', 'b41f2392-2517-459d-b074-464d6915fafa', '2023-02-24 22:00:04', '2023-02-24 22:00:04');
INSERT INTO premise_table (id_premiseid, id_premisetypeid, id_premisejurisdictionid, premise_number, premise_lat_long_id_unitsid, premise_latitude, premise_longitude, premise_address1, premise_address2, premise_city, premise_id_stateid, premise_postcode, premise_id_countyid, premise_id_countryid, created, modified) VALUES ('06a2f695-5c34-41d3-b20c-49386749119b', '28e2b327-5ced-4f39-bc60-90450bc719c6', '', '', '', '', '', '2450 Gilette Drive', '', 'Fort Collins', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '80526', '', 'b41f2392-2517-459d-b074-464d6915fafa', '2024-02-20 10:53:12', '2024-02-20 10:53:12');
INSERT INTO premise_table (id_premiseid, id_premisetypeid, id_premisejurisdictionid, premise_number, premise_lat_long_id_unitsid, premise_latitude, premise_longitude, premise_address1, premise_address2, premise_city, premise_id_stateid, premise_postcode, premise_id_countyid, premise_id_countryid, created, modified) VALUES ('1784dc32-b1c7-47a4-a3cf-15f41bd5cb13', '28e2b327-5ced-4f39-bc60-90450bc719c6', '', '', '', '', '', '27847 Road 21', '', 'Rocky Ford', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '81067', '', 'b41f2392-2517-459d-b074-464d6915fafa', '2024-02-20 10:53:12', '2024-02-20 10:53:12');
INSERT INTO premise_table (id_premiseid, id_premisetypeid, id_premisejurisdictionid, premise_number, premise_lat_long_id_unitsid, premise_latitude, premise_longitude, premise_address1, premise_address2, premise_city, premise_id_stateid, premise_postcode, premise_id_countyid, premise_id_countryid, created, modified) VALUES ('2e2c2107-87ca-4287-9c97-a38a53eb7a78', '28e2b327-5ced-4f39-bc60-90450bc719c6', '', '', '', '', '', '3164 B 1/2 Road', '', 'Grand Junction', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '81503', '', 'b41f2392-2517-459d-b074-464d6915fafa', '2024-02-20 10:53:12', '2024-02-20 10:53:12');
INSERT INTO premise_table (id_premiseid, id_premisetypeid, id_premisejurisdictionid, premise_number, premise_lat_long_id_unitsid, premise_latitude, premise_longitude, premise_address1, premise_address2, premise_city, premise_id_stateid, premise_postcode, premise_id_countyid, premise_id_countryid, created, modified) VALUES ('e50d7be2-79af-41ea-b88a-17ced6a87087', '28e2b327-5ced-4f39-bc60-90450bc719c6', '', '', '', '', '', '1175 58th Ave.', 'Suite 100', 'Greeley', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '80634', '', 'b41f2392-2517-459d-b074-464d6915fafa', '2024-02-20 10:53:12', '2024-02-20 10:53:12');
INSERT INTO premise_table (id_premiseid, id_premisetypeid, id_premisejurisdictionid, premise_number, premise_lat_long_id_unitsid, premise_latitude, premise_longitude, premise_address1, premise_address2, premise_city, premise_id_stateid, premise_postcode, premise_id_countyid, premise_id_countryid, created, modified) VALUES ('6cffd0ba-642c-47d0-8d55-2dbc2a2fcc67', '28e2b327-5ced-4f39-bc60-90450bc719c6', '', '', '', '', '', '2530 River Plaza Drive', 'Suite 200', 'Sacramento', '3f432960-e734-4f4e-8fe5-382383233aa2', '95833', '', 'b41f2392-2517-459d-b074-464d6915fafa', '2024-02-20 10:53:12', '2024-02-20 10:53:12');
INSERT INTO premise_table (id_premiseid, id_premisetypeid, id_premisejurisdictionid, premise_number, premise_lat_long_id_unitsid, premise_latitude, premise_longitude, premise_address1, premise_address2, premise_city, premise_id_stateid, premise_postcode, premise_id_countyid, premise_id_countryid, created, modified) VALUES ('7f69ed4d-dd08-42db-b9e2-5bfd904ac4ab', '28e2b327-5ced-4f39-bc60-90450bc719c6', '', '', '', '', '', '300 S. Technology Ct.', '', 'Broomfield', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '80021', '', 'b41f2392-2517-459d-b074-464d6915fafa', '2024-02-20 10:53:12', '2024-02-20 10:53:12');
INSERT INTO premise_table (id_premiseid, id_premisetypeid, id_premisejurisdictionid, premise_number, premise_lat_long_id_unitsid, premise_latitude, premise_longitude, premise_address1, premise_address2, premise_city, premise_id_stateid, premise_postcode, premise_id_countyid, premise_id_countryid, created, modified) VALUES ('f85f9438-02c5-4845-9c7a-37f2d53c0e75', '28e2b327-5ced-4f39-bc60-90450bc719c6', '', '', '', '', '', 'Attn: Sample Processing Department', '1920 Dayton Ave.', 'Ames', '6e42c9cc-3757-4c02-99f2-8ad8b630602c', '50010', '', 'b41f2392-2517-459d-b074-464d6915fafa', '2024-07-22 07:51:18', '2024-07-22 07:51:18');
INSERT INTO premise_table (id_premiseid, id_premisetypeid, id_premisejurisdictionid, premise_number, premise_lat_long_id_unitsid, premise_latitude, premise_longitude, premise_address1, premise_address2, premise_city, premise_id_stateid, premise_postcode, premise_id_countyid, premise_id_countryid, created, modified) VALUES ('80a5f0ac-de36-4eae-8b6c-a5bbb3cf01c2', '28e2b327-5ced-4f39-bc60-90450bc719c6', '', '', '', '', '', '1800 Christensen Drive', '', 'Ames', '6e42c9cc-3757-4c02-99f2-8ad8b630602c', '50011', '', 'b41f2392-2517-459d-b074-464d6915fafa', '2024-07-22 07:51:18', '2024-07-22 07:51:18');
INSERT INTO premise_table (id_premiseid, id_premisetypeid, id_premisejurisdictionid, premise_number, premise_lat_long_id_unitsid, premise_latitude, premise_longitude, premise_address1, premise_address2, premise_city, premise_id_stateid, premise_postcode, premise_id_countyid, premise_id_countryid, created, modified) VALUES ('1687e6c7-83bd-4465-bf1b-79019f709807', '28e2b327-5ced-4f39-bc60-90450bc719c6', '', '', '', '', '', '1909 Skip Bertman Drive', 'Pathological Sciences Department', 'Baton Rouge', 'c67b8ae1-3482-4100-bd25-93f0364d23b2', '70803', '', 'b41f2392-2517-459d-b074-464d6915fafa', '2024-07-22 07:51:18', '2024-07-22 07:51:18');
INSERT INTO premise_table (id_premiseid, id_premisetypeid, id_premisejurisdictionid, premise_number, premise_lat_long_id_unitsid, premise_latitude, premise_longitude, premise_address1, premise_address2, premise_city, premise_id_stateid, premise_postcode, premise_id_countyid, premise_id_countryid, created, modified) VALUES ('f55e0fc8-26af-45db-8078-92d0256e846c', '28e2b327-5ced-4f39-bc60-90450bc719c6', '', '', '', '', '', 'C/O David Scales', '"474 S. Shaw Lane', 'Rm. 1290', '', '', '', '', '', '');
INSERT INTO premise_table (id_premiseid, id_premisetypeid, id_premisejurisdictionid, premise_number, premise_lat_long_id_unitsid, premise_latitude, premise_longitude, premise_address1, premise_address2, premise_city, premise_id_stateid, premise_postcode, premise_id_countyid, premise_id_countryid, created, modified) VALUES ('Anthony Hall"', 'East Lansing', '4035f757-84cf-4d4e-8ad6-f77741808780', '48824', '', 'b41f2392-2517-459d-b074-464d6915fafa', '2024-09-30 14:08:10', '2024-09-30 14:08:10', '', '', '', '', '', '', '', '');
INSERT INTO premise_table (id_premiseid, id_premisetypeid, id_premisejurisdictionid, premise_number, premise_lat_long_id_unitsid, premise_latitude, premise_longitude, premise_address1, premise_address2, premise_city, premise_id_stateid, premise_postcode, premise_id_countyid, premise_id_countryid, created, modified) VALUES ('a03d6eb9-8dc0-4de6-81ea-f12593d1f1a0', '25ddcb3e-10a5-4afc-b4a0-4d1fafe8a7f2', '', '', '', '', '', '1766 Littlewick Dr', '', 'Windsor', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '80550', '89c517ef-f0b8-44e4-bde5-50d66be90b1b', 'b41f2392-2517-459d-b074-464d6915fafa', '2024-12-15 08:25:24', '2024-12-15 08:25:24');
INSERT INTO premise_table (id_premiseid, id_premisetypeid, id_premisejurisdictionid, premise_number, premise_lat_long_id_unitsid, premise_latitude, premise_longitude, premise_address1, premise_address2, premise_city, premise_id_stateid, premise_postcode, premise_id_countyid, premise_id_countryid, created, modified) VALUES ('eb932824-53a9-4d07-b24d-3900b66cde70', '25ddcb3e-10a5-4afc-b4a0-4d1fafe8a7f2', '', '', '', '', '', 'PO Box 534', '', 'Paonia', 'c06bee74-8e98-48f0-9a29-83fd1a76e2fd', '81428', 'd27cd52c-d066-4338-86d1-3252b6a2c132', 'b41f2392-2517-459d-b074-464d6915fafa', '2024-12-15 08:25:24', '2024-12-15 08:25:24');
INSERT INTO premise_table (id_premiseid, id_premisetypeid, id_premisejurisdictionid, premise_number, premise_lat_long_id_unitsid, premise_latitude, premise_longitude, premise_address1, premise_address2, premise_city, premise_id_stateid, premise_postcode, premise_id_countyid, premise_id_countryid, created, modified) VALUES ('8f6adf49-cf66-4cb5-affd-135c4dd67189', '28e2b327-5ced-4f39-bc60-90450bc719c6', '', '', '', '', '', '551 Gem Lane', '', 'Ramona', '3f432960-e734-4f4e-8fe5-382383233aa2', '92065', '', 'b41f2392-2517-459d-b074-464d6915fafa', '2023-02-24 22:00:04', '2023-02-24 22:00:04');
INSERT INTO premise_table (id_premiseid, id_premisetypeid, id_premisejurisdictionid, premise_number, premise_lat_long_id_unitsid, premise_latitude, premise_longitude, premise_address1, premise_address2, premise_city, premise_id_stateid, premise_postcode, premise_id_countyid, premise_id_countryid, created, modified) VALUES ('4a04fcfe-889f-4cd9-8abe-bdd59807ad07', '28e2b327-5ced-4f39-bc60-90450bc719c6', '', '', '', '', '', 'Unknown', '', 'Unknown', '0', 'Unknown', '', '0', '2023-02-24 22:00:04', '2023-02-24 22:00:04');

INSERT INTO premise_type_table (id_premisetypeid, premise_type, premise_display_order, created, modified) VALUES ('7f58eb72-40bc-4dde-a929-611944eb291d', 'Physical', '1', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO premise_type_table (id_premisetypeid, premise_type, premise_display_order, created, modified) VALUES ('25ddcb3e-10a5-4afc-b4a0-4d1fafe8a7f2', 'Mailing', '2', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO premise_type_table (id_premisetypeid, premise_type, premise_display_order, created, modified) VALUES ('28e2b327-5ced-4f39-bc60-90450bc719c6', 'Both', '3', '2023-09-17 10:26:51', '2023-09-17 10:26:51');

INSERT INTO saved_evaluations_table (id_savedevaluationsid, evaluation_name, saved_evaluation_id_contactid, saved_evaluation_id_companyid, trait_name01, trait_name02, trait_name03, trait_name04, trait_name05, trait_name06, trait_name07, trait_name08, trait_name09, trait_name10, trait_name11, trait_name12, trait_name13, trait_name14, trait_name15, trait_units11, trait_units12, trait_units13, trait_units14, trait_units15, trait_name16, trait_name17, trait_name18, trait_name19, trait_name20, trait_name01_deferred, trait_name02_deferred, trait_name03_deferred, trait_name04_deferred, trait_name05_deferred, trait_name06_deferred, trait_name07_deferred, trait_name08_deferred, trait_name09_deferred, trait_name10_deferred, trait_name11_deferred, trait_name12_deferred, trait_name13_deferred, trait_name14_deferred, trait_name15_deferred, trait_name16_deferred, trait_name17_deferred, trait_name18_deferred, trait_name19_deferred, trait_name20_deferred, trait_name01_optional, trait_name02_optional, trait_name03_optional, trait_name04_optional, trait_name05_optional, trait_name06_optional, trait_name07_optional, trait_name08_optional, trait_name09_optional, trait_name10_optional, trait_name11_optional, trait_name12_optional, trait_name13_optional, trait_name14_optional, trait_name15_optional, trait_name16_optional, trait_name17_optional, trait_name18_optional, trait_name19_optional, trait_name20_optional, add_alert_summary, created, modified, is_system_only) VALUES ('f5efab5f-d4e1-48dc-b122-5e2ef7fc36f9', 'Simple Lambing', '', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', 'bd0925b6-bf1d-4ac8-a275-7ba6da122d41', '923ee982-d1b4-4968-a9f0-9aed7126abc2', '968eae00-3c84-43bd-ab91-ce19246c2f79', '601f910c-33fa-4894-87ae-9eff9f7d4b9e', '5f6f1a22-756c-4b12-8be3-4e2fd7d17fb5', '8644a896-c70c-463e-a3bd-12e7ae0e0a38', '2b5e739c-06c8-4e24-915f-ba2484ffaa8e', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '1', '1', '1', '1', '1', '1', '1', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '2024-03-09 14:01:27', '2024-03-09 14:01:27', '1');
INSERT INTO saved_evaluations_table (id_savedevaluationsid, evaluation_name, saved_evaluation_id_contactid, saved_evaluation_id_companyid, trait_name01, trait_name02, trait_name03, trait_name04, trait_name05, trait_name06, trait_name07, trait_name08, trait_name09, trait_name10, trait_name11, trait_name12, trait_name13, trait_name14, trait_name15, trait_units11, trait_units12, trait_units13, trait_units14, trait_units15, trait_name16, trait_name17, trait_name18, trait_name19, trait_name20, trait_name01_deferred, trait_name02_deferred, trait_name03_deferred, trait_name04_deferred, trait_name05_deferred, trait_name06_deferred, trait_name07_deferred, trait_name08_deferred, trait_name09_deferred, trait_name10_deferred, trait_name11_deferred, trait_name12_deferred, trait_name13_deferred, trait_name14_deferred, trait_name15_deferred, trait_name16_deferred, trait_name17_deferred, trait_name18_deferred, trait_name19_deferred, trait_name20_deferred, trait_name01_optional, trait_name02_optional, trait_name03_optional, trait_name04_optional, trait_name05_optional, trait_name06_optional, trait_name07_optional, trait_name08_optional, trait_name09_optional, trait_name10_optional, trait_name11_optional, trait_name12_optional, trait_name13_optional, trait_name14_optional, trait_name15_optional, trait_name16_optional, trait_name17_optional, trait_name18_optional, trait_name19_optional, trait_name20_optional, add_alert_summary, created, modified, is_system_only) VALUES ('01040d27-4019-4e30-8149-dc22c070980e', 'Simple Sort', '', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'a11275e7-0eeb-4e9f-b7dd-2adbb361ccfb', '', '', '', '', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '1', '2024-03-09 14:01:27', '2024-03-09 14:01:27', '1');
INSERT INTO saved_evaluations_table (id_savedevaluationsid, evaluation_name, saved_evaluation_id_contactid, saved_evaluation_id_companyid, trait_name01, trait_name02, trait_name03, trait_name04, trait_name05, trait_name06, trait_name07, trait_name08, trait_name09, trait_name10, trait_name11, trait_name12, trait_name13, trait_name14, trait_name15, trait_units11, trait_units12, trait_units13, trait_units14, trait_units15, trait_name16, trait_name17, trait_name18, trait_name19, trait_name20, trait_name01_deferred, trait_name02_deferred, trait_name03_deferred, trait_name04_deferred, trait_name05_deferred, trait_name06_deferred, trait_name07_deferred, trait_name08_deferred, trait_name09_deferred, trait_name10_deferred, trait_name11_deferred, trait_name12_deferred, trait_name13_deferred, trait_name14_deferred, trait_name15_deferred, trait_name16_deferred, trait_name17_deferred, trait_name18_deferred, trait_name19_deferred, trait_name20_deferred, trait_name01_optional, trait_name02_optional, trait_name03_optional, trait_name04_optional, trait_name05_optional, trait_name06_optional, trait_name07_optional, trait_name08_optional, trait_name09_optional, trait_name10_optional, trait_name11_optional, trait_name12_optional, trait_name13_optional, trait_name14_optional, trait_name15_optional, trait_name16_optional, trait_name17_optional, trait_name18_optional, trait_name19_optional, trait_name20_optional, add_alert_summary, created, modified, is_system_only) VALUES ('b1f535e0-ab49-4497-8784-7fefc9c2a0a6', 'Male Breeding Soundness', '', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', '', '', '', '', '', '', '', '', '', '', 'be459431-f1b7-4c99-a044-d3baff3e3c46', 'fa366b50-1980-409b-9934-f92bc1ffdead', '4e462d47-c7a3-427c-a424-f9271918ac16', '44d307ab-5c32-44c7-bb06-e65c11269716', '', '9f2b567e-7458-467f-b90c-8494bdfc9d11', '02cb78b3-9bff-41df-a579-ae744f339389', '6a17ca51-1d0c-4961-a68b-1e49298d0655', 'fe4678ef-c2a0-470e-950b-b25088867ed6', '', 'd8127b75-6dfe-49c5-9cef-77d79d44e07d', '', '', '', '', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '1', '0', '0', '0', '0', '0', '0', '0', '2024-03-09 14:01:27', '2024-03-09 14:01:27', '1');
INSERT INTO saved_evaluations_table (id_savedevaluationsid, evaluation_name, saved_evaluation_id_contactid, saved_evaluation_id_companyid, trait_name01, trait_name02, trait_name03, trait_name04, trait_name05, trait_name06, trait_name07, trait_name08, trait_name09, trait_name10, trait_name11, trait_name12, trait_name13, trait_name14, trait_name15, trait_units11, trait_units12, trait_units13, trait_units14, trait_units15, trait_name16, trait_name17, trait_name18, trait_name19, trait_name20, trait_name01_deferred, trait_name02_deferred, trait_name03_deferred, trait_name04_deferred, trait_name05_deferred, trait_name06_deferred, trait_name07_deferred, trait_name08_deferred, trait_name09_deferred, trait_name10_deferred, trait_name11_deferred, trait_name12_deferred, trait_name13_deferred, trait_name14_deferred, trait_name15_deferred, trait_name16_deferred, trait_name17_deferred, trait_name18_deferred, trait_name19_deferred, trait_name20_deferred, trait_name01_optional, trait_name02_optional, trait_name03_optional, trait_name04_optional, trait_name05_optional, trait_name06_optional, trait_name07_optional, trait_name08_optional, trait_name09_optional, trait_name10_optional, trait_name11_optional, trait_name12_optional, trait_name13_optional, trait_name14_optional, trait_name15_optional, trait_name16_optional, trait_name17_optional, trait_name18_optional, trait_name19_optional, trait_name20_optional, add_alert_summary, created, modified, is_system_only) VALUES ('e709cb74-f72f-45ff-9dcb-7abaf2bd66b3', 'Optimal Livestock Ram Test', '', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', '', '', '', '', '', '', '', '', '', '', 'be459431-f1b7-4c99-a044-d3baff3e3c46', 'fa366b50-1980-409b-9934-f92bc1ffdead', '4e462d47-c7a3-427c-a424-f9271918ac16', 'b5865a35-f213-4b8a-9077-5472cd8a25b3', '', '9f2b567e-7458-467f-b90c-8494bdfc9d11', '02cb78b3-9bff-41df-a579-ae744f339389', '6a17ca51-1d0c-4961-a68b-1e49298d0655', '38907ea4-e6a5-4e64-bf6d-6fcb0dc028d1', '', '2d79d6c3-a096-40db-ae4a-2dfa18d05482', '0c96e6f7-eb2e-406f-b639-d7d505f7ee3a', '', '', '', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '1', '1', '0', '0', '1', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '1', '2024-03-09 14:01:27', '2024-03-09 14:01:27', '1');
INSERT INTO saved_evaluations_table (id_savedevaluationsid, evaluation_name, saved_evaluation_id_contactid, saved_evaluation_id_companyid, trait_name01, trait_name02, trait_name03, trait_name04, trait_name05, trait_name06, trait_name07, trait_name08, trait_name09, trait_name10, trait_name11, trait_name12, trait_name13, trait_name14, trait_name15, trait_units11, trait_units12, trait_units13, trait_units14, trait_units15, trait_name16, trait_name17, trait_name18, trait_name19, trait_name20, trait_name01_deferred, trait_name02_deferred, trait_name03_deferred, trait_name04_deferred, trait_name05_deferred, trait_name06_deferred, trait_name07_deferred, trait_name08_deferred, trait_name09_deferred, trait_name10_deferred, trait_name11_deferred, trait_name12_deferred, trait_name13_deferred, trait_name14_deferred, trait_name15_deferred, trait_name16_deferred, trait_name17_deferred, trait_name18_deferred, trait_name19_deferred, trait_name20_deferred, trait_name01_optional, trait_name02_optional, trait_name03_optional, trait_name04_optional, trait_name05_optional, trait_name06_optional, trait_name07_optional, trait_name08_optional, trait_name09_optional, trait_name10_optional, trait_name11_optional, trait_name12_optional, trait_name13_optional, trait_name14_optional, trait_name15_optional, trait_name16_optional, trait_name17_optional, trait_name18_optional, trait_name19_optional, trait_name20_optional, add_alert_summary, created, modified, is_system_only) VALUES ('129b3b03-2de2-4200-8480-b5df6f3cc8ff', 'Optimal Livestock Ewe Ultrasound', '', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', '2046720b-c03b-4640-8e57-2eaf31e05b53', '', '', '', '', '', '', '', '', '', '3cf30d5f-8c59-4a44-8b0c-3fb162718532', '81498ee6-d640-4fa3-a0ee-6820708bc4a3', '', '', '', 'ffabfa21-ef36-4144-b5c6-58c8e369b1a7', 'ffabfa21-ef36-4144-b5c6-58c8e369b1a7', '', '', '', '', '', '', '', '', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '1', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '1', '0', '0', '0', '0', '0', '0', '0', '0', '1', '2024-03-09 14:01:27', '2024-03-09 14:01:27', '1');
INSERT INTO saved_evaluations_table (id_savedevaluationsid, evaluation_name, saved_evaluation_id_contactid, saved_evaluation_id_companyid, trait_name01, trait_name02, trait_name03, trait_name04, trait_name05, trait_name06, trait_name07, trait_name08, trait_name09, trait_name10, trait_name11, trait_name12, trait_name13, trait_name14, trait_name15, trait_units11, trait_units12, trait_units13, trait_units14, trait_units15, trait_name16, trait_name17, trait_name18, trait_name19, trait_name20, trait_name01_deferred, trait_name02_deferred, trait_name03_deferred, trait_name04_deferred, trait_name05_deferred, trait_name06_deferred, trait_name07_deferred, trait_name08_deferred, trait_name09_deferred, trait_name10_deferred, trait_name11_deferred, trait_name12_deferred, trait_name13_deferred, trait_name14_deferred, trait_name15_deferred, trait_name16_deferred, trait_name17_deferred, trait_name18_deferred, trait_name19_deferred, trait_name20_deferred, trait_name01_optional, trait_name02_optional, trait_name03_optional, trait_name04_optional, trait_name05_optional, trait_name06_optional, trait_name07_optional, trait_name08_optional, trait_name09_optional, trait_name10_optional, trait_name11_optional, trait_name12_optional, trait_name13_optional, trait_name14_optional, trait_name15_optional, trait_name16_optional, trait_name17_optional, trait_name18_optional, trait_name19_optional, trait_name20_optional, add_alert_summary, created, modified, is_system_only) VALUES ('a42e39e3-c892-4783-b5bc-2665f1cc8d2c', 'Suck Reflex', '', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'c00505e5-9d8b-48d6-b6fd-84cdb3c65127', '', '', '', '', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '2024-03-09 14:01:27', '2024-03-09 14:01:27', '1');
INSERT INTO saved_evaluations_table (id_savedevaluationsid, evaluation_name, saved_evaluation_id_contactid, saved_evaluation_id_companyid, trait_name01, trait_name02, trait_name03, trait_name04, trait_name05, trait_name06, trait_name07, trait_name08, trait_name09, trait_name10, trait_name11, trait_name12, trait_name13, trait_name14, trait_name15, trait_units11, trait_units12, trait_units13, trait_units14, trait_units15, trait_name16, trait_name17, trait_name18, trait_name19, trait_name20, trait_name01_deferred, trait_name02_deferred, trait_name03_deferred, trait_name04_deferred, trait_name05_deferred, trait_name06_deferred, trait_name07_deferred, trait_name08_deferred, trait_name09_deferred, trait_name10_deferred, trait_name11_deferred, trait_name12_deferred, trait_name13_deferred, trait_name14_deferred, trait_name15_deferred, trait_name16_deferred, trait_name17_deferred, trait_name18_deferred, trait_name19_deferred, trait_name20_deferred, trait_name01_optional, trait_name02_optional, trait_name03_optional, trait_name04_optional, trait_name05_optional, trait_name06_optional, trait_name07_optional, trait_name08_optional, trait_name09_optional, trait_name10_optional, trait_name11_optional, trait_name12_optional, trait_name13_optional, trait_name14_optional, trait_name15_optional, trait_name16_optional, trait_name17_optional, trait_name18_optional, trait_name19_optional, trait_name20_optional, add_alert_summary, created, modified, is_system_only) VALUES ('2402f686-9be9-4247-b925-e37c36906007', 'Simple Births', '', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', 'e49cb696-41ec-462e-9bd1-7ed0e1960d79', '391b2b69-4976-426d-ba3b-2911bc5a8f2a', '7065f88c-ee13-4682-8795-c9c14a65b1f4', '8a2a31ee-8b85-4ca5-9ca5-176766e3ee71', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '1', '1', '1', '1', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '2024-03-09 14:01:27', '2024-03-09 14:01:27', '1');

INSERT INTO service_type_table (id_servicetypeid, service_type, service_abbrev, service_type_display_order, created, modified) VALUES ('dadd0840-cf4e-4257-867d-7e8a525edcf5', 'Natural Cover', 'N', '1', '2024-03-09 14:01:27', '2024-03-09 14:01:27');
INSERT INTO service_type_table (id_servicetypeid, service_type, service_abbrev, service_type_display_order, created, modified) VALUES ('aa46e122-cc6e-4468-b177-93cb117d24c6', 'Artificial Insemination Frozen Laproscopic', 'AI Z L', '5', '2024-03-09 14:01:27', '2024-03-09 14:01:27');
INSERT INTO service_type_table (id_servicetypeid, service_type, service_abbrev, service_type_display_order, created, modified) VALUES ('f513a321-120b-4b71-af4c-6f6c818ffe19', 'Artificial Insemination Frozen Vaginal', 'AI Z V', '3', '2024-03-09 14:01:27', '2024-03-09 14:01:27');
INSERT INTO service_type_table (id_servicetypeid, service_type, service_abbrev, service_type_display_order, created, modified) VALUES ('a1d65472-4bc7-4ecc-8182-fe4698c07400', 'Artificial Insemination Fresh Laproscopic', 'AI F L', '4', '2024-03-09 14:01:27', '2024-03-09 14:01:27');
INSERT INTO service_type_table (id_servicetypeid, service_type, service_abbrev, service_type_display_order, created, modified) VALUES ('bf24cffa-3435-4e4e-87bf-518c861aeb0e', 'Artificial Insemination Fresh Vaginal', 'AI F V', '2', '2024-03-09 14:01:27', '2024-03-09 14:01:27');

INSERT INTO sex_table (id_sexid, sex_name, sex_abbrev, sex_standard, sex_abbrev_standard, sex_display_order, id_speciesid, created, modified) VALUES ('23c415a7-b60f-4231-8cfc-c205a79faef3', 'Ram', 'R', 'Male', 'M', '1', '3ca0b500-3f96-4342-8620-bfda6e900222', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sex_table (id_sexid, sex_name, sex_abbrev, sex_standard, sex_abbrev_standard, sex_display_order, id_speciesid, created, modified) VALUES ('ef27e059-b9db-4fe5-8017-8b1e10acf59f', 'Ewe', 'E', 'Female', 'F', '2', '3ca0b500-3f96-4342-8620-bfda6e900222', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sex_table (id_sexid, sex_name, sex_abbrev, sex_standard, sex_abbrev_standard, sex_display_order, id_speciesid, created, modified) VALUES ('3230b749-e2a3-444c-a862-5f701cee5672', 'Wether', 'W', 'Castrate', 'C', '3', '3ca0b500-3f96-4342-8620-bfda6e900222', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sex_table (id_sexid, sex_name, sex_abbrev, sex_standard, sex_abbrev_standard, sex_display_order, id_speciesid, created, modified) VALUES ('7ae73a29-f79f-4bfb-b009-3933c48cebf6', 'Unknown', 'U', 'Unknown', 'U', '4', '3ca0b500-3f96-4342-8620-bfda6e900222', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sex_table (id_sexid, sex_name, sex_abbrev, sex_standard, sex_abbrev_standard, sex_display_order, id_speciesid, created, modified) VALUES ('125d0f5e-05bf-4b91-b5f2-d0bb2ea4b32e', 'Buck', 'B', 'Male', 'M', '1', '3ea774ba-9103-410e-a904-d91a22b38276', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sex_table (id_sexid, sex_name, sex_abbrev, sex_standard, sex_abbrev_standard, sex_display_order, id_speciesid, created, modified) VALUES ('9a725f0a-2979-4063-9602-136a49fec454', 'Doe', 'D', 'Female', 'F', '2', '3ea774ba-9103-410e-a904-d91a22b38276', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sex_table (id_sexid, sex_name, sex_abbrev, sex_standard, sex_abbrev_standard, sex_display_order, id_speciesid, created, modified) VALUES ('9239fbb6-52f0-474e-8d1a-bf9d688706fa', 'Wether', 'W', 'Castrate', 'C', '3', '3ea774ba-9103-410e-a904-d91a22b38276', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sex_table (id_sexid, sex_name, sex_abbrev, sex_standard, sex_abbrev_standard, sex_display_order, id_speciesid, created, modified) VALUES ('f63ab268-623d-4364-9160-d1a8c287cc71', 'Unknown', 'U', 'Unknown', 'U', '4', '3ea774ba-9103-410e-a904-d91a22b38276', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sex_table (id_sexid, sex_name, sex_abbrev, sex_standard, sex_abbrev_standard, sex_display_order, id_speciesid, created, modified) VALUES ('9363482e-341c-453c-977b-a4f2898fbaf1', 'Bull', 'B', 'Male', 'M', '1', '93d8dd69-8d85-44e3-a757-9d215b4295be', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sex_table (id_sexid, sex_name, sex_abbrev, sex_standard, sex_abbrev_standard, sex_display_order, id_speciesid, created, modified) VALUES ('d89896da-5f58-4e3f-a8ce-23e5a104508b', 'Cow', 'C', 'Female', 'F', '2', '93d8dd69-8d85-44e3-a757-9d215b4295be', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sex_table (id_sexid, sex_name, sex_abbrev, sex_standard, sex_abbrev_standard, sex_display_order, id_speciesid, created, modified) VALUES ('86333f95-7a78-4d34-85d9-a7a52e17f132', 'Steer', 'S', 'Castrate', 'C', '3', '93d8dd69-8d85-44e3-a757-9d215b4295be', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sex_table (id_sexid, sex_name, sex_abbrev, sex_standard, sex_abbrev_standard, sex_display_order, id_speciesid, created, modified) VALUES ('778c9996-ac82-4fac-a787-e9b6f728d5a7', 'Unknown', 'U', 'Unknown', 'U', '4', '93d8dd69-8d85-44e3-a757-9d215b4295be', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sex_table (id_sexid, sex_name, sex_abbrev, sex_standard, sex_abbrev_standard, sex_display_order, id_speciesid, created, modified) VALUES ('f8482618-57e7-4dc2-beac-a1974338713f', 'Stallion', 'S', 'Male', 'M', '1', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sex_table (id_sexid, sex_name, sex_abbrev, sex_standard, sex_abbrev_standard, sex_display_order, id_speciesid, created, modified) VALUES ('3a53ad48-05bd-4e99-8261-70e412772000', 'Mare', 'M', 'Female', 'F', '2', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sex_table (id_sexid, sex_name, sex_abbrev, sex_standard, sex_abbrev_standard, sex_display_order, id_speciesid, created, modified) VALUES ('bd3b67f0-b42d-4d74-9bfe-6b1f7019d82f', 'Gelding', 'G', 'Castrate', 'C', '3', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sex_table (id_sexid, sex_name, sex_abbrev, sex_standard, sex_abbrev_standard, sex_display_order, id_speciesid, created, modified) VALUES ('ae6d2a12-89d8-4af4-95c3-2f75a477d260', 'Unknown', 'U', 'Unknown', 'U', '4', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sex_table (id_sexid, sex_name, sex_abbrev, sex_standard, sex_abbrev_standard, sex_display_order, id_speciesid, created, modified) VALUES ('f7d2d691-e880-4907-bdcb-033f9fa55a3f', 'Jack', 'JK', 'Male', 'M', '1', '67966e17-2e3d-44e3-9401-a2c6112fdbb4', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sex_table (id_sexid, sex_name, sex_abbrev, sex_standard, sex_abbrev_standard, sex_display_order, id_speciesid, created, modified) VALUES ('eb885c80-59ea-4656-aa2d-9a7c27de7a75', 'Jenny', 'JN', 'Female', 'F', '2', '67966e17-2e3d-44e3-9401-a2c6112fdbb4', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sex_table (id_sexid, sex_name, sex_abbrev, sex_standard, sex_abbrev_standard, sex_display_order, id_speciesid, created, modified) VALUES ('2750cfe3-dbb3-49d4-bae0-3ed8ffc42b18', 'Gelding', 'G', 'Castrate', 'C', '3', '67966e17-2e3d-44e3-9401-a2c6112fdbb4', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sex_table (id_sexid, sex_name, sex_abbrev, sex_standard, sex_abbrev_standard, sex_display_order, id_speciesid, created, modified) VALUES ('6477f915-f9c1-4abb-b64a-f53c460d610e', 'Unknown', 'U', 'Unknown', 'U', '4', '67966e17-2e3d-44e3-9401-a2c6112fdbb4', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sex_table (id_sexid, sex_name, sex_abbrev, sex_standard, sex_abbrev_standard, sex_display_order, id_speciesid, created, modified) VALUES ('8ff2b1e9-82a4-4a5d-b005-2e2ea406e22d', 'Boar', 'B', 'Male', 'M', '1', 'ce4876de-69c7-4e11-b123-c333d557eece', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sex_table (id_sexid, sex_name, sex_abbrev, sex_standard, sex_abbrev_standard, sex_display_order, id_speciesid, created, modified) VALUES ('24f10675-75e5-45da-83c9-37b72656c67a', 'Sow', 'S', 'Female', 'F', '2', 'ce4876de-69c7-4e11-b123-c333d557eece', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sex_table (id_sexid, sex_name, sex_abbrev, sex_standard, sex_abbrev_standard, sex_display_order, id_speciesid, created, modified) VALUES ('8d8f7b85-8e6b-415b-a4f6-c31eb2b03441', 'Barrow', 'BW', 'Castrate', 'C', '3', 'ce4876de-69c7-4e11-b123-c333d557eece', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sex_table (id_sexid, sex_name, sex_abbrev, sex_standard, sex_abbrev_standard, sex_display_order, id_speciesid, created, modified) VALUES ('c358d1e6-e290-47f2-821d-a16006c1f6c7', 'Unknown', 'U', 'Unknown', 'U', '4', 'ce4876de-69c7-4e11-b123-c333d557eece', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sex_table (id_sexid, sex_name, sex_abbrev, sex_standard, sex_abbrev_standard, sex_display_order, id_speciesid, created, modified) VALUES ('79184358-1b5f-4e5e-811f-0dae722ea469', 'Spayed Ewe', 'SE', 'Spayed', 'SE', '5', '3ca0b500-3f96-4342-8620-bfda6e900222', '2024-12-02 11:39:55', '2024-12-02 11:39:55');
INSERT INTO sex_table (id_sexid, sex_name, sex_abbrev, sex_standard, sex_abbrev_standard, sex_display_order, id_speciesid, created, modified) VALUES ('5ba27366-8880-4f59-9e88-e593a40919f1', 'Spayed Doe', 'SD', 'Spayed', 'SP', '5', '3ea774ba-9103-410e-a904-d91a22b38276', '2024-12-02 11:39:55', '2024-12-02 11:39:55');
INSERT INTO sex_table (id_sexid, sex_name, sex_abbrev, sex_standard, sex_abbrev_standard, sex_display_order, id_speciesid, created, modified) VALUES ('ca5b2865-4508-4dd5-9254-35cf678f3439', 'Spayed Cow', 'SC', 'Spayed', 'SP', '5', '93d8dd69-8d85-44e3-a757-9d215b4295be', '2024-12-02 11:39:55', '2024-12-02 11:39:55');
INSERT INTO sex_table (id_sexid, sex_name, sex_abbrev, sex_standard, sex_abbrev_standard, sex_display_order, id_speciesid, created, modified) VALUES ('566868de-74e5-4d5c-a945-97cf34d33efe', 'Spayed Mare', 'SM', 'Spayed', 'SP', '5', 'a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', '2024-12-02 11:39:55', '2024-12-02 11:39:55');
INSERT INTO sex_table (id_sexid, sex_name, sex_abbrev, sex_standard, sex_abbrev_standard, sex_display_order, id_speciesid, created, modified) VALUES ('109dfd64-79b7-4164-bfaa-2f000e214b62', 'Spayed Jenny', 'SJ', 'Spayed', 'SP', '5', '67966e17-2e3d-44e3-9401-a2c6112fdbb4', '2024-12-02 11:39:55', '2024-12-02 11:39:55');
INSERT INTO sex_table (id_sexid, sex_name, sex_abbrev, sex_standard, sex_abbrev_standard, sex_display_order, id_speciesid, created, modified) VALUES ('b436d6a8-cf86-4866-915e-c4e084dbca90', 'Spayed Sow', 'SS', 'Spayed', 'SP', '5', 'ce4876de-69c7-4e11-b123-c333d557eece', '2024-12-02 11:39:55', '2024-12-02 11:39:55');

INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('357a1870-abe7-4a8b-83af-d8950f75f3bd', 'animal_ebv_table', 'animal_ebv_id_number', 'ID', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('e2b94a36-1125-4b99-b949-74075e0c03c2', 'sheep_table', 'id_sexid', 'SEX', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('143aa19c-5557-4db7-a064-cddc2fd93f12', 'sheep_nsip_ebv_table', 'ebv_date', 'DATE', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('b23369a0-fb46-4531-a40b-09e2baa021d3', 'sheep_nsip_ebv_table', 'which_run', 'RUN_NAME', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('6128466e-1f8a-4bc5-9de6-f8038496865f', 'sheep_nsip_ebv_table', 'ebv_birth_weight', 'BWT', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('5b728f18-a104-4d6e-9732-fa45911d854b', 'sheep_nsip_ebv_table', 'ebv_birth_weight_acc', 'ACC_BWT', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('9c340201-fbd4-49dd-9316-2ebab0a32b2f', 'sheep_nsip_ebv_table', 'ebv_wean_weight', 'WWT', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('cd784474-6fee-4c38-9b63-9f6efc85209d', 'sheep_nsip_ebv_table', 'ebv_wean_weight_acc', 'ACC_WWT', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('09fbadbc-c4fa-417c-b915-3b5e8c4b6e3a', 'sheep_nsip_ebv_table', 'ebv_post_wean_weight', 'PWWT', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('1def5c45-2f0b-4f7c-8edc-e264fc1bae4d', 'sheep_nsip_ebv_table', 'ebv_post_wean_weight_acc', 'ACC_PWWT', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('648e219c-6a3f-407c-b73f-d6c6a376fc1f', 'sheep_nsip_ebv_table', 'ebv_yearling_weight', 'YWT', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('e7e1c5f7-4e8b-40fa-b33d-42a237fb46e8', 'sheep_nsip_ebv_table', 'ebv_yearling_weight_acc', 'ACC_YWT', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('cd1fd422-c87d-41c9-8157-3d3ead22704a', 'sheep_nsip_ebv_table', 'ebv_hogget_weight', 'HWT', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('ac33018e-c7da-46d2-a525-39be0e4a171f', 'sheep_nsip_ebv_table', 'ebv_hogget_weight_acc', 'ACC_HWT', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('8b9a175a-85b8-4726-89f3-540cdb202a6a', 'sheep_nsip_ebv_table', 'ebv_adult_weight', 'AWT', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('d49a76ed-b960-4108-952b-14ab59f39782', 'sheep_nsip_ebv_table', 'ebv_adult_weight_acc', 'ACC_AWT', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('c6c6d01d-ca37-4089-a617-5eee72bbe367', 'sheep_nsip_ebv_table', 'ebv_wean_fat', 'WFAT', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('d8f5a6ef-5d3c-4d18-a571-6170b2b91ae6', 'sheep_nsip_ebv_table', 'ebv_wean_fat_acc', 'ACC_WCF', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('6fdb8478-405b-4464-8b86-c860c53cc846', 'sheep_nsip_ebv_table', 'ebv_post_wean_fat', 'PFAT', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('42f1f87f-c8a7-4dd3-b37a-945ec8b639bb', 'sheep_nsip_ebv_table', 'ebv_post_wean_fat_acc', 'ACC_PWCF', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('1cd48787-f14d-4a31-a184-15257021d16c', 'sheep_nsip_ebv_table', 'ebv_yearling_fat', 'YFAT', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('e7c8167b-45fa-4b23-bb1a-8d5e7cfcd24f', 'sheep_nsip_ebv_table', 'ebv_yearling_fat_acc', 'ACC_YCF', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('1ec440ff-a280-4886-9fd3-e84130567b56', 'sheep_nsip_ebv_table', 'ebv_hogget_fat', 'HFAT', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('7adae6e1-1284-4e40-bbe5-65b44042f132', 'sheep_nsip_ebv_table', 'ebv_hogget_fat_acc', 'ACC_HCF', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('4d8331a7-c447-483d-8cfe-81b5c75d61c0', 'sheep_nsip_ebv_table', 'ebv_wean_emd', 'WEMD', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('9e4af7ef-a4e8-4510-87e2-bb4d88fce92a', 'sheep_nsip_ebv_table', 'ebv_wean_emd_acc', 'ACC_WEMD', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('d75395dc-58a5-48a6-b800-90bf9496dcbe', 'sheep_nsip_ebv_table', 'ebv_post_wean_emd', 'PEMD', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('9008385b-35bd-4c78-842a-8fb2f0d7184e', 'sheep_nsip_ebv_table', 'ebv_post_wean_emd_acc', 'ACC_PEMD', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('1e708696-60b1-4da7-b202-13a3dd01b85c', 'sheep_nsip_ebv_table', 'ebv_yearling_emd', 'YEMD', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('8f9d9177-d3e6-4beb-9ceb-d37bb7fc3d4a', 'sheep_nsip_ebv_table', 'ebv_yearling_emd_acc', 'ACC_YEMD', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('59e5bcd7-f7aa-468c-8536-876c3ffb44b2', 'sheep_nsip_ebv_table', 'ebv_hogget_emd', 'HEMD', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('21c23bc7-ff59-44d0-ad62-f0f87528822a', 'sheep_nsip_ebv_table', 'ebv_hogget_emd_acc', 'ACC_HEMD', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('d07473fd-b910-43f3-a76e-a379e59b1258', 'sheep_nsip_ebv_table', 'ebv_yearling_fleece_diameter', 'YFD', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('838f6a52-2681-4212-b17e-105b7b33e18b', 'sheep_nsip_ebv_table', 'ebv_yearling_fleece_diameter_acc', 'ACC_YFD', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('1716be61-0885-474b-9fa0-6302e2000de7', 'sheep_nsip_ebv_table', 'ebv_hogget_fleece_diameter', 'HFD', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('6497a6e3-1c72-4789-9d62-4bf1e7494c30', 'sheep_nsip_ebv_table', 'ebv_hogget_fleece_diameter_acc', 'ACC_HFD', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('fd1a143a-1e10-4c19-b53e-172daeb58c97', 'sheep_nsip_ebv_table', 'ebv_adult_fleece_diameter', 'AFD', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('58ef90d3-d5c2-4a02-b926-497d8ab8b888', 'sheep_nsip_ebv_table', 'ebv_adult_fleece_diameter_acc', 'ACC_AFD', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('be1ab49c-9ae9-4185-bbc7-0d7f10f89477', 'sheep_nsip_ebv_table', 'ebv_yearling_greasy_fleece_weight', 'YGFW', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('f829d9ea-f60c-484a-8712-6218d57860dd', 'sheep_nsip_ebv_table', 'ebv_yearling_greasy_fleece_weight_acc', 'ACC_YGFW', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('2ef7de55-cb11-49fd-9d09-89da80d78faa', 'sheep_nsip_ebv_table', 'ebv_hogget_greasy_fleece_weight', 'HGFW', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('fd0443f1-2f9c-49f6-a23e-9dce123f4362', 'sheep_nsip_ebv_table', 'ebv_hogget_greasy_fleece_weight_acc', 'ACC_HGFW', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('9a5ced86-d4a9-4a90-aeff-e5c3466bb3a0', 'sheep_nsip_ebv_table', 'ebv_adult_greasy_fleece_weight', 'AGFW', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('d407f53e-e22d-4f59-b6eb-0ac7e23dfb83', 'sheep_nsip_ebv_table', 'ebv_adult_greasy_fleece_weight_acc', 'ACC_AGFW', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('1534b303-5406-4ec6-8ffc-c4cb8d1c9e29', 'sheep_nsip_ebv_table', 'ebv_yearling_clean_fleece_weight', 'YCFW', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('d23d01bf-ffeb-4239-b1de-1371d0ef344c', 'sheep_nsip_ebv_table', 'ebv_yearling_clean_fleece_weight_acc', 'ACC_YCFW', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('923f7c73-3f52-48e6-bd01-53eb8fcf6184', 'sheep_nsip_ebv_table', 'ebv_hogget_clean_fleece_weight', 'HCFW', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('1423614f-d812-4ff7-aa98-c1e89a7b214c', 'sheep_nsip_ebv_table', 'ebv_hogget_clean_fleece_weight_acc', 'ACC_HCFW', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('a26d8d7a-ddab-4448-b0a7-b9fcda82dad0', 'sheep_nsip_ebv_table', 'ebv_adult_clean_fleece_weight', 'ACFW', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('ecf39bc8-0a81-4e80-a74b-6675ec652a87', 'sheep_nsip_ebv_table', 'ebv_adult_clean_fleece_weight_acc', 'ACC_ACFW', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('b3f36a37-8132-4c53-9797-aa4b7489c20a', 'sheep_nsip_ebv_table', 'ebv_yearling_fleece_yield', 'YYLD', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('1cdd9f5f-d907-4eeb-9403-4faea206d691', 'sheep_nsip_ebv_table', 'ebv_yearling_fleece_yield_acc', 'ACC_YYLD', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('d6233110-dfdb-43af-ad26-c5c7981992a0', 'sheep_nsip_ebv_table', 'ebv_hogget_fleece_yield', 'HYLD', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('59fa74d8-c3a3-445f-9ed1-1d9986b913fb', 'sheep_nsip_ebv_table', 'ebv_hogget_fleece_yield_acc', 'ACC_HYLD', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('538a4aa7-7dd1-4102-9e84-5a14cbf8ab51', 'sheep_nsip_ebv_table', 'ebv_adult_fleece_yield', 'AYLD', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('3a6ea82a-a029-4023-8430-5cdd79c687d7', 'sheep_nsip_ebv_table', 'ebv_adult_fleece_yield_acc', 'ACC_AYLD', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('d1f932cc-2cc1-4acd-88dd-263df4004a4a', 'sheep_nsip_ebv_table', 'ebv_yearling_fiber_diameter_variation', 'YFDCV', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('549e5a47-975a-466a-986e-18c1a724660a', 'sheep_nsip_ebv_table', 'ebv_yearling_fiber_diameter_variation_acc', 'ACC_YFDCV', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('2bc8aeca-4f5c-4198-bf97-279fca461791', 'sheep_nsip_ebv_table', 'ebv_hogget_fiber_diameter_variation', 'HFDCV', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('457de5fe-36c7-46d1-83c0-fab99fe9b26f', 'sheep_nsip_ebv_table', 'ebv_hogget_fiber_diameter_variation_acc', 'ACC_HFDCV', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('d92e26e6-a849-48a8-a8c9-6aa78ffb8a58', 'sheep_nsip_ebv_table', 'ebv_adult_fiber_diameter_variation', 'AFDCV', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('07381e74-74a9-4458-b7ba-85fdaa4a79bc', 'sheep_nsip_ebv_table', 'ebv_adult_fiber_diameter_variation_acc', 'ACC_AFDCV', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('afd4dd59-a793-4305-bc7a-10c4bfa42d64', 'sheep_nsip_ebv_table', 'ebv_yearling_staple_strength', 'YSS', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('534ae7ac-48be-4c2f-a72a-070b3bec3889', 'sheep_nsip_ebv_table', 'ebv_yearling_staple_strength_acc', 'ACC_YSS', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('7f351aba-60e1-44bc-bda4-38e1e214c193', 'sheep_nsip_ebv_table', 'ebv_hogget_staple_strength', 'HSS', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('a67dc752-520a-4711-aa84-a6625a09157e', 'sheep_nsip_ebv_table', 'ebv_hogget_staple_strength_acc', 'ACC_HSS', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('07a0e38d-37e2-4da2-88b7-579e4f2987f7', 'sheep_nsip_ebv_table', 'ebv_adult_staple_strength', 'ASS', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('59dbe391-b7ff-45bd-a280-93dfdc481e27', 'sheep_nsip_ebv_table', 'ebv_adult_staple_strength_acc', 'ACC_ASS', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('37eb87f9-14d4-4d7c-8f0c-c4c5bc362f7b', 'sheep_nsip_ebv_table', 'ebv_yearling_staple_length', 'YSL', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('1008384f-1338-4d55-87f2-07974babd0e1', 'sheep_nsip_ebv_table', 'ebv_yearling_staple_length_acc', 'ACC_YSL', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('bcc6db4f-8de3-4e40-8836-42f3836705bb', 'sheep_nsip_ebv_table', 'ebv_hogget_staple_length', 'HSL', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('3257c762-da33-4cf3-9b30-4c8a1b7337f9', 'sheep_nsip_ebv_table', 'ebv_hogget_staple_length_acc', 'ACC_HSL', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('120d7aa4-7249-415c-8571-b0ed26ec0390', 'sheep_nsip_ebv_table', 'ebv_adult_staple_length', 'ASL', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('97bbfa22-52dd-44f9-86d5-f11b755b3c4c', 'sheep_nsip_ebv_table', 'ebv_adult_staple_length_acc', 'ACC_ASL', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('9136455f-24cb-41be-9093-18f7cf7a77b8', 'sheep_nsip_ebv_table', 'ebv_yearling_fleece_curvature', 'YCURV', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('45862d6e-92a5-4454-9bf4-baafc55ad524', 'sheep_nsip_ebv_table', 'ebv_yearling_fleece_curvature_acc', 'ACC_YCURV', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('0cac69b8-0276-419c-a0ed-f06bd76f12e6', 'sheep_nsip_ebv_table', 'ebv_hogget_fleece_curvature', 'HCURV', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('261b4099-e5ff-4734-83cb-7e5ca10071b2', 'sheep_nsip_ebv_table', 'ebv_hogget_fleece_curvature_acc', 'ACC_HCURV', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('4046a0b4-9dc2-4eb3-88e0-02da2f8d971f', 'sheep_nsip_ebv_table', 'ebv_adult_fleece_curvature', 'ACURV', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('6e929929-458f-4512-86cb-9ea46a7d37bb', 'sheep_nsip_ebv_table', 'ebv_adult_fleece_curvature_acc', 'ACC_ACURV', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('bd257887-5316-494f-b759-cb56f5703356', 'sheep_nsip_ebv_table', 'ebv_wean_fec', 'WFEC', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('f841a21f-1d42-4ea6-8fde-a3856a309714', 'sheep_nsip_ebv_table', 'ebv_wean_fec_acc', 'ACC_WFEC', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('884ec9b1-a5e7-4add-87a4-8d3385ddb71d', 'sheep_nsip_ebv_table', 'ebv_post_wean_fec', 'PFEC', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('66163492-2db2-4544-b31f-c3175d6d2f29', 'sheep_nsip_ebv_table', 'ebv_post_wean_fec_acc', 'ACC_PFEC', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('41f16ff8-25d0-405d-a40b-8fa6e0857c1c', 'sheep_nsip_ebv_table', 'ebv_yearling_fec', 'YFEC', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('27d876aa-7534-4940-8b89-9cfaf90d7b3a', 'sheep_nsip_ebv_table', 'ebv_yearling_fec_acc', 'ACC_YFEC', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('75bc0832-f495-4417-a0cd-5e4bfa1800da', 'sheep_nsip_ebv_table', 'ebv_hogget_fec', 'HFEC', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('6dd98bac-93a0-4113-b4bf-48bbcd63d401', 'sheep_nsip_ebv_table', 'ebv_hogget_fec_acc', 'ACC_HFEC', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('2e960ed2-553b-409b-957f-8ff66f9dcb0d', 'sheep_nsip_ebv_table', 'ebv_post_wean_scrotal', 'PSC', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('ad6a125a-e12c-4227-b26a-1b76cd410614', 'sheep_nsip_ebv_table', 'ebv_post_wean_scrotal_acc', 'ACC_PSC', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('a2a93584-5cba-4861-bce9-9f0e2a6f72ef', 'sheep_nsip_ebv_table', 'ebv_yearling_scrotal', 'YSC', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('75281581-ce48-4bc8-97f3-a252204521d9', 'sheep_nsip_ebv_table', 'ebv_yearling_scrotal_acc', 'ACC_YSC', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('a9bc9e11-86ee-44c5-a829-68e07da88292', 'sheep_nsip_ebv_table', 'ebv_hogget_scrotal', 'HSC', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('85c3b415-bf6b-4e90-a595-056035b67b8c', 'sheep_nsip_ebv_table', 'ebv_hogget_scrotal_acc', 'ACC_HSC', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('81948fa2-9d15-437e-90af-a4aab16be56b', 'sheep_nsip_ebv_table', 'ebv_number_lambs_born', 'NLB', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('150677ab-c95c-454e-82d8-7139b556cf8c', 'sheep_nsip_ebv_table', 'ebv_number_lambs_born_acc', 'ACC_NLB', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('50e94239-7008-4d32-8aba-51d3b7982cd7', 'sheep_nsip_ebv_table', 'ebv_yearling_number_lambs_born', 'YNLB', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('8c6e864f-d542-4dae-91cb-7471f0f912a5', 'sheep_nsip_ebv_table', 'ebv_yearling_number_lambs_born_acc', 'ACC_YNLB', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('fb7b7df2-637e-4389-8a4c-3383cf18d738', 'sheep_nsip_ebv_table', 'ebv_number_lambs_weaned', 'NLW', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('8931dcfb-76ab-4a06-8675-9dccf6aa1dc9', 'sheep_nsip_ebv_table', 'ebv_number_lambs_weaned_acc', 'ACC_NLW', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('2b61992b-9283-4fd9-84a1-ce68a77b5877', 'sheep_nsip_ebv_table', 'ebv_yearling_number_lambs_weaned', 'YNLW', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('b90a1fca-e405-4038-ba69-5f945069fed0', 'sheep_nsip_ebv_table', 'ebv_yearling_number_lambs_weaned_acc', 'ACC_YNLW', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('5f561209-fcba-4f9f-a1c6-0857f44f408a', 'sheep_nsip_ebv_table', 'ebv_maternal_birth_weight', 'MBWT', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('324a3203-d95f-4b51-a7c1-54b4f798f3b2', 'sheep_nsip_ebv_table', 'ebv_maternal_birth_weight_acc', 'ACC_MBWT', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('866f1fa1-e794-467d-8b52-e031717b07f5', 'sheep_nsip_ebv_table', 'ebv_maternal_wean_weight', 'MWWT', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('b0c07298-04d4-4c09-a564-55d54920ec3c', 'sheep_nsip_ebv_table', 'ebv_maternal_wean_weight_acc', 'ACC_MLWT', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('16f5ad26-bed9-4219-a088-bcbeaa631b65', 'sheep_nsip_ebv_table', 'border_dollar_index', 'INDEX_2', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('8233c43a-5a87-428d-8f52-dd2e5fe07c6b', 'sheep_nsip_ebv_table', 'border_dollar_acc', 'A_INDEX_2', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('491f6309-b124-4a52-8f71-cb67460c84fb', 'sheep_nsip_ebv_table', 'self_replacing_carcass_index', 'INDEX_4', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('8b850cfe-fda2-4c24-a67d-df1ee4e4419d', 'sheep_nsip_ebv_table', 'self_replacing_carcass_acc', 'A_INDEX_4', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('b7768999-8a74-4dfe-90ba-e9c989e500e4', 'sheep_nsip_ebv_table', 'self_replacing_carcass_no_repro_index', 'INDEX04', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('6d1aaa63-8c1c-4b54-8886-f19c45ddebf8', 'sheep_nsip_ebv_table', 'self_replacing_carcass_no_repro_acc', 'A_INDEX04', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('dded525f-c980-4afd-8172-552d6ed413ed', 'sheep_nsip_ebv_table', 'carcass_plus_index', 'INDEX_8', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('97ba5591-2891-4e51-843a-b061cadd15c3', 'sheep_nsip_ebv_table', 'carcass_plus_acc', 'A_INDEX_8', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('042fdeb1-35c9-4fb9-bfbb-41542382365d', 'sheep_nsip_ebv_table', 'spare_index', 'INDEX_9', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('7e0f61aa-4a62-4fa1-b1af-b98638a8a36f', 'sheep_nsip_ebv_table', 'spare_index_acc', 'A_INDEX_9', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('3b428b79-8dcf-4ea1-86db-9729922e771e', 'sheep_nsip_ebv_table', 'lamb_2020_index', 'INDEX_13', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('a7b287c9-5a73-4738-8124-3ccd379da79d', 'sheep_nsip_ebv_table', 'lamb_2020__acc', 'A_INDEX_13', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('1ef4f558-ffd5-45ab-8b7b-e960cfbac9a6', 'sheep_nsip_ebv_table', 'maternal_dollar_index', 'INDEX_14', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('2f6babfe-b21c-48f7-a2eb-eb6971a36d85', 'sheep_nsip_ebv_table', 'maternal_dollar_acc', 'A_INDEX_14', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('74801c7a-de51-44d7-99f1-3444ff7b1f29', 'sheep_nsip_ebv_table', 'maternal_dollar_no_repro_index', 'INDEX014', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('ba3d683c-5b9d-4eea-af2c-4eeba1f98c7d', 'sheep_nsip_ebv_table', 'maternal_dollar_no_repro_acc', 'A_INDEX014', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('9e61da4d-8977-4ba2-9360-8be6effb6d00', 'sheep_nsip_ebv_table', 'coopworth_dollar_index', 'INDEX_15', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('d0244987-f05d-4685-9e58-a5384e0ec1e9', 'sheep_nsip_ebv_table', 'coopworth_dollar_acc', 'A_INDEX_15', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('9eb5bd86-5962-4b52-81a9-cea53b48e73f', 'sheep_nsip_ebv_table', 'spare_2_index', 'INDEX_24', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('d5e6fb5a-6d95-41a2-b18c-9ff4fb624e57', 'sheep_nsip_ebv_table', 'spare_2_index_acc', 'A_INDEX_24', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('e33532c4-37a3-418b-9172-81fbbf32f058', 'sheep_nsip_ebv_table', 'dual_purpose_dollar_index', 'INDEX_25', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('5ee23c87-3949-4bff-a071-cfd35d5131d1', 'sheep_nsip_ebv_table', 'dual_purpose_dollar_acc', 'A_INDEX_25', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('f2240027-7dcf-49c1-acc3-8eb35a1ea7e1', 'sheep_nsip_ebv_table', 'dual_purpose_dollar_no_repro_index', 'INDEX025', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('12c5574c-6408-49dc-a4a1-2ad8afef9fe4', 'sheep_nsip_ebv_table', 'dual_purpose_dollar_no_repro_acc', 'A_INDEX025', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('c9e75f90-99f1-4b9c-a0ba-feca2b0f1186', 'sheep_nsip_ebv_table', 'export_index', 'INDEX_E', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('cde30bf4-6eab-4993-a069-0795ddbd8a44', 'sheep_nsip_ebv_table', 'trade_index', 'INDEX_T', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('a6e65f77-ba11-4294-aeaf-789e6f865316', 'sheep_nsip_ebv_table', 'merino_dp_index', 'INDEX1', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('f11d3bee-267f-430e-915e-ca6e2f7f8084', 'sheep_nsip_ebv_table', 'merino_dp_acc', 'A_INDEX1', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('9603168c-2734-42bc-980d-cfd567d1b8b4', 'sheep_nsip_ebv_table', 'merino_dp_plus_index', 'INDEX2', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('c0065b21-281c-47db-80c4-d318d0c53c52', 'sheep_nsip_ebv_table', 'merino_dp_plus_acc', 'A_INDEX2', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('886f1e59-6094-4948-a85a-0f87f956db3e', 'sheep_nsip_ebv_table', 'fine_medium_index', 'INDEX3', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('c9d3890d-f1bd-4a70-8081-b9db6a7ef6a8', 'sheep_nsip_ebv_table', 'fine_medium_acc', 'A_INDEX3', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('4fe1ddf2-0f1f-41c4-a9b6-9e535ad3f9c1', 'sheep_nsip_ebv_table', 'fine_medium_plus_index', 'INDEX4', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('82f09110-d618-45f4-96cc-45139c22c280', 'sheep_nsip_ebv_table', 'fine_medium_plus_acc', 'A_INDEX4', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('208a0a31-4266-49b1-ab78-d08873890a08', 'sheep_nsip_ebv_table', 'samm_index', 'INDEX5', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('f2c6d99d-6190-40af-a8be-d4815c59f617', 'sheep_nsip_ebv_table', 'samm_acc', 'A_INDEX5', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('7866c736-dc0a-46b2-b309-9d158ad91ee5', 'sheep_nsip_ebv_table', 'dohne_no_repro_index', 'INDEX6', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('cf87caa0-45e5-4aa2-b79a-78d3a0052d68', 'sheep_nsip_ebv_table', 'dohne_no_repro_acc', 'A_INDEX6', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('1e9ef660-07b5-421c-b049-6e6de0461397', 'sheep_nsip_ebv_table', 'superfine_index', 'INDEX7', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('dccbefc9-5c11-4c34-a064-89dbe7958a05', 'sheep_nsip_ebv_table', 'superfine_acc', 'A_INDEX7', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('89c62d78-7744-41aa-9408-c233300765dd', 'sheep_nsip_ebv_table', 'superfine_plus_index', 'INDEX8', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('330b105d-2ffd-478d-9f2c-f9591975e6aa', 'sheep_nsip_ebv_table', 'superfine_plus_acc', 'A_INDEX8', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('9420db6b-81cf-4d39-a509-42c5a4b6c9cd', 'sheep_nsip_ebv_table', 'usa_maternal_index', 'USERINDEX', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('b7f4b28f-8fa1-45d2-892a-eae5fba641a5', 'sheep_nsip_ebv_table', 'maternal_greasy_fleece_weight', 'MGFW', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('13ef3130-7cc5-4ed9-b769-1d2faeff6027', 'sheep_nsip_ebv_table', 'maternal_greasy_fleece_weight_acc', 'ACC_MGFW', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('6accbfa5-f80c-491c-b97b-b1dc62ca667b', 'sheep_nsip_ebv_table', 'maternal_clean_fleece_weight', 'MCFW', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('1e89d5bb-a2eb-4145-ace1-7ac97be4630a', 'sheep_nsip_ebv_table', 'maternal_clean_fleece_weight_acc', 'ACC_MCFW', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('89c99f1e-7e31-42ae-9dbe-beff6c9e0728', 'sheep_nsip_ebv_table', 'ebv_lambease_direct', 'LE_DIR', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('491c9c55-e8a1-49ba-9d90-708236e78cb1', 'sheep_nsip_ebv_table', 'ebv_lambease_direct_acc', 'ACC_LE_DIR', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('45a21d66-37a6-4624-a244-962c0b2b00d2', 'sheep_nsip_ebv_table', 'ebv_lambease_daughter', 'LE_DAU', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('06f50679-8bfe-409a-a728-040d80d4d215', 'sheep_nsip_ebv_table', 'ebv_lambease_daughter_acc', 'ACC_LE_DAU', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('6a048234-87c7-4115-8813-44bd4edc43e6', 'sheep_nsip_ebv_table', 'ebv_gestation_length', 'GL_DIR', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('2d768983-6f6b-4528-8f86-2dfa5c18675d', 'sheep_nsip_ebv_table', 'ebv_gestation_length_acc', 'ACC_GL_DIR', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('e3a79dfc-793e-4f94-aba7-179f45a064bc', 'sheep_nsip_ebv_table', 'ebv_gestation_length_daughter', 'GL_DAU', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('ea5b82f3-4700-41a0-998b-b5b404bb1767', 'sheep_nsip_ebv_table', 'ebv_gestation_length_daughter_acc', 'ACC_GL_DAU', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('b98f5241-a7a3-4639-a875-f65c48480d33', 'sheep_nsip_ebv_table', 'early_breech_wrinkle', 'EBWR', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('e4fa2acc-d236-4d1c-a834-89fd50703947', 'sheep_nsip_ebv_table', 'early_breech_wrinkle_acc', 'ACC_EBWR', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('6340b34b-0822-41eb-8142-998a58f24f03', 'sheep_nsip_ebv_table', 'late_breech_wrinkle', 'LBWR', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('842915c5-c26c-4664-8d50-9b5d9a8af7d8', 'sheep_nsip_ebv_table', 'late_breech_wrinkle_acc', 'ACC_LBWR', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('cfbad5ef-afb2-4dfc-940b-75591b4e9ffb', 'sheep_nsip_ebv_table', 'early_body_wrinkle', 'EDBWR', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('8faedfbf-e70d-46d3-97b5-09b8a5696260', 'sheep_nsip_ebv_table', 'early_body_wrinkle_acc', 'ACC_EDBWR', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('dafcb65d-f069-46e6-863a-db72288e985d', 'sheep_nsip_ebv_table', 'late_body_wrinkle', 'LDBWR', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('4452608b-20f5-4ed1-aae4-0421039a5a41', 'sheep_nsip_ebv_table', 'late_body_wrinkle_acc', 'ACC_LDBWR', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('4fde6689-7cb4-4ed8-89f4-47b5a7139c62', 'sheep_nsip_ebv_table', 'late_dag', 'LDAG', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('0b5086ab-e33e-4114-9c22-24c99b8b07cd', 'sheep_nsip_ebv_table', 'late_dag_acc', 'ACC_LDAG', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('4301e792-f428-4e94-bbaf-76b5a81b2827', 'sheep_nsip_ebv_table', 'intramuscular_fat', 'IMF', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('5313d556-ec69-477e-b30b-f37e4b1b1e9c', 'sheep_nsip_ebv_table', 'intramuscular_fat_acc', 'ACC_IMF', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('cf4868b8-acf8-41a8-a9fc-26de15946913', 'sheep_nsip_ebv_table', 'carcass_shear_force', 'SHRF5', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('1a359280-ddbd-4c32-a801-cadfdf316cba', 'sheep_nsip_ebv_table', 'carcass_shear_force_acc', 'ACC_SHRF5', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('d3078afe-782e-4a70-9322-5e2dd160a960', 'sheep_nsip_ebv_table', 'dressing_percentage', 'DRESS', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('652f8201-48e3-4341-a261-c385afa6f0c1', 'sheep_nsip_ebv_table', 'dressing_percentage_acc', 'ACC_DRESS', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('30959b6e-c9c5-4470-937a-643c9db7da69', 'sheep_nsip_ebv_table', 'lean_meat_yield', 'LMY', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('78d763f5-ee10-409b-b367-99caa63b9fad', 'sheep_nsip_ebv_table', 'lean_meat_yield_acc', 'ACC_LMY', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('389573f5-86b5-446c-8739-b831f915ea89', 'sheep_nsip_ebv_table', 'hot_carcass_weight', 'HCWT', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('d06b00c0-c6d5-45de-be81-95d6f3e347d3', 'sheep_nsip_ebv_table', 'hot_carcass_weight_acc', 'ACC_HCWT', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('02e8a1af-815b-4d11-ae90-85a343daae82', 'sheep_nsip_ebv_table', 'carcass_fat', 'CCFAT', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('7d43a763-6e09-4b7b-bbee-6194800b86bb', 'sheep_nsip_ebv_table', 'carcass_fat_acc', 'ACC_CCFAT', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('78f99b46-d0f4-4b92-bc46-876f7584d3fb', 'sheep_nsip_ebv_table', 'carcass_eye_muscle_depth', 'CCEMD', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_ebv_nsip_lambplan_cross_reference_table (id_sheepebvnsiplambplancrossreferenceid, animaltrakker_table_name, animaltrakker_field_name, lambplan_field_name, created, modified) VALUES ('cf5c8135-3acf-4fee-a85d-d3e9a2a9b76d', 'sheep_nsip_ebv_table', 'carcass_eye_muscle_depth_acc', 'ACC_CCEMD', '2023-09-17 10:26:51', '2023-09-17 10:26:51');

INSERT INTO sheep_fleece_weight_adjustment_table (id_sheepfleeceweightadjustmentid, adjustment_name, ewe_age_2yr, ewe_age_3yr, ewe_age_4_5yr, ewe_age_6_7yr, ewe_age_8yr_up, source_reference, created, modified) VALUES ('e01faec9-8583-4161-a375-6f879349334b', 'Generic', '1.07', '1.02', '1.0', '1.03', '1.05', '2015 Vol. 8 edition of the Sheep Production Manual page 52', '2023-09-17 10:26:51', '2023-09-17 10:26:51');

INSERT INTO sheep_lambs_born_adjustment_table (id_sheeplambsbornadjustmentid, adjustment_name, ewe_age_1yr, ewe_age_2yr, ewe_age_3yr, ewe_age_4yr, ewe_age_5yr, ewe_age_6yr, ewe_age_7yr, ewe_age_8yr, ewe_age_9yr_up, source_reference, created, modified) VALUES ('a1cfcc4a-818d-46ff-b7ba-bf9f82634540', 'Generic', '1.48', '1.17', '1.05', '1.01', '1.0', '1.0', '1.02', '1.05', '1.13', '2015 Vol. 8 edition of the Sheep Production Manual page 52', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_lambs_born_adjustment_table (id_sheeplambsbornadjustmentid, adjustment_name, ewe_age_1yr, ewe_age_2yr, ewe_age_3yr, ewe_age_4yr, ewe_age_5yr, ewe_age_6yr, ewe_age_7yr, ewe_age_8yr, ewe_age_9yr_up, source_reference, created, modified) VALUES ('fa14e3f1-c152-4fff-bb4e-a70cf6a19b24', 'Targhee', '1.57', '1.24', '1.1', '1.03', '1.0', '0.99', '1.03', '1.03', '1.13', '2015 Vol. 8 edition of the Sheep Production Manual page 52', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_lambs_born_adjustment_table (id_sheeplambsbornadjustmentid, adjustment_name, ewe_age_1yr, ewe_age_2yr, ewe_age_3yr, ewe_age_4yr, ewe_age_5yr, ewe_age_6yr, ewe_age_7yr, ewe_age_8yr, ewe_age_9yr_up, source_reference, created, modified) VALUES ('c5206bad-f09a-44d7-9274-a936caa337b3', 'Suffolk', '1.34', '1.08', '1.01', '1.0', '1.0', '1.0', '1.0', '1.03', '1.12', '2015 Vol. 8 edition of the Sheep Production Manual page 52', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_lambs_born_adjustment_table (id_sheeplambsbornadjustmentid, adjustment_name, ewe_age_1yr, ewe_age_2yr, ewe_age_3yr, ewe_age_4yr, ewe_age_5yr, ewe_age_6yr, ewe_age_7yr, ewe_age_8yr, ewe_age_9yr_up, source_reference, created, modified) VALUES ('7200628e-324f-4333-bd96-005c038559ae', 'PolyPay', '1.52', '1.2', '1.05', '1.0', '1.0', '1.02', '1.02', '1.08', '1.13', '2015 Vol. 8 edition of the Sheep Production Manual page 52', '2023-09-17 10:26:51', '2023-09-17 10:26:51');

INSERT INTO sheep_weaning_adjustment_table (id_sheepweaningadjustmentid, adjustment_name, ewe_age_1yr, ewe_age_2yr, ewe_age_3_6yr, ewe_age_over_6yr, lamb_sex_ram, lamb_sex_ewe, lamb_sex_wether, birth_and_rear_11, birth_and_rear_12, birth_and_rear_21, birth_and_rear_22, birth_and_rear_31, birth_and_rear_32, birth_and_rear_33, source_reference, created, modified) VALUES ('1c723765-131e-411e-a050-73e429b13485', 'Generic', '1.14', '1.08', '1.0', '1.05', '0.91', '1.0', '0.97', '1.0', '1.17', '1.11', '1.21', '1.19', '1.29', '1.36', '2015 Vol. 8 edition of the Sheep Production Manual page 52', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_weaning_adjustment_table (id_sheepweaningadjustmentid, adjustment_name, ewe_age_1yr, ewe_age_2yr, ewe_age_3_6yr, ewe_age_over_6yr, lamb_sex_ram, lamb_sex_ewe, lamb_sex_wether, birth_and_rear_11, birth_and_rear_12, birth_and_rear_21, birth_and_rear_22, birth_and_rear_31, birth_and_rear_32, birth_and_rear_33, source_reference, created, modified) VALUES ('ea8898f0-df26-4953-a28f-d053dc5ce751', 'Targhee', '1.14', '1.08', '1.0', '1.02', '0.91', '1.0', '0.97', '1.0', '1.17', '1.12', '1.23', '1.2', '1.31', '1.36', '2015 Vol. 8 edition of the Sheep Production Manual page 52', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_weaning_adjustment_table (id_sheepweaningadjustmentid, adjustment_name, ewe_age_1yr, ewe_age_2yr, ewe_age_3_6yr, ewe_age_over_6yr, lamb_sex_ram, lamb_sex_ewe, lamb_sex_wether, birth_and_rear_11, birth_and_rear_12, birth_and_rear_21, birth_and_rear_22, birth_and_rear_31, birth_and_rear_32, birth_and_rear_33, source_reference, created, modified) VALUES ('f82e859f-cd7b-4ec9-a859-ff3a18c72b4f', 'Suffolk', '1.14', '1.05', '1.0', '1.06', '0.91', '1.0', '0.97', '1.0', '1.14', '1.11', '1.19', '1.17', '1.29', '1.38', '2015 Vol. 8 edition of the Sheep Production Manual page 52', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO sheep_weaning_adjustment_table (id_sheepweaningadjustmentid, adjustment_name, ewe_age_1yr, ewe_age_2yr, ewe_age_3_6yr, ewe_age_over_6yr, lamb_sex_ram, lamb_sex_ewe, lamb_sex_wether, birth_and_rear_11, birth_and_rear_12, birth_and_rear_21, birth_and_rear_22, birth_and_rear_31, birth_and_rear_32, birth_and_rear_33, source_reference, created, modified) VALUES ('0555f23d-853d-4629-96bb-352030955d36', 'Polypay', '1.0', '1.0', '1.0', '1.04', '0.93', '1.0', '0.97', '1.0', '1.1', '1.1', '1.18', '1.15', '1.24', '1.36', '2015 Vol. 8 edition of the Sheep Production Manual page 52', '2023-09-17 10:26:51', '2023-09-17 10:26:51');

INSERT INTO species_table (id_speciesid, species_common_name, species_generic_name, species_scientific_family, species_scientific_sub_family, species_scientific_name, early_male_breeding_age_days, early_female_breeding_age_days, early_gestation_length_days, late_gestation_length_days, typical_gestation_length_days, created, modified) VALUES ('3ca0b500-3f96-4342-8620-bfda6e900222', 'Sheep', 'Ovine', 'Bovidae', 'Caprinae', 'Ovis aries', '123', '153', '141', '159', '145', '2023-09-17 10:26:51', '2024-01-18 13:21:05');
INSERT INTO species_table (id_speciesid, species_common_name, species_generic_name, species_scientific_family, species_scientific_sub_family, species_scientific_name, early_male_breeding_age_days, early_female_breeding_age_days, early_gestation_length_days, late_gestation_length_days, typical_gestation_length_days, created, modified) VALUES ('3ea774ba-9103-410e-a904-d91a22b38276', 'Goat', 'Caprine', 'Bovidae', 'Caprinae', 'Capra hircus', '120', '120', '140', '160', '151', '2023-09-17 10:26:51', '2024-01-18 13:21:05');
INSERT INTO species_table (id_speciesid, species_common_name, species_generic_name, species_scientific_family, species_scientific_sub_family, species_scientific_name, early_male_breeding_age_days, early_female_breeding_age_days, early_gestation_length_days, late_gestation_length_days, typical_gestation_length_days, created, modified) VALUES ('93d8dd69-8d85-44e3-a757-9d215b4295be', 'Cattle', 'Bovine', 'Bovidae', 'Bovinae', 'Bos taurus', '234', '243', '278', '292', '283', '2023-09-17 10:26:51', '2024-01-18 13:21:05');
INSERT INTO species_table (id_speciesid, species_common_name, species_generic_name, species_scientific_family, species_scientific_sub_family, species_scientific_name, early_male_breeding_age_days, early_female_breeding_age_days, early_gestation_length_days, late_gestation_length_days, typical_gestation_length_days, created, modified) VALUES ('a4652a1b-b5fc-4d3a-a2b3-55b8843c33cf', 'Horse', 'Equine', 'Equidae', '', 'Equus caballus', '365', '365', '330', '342', '336', '2023-09-17 10:26:51', '2024-01-18 13:21:05');
INSERT INTO species_table (id_speciesid, species_common_name, species_generic_name, species_scientific_family, species_scientific_sub_family, species_scientific_name, early_male_breeding_age_days, early_female_breeding_age_days, early_gestation_length_days, late_gestation_length_days, typical_gestation_length_days, created, modified) VALUES ('67966e17-2e3d-44e3-9401-a2c6112fdbb4', 'Donkey', 'Equine', 'Equidae', '', 'Equus asinus', '365', '365', '335', '426', '365', '2023-09-17 10:26:51', '2024-01-18 13:21:05');
INSERT INTO species_table (id_speciesid, species_common_name, species_generic_name, species_scientific_family, species_scientific_sub_family, species_scientific_name, early_male_breeding_age_days, early_female_breeding_age_days, early_gestation_length_days, late_gestation_length_days, typical_gestation_length_days, created, modified) VALUES ('ce4876de-69c7-4e11-b123-c333d557eece', 'Pig', 'Porcine', 'Suidae', 'Suinae', 'Sus scrofa', '122', '122', '111', '115', '114', '2023-09-17 10:26:51', '2024-01-18 13:21:05');

INSERT INTO state_table (id_stateid, state_name, state_abbrev, id_countryid, state_display_order, created, modified) VALUES ('107f6631-e457-4c21-9a27-907a16c6cbf1', 'Alabama', 'AL', 'b41f2392-2517-459d-b074-464d6915fafa', '1', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO state_table (id_stateid, state_name, state_abbrev, id_countryid, state_display_order, created, modified) VALUES ('6e9c85bb-c09e-4541-9352-adbc11edd371', 'Alaska', 'AK', 'b41f2392-2517-459d-b074-464d6915fafa', '2', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO state_table (id_stateid, state_name, state_abbrev, id_countryid, state_display_order, created, modified) VALUES ('0217a37c-9438-4383-9dab-0682effc1ac1', 'Arizona', 'AZ', 'b41f2392-2517-459d-b074-464d6915fafa', '3', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO state_table (id_stateid, state_name, state_abbrev, id_countryid, state_display_order, created, modified) VALUES ('488384ff-09d0-48d8-b5aa-537a4b78adc0', 'Arkansas', 'AR', 'b41f2392-2517-459d-b074-464d6915fafa', '4', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO state_table (id_stateid, state_name, state_abbrev, id_countryid, state_display_order, created, modified) VALUES ('3f432960-e734-4f4e-8fe5-382383233aa2', 'California', 'CA', 'b41f2392-2517-459d-b074-464d6915fafa', '5', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO state_table (id_stateid, state_name, state_abbrev, id_countryid, state_display_order, created, modified) VALUES ('c06bee74-8e98-48f0-9a29-83fd1a76e2fd', 'Colorado', 'CO', 'b41f2392-2517-459d-b074-464d6915fafa', '6', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO state_table (id_stateid, state_name, state_abbrev, id_countryid, state_display_order, created, modified) VALUES ('df152a5f-a6a8-44b5-b0d0-e6b39d6c77b0', 'Connecticut', 'CT', 'b41f2392-2517-459d-b074-464d6915fafa', '7', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO state_table (id_stateid, state_name, state_abbrev, id_countryid, state_display_order, created, modified) VALUES ('899f20c5-a738-40bd-bbc5-de70dede6905', 'Delaware', 'DE', 'b41f2392-2517-459d-b074-464d6915fafa', '8', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO state_table (id_stateid, state_name, state_abbrev, id_countryid, state_display_order, created, modified) VALUES ('de424711-d05f-452f-863b-abb936f5f06d', 'District Of Columbia', 'DC', 'b41f2392-2517-459d-b074-464d6915fafa', '9', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO state_table (id_stateid, state_name, state_abbrev, id_countryid, state_display_order, created, modified) VALUES ('06106d63-399f-4a72-ac4d-a1fdf1d8825b', 'Florida', 'FL', 'b41f2392-2517-459d-b074-464d6915fafa', '10', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO state_table (id_stateid, state_name, state_abbrev, id_countryid, state_display_order, created, modified) VALUES ('e20238e1-3c69-4d74-94dc-5ec98fc422cd', 'Georgia', 'GA', 'b41f2392-2517-459d-b074-464d6915fafa', '11', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO state_table (id_stateid, state_name, state_abbrev, id_countryid, state_display_order, created, modified) VALUES ('b2095b36-c57e-4440-b682-fd76282a5519', 'Hawaii', 'HI', 'b41f2392-2517-459d-b074-464d6915fafa', '12', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO state_table (id_stateid, state_name, state_abbrev, id_countryid, state_display_order, created, modified) VALUES ('c575756c-dd2f-4eed-b761-939d4fe2c88b', 'Idaho', 'ID', 'b41f2392-2517-459d-b074-464d6915fafa', '13', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO state_table (id_stateid, state_name, state_abbrev, id_countryid, state_display_order, created, modified) VALUES ('8097b2e4-239a-4a53-994d-5c5b0223c21c', 'Illinois', 'IL', 'b41f2392-2517-459d-b074-464d6915fafa', '14', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO state_table (id_stateid, state_name, state_abbrev, id_countryid, state_display_order, created, modified) VALUES ('8568f999-b016-4920-a003-559ae0bdce2b', 'Indiana', 'IN', 'b41f2392-2517-459d-b074-464d6915fafa', '15', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO state_table (id_stateid, state_name, state_abbrev, id_countryid, state_display_order, created, modified) VALUES ('6e42c9cc-3757-4c02-99f2-8ad8b630602c', 'Iowa', 'IA', 'b41f2392-2517-459d-b074-464d6915fafa', '16', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO state_table (id_stateid, state_name, state_abbrev, id_countryid, state_display_order, created, modified) VALUES ('1ca9bbee-8ef3-47b1-9517-8764bc37f664', 'Kansas', 'KS', 'b41f2392-2517-459d-b074-464d6915fafa', '17', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO state_table (id_stateid, state_name, state_abbrev, id_countryid, state_display_order, created, modified) VALUES ('0db6b54e-a947-4eca-b64e-c65fce49f393', 'Kentucky', 'KY', 'b41f2392-2517-459d-b074-464d6915fafa', '18', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO state_table (id_stateid, state_name, state_abbrev, id_countryid, state_display_order, created, modified) VALUES ('c67b8ae1-3482-4100-bd25-93f0364d23b2', 'Louisiana', 'LA', 'b41f2392-2517-459d-b074-464d6915fafa', '19', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO state_table (id_stateid, state_name, state_abbrev, id_countryid, state_display_order, created, modified) VALUES ('fb3d5752-c327-47bf-ad89-46937fe799e2', 'Maine', 'ME', 'b41f2392-2517-459d-b074-464d6915fafa', '20', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO state_table (id_stateid, state_name, state_abbrev, id_countryid, state_display_order, created, modified) VALUES ('b97f8956-c1df-4999-a02e-46f0ca80670d', 'Maryland', 'MD', 'b41f2392-2517-459d-b074-464d6915fafa', '21', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO state_table (id_stateid, state_name, state_abbrev, id_countryid, state_display_order, created, modified) VALUES ('49d2cc86-cf0d-4c01-bdb1-6512d690a12f', 'Massachusetts', 'MA', 'b41f2392-2517-459d-b074-464d6915fafa', '22', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO state_table (id_stateid, state_name, state_abbrev, id_countryid, state_display_order, created, modified) VALUES ('4035f757-84cf-4d4e-8ad6-f77741808780', 'Michigan', 'MI', 'b41f2392-2517-459d-b074-464d6915fafa', '23', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO state_table (id_stateid, state_name, state_abbrev, id_countryid, state_display_order, created, modified) VALUES ('54c2f34c-f7e0-4865-a0fe-4de4b54c1731', 'Minnesota', 'MN', 'b41f2392-2517-459d-b074-464d6915fafa', '24', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO state_table (id_stateid, state_name, state_abbrev, id_countryid, state_display_order, created, modified) VALUES ('c1dbf739-c49e-4ac0-b59e-690b947c68ab', 'Mississippi', 'MS', 'b41f2392-2517-459d-b074-464d6915fafa', '25', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO state_table (id_stateid, state_name, state_abbrev, id_countryid, state_display_order, created, modified) VALUES ('9c651e1e-77be-4319-9040-110236b899c9', 'Missouri', 'MO', 'b41f2392-2517-459d-b074-464d6915fafa', '26', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO state_table (id_stateid, state_name, state_abbrev, id_countryid, state_display_order, created, modified) VALUES ('73fd1fcd-df47-4ce4-b9e4-0391e0560ba7', 'Montana', 'MT', 'b41f2392-2517-459d-b074-464d6915fafa', '27', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO state_table (id_stateid, state_name, state_abbrev, id_countryid, state_display_order, created, modified) VALUES ('7d28293e-55fd-4d69-a1d1-2879c6c9c08b', 'Nebraska', 'NE', 'b41f2392-2517-459d-b074-464d6915fafa', '28', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO state_table (id_stateid, state_name, state_abbrev, id_countryid, state_display_order, created, modified) VALUES ('3dbe0d30-22b8-4a72-8bf4-e6e437c10cbc', 'Nevada', 'NV', 'b41f2392-2517-459d-b074-464d6915fafa', '29', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO state_table (id_stateid, state_name, state_abbrev, id_countryid, state_display_order, created, modified) VALUES ('f8fb3881-7496-45b4-bd42-ae1e90e901df', 'New Hampshire', 'NH', 'b41f2392-2517-459d-b074-464d6915fafa', '30', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO state_table (id_stateid, state_name, state_abbrev, id_countryid, state_display_order, created, modified) VALUES ('a6cdb025-0506-4932-b96a-f8f9839ffb5f', 'New Jersey', 'NJ', 'b41f2392-2517-459d-b074-464d6915fafa', '31', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO state_table (id_stateid, state_name, state_abbrev, id_countryid, state_display_order, created, modified) VALUES ('fd4ecfbf-5e14-44ff-98a5-a7454fcbe478', 'New Mexico', 'NM', 'b41f2392-2517-459d-b074-464d6915fafa', '32', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO state_table (id_stateid, state_name, state_abbrev, id_countryid, state_display_order, created, modified) VALUES ('afcdb2d7-bcf0-4671-a048-2e643cdba903', 'New York', 'NY', 'b41f2392-2517-459d-b074-464d6915fafa', '33', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO state_table (id_stateid, state_name, state_abbrev, id_countryid, state_display_order, created, modified) VALUES ('d896bca0-f453-4d84-8529-ee65eb9d9ea3', 'North Carolina', 'NC', 'b41f2392-2517-459d-b074-464d6915fafa', '34', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO state_table (id_stateid, state_name, state_abbrev, id_countryid, state_display_order, created, modified) VALUES ('999bf35d-b709-48de-865f-55fad3d7d429', 'North Dakota', 'ND', 'b41f2392-2517-459d-b074-464d6915fafa', '35', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO state_table (id_stateid, state_name, state_abbrev, id_countryid, state_display_order, created, modified) VALUES ('cdf2157b-ea3f-44dc-81a6-83077a718d92', 'Ohio', 'OH', 'b41f2392-2517-459d-b074-464d6915fafa', '36', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO state_table (id_stateid, state_name, state_abbrev, id_countryid, state_display_order, created, modified) VALUES ('032eb88f-0392-4597-ab33-000102638e8a', 'Oklahoma', 'OK', 'b41f2392-2517-459d-b074-464d6915fafa', '37', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO state_table (id_stateid, state_name, state_abbrev, id_countryid, state_display_order, created, modified) VALUES ('dbdd1ff3-865a-4445-b0cf-409fa49a66ab', 'Oregon', 'OR', 'b41f2392-2517-459d-b074-464d6915fafa', '38', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO state_table (id_stateid, state_name, state_abbrev, id_countryid, state_display_order, created, modified) VALUES ('d3b57509-a6d5-4719-b931-0862af92f78c', 'Pennsylvania', 'PA', 'b41f2392-2517-459d-b074-464d6915fafa', '39', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO state_table (id_stateid, state_name, state_abbrev, id_countryid, state_display_order, created, modified) VALUES ('ce35a5ee-7400-4e7e-9bc3-0757b82462fa', 'Rhode Island', 'RI', 'b41f2392-2517-459d-b074-464d6915fafa', '40', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO state_table (id_stateid, state_name, state_abbrev, id_countryid, state_display_order, created, modified) VALUES ('1b49d8ca-5e51-4ab1-b608-7735a82fcb50', 'South Carolina', 'SC', 'b41f2392-2517-459d-b074-464d6915fafa', '41', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO state_table (id_stateid, state_name, state_abbrev, id_countryid, state_display_order, created, modified) VALUES ('b528bbd6-dd44-49c0-a7ff-83d4c2a22940', 'South Dakota', 'SD', 'b41f2392-2517-459d-b074-464d6915fafa', '42', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO state_table (id_stateid, state_name, state_abbrev, id_countryid, state_display_order, created, modified) VALUES ('abaec407-fa89-4256-a4cb-0fc0080e2d48', 'Tennessee', 'TN', 'b41f2392-2517-459d-b074-464d6915fafa', '43', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO state_table (id_stateid, state_name, state_abbrev, id_countryid, state_display_order, created, modified) VALUES ('ceefda93-0b8a-4559-bdd5-ba8a6f26ba7f', 'Texas', 'TX', 'b41f2392-2517-459d-b074-464d6915fafa', '44', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO state_table (id_stateid, state_name, state_abbrev, id_countryid, state_display_order, created, modified) VALUES ('2490a321-01dd-4e78-a5bd-b98a7a88a2c0', 'Utah', 'UT', 'b41f2392-2517-459d-b074-464d6915fafa', '45', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO state_table (id_stateid, state_name, state_abbrev, id_countryid, state_display_order, created, modified) VALUES ('af855dff-5253-4d71-b34e-e1bf6752001e', 'Vermont', 'VT', 'b41f2392-2517-459d-b074-464d6915fafa', '46', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO state_table (id_stateid, state_name, state_abbrev, id_countryid, state_display_order, created, modified) VALUES ('0d3675f5-d016-4f4b-b6f2-3dc9fd4db4ba', 'Virginia', 'VA', 'b41f2392-2517-459d-b074-464d6915fafa', '47', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO state_table (id_stateid, state_name, state_abbrev, id_countryid, state_display_order, created, modified) VALUES ('b8476af1-b78a-472f-96fe-b71a7ea8fa83', 'Washington', 'WA', 'b41f2392-2517-459d-b074-464d6915fafa', '48', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO state_table (id_stateid, state_name, state_abbrev, id_countryid, state_display_order, created, modified) VALUES ('e3670b08-3c83-42d3-a3dd-1be3f1fe1fbd', 'West Virginia', 'WV', 'b41f2392-2517-459d-b074-464d6915fafa', '49', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO state_table (id_stateid, state_name, state_abbrev, id_countryid, state_display_order, created, modified) VALUES ('881f5cff-949b-41e2-82b4-c0bd9b3a3212', 'Wisconsin', 'WI', 'b41f2392-2517-459d-b074-464d6915fafa', '50', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO state_table (id_stateid, state_name, state_abbrev, id_countryid, state_display_order, created, modified) VALUES ('83d990fb-4814-4276-8e11-238de577eaf5', 'Wyoming', 'WY', 'b41f2392-2517-459d-b074-464d6915fafa', '51', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO state_table (id_stateid, state_name, state_abbrev, id_countryid, state_display_order, created, modified) VALUES ('0b14204a-15e2-439f-9020-4855ae578273', 'Alberta', 'AB', 'dc23e18f-8a96-4828-b579-cd60331cd750', '52', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO state_table (id_stateid, state_name, state_abbrev, id_countryid, state_display_order, created, modified) VALUES ('03479360-91c6-46fb-a3dc-af491258308e', 'British Columbia', 'BC', 'dc23e18f-8a96-4828-b579-cd60331cd750', '53', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO state_table (id_stateid, state_name, state_abbrev, id_countryid, state_display_order, created, modified) VALUES ('66118c21-c610-4a38-856f-8f1de7ab585e', 'Manitoba', 'MB', 'dc23e18f-8a96-4828-b579-cd60331cd750', '54', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO state_table (id_stateid, state_name, state_abbrev, id_countryid, state_display_order, created, modified) VALUES ('450dffca-ee8d-40df-8fc8-ed4d58889d6d', 'New Brunswick', 'NB', 'dc23e18f-8a96-4828-b579-cd60331cd750', '55', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO state_table (id_stateid, state_name, state_abbrev, id_countryid, state_display_order, created, modified) VALUES ('ba707d89-5175-4298-b10b-44e762f3e0d5', 'Newfoundland', 'NL', 'dc23e18f-8a96-4828-b579-cd60331cd750', '56', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO state_table (id_stateid, state_name, state_abbrev, id_countryid, state_display_order, created, modified) VALUES ('6bd51c4f-fd6f-440d-9d9b-9cb02d8ea26b', 'Northwest Territories', 'NT', 'dc23e18f-8a96-4828-b579-cd60331cd750', '57', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO state_table (id_stateid, state_name, state_abbrev, id_countryid, state_display_order, created, modified) VALUES ('8b733b1d-3c2d-4cf8-bc37-17d8ed3e99ed', 'Nova Scotia', 'NS', 'dc23e18f-8a96-4828-b579-cd60331cd750', '58', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO state_table (id_stateid, state_name, state_abbrev, id_countryid, state_display_order, created, modified) VALUES ('3e8ca2ca-27dc-44ef-9000-bc8bd46c4d0c', 'Nunavut', 'NU', 'dc23e18f-8a96-4828-b579-cd60331cd750', '59', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO state_table (id_stateid, state_name, state_abbrev, id_countryid, state_display_order, created, modified) VALUES ('fb26610d-5bf6-4ca7-a5b9-b4de9154b669', 'Ontario', 'ON', 'dc23e18f-8a96-4828-b579-cd60331cd750', '60', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO state_table (id_stateid, state_name, state_abbrev, id_countryid, state_display_order, created, modified) VALUES ('d31e8916-da95-4d73-8bc7-af6138ad7950', 'Prince Edward Island', 'PE', 'dc23e18f-8a96-4828-b579-cd60331cd750', '61', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO state_table (id_stateid, state_name, state_abbrev, id_countryid, state_display_order, created, modified) VALUES ('1de892bd-0f59-4fdf-b118-005c4c53a8c0', 'Quebec', 'QC', 'dc23e18f-8a96-4828-b579-cd60331cd750', '62', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO state_table (id_stateid, state_name, state_abbrev, id_countryid, state_display_order, created, modified) VALUES ('d504ca52-80a5-4c77-890e-505a0b427823', 'Saskatchewan', 'SK', 'dc23e18f-8a96-4828-b579-cd60331cd750', '63', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO state_table (id_stateid, state_name, state_abbrev, id_countryid, state_display_order, created, modified) VALUES ('0f13683e-55a7-4f02-ba6e-b5dc6f4eeb99', 'Yukon', 'YT', 'dc23e18f-8a96-4828-b579-cd60331cd750', '64', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO state_table (id_stateid, state_name, state_abbrev, id_countryid, state_display_order, created, modified) VALUES ('6d5b8188-9b0a-4585-b3ec-e34a2b6322c6', 'Devon', 'DEV', '3cbe355a-b195-4ec2-aad6-e5ec3b5a12a7', '65', '2023-11-26 11:36:18', '2023-11-26 11:36:18');
INSERT INTO state_table (id_stateid, state_name, state_abbrev, id_countryid, state_display_order, created, modified) VALUES ('f00dd2ae-6394-45e0-9ada-4fe397f972e8', 'Buckinghamshire', 'BKM', '3cbe355a-b195-4ec2-aad6-e5ec3b5a12a7', '66', '2023-11-26 11:36:18', '2023-11-26 11:36:18');
INSERT INTO state_table (id_stateid, state_name, state_abbrev, id_countryid, state_display_order, created, modified) VALUES ('fdc434bf-a1d1-48fb-b650-854e06898f6c', 'Gwynedd', 'GWN', '3cbe355a-b195-4ec2-aad6-e5ec3b5a12a7', '67', '2023-11-26 11:36:18', '2023-11-26 11:36:18');
INSERT INTO state_table (id_stateid, state_name, state_abbrev, id_countryid, state_display_order, created, modified) VALUES ('4623d520-da11-4316-81b8-4435ec1fc4be', 'Somerset', 'SOM', '3cbe355a-b195-4ec2-aad6-e5ec3b5a12a7', '68', '2023-11-26 11:36:18', '2023-11-26 11:36:18');
INSERT INTO state_table (id_stateid, state_name, state_abbrev, id_countryid, state_display_order, created, modified) VALUES ('565f65df-797f-472e-85ec-fc08b90ad366', 'Breconshire', 'BRE', '3cbe355a-b195-4ec2-aad6-e5ec3b5a12a7', '69', '2024-01-08 07:15:26', '2024-01-08 07:15:26');

INSERT INTO tissue_sample_container_type_table (id_tissuesamplecontainertypeid, tissue_sample_container_name, tissue_sample_container_abbrev, tissue_sample_container_display_order, created, modified) VALUES ('526cec5c-5761-49b0-832c-cd9dae3288cb', 'Purple Top Tube', 'Purple Top', '1', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO tissue_sample_container_type_table (id_tissuesamplecontainertypeid, tissue_sample_container_name, tissue_sample_container_abbrev, tissue_sample_container_display_order, created, modified) VALUES ('a37f432c-0b37-45f4-b0ca-79de6e76042e', 'Red Top Tube', 'Red Top', '2', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO tissue_sample_container_type_table (id_tissuesamplecontainertypeid, tissue_sample_container_name, tissue_sample_container_abbrev, tissue_sample_container_display_order, created, modified) VALUES ('cd94c4de-0bf6-4577-8908-00f5ed66cc47', 'AllFlex TSU', 'TSU', '3', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO tissue_sample_container_type_table (id_tissuesamplecontainertypeid, tissue_sample_container_name, tissue_sample_container_abbrev, tissue_sample_container_display_order, created, modified) VALUES ('462ca2bb-5d2c-4762-9d88-cc9819ae98ba', 'Formalin Preservative', 'Formalin', '4', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO tissue_sample_container_type_table (id_tissuesamplecontainertypeid, tissue_sample_container_name, tissue_sample_container_abbrev, tissue_sample_container_display_order, created, modified) VALUES ('56e50cb9-4f47-49fc-88af-72a13da16349', 'Whirl-Pak® Sample Bag', 'Whirl-Pak®', '5', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO tissue_sample_container_type_table (id_tissuesamplecontainertypeid, tissue_sample_container_name, tissue_sample_container_abbrev, tissue_sample_container_display_order, created, modified) VALUES ('353f651f-4d90-43e2-b8b9-6221540d1167', 'Trich Tube', 'Trich', '6', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO tissue_sample_container_type_table (id_tissuesamplecontainertypeid, tissue_sample_container_name, tissue_sample_container_abbrev, tissue_sample_container_display_order, created, modified) VALUES ('904d2eef-b13b-4d88-8a06-1cb727d79904', 'Plain Tube', 'Plain', '7', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO tissue_sample_container_type_table (id_tissuesamplecontainertypeid, tissue_sample_container_name, tissue_sample_container_abbrev, tissue_sample_container_display_order, created, modified) VALUES ('0ffa1173-a153-44ea-8005-83bce6df0c4e', 'Blue Top Tube', 'Blue Top', '8', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO tissue_sample_container_type_table (id_tissuesamplecontainertypeid, tissue_sample_container_name, tissue_sample_container_abbrev, tissue_sample_container_display_order, created, modified) VALUES ('82383730-de9b-4566-b7f6-9a04e8dffc78', 'Yellow Top Tube', 'Yellow Top', '9', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO tissue_sample_container_type_table (id_tissuesamplecontainertypeid, tissue_sample_container_name, tissue_sample_container_abbrev, tissue_sample_container_display_order, created, modified) VALUES ('8168413a-7ff9-49d2-830d-dd697756659c', 'White Top Tube', 'White Top', '10', '2024-02-23 13:40:13', '2024-02-23 13:40:13');
INSERT INTO tissue_sample_container_type_table (id_tissuesamplecontainertypeid, tissue_sample_container_name, tissue_sample_container_abbrev, tissue_sample_container_display_order, created, modified) VALUES ('263d5e0e-caee-416e-a2b8-3671db36270a', 'Ziplock plastic bag', 'Plastic Bag', '11', '2024-09-30 14:08:10', '2024-09-30 14:08:10');

INSERT INTO tissue_sample_type_table (id_tissuesampletypeid, tissue_sample_type_name, tissue_sample_type_abbrev, tissue_sample_type_display_order, created, modified) VALUES ('e0988535-f057-4696-b324-61d8a7fe09f9', 'Blood', 'Bl', '1', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO tissue_sample_type_table (id_tissuesampletypeid, tissue_sample_type_name, tissue_sample_type_abbrev, tissue_sample_type_display_order, created, modified) VALUES ('ae1e540e-4b62-4a15-9e9b-d1ff1bdf6675', 'Ear Punch', 'Ear', '2', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO tissue_sample_type_table (id_tissuesampletypeid, tissue_sample_type_name, tissue_sample_type_abbrev, tissue_sample_type_display_order, created, modified) VALUES ('73e43494-f73c-4512-a7a5-9579393a9742', 'Hair', 'Hair', '3', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO tissue_sample_type_table (id_tissuesampletypeid, tissue_sample_type_name, tissue_sample_type_abbrev, tissue_sample_type_display_order, created, modified) VALUES ('53836915-d1b9-435d-819d-9da970670142', 'Feces', 'Fec', '4', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO tissue_sample_type_table (id_tissuesampletypeid, tissue_sample_type_name, tissue_sample_type_abbrev, tissue_sample_type_display_order, created, modified) VALUES ('6938ca9f-d341-4d3f-8a71-ba83b93bbe02', 'Milk', 'M', '5', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO tissue_sample_type_table (id_tissuesampletypeid, tissue_sample_type_name, tissue_sample_type_abbrev, tissue_sample_type_display_order, created, modified) VALUES ('6e508e4e-c892-46d9-a1b0-04ec845320dd', 'Urine', 'Ur', '6', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO tissue_sample_type_table (id_tissuesampletypeid, tissue_sample_type_name, tissue_sample_type_abbrev, tissue_sample_type_display_order, created, modified) VALUES ('3ceb2809-f6c8-4a12-a15e-95278eeb6b9e', 'Lung', 'Lung', '7', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO tissue_sample_type_table (id_tissuesampletypeid, tissue_sample_type_name, tissue_sample_type_abbrev, tissue_sample_type_display_order, created, modified) VALUES ('7f68bb3e-4043-4cdb-a2b2-49f52c0e9122', 'Liver', 'Liv', '8', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO tissue_sample_type_table (id_tissuesampletypeid, tissue_sample_type_name, tissue_sample_type_abbrev, tissue_sample_type_display_order, created, modified) VALUES ('4e2817bf-d847-4bf9-95a4-c372a6c427c0', 'Lymph', 'Lym', '9', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO tissue_sample_type_table (id_tissuesampletypeid, tissue_sample_type_name, tissue_sample_type_abbrev, tissue_sample_type_display_order, created, modified) VALUES ('2d4690c7-1df8-4a30-beb2-4da14835d3d5', 'Intestine', 'Int', '10', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO tissue_sample_type_table (id_tissuesampletypeid, tissue_sample_type_name, tissue_sample_type_abbrev, tissue_sample_type_display_order, created, modified) VALUES ('346fe13e-b5e1-4e60-9643-5de7ea0ea698', 'Kidney', 'Kid', '11', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO tissue_sample_type_table (id_tissuesampletypeid, tissue_sample_type_name, tissue_sample_type_abbrev, tissue_sample_type_display_order, created, modified) VALUES ('ad3f6b83-249e-425f-956e-4835975a6565', 'Brain', 'Br', '12', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO tissue_sample_type_table (id_tissuesampletypeid, tissue_sample_type_name, tissue_sample_type_abbrev, tissue_sample_type_display_order, created, modified) VALUES ('05c9d1e4-fd89-45e1-9be6-36c7af121edd', 'Fetus', 'Fet', '13', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO tissue_sample_type_table (id_tissuesampletypeid, tissue_sample_type_name, tissue_sample_type_abbrev, tissue_sample_type_display_order, created, modified) VALUES ('1e964fe9-4e98-4605-ba4e-166387581715', 'Whole Animal', 'Whole Animal', '14', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO tissue_sample_type_table (id_tissuesampletypeid, tissue_sample_type_name, tissue_sample_type_abbrev, tissue_sample_type_display_order, created, modified) VALUES ('ed34bba6-80ad-42aa-a349-ef3d00165b0f', 'Preputial Scraping', 'Preputial', '15', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO tissue_sample_type_table (id_tissuesampletypeid, tissue_sample_type_name, tissue_sample_type_abbrev, tissue_sample_type_display_order, created, modified) VALUES ('d75e9ebb-cd30-4ea4-b25b-719f58e57b80', 'Semen', 'Sem', '16', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO tissue_sample_type_table (id_tissuesampletypeid, tissue_sample_type_name, tissue_sample_type_abbrev, tissue_sample_type_display_order, created, modified) VALUES ('6e91db9a-9969-4010-8ca9-eb692c047a91', 'Wool', 'Wool', '17', '2024-05-03 09:07:00', '2024-05-03 09:07:00');
INSERT INTO tissue_sample_type_table (id_tissuesampletypeid, tissue_sample_type_name, tissue_sample_type_abbrev, tissue_sample_type_display_order, created, modified) VALUES ('f7537792-e797-44d5-9052-d90235668d9d', 'Foot Swab', 'Foot Swab', '18', '2024-07-22 07:51:18', '2024-07-22 07:51:18');
INSERT INTO tissue_sample_type_table (id_tissuesampletypeid, tissue_sample_type_name, tissue_sample_type_abbrev, tissue_sample_type_display_order, created, modified) VALUES ('20358133-ce44-4340-8e1e-d5631d7e25f2', 'Abscess Swab', 'Abscess', '19', '2024-09-30 14:08:10', '2024-09-30 14:08:10');
INSERT INTO tissue_sample_type_table (id_tissuesampletypeid, tissue_sample_type_name, tissue_sample_type_abbrev, tissue_sample_type_display_order, created, modified) VALUES ('3311d4fa-f0f4-4586-bd28-f69a357a6908', 'Cyst', 'Cyst', '20', '2024-09-30 14:08:10', '2024-09-30 14:08:10');
INSERT INTO tissue_sample_type_table (id_tissuesampletypeid, tissue_sample_type_name, tissue_sample_type_abbrev, tissue_sample_type_display_order, created, modified) VALUES ('47670de9-a9c2-4213-90be-9f5dc13e4965', 'Unknown', 'Unk', '21', '2024-09-30 14:08:10', '2024-09-30 14:08:10');

INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('bf785162-dd52-4ce9-99ec-bf4cee0a7187', 'Flock 54 DNA Analysis', 'Flock54', '1', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('5297b99b-1b81-4799-9bae-5c5ec53206b3', 'Scrapie Codons', 'Scrapie', '2', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('3f1bd9d1-f881-42e4-9eb5-4772def2a4b9', 'Illumina OvineSNP50', 'OvineSNP50', '67', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('9c162570-21eb-4262-b887-c58604690366', 'Axiom Ovine Genotyping Array', 'Axiom51SNP', '16', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('c83904b7-fcbb-4437-9a16-14a78bbd61f5', 'NSIP Genomics', 'NSIP DNA', '10', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('818dc911-2333-4182-a54a-aea712a6c568', 'Anaplasmosis ELISA', 'Anaplas ELISA', '13', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('93307c34-d37e-4b62-936f-b530cc6c5ee6', 'Blue Tongue AGID', 'BT AGID', '25', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('69390116-d1d9-4f7d-8e09-a3d05170b100', 'Blue Tongue ELISA', 'BT ELISA', '26', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('d01d059c-b019-414b-9876-27b0326a3b3b', 'Bovine Leukosis ELISA', 'BL ELISA', '27', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('e347b954-cc2c-456d-8f2f-ab5560ff8929', 'Bovine Viral Diarrhea ELISA', 'BVD ELISA', '28', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('024e0120-cbce-4a4b-bb4e-226b3a99f388', 'Brucellosi sp.', 'Brucellosi', '35', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('d71ee472-081b-48e8-8eb6-e479bcc4c0e3', 'B. abortis', 'B. abortis', '17', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('886dc01f-c291-4b43-afa0-1b81d2d76885', 'B. canis', 'B. canis', '18', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('eb3076ac-703a-4646-92eb-a969da42c9af', 'B. melitensis', 'B. melitensis', '19', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('4b0c438c-ce11-49a0-911f-d1b1a03e62b1', 'B. ovis ELISA', 'B. ovis ELISA', '5', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('f1f5a2c4-cb48-47e3-821a-836aae417ce8', 'B. suis', 'B. suis', '20', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('676176ba-d305-4173-af52-4b64c99b3940', 'Johnes ELISA', 'Johne\'s ELISA', '69', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('70cd5d2f-1b60-4bdd-9b6a-f4fd41f41472', 'Johnes PCR', 'Johne\'s PCR', '70', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('d37cd172-54da-416e-a60b-24a8d095ec1d', 'Pseudorabies ELISA', 'Pseudorabies ELISA', '82', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('9234114b-b6c2-485c-8db2-8aafa24b4782', 'CAE Elisa', 'CAE Elisa', '36', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('4ee2b55d-1992-4501-922a-c7a474852637', 'Tritrichomonas foetus PCR Pooled', 'Trich Pooled', '8', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('ff62f085-e63c-4d5e-9302-df51970afa28', 'Tritrichomonas foetus PCR', 'Trich PCR', '7', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('078e723e-5077-46dd-947d-dbac74eed606', 'Fecal Egg Count', 'FEC', '4', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('293644ad-0e45-4c44-9a23-f31f9bb1a890', 'Fecal Egg Count McMasters', 'FEC M', '64', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('7b2cb8ff-8c91-43f6-b13c-f8d1c7c1b540', 'Semen Analysis', 'Semen', '3', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('389328e7-b92b-46ff-99e5-71bc948c361e', 'FEC Strongyles', 'FEC Strongyles', '61', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('4534eea0-2cd8-48d3-88bd-27ecba4b85ec', 'FEC Nematodirus', 'FEC Nematodirus', '60', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('ba52359e-09df-43d6-83f7-5d5124d1778d', 'FEC Trichuris spp', 'FEC Trichuris spp', '63', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('fa620629-d16a-4cb1-b194-957d19bdd18b', 'FEC Capillarid', 'FEC Capillarid', '57', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('ef945404-5ac8-4a54-9e6c-aa19ecd1365c', 'FEC Moniezia', 'FEC Moniezia', '59', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('d578378b-2bbd-471c-bec3-0458f0032d7f', 'FEC Elmeria', 'FEC Elmeria', '58', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('2c73c664-4217-4eff-be78-40f4a9a8956d', 'FEC Strongyloides', 'FEC Strongyloides', '62', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('1e87a1ad-5414-4b3a-b56c-9f681346d5e7', 'GGP Ovine 50K SNP', 'GGP 50K SNP', '9', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('cc134b86-4b4f-475d-9ffc-8064083f185b', 'NAGP Storage', 'NAGP', '76', '2024-02-18 14:37:57', '2024-02-18 14:37:57');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('95e921fc-b268-49cb-a747-961f3ee1c1be', 'Milk Culture', 'Milk Culture', '74', '2024-06-27 07:25:08', '2024-06-27 07:25:08');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('a07ba1c3-6d76-42cb-98f9-75816acbf8ac', 'Footrot', 'Footrot', '75', '2024-07-22 07:51:18', '2024-07-22 07:51:18');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('65db037e-3753-4063-b854-dcee70655adb', 'FEC Pooled', 'FEC Pooled', '37', '2024-07-22 07:51:18', '2024-07-22 07:51:18');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('c329e31a-69aa-4008-b3ba-a365be342665', 'Enteric Microbes', 'Enteric Microbes', '39', '2024-07-22 07:51:18', '2024-07-22 07:51:18');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('63a78fff-74fa-4eb1-b8f7-0e46bf89e130', 'Clostridium Fecal Culture', 'Clostridium Culture', '44', '2024-06-27 07:25:08', '2024-06-27 07:25:08');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('a07c6301-3571-45cb-a085-721199c46d2a', 'Necropsy', 'Necropsy', '100', '2024-09-30 14:08:10', '2024-09-30 14:08:10');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('c16e9e39-c01b-4696-b06f-c891aa5e933b', 'Tularemia PCR', 'Tularemia PCR', '89', '2024-06-27 07:25:08', '2024-06-27 07:25:08');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('4c40bd06-65d2-4a52-a6f7-dd8edce9ae2c', 'Yersinia pestis PCR', 'Yersinia PCR', '95', '2024-06-27 07:25:08', '2024-06-27 07:25:08');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('19fcaf3e-975b-4d7a-972e-9fdef84f47db', 'Leptospirosis 5 Mat Panel', 'Lepto 5 Mat', '71', '2024-06-27 07:25:08', '2024-06-27 07:25:08');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('04f55781-2358-40f7-8483-8c31c985e2e0', 'Leptospirosis PCR', 'Lepto PCR', '72', '2024-06-27 07:25:08', '2024-06-27 07:25:08');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('98204256-8e3a-4bf9-a960-0d970dd3f31a', 'Johnes AGID', 'Johnes AGID', '68', '2024-06-27 07:25:08', '2024-06-27 07:25:08');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('54829877-1fd8-4cf7-a607-a14784b085b0', 'Copper', 'Copper', '45', '2024-06-27 07:25:08', '2024-06-27 07:25:08');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('c103410f-9a2c-450d-961d-147fe35e2de3', 'Selenium', 'Selenium', '86', '2024-06-27 07:25:08', '2024-06-27 07:25:08');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('d7956dc6-2374-46fd-a073-a326b3293594', 'Vitamin A', 'Vit A', '91', '2024-06-27 07:25:08', '2024-06-27 07:25:08');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('9bd61ad9-5ec3-4112-9be6-101e81f7837d', 'Vitamin E', 'Vit E', '92', '2024-06-27 07:25:08', '2024-06-27 07:25:08');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('205479df-cad6-4717-9a80-112d5f908060', 'CBC', 'CBC', '40', '2024-06-27 07:25:08', '2024-06-27 07:25:08');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('0f585f0e-28ad-47a1-a187-1b5e547bd647', 'OPP ELISA', 'OPP ELISA', '78', '2024-06-27 07:25:08', '2024-06-27 07:25:08');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('09979d11-3a26-4650-9755-620408ce9015', 'OPP AGID', 'OPP AGID', '77', '2024-06-27 07:25:08', '2024-06-27 07:25:08');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('c9409974-d393-4856-939d-298be7b989f8', 'Cytology', 'Cytology', '46', '2024-06-27 07:25:08', '2024-06-27 07:25:08');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('b9e6584f-84a8-47d3-bf28-9caf07b1006e', 'Urinalysis', 'Urinalysis', '90', '2024-06-27 07:25:08', '2024-06-27 07:25:08');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('d4d07e6f-ea58-4f4e-a018-129bb5ad7a28', 'Chemistry SADP', 'Chemistry SADP', '42', '2024-06-27 07:25:08', '2024-06-27 07:25:08');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('f0fb2524-3e5d-4cc3-ae37-54fdfa4c0f03', 'Chemistry EDP', 'Chemistry EDP', '41', '2024-06-27 07:25:08', '2024-06-27 07:25:08');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('303c99a1-c009-4131-afa5-adc0556c1022', 'Rabies FAS', 'Rabies FAS', '83', '2024-06-27 07:25:08', '2024-06-27 07:25:08');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('cf935f14-64c0-4ea1-bfde-e5132f957d90', 'EHD AGID', 'EHD AGID', '48', '2024-06-27 07:25:08', '2024-06-27 07:25:08');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('93656cbc-034c-4cd0-9ccf-52f5de698797', 'EHD PCR', 'EHD PCR', '49', '2024-06-27 07:25:08', '2024-06-27 07:25:08');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('1d1723f5-b161-47dc-b2fe-ef23f6478a64', 'BRSV FA', 'BRSV FA', '31', '2024-06-27 07:25:08', '2024-06-27 07:25:08');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('695f4e6a-c43e-4743-923a-c7b7617a86df', 'BRSV PCR', 'BRSV PCR', '32', '2024-06-27 07:25:08', '2024-06-27 07:25:08');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('75477619-7f90-4b1d-a931-cd56166536b7', 'BRSV SN', 'BRSV SN', '33', '2024-06-27 07:25:08', '2024-06-27 07:25:08');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('36821200-b6c9-4b5c-bc33-4d1a6891d697', 'BRSV VI', 'BRSV VI', '34', '2024-06-27 07:25:08', '2024-06-27 07:25:08');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('a7800b0a-9a40-468f-a92e-d873f3091673', 'BHV (IBR) FA', 'BHV (IBR) FA', '22', '2024-06-27 07:25:08', '2024-06-27 07:25:08');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('5b8b6cbb-2009-4371-9670-c057ed18ec94', 'BHV (IBR) PCR', 'BHV (IBR) PCR', '23', '2024-06-27 07:25:08', '2024-06-27 07:25:08');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('f2d53b67-848d-461f-a674-f4825a445b7f', 'BHV (IBR) SN', 'BHV (IBR) SN', '24', '2024-06-27 07:25:08', '2024-06-27 07:25:08');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('c18734c8-49bb-4666-8277-188a64cb245a', 'WNV IgM ELISA', 'WNV IgM ELISA', '93', '2024-06-27 07:25:08', '2024-06-27 07:25:08');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('ae2c931f-c1f9-432e-81a0-6738642b4ff1', 'WNV PCR', 'WNV PCR', '94', '2024-06-27 07:25:08', '2024-06-27 07:25:08');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('2db090a0-df0b-4f51-a91b-b783a675746c', 'EHV PCR 1 & 4', 'EHV PCR 1 & 4', '50', '2024-06-27 07:25:08', '2024-06-27 07:25:08');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('806b85ef-e0b1-41ed-b389-0411bfc1f552', 'EHV PCR 3', 'EHV PCR 3', '51', '2024-06-27 07:25:08', '2024-06-27 07:25:08');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('fec99353-a710-48a8-ad34-8d814a6efcc3', 'Encephalitis EEEV', 'Encephalitis EEEV', '54', '2024-06-27 07:25:08', '2024-06-27 07:25:08');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('4ed1caed-645c-44a8-b6ce-0aa6eba0cc14', 'Encephalitis VEEV', 'Encephalitis VEEV', '55', '2024-06-27 07:25:08', '2024-06-27 07:25:08');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('88e16888-74e7-41a8-9d8f-160248308009', 'Encephalitis WEEV', 'Encephalitis WEEV', '56', '2024-06-27 07:25:08', '2024-06-27 07:25:08');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('be96640e-b5b3-4c91-9fa7-4ba75b01b294', 'EIA AGID', 'EIA AGID', '52', '2024-06-27 07:25:08', '2024-06-27 07:25:08');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('a4cf4bb9-e1f8-414c-9257-2badbf13ef6d', 'EIA ELISA', 'EIA ELISA', '53', '2024-06-27 07:25:08', '2024-06-27 07:25:08');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('e5118e51-3432-4893-b818-88686f41a4b5', 'Ruminant Pregnancy ELISA', 'Ruminant Preg ELISA', '85', '2024-06-27 07:25:08', '2024-06-27 07:25:08');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('6fe8ff03-eadb-475e-b1ba-b331a9886d52', 'Fungal Culture', 'Fungal Culture', '65', '2024-06-27 07:25:08', '2024-06-27 07:25:08');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('8074a43d-04b3-4375-8f50-47c03e85901d', 'Phenobarbital CLIA', 'Phenobarbital CLIA', '79', '2024-06-27 07:25:08', '2024-06-27 07:25:08');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('78c10e4c-aa87-43b8-b8c9-26a2ef67cfc8', 'Total T4 CLIA', 'Total T4 CLIA', '87', '2024-06-27 07:25:08', '2024-06-27 07:25:08');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('11ef78d0-4044-4c1a-b048-b10a48203ad1', 'Basal Cortisol CLA', 'Basal Cortisol CLA', '21', '2024-06-27 07:25:08', '2024-06-27 07:25:08');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('8450f3d5-1da7-4352-914e-e3f7e1978cea', 'Tritrichomonas foetus Culture', 'TRICH Culture', '88', '2024-06-27 07:25:08', '2024-06-27 07:25:08');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('0586d8e1-9f0b-48be-94e0-0aa1579e22c9', 'Bovine Viral Diarrhea PCR Indiv', 'BVD PCR Indiv', '29', '2024-06-27 07:25:08', '2024-06-27 07:25:08');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('5c961bf3-f160-4bcb-b394-038318e0206a', 'Bovine Viral Diarrhea PCR Pooled', 'BVD PCR Pooled', '30', '2024-06-27 07:25:08', '2024-06-27 07:25:08');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('42c83e87-9bba-4e5b-949f-a5dcc324eed2', 'B. ovis PCR', 'B. ovis PCR', '6', '2024-06-27 07:25:08', '2024-06-27 07:25:08');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('0f6f813d-aa80-4931-835a-395f2ad74b7a', 'Chlamydophila PCR', 'Chlamydophila PCR', '43', '2024-06-27 07:25:08', '2024-06-27 07:25:08');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('2562b9f7-b8fe-43ca-b183-bc97531f73ed', 'Pinworm', 'Pinworm', '80', '2024-06-27 07:25:08', '2024-06-27 07:25:08');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('c6956e91-4791-498b-8d1c-4e20199e43ab', 'Piroplasmosis ELISA', 'Piroplasmosis ELISA', '81', '2024-06-27 07:25:08', '2024-06-27 07:25:08');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('9086f8a7-421d-4600-8dbe-a4e6384d9928', 'Liver Panel', 'Liver Panel', '73', '2024-06-27 07:25:08', '2024-06-27 07:25:08');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('f84e14bc-35dc-48e6-9a77-9845dc5565c5', 'Giardia PCR', 'Giardia PCR', '66', '2024-06-27 07:25:08', '2024-06-27 07:25:08');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('af9c1b99-5a92-409b-b309-b4524ef83500', 'Antibiotic Susceptibility', 'Antibiotic Suscept.', '15', '2024-06-27 07:25:08', '2024-06-27 07:25:08');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('6cfeb891-3a4b-40d1-b740-55fdccf65a8c', 'Abortion Serology Panel', 'Abortion Panel', '12', '2024-06-27 07:25:08', '2024-06-27 07:25:08');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('392860f5-968f-4a5c-8df9-18c96f8d7875', 'Respiratory Serology Panel', 'Respiratory Panel', '84', '2024-06-27 07:25:08', '2024-06-27 07:25:08');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('657d3a79-3177-41a5-bd45-666bc43db388', 'Diarrhea Screen', 'Diarrhea Screen', '47', '2024-06-27 07:25:08', '2024-06-27 07:25:08');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('752476db-35c3-489c-9240-4a3d0f48cdde', 'Abortion Screen', 'Abortion Screen', '11', '2024-06-27 07:25:08', '2024-06-27 07:25:08');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('bfa4e59d-b20a-4710-bc0b-277a0745eabf', 'Campylobacter Culture', 'Campylobacter Culture', '38', '2024-06-27 07:25:08', '2024-06-27 07:25:08');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('54dae690-dcfc-4c88-a348-b2352090629f', 'Anthrax PCR', 'Anthrax PCR', '14', '2024-06-27 07:25:08', '2024-06-27 07:25:08');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('969122cf-d4fc-41fb-9d61-fe947dfa13f6', 'Parasite Drug Resistance', 'Parasite Drug Resit.', '96', '2024-07-22 07:51:18', '2024-07-22 07:51:18');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('8aae6613-0fbf-4a14-ad3d-e1793858f181', 'Storage', 'Storage', '97', '2024-07-22 07:51:18', '2024-07-22 07:51:18');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('e77f6b87-692f-45b3-8708-053a7dab420c', 'Parasite Identification', 'Parasite ID', '98', '2024-09-30 14:08:10', '2024-09-30 14:08:10');
INSERT INTO tissue_test_table (id_tissuetestid, tissue_test_name, tissue_test_abbrev, tissue_test_display_order, created, modified) VALUES ('530e90d5-9e80-447d-b630-80f4b307a3d7', 'Histopathology', 'Histopath', '99', '2024-09-30 14:08:10', '2024-09-30 14:08:10');

INSERT INTO transfer_reason_table (id_transferreasonid, transfer_reason, id_registry_id_companyid, transfer_reason_display_order, created, modified) VALUES ('2d3e0aed-84c9-48e8-b11f-00fad83288c6', 'Sold Breeding', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', '1', '2024-02-28 09:20:18', '2024-02-28 09:20:18');
INSERT INTO transfer_reason_table (id_transferreasonid, transfer_reason, id_registry_id_companyid, transfer_reason_display_order, created, modified) VALUES ('b289b13c-78a4-44fc-897f-8438efa02dad', 'Sold Meat', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', '2', '2024-02-28 09:20:18', '2024-02-28 09:20:18');
INSERT INTO transfer_reason_table (id_transferreasonid, transfer_reason, id_registry_id_companyid, transfer_reason_display_order, created, modified) VALUES ('07651217-bf40-4bdd-a63d-d4c484cbc9df', 'Sold Unregistered', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', '3', '2024-02-28 09:20:18', '2024-02-28 09:20:18');
INSERT INTO transfer_reason_table (id_transferreasonid, transfer_reason, id_registry_id_companyid, transfer_reason_display_order, created, modified) VALUES ('58d08bf7-5d1f-4dda-80a7-009bbfe7084f', 'Natural Addition', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', '4', '2024-02-28 09:20:18', '2024-02-28 09:20:18');
INSERT INTO transfer_reason_table (id_transferreasonid, transfer_reason, id_registry_id_companyid, transfer_reason_display_order, created, modified) VALUES ('b0d6f22f-a817-4bbc-9af2-a5d41f158efb', 'Sold Auction', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', '5', '2024-03-22 13:43:23', '2024-03-22 13:43:23');
INSERT INTO transfer_reason_table (id_transferreasonid, transfer_reason, id_registry_id_companyid, transfer_reason_display_order, created, modified) VALUES ('48c176c4-61d8-434c-8abb-dfe19e7d849d', 'Sold Showing', 'ed382247-5cef-48ea-b7fe-b09491dc9ad6', '6', '2024-04-29 14:57:09', '2024-04-29 14:57:09');

INSERT INTO units_table (id_unitsid, units_name, units_abbrev, id_unitstypeid, units_display_order, created, modified) VALUES ('fe4678ef-c2a0-470e-950b-b25088867ed6', 'Decimal Pounds', 'lbs', '26a0a6c1-01a9-42f4-9601-53e9e03bde71', '1', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO units_table (id_unitsid, units_name, units_abbrev, id_unitstypeid, units_display_order, created, modified) VALUES ('8c8ac721-84d3-4358-902c-1c78771d04d6', 'Kilograms', 'kg', '26a0a6c1-01a9-42f4-9601-53e9e03bde71', '2', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO units_table (id_unitsid, units_name, units_abbrev, id_unitstypeid, units_display_order, created, modified) VALUES ('d832ca99-4a89-4051-b20c-fddc05c179df', 'Inches', 'in', 'b7bc82f7-c97d-4cbc-8c9f-bd5388f3e8a5', '6', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO units_table (id_unitsid, units_name, units_abbrev, id_unitstypeid, units_display_order, created, modified) VALUES ('9f2b567e-7458-467f-b90c-8494bdfc9d11', 'Centimeters', 'cm', 'b7bc82f7-c97d-4cbc-8c9f-bd5388f3e8a5', '10', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO units_table (id_unitsid, units_name, units_abbrev, id_unitstypeid, units_display_order, created, modified) VALUES ('ffabfa21-ef36-4144-b5c6-58c8e369b1a7', 'Days', 'd', '2e55da17-1bd4-4178-a83b-5c1f2034d59e', '4', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO units_table (id_unitsid, units_name, units_abbrev, id_unitstypeid, units_display_order, created, modified) VALUES ('d2f3e19d-bae7-476c-92f3-e354eca0c209', 'Hours', 'h', '2e55da17-1bd4-4178-a83b-5c1f2034d59e', '5', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO units_table (id_unitsid, units_name, units_abbrev, id_unitstypeid, units_display_order, created, modified) VALUES ('95162ff3-e6b8-4676-81db-e08a52217c81', 'Micron', 'u', 'b7bc82f7-c97d-4cbc-8c9f-bd5388f3e8a5', '13', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO units_table (id_unitsid, units_name, units_abbrev, id_unitstypeid, units_display_order, created, modified) VALUES ('9b023940-1cc1-455a-996e-166700750650', 'US Dollars', '$', 'aca60c83-db19-4cfb-86ed-c458a9413878', '5', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO units_table (id_unitsid, units_name, units_abbrev, id_unitstypeid, units_display_order, created, modified) VALUES ('c13a3fc2-99c7-489c-84fc-ee511d9a3433', 'Acres', 'Ac', 'a026b938-b873-4b04-bae7-e7dcf1100a29', '15', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO units_table (id_unitsid, units_name, units_abbrev, id_unitstypeid, units_display_order, created, modified) VALUES ('2836276e-08a6-449a-bdfd-e1ef72771f3f', 'Tons', 't', '26a0a6c1-01a9-42f4-9601-53e9e03bde71', '3', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO units_table (id_unitsid, units_name, units_abbrev, id_unitstypeid, units_display_order, created, modified) VALUES ('41a2b8a3-fde7-4612-8fe9-c7c94c2e1170', 'Hectares', 'ha', 'a026b938-b873-4b04-bae7-e7dcf1100a29', '14', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO units_table (id_unitsid, units_name, units_abbrev, id_unitstypeid, units_display_order, created, modified) VALUES ('a9673a9e-762f-4d92-8cda-58b581d78e7b', 'milli-International Unit per milliliter', 'mIU/ml', '46101d80-0359-4c1c-a9f0-aa001fc29647', '4', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO units_table (id_unitsid, units_name, units_abbrev, id_unitstypeid, units_display_order, created, modified) VALUES ('2440f4bb-51ac-4203-a589-3652400533a2', 'Square Inches', 'sq in', 'a026b938-b873-4b04-bae7-e7dcf1100a29', '16', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO units_table (id_unitsid, units_name, units_abbrev, id_unitstypeid, units_display_order, created, modified) VALUES ('b405f449-fa3f-4377-b2e5-4f42c2d68c74', 'Square Centimeters', 'sq cm', 'a026b938-b873-4b04-bae7-e7dcf1100a29', '17', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO units_table (id_unitsid, units_name, units_abbrev, id_unitstypeid, units_display_order, created, modified) VALUES ('3d62e777-7007-4a31-b74e-1dc848a44e62', 'Milliliter', 'ml', '4379d5ad-1991-43b6-843b-984e3bcc82bd', '12', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO units_table (id_unitsid, units_name, units_abbrev, id_unitstypeid, units_display_order, created, modified) VALUES ('554db139-cfa9-42c9-832e-284fad15c63e', 'UK Currency Pounds', 'L', 'aca60c83-db19-4cfb-86ed-c458a9413878', '6', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO units_table (id_unitsid, units_name, units_abbrev, id_unitstypeid, units_display_order, created, modified) VALUES ('2d09a8f5-e3c7-4bee-a575-5710c965d1a8', 'Feet', 'ft', 'b7bc82f7-c97d-4cbc-8c9f-bd5388f3e8a5', '11', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO units_table (id_unitsid, units_name, units_abbrev, id_unitstypeid, units_display_order, created, modified) VALUES ('3892218c-dd16-4ad6-996f-fc532be07c11', 'Eggs per gram', 'epg', '46101d80-0359-4c1c-a9f0-aa001fc29647', '18', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO units_table (id_unitsid, units_name, units_abbrev, id_unitstypeid, units_display_order, created, modified) VALUES ('02cb78b3-9bff-41df-a579-ae744f339389', 'Forward Progressive Motility %', 'FPM', '2532d531-bea9-4315-80f0-f2ab0c088d90', '19', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO units_table (id_unitsid, units_name, units_abbrev, id_unitstypeid, units_display_order, created, modified) VALUES ('6a17ca51-1d0c-4961-a68b-1e49298d0655', 'Normal  Morphology %', 'Morph', '2532d531-bea9-4315-80f0-f2ab0c088d90', '20', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO units_table (id_unitsid, units_name, units_abbrev, id_unitstypeid, units_display_order, created, modified) VALUES ('7f717de7-7ed1-4562-b1bc-9f82be9d77a5', 'Years', 'y', '2e55da17-1bd4-4178-a83b-5c1f2034d59e', '1', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO units_table (id_unitsid, units_name, units_abbrev, id_unitstypeid, units_display_order, created, modified) VALUES ('f747af3b-b3be-43fc-8591-193df3bd77f9', 'Months', 'm', '2e55da17-1bd4-4178-a83b-5c1f2034d59e', '2', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO units_table (id_unitsid, units_name, units_abbrev, id_unitstypeid, units_display_order, created, modified) VALUES ('ef56d7b8-1b54-4d03-9ae7-5c44719c5358', 'Weeks', 'w', '2e55da17-1bd4-4178-a83b-5c1f2034d59e', '3', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO units_table (id_unitsid, units_name, units_abbrev, id_unitstypeid, units_display_order, created, modified) VALUES ('c5f2c6cb-f313-4861-ac6e-8d606dcf5d9e', 'Seconds', 's', '2e55da17-1bd4-4178-a83b-5c1f2034d59e', '6', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO units_table (id_unitsid, units_name, units_abbrev, id_unitstypeid, units_display_order, created, modified) VALUES ('38907ea4-e6a5-4e64-bf6d-6fcb0dc028d1', 'Decimal Value', 'Value', '49638d1d-b964-48bd-86ac-498930612bc8', '9', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO units_table (id_unitsid, units_name, units_abbrev, id_unitstypeid, units_display_order, created, modified) VALUES ('b2d6531b-9aab-4ebb-b794-766d25cd6668', 'Decimal Degrees', 'Dec Degrees', '39f83e14-bff6-4cb1-af71-465cacc5bb67', '1', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO units_table (id_unitsid, units_name, units_abbrev, id_unitstypeid, units_display_order, created, modified) VALUES ('fe7b6c72-e46a-4241-8066-09f72a590e8c', 'Decimal Minutes', 'Dec Minutes', '39f83e14-bff6-4cb1-af71-465cacc5bb67', '2', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO units_table (id_unitsid, units_name, units_abbrev, id_unitstypeid, units_display_order, created, modified) VALUES ('15963e26-5d36-4038-8621-922fa8e34800', 'Degrees Minutes Seconds', 'Deg Min Sec', '39f83e14-bff6-4cb1-af71-465cacc5bb67', '3', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO units_table (id_unitsid, units_name, units_abbrev, id_unitstypeid, units_display_order, created, modified) VALUES ('68c3b6ef-be53-44af-a4bf-fd8bb74d730b', 'Canadian Dollars', 'Can $', 'aca60c83-db19-4cfb-86ed-c458a9413878', '3', '2024-05-30 06:48:14', '2024-05-30 06:48:14');
INSERT INTO units_table (id_unitsid, units_name, units_abbrev, id_unitstypeid, units_display_order, created, modified) VALUES ('34ceffa3-7f4f-483d-ba06-af28bb710ed0', 'Degrees Fahrenheit', 'Degrees F', '8e827095-d519-4db8-ac18-56e502c34431', '1', '2024-09-13 11:16:18', '2024-09-13 11:16:18');
INSERT INTO units_table (id_unitsid, units_name, units_abbrev, id_unitstypeid, units_display_order, created, modified) VALUES ('38829957-31b1-4fe0-bff1-6751ae329623', 'Degrees Celsius', 'Degrees C', '8e827095-d519-4db8-ac18-56e502c34431', '2', '2024-09-13 11:16:18', '2024-09-13 11:16:18');

INSERT INTO units_type_table (id_unitstypeid, unit_type_name, units_type_display_order, created, modified) VALUES ('26a0a6c1-01a9-42f4-9601-53e9e03bde71', 'Weight', '1', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO units_type_table (id_unitstypeid, unit_type_name, units_type_display_order, created, modified) VALUES ('4379d5ad-1991-43b6-843b-984e3bcc82bd', 'Volume', '2', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO units_type_table (id_unitstypeid, unit_type_name, units_type_display_order, created, modified) VALUES ('aca60c83-db19-4cfb-86ed-c458a9413878', 'Currency', '3', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO units_type_table (id_unitstypeid, unit_type_name, units_type_display_order, created, modified) VALUES ('2e55da17-1bd4-4178-a83b-5c1f2034d59e', 'Time', '4', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO units_type_table (id_unitstypeid, unit_type_name, units_type_display_order, created, modified) VALUES ('a026b938-b873-4b04-bae7-e7dcf1100a29', 'Area', '5', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO units_type_table (id_unitstypeid, unit_type_name, units_type_display_order, created, modified) VALUES ('b7bc82f7-c97d-4cbc-8c9f-bd5388f3e8a5', 'Length', '6', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO units_type_table (id_unitstypeid, unit_type_name, units_type_display_order, created, modified) VALUES ('46101d80-0359-4c1c-a9f0-aa001fc29647', 'Count', '7', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO units_type_table (id_unitstypeid, unit_type_name, units_type_display_order, created, modified) VALUES ('2532d531-bea9-4315-80f0-f2ab0c088d90', 'Percent', '8', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO units_type_table (id_unitstypeid, unit_type_name, units_type_display_order, created, modified) VALUES ('49638d1d-b964-48bd-86ac-498930612bc8', 'Real Number', '9', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO units_type_table (id_unitstypeid, unit_type_name, units_type_display_order, created, modified) VALUES ('39f83e14-bff6-4cb1-af71-465cacc5bb67', 'Location Coordinates', '10', '2023-09-17 10:26:51', '2023-09-17 10:26:51');
INSERT INTO units_type_table (id_unitstypeid, unit_type_name, units_type_display_order, created, modified) VALUES ('8e827095-d519-4db8-ac18-56e502c34431', 'Temperature', '11', '2024-09-13 11:16:18', '2024-09-13 11:16:18');

```