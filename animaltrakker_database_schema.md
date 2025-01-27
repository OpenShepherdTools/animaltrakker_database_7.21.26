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

```