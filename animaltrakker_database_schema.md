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
-- Version 6.1.0

CREATE TABLE "alert_type_table"
	("id_alerttypeid" TEXT PRIMARY KEY
	, "alert_type_name" TEXT NOT NULL 
	, "alert_type_definition" TEXT NOT NULL 
	, "created" TEXT NOT NULL CONSTRAINT check_alert_type_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_alert_type_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	);

CREATE TABLE "animal_alert_table"
	("id_animalalertid" TEXT PRIMARY KEY
	, "id_animalid" TEXT NOT NULL 
	, "alert" TEXT NOT NULL 
	, "alert_date" TEXT NOT NULL CONSTRAINT check_animal_alert_table_alert_date CHECK (alert_date IS DATE (alert_date))
	, "alert_time" TEXT NOT NULL CONSTRAINT check_animal_alert_table_alert_time CHECK (alert_time IS TIME (alert_time))
	, "id_alerttypeid" TEXT NOT NULL 
	, "created" TEXT NOT NULL CONSTRAINT check_animal_alert_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_animal_alert_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_animal_alert_table_animal_id FOREIGN KEY (id_animalid) REFERENCES animal_table(id_animalid)
	, CONSTRAINT fk_animal_alert_table_alert_type_id FOREIGN KEY (id_alerttypeid) REFERENCES alert_type_table(id_alerttypeid)
	);
	
CREATE TABLE "animal_at_stud_table"
	("id_animalatstudid" TEXT PRIMARY KEY
	, "id_animalid" TEXT NOT NULL 
	, "live_cover" INTEGER  NOT NULL CONSTRAINT check_animal_at_stud_table_live_cover CHECK (live_cover = 0 OR live_cover = 1) -- Boolean 1 = TRUE indicates available live cover
	, "live_cover_price" REAL CONSTRAINT check_animal_at_stud_table_live_cover_price CHECK (live_cover_price IS NULL OR live_cover_price >= 0.0)
	, "live_cover_price_units" TEXT 
	, "fresh_cooled_semen" INTEGER  NOT NULL CONSTRAINT check_animal_at_stud_table_fresh_cooled_semen CHECK (fresh_cooled_semen = 0 OR fresh_cooled_semen = 1) -- Boolean 1 = TRUE indicates available live cover
	, "fresh_cooled_semen_price" REAL CONSTRAINT check_animal_at_stud_table_fresh_cooled_semen_price CHECK (fresh_cooled_semen_price IS NULL OR fresh_cooled_semen_price >= 0.0)
	, "fresh_cooled_semen_price_units" TEXT 
	, "frozen_semen" INTEGER NOT NULL CONSTRAINT check_animal_at_stud_table_frozen_semen CHECK (frozen_semen = 0 OR frozen_semen = 1) -- Boolean 1 = TRUE indicates frozen semen available
	, "frozen_semen_price" REAL CONSTRAINT check_animal_at_stud_table_frozen_semen_price CHECK (frozen_semen_price IS NULL OR frozen_semen_price >= 0.0)
	, "frozen_semen_price_units" TEXT
	, "created" TEXT NOT NULL CONSTRAINT check_animal_at_stud_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_animal_at_stud_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_animal_at_stud_table_animal_id FOREIGN KEY (id_animalid) REFERENCES animal_table(id_animalid)
	, CONSTRAINT fk_animal_at_stud_table_live_cover_price_units_id FOREIGN Key (live_cover_price_units) REFERENCES units_table(id_unitsid)
	, CONSTRAINT fk_animal_at_stud_table_frozen_semen_price_units_id FOREIGN Key (frozen_semen_price_units) REFERENCES units_table(id_unitsid)
	, CONSTRAINT check_animal_at_stud_table_live_cover_price_and_units CHECK ((live_cover = 0 AND live_cover_price IS NULL AND live_cover_price_units IS NULL ) OR (live_cover_price IS NOT NULL AND live_cover_price_units IS NOT NULL))
	, CONSTRAINT check_animal_at_stud_table_fresh_cooled_semen_price_and_units CHECK ((fresh_cooled_semen = 0 AND fresh_cooled_semen_price IS NULL AND fresh_cooled_semen_price_units IS NULL) OR (fresh_cooled_semen_price IS NOT NULL AND fresh_cooled_semen_price_units IS NOT NULL))
	, CONSTRAINT check_animal_at_stud_table_frozen_semen_price_and_units CHECK ((frozen_semen = 0 AND frozen_semen_price IS NULL AND frozen_semen_price_units IS NULL) OR (frozen_semen_price IS NOT NULL AND frozen_semen_price_units IS NOT NULL))
	);
	
CREATE TABLE "animal_breed_table" (
	"id_animalbreedid" TEXT PRIMARY KEY
	, "id_animalid" TEXT NOT NULL 
	, "id_breedid" TEXT NOT NULL 
	, "breed_percentage" REAL NOT NULL CONSTRAINT check_animal_breed_table_breed_percentage CHECK (breed_percentage > 0.0 AND breed_percentage <= 100.0)
	, "created" TEXT NOT NULL CONSTRAINT check_animal_breed_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_animal_breed_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_animal_breed_table_animal_id FOREIGN KEY (id_animalid) REFERENCES animal_table(id_animalid)
	, CONSTRAINT fk_animal_breed_table_breed_id FOREIGN KEY (id_breedid) REFERENCES breed_table(id_breedid)
	);
	
CREATE TABLE "animal_cluster_table" (
	"id_animalclusterid" TEXT PRIMARY KEY
	, "id_animalid" TEXT NOT NULL 
	, "cluster_date" TEXT NOT NULL CONSTRAINT check_animal_cluster_table_cluster_date CHECK(cluster_date IS DATE (cluster_date))
	, "id_clusternameid" TEXT  NOT NULL 
	, "created" TEXT NOT NULL CONSTRAINT check_animal_cluster_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_animal_cluster_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_animal_cluster_table_animal_id FOREIGN KEY (id_animalid) REFERENCES animal_table(id_animalid)
	, CONSTRAINT fk_animal_cluster_table_cluster_name_id FOREIGN KEY (id_clusternameid) REFERENCES cluster_name_table(id_clusternameid)
	);

CREATE TABLE "animal_date_last_seen_table" 
	("id_animalid" TEXT PRIMARY KEY
	, "last_seen_date" TEXT NOT NULL CONSTRAINT check_animal_date_last_seen_table_last_seen_date CHECK (last_seen_date IS DATE (last_seen_date))
	, "last_seen_time" TEXT NOT NULL CONSTRAINT check_animal_date_last_seen_table_last_seen_time CHECK (last_seen_time IS TIME (last_seen_time))
	, "created" TEXT NOT NULL CONSTRAINT check_animal_date_last_seen_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_animal_date_last_seen_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_animal_date_last_seen_table_animal_id FOREIGN KEY (id_animalid) REFERENCES animal_table(id_animalid)
	);
	
CREATE TABLE "animal_drug_table"
	("id_animaldrugid" TEXT PRIMARY KEY
	, "id_animalid" TEXT NOT NULL 
	, "id_druglotid" TEXT NOT NULL 
	, "drug_date_on" TEXT NOT NULL CONSTRAINT check_animal_drug_table_drug_date_on CHECK (drug_date_on IS DATE (drug_date_on))
	, "drug_time_on" TEXT CONSTRAINT check_animal_drug_table_drug_time_on CHECK (drug_time_on IS TIME (drug_time_on))
	, "drug_date_off" TEXT CONSTRAINT check_animal_drug_table_drug_date_off CHECK (drug_date_off IS DATE (drug_date_off))
	, "drug_time_off" TEXT CONSTRAINT check_animal_drug_table_drug_time_off CHECK (drug_time_off IS TIME (drug_time_off))
	, "id_druglocationid" TEXT NOT NULL 
	, "drug_dosage" TEXT NOT NULL 
	, "id_drugofflabelid" TEXT 
	, "created" TEXT NOT NULL CONSTRAINT check_animal_drug_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_animal_drug_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_animal_drug_table_animal_id FOREIGN KEY (id_animalid) REFERENCES animal_table(id_animalid)
	, CONSTRAINT fk_animal_drug_table_drug_lot_id FOREIGN KEY (id_druglotid) REFERENCES drug_lot_table(id_druglotid)
	, CONSTRAINT fk_animal_drug_table_drug_location_id FOREIGN KEY (id_druglocationid) REFERENCES drug_location_table(id_druglocationid)
	, CONSTRAINT fk_animal_drug_table_drug_off_label_id FOREIGN KEY (id_drugofflabelid) REFERENCES drug_off_label_table(id_drugofflabelid) 
	, CONSTRAINT check_animal_drug_table_drug_date_off_drug_time_off CHECK(drug_time_off IS NULL OR drug_date_off IS NOT NULL)
	);
	
CREATE TABLE "animal_ebv_table"
	("id_animalebvid" TEXT PRIMARY KEY
	, "id_animalid" TEXT NOT NULL 
	, "animal_ebv_id_number" TEXT NOT NULL -- This is the animal individual ID used by a particular EBV calculation method. 
	, "id_ebvcalculationmethodid" TEXT NOT NULL -- This is the pointer into all the possible EBV tables
	, "created" TEXT NOT NULL CONSTRAINT check_animal_ebv_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_animal_ebv_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_animal_ebv_table_animal_id FOREIGN KEY (id_animalid) REFERENCES animal_table(id_animalid)
	, CONSTRAINT fk_animal_ebv_table_ebv_calculation_method_id FOREIGN KEY (id_ebvcalculationmethodid) REFERENCES ebv_calculation_method_table(id_ebvcalculationmethodid)
	);
	
CREATE TABLE "animal_evaluation_table" 
-- 	trait_name01 through trait_name20 fields are links into the evaluation_trait_table
-- 	trait_score16 through trait_score20 are links into the custom_evaluation_traits_table
	("id_animalevaluationid" TEXT PRIMARY KEY
	, "id_animalid" TEXT NOT NULL 
	, "trait_name01" TEXT
	, "trait_score01" INTEGER CONSTRAINT check_animal_evaluation_table_trait_score_01 CHECK (trait_score01 IS NULL OR (trait_score01 > 0 AND trait_score01 <= 5))
	, "trait_name02" TEXT
	, "trait_score02" INTEGER CONSTRAINT check_animal_evaluation_table_trait_score_02 CHECK (trait_score02 IS NULL OR (trait_score02 > 0 AND trait_score02 <= 5))
	, "trait_name03" TEXT
	, "trait_score03" INTEGER CONSTRAINT check_animal_evaluation_table_trait_score_03 CHECK (trait_score03 IS NULL OR (trait_score03 > 0 AND trait_score03 <= 5))
	, "trait_name04" TEXT
	, "trait_score04" INTEGER CONSTRAINT check_animal_evaluation_table_trait_score_04 CHECK (trait_score04 IS NULL OR (trait_score04 > 0 AND trait_score04 <= 5))
	, "trait_name05" TEXT
	, "trait_score05" INTEGER CONSTRAINT check_animal_evaluation_table_trait_score_05 CHECK (trait_score05 IS NULL OR (trait_score05 > 0 AND trait_score05 <= 5))
	, "trait_name06" TEXT
	, "trait_score06" INTEGER CONSTRAINT check_animal_evaluation_table_trait_score_06 CHECK (trait_score06 IS NULL OR (trait_score06 > 0 AND trait_score06 <= 5))
	, "trait_name07" TEXT
	, "trait_score07" INTEGER CONSTRAINT check_animal_evaluation_table_trait_score_07 CHECK (trait_score07 IS NULL OR (trait_score07 > 0 AND trait_score07 <= 5))
	, "trait_name08" TEXT
	, "trait_score08" INTEGER CONSTRAINT check_animal_evaluation_table_trait_score_08 CHECK (trait_score08 IS NULL OR (trait_score08 > 0 AND trait_score08 <= 5))
	, "trait_name09" TEXT
	, "trait_score09" INTEGER CONSTRAINT check_animal_evaluation_table_trait_score_09 CHECK (trait_score09 IS NULL OR (trait_score09 > 0 AND trait_score09 <= 5))
	, "trait_name10" TEXT
	, "trait_score10" INTEGER CONSTRAINT check_animal_evaluation_table_trait_score_10 CHECK (trait_score10 IS NULL OR (trait_score10 > 0 AND trait_score10 <= 5))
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
	, "animal_rank" INTEGER CONSTRAINT check_animal_evaluation_table_animal_rank CHECK (animal_rank IS NULL OR (0 < animal_rank AND animal_rank <= number_animals_ranked))
	, "number_animals_ranked" INTEGER CONSTRAINT check_animal_evaluation_table_number_animals_ranked CHECK (number_animals_ranked IS NULL OR 0 < number_animals_ranked)
	, "eval_date" TEXT NOT NULL CONSTRAINT check_animal_evaluation_table_eval_date CHECK (eval_date IS DATE (eval_date))
	, "eval_time" TEXT NOT NULL CONSTRAINT check_animal_evaluation_table_eval_time CHECK (eval_time IS TIME (eval_time))
	, "age_in_days" INTEGER NOT NULL CONSTRAINT check_animal_evaluation_table_age_in_days CHECK(0 < age_in_days)
	, "created" TEXT NOT NULL CONSTRAINT check_animal_evaluation_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_animal_evaluation_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_animal_evaluation_table_animal_id FOREIGN KEY (id_animalid) REFERENCES animal_table(id_animalid)
	, CONSTRAINT fk_animal_evaluation_table_trait_name_01 FOREIGN KEY (trait_name01) REFERENCES evaluation_trait_table (id_evaluationtraitid)
	, CONSTRAINT fk_animal_evaluation_table_trait_name_02 FOREIGN KEY (trait_name02) REFERENCES evaluation_trait_table (id_evaluationtraitid)
	, CONSTRAINT fk_animal_evaluation_table_trait_name_03 FOREIGN KEY (trait_name03) REFERENCES evaluation_trait_table (id_evaluationtraitid)
	, CONSTRAINT fk_animal_evaluation_table_trait_name_04 FOREIGN KEY (trait_name04) REFERENCES evaluation_trait_table (id_evaluationtraitid)
	, CONSTRAINT fk_animal_evaluation_table_trait_name_05 FOREIGN KEY (trait_name05) REFERENCES evaluation_trait_table (id_evaluationtraitid)
	, CONSTRAINT fk_animal_evaluation_table_trait_name_06 FOREIGN KEY (trait_name06) REFERENCES evaluation_trait_table (id_evaluationtraitid)
	, CONSTRAINT fk_animal_evaluation_table_trait_name_07 FOREIGN KEY (trait_name07) REFERENCES evaluation_trait_table (id_evaluationtraitid)
	, CONSTRAINT fk_animal_evaluation_table_trait_name_08 FOREIGN KEY (trait_name08) REFERENCES evaluation_trait_table (id_evaluationtraitid)
	, CONSTRAINT fk_animal_evaluation_table_trait_name_09 FOREIGN KEY (trait_name09) REFERENCES evaluation_trait_table (id_evaluationtraitid)
	, CONSTRAINT fk_animal_evaluation_table_trait_name_10 FOREIGN KEY (trait_name10) REFERENCES evaluation_trait_table (id_evaluationtraitid)
	, CONSTRAINT fk_animal_evaluation_table_trait_name_11 FOREIGN KEY (trait_name11) REFERENCES evaluation_trait_table (id_evaluationtraitid)
	, CONSTRAINT fk_animal_evaluation_table_trait_name_12 FOREIGN KEY (trait_name12) REFERENCES evaluation_trait_table (id_evaluationtraitid)
	, CONSTRAINT fk_animal_evaluation_table_trait_name_13 FOREIGN KEY (trait_name13) REFERENCES evaluation_trait_table (id_evaluationtraitid)
	, CONSTRAINT fk_animal_evaluation_table_trait_name_14 FOREIGN KEY (trait_name14) REFERENCES evaluation_trait_table (id_evaluationtraitid)
	, CONSTRAINT fk_animal_evaluation_table_trait_name_15 FOREIGN KEY (trait_name15) REFERENCES evaluation_trait_table (id_evaluationtraitid)
	, CONSTRAINT fk_animal_evaluation_table_trait_name_16 FOREIGN KEY (trait_name16) REFERENCES evaluation_trait_table (id_evaluationtraitid)
	, CONSTRAINT fk_animal_evaluation_table_trait_name_17 FOREIGN KEY (trait_name17) REFERENCES evaluation_trait_table (id_evaluationtraitid)
	, CONSTRAINT fk_animal_evaluation_table_trait_name_18 FOREIGN KEY (trait_name18) REFERENCES evaluation_trait_table (id_evaluationtraitid)
	, CONSTRAINT fk_animal_evaluation_table_trait_name_19 FOREIGN KEY (trait_name19) REFERENCES evaluation_trait_table (id_evaluationtraitid)
	, CONSTRAINT fk_animal_evaluation_table_trait_name_20 FOREIGN KEY (trait_name20) REFERENCES evaluation_trait_table (id_evaluationtraitid)
	, CONSTRAINT fk_animal_evaluation_table_trait_units_11 FOREIGN KEY (trait_units11) REFERENCES units_table (id_unitsid)  
	, CONSTRAINT fk_animal_evaluation_table_trait_units_12 FOREIGN KEY (trait_units12) REFERENCES units_table (id_unitsid)  
	, CONSTRAINT fk_animal_evaluation_table_trait_units_13 FOREIGN KEY (trait_units13) REFERENCES units_table (id_unitsid)  
	, CONSTRAINT fk_animal_evaluation_table_trait_units_14 FOREIGN KEY (trait_units14) REFERENCES units_table (id_unitsid)  
	, CONSTRAINT fk_animal_evaluation_table_trait_units_15 FOREIGN KEY (trait_units15) REFERENCES units_table (id_unitsid)  
	, CONSTRAINT fk_animal_evaluation_table_trait_score_16 FOREIGN KEY (trait_score16) REFERENCES custom_evaluation_traits_table (id_customevaluationtraitsid)  
	, CONSTRAINT fk_animal_evaluation_table_trait_score_17 FOREIGN KEY (trait_score17) REFERENCES custom_evaluation_traits_table (id_customevaluationtraitsid)  
	, CONSTRAINT fk_animal_evaluation_table_trait_score_18 FOREIGN KEY (trait_score18) REFERENCES custom_evaluation_traits_table (id_customevaluationtraitsid)  
	, CONSTRAINT fk_animal_evaluation_table_trait_score_19 FOREIGN KEY (trait_score19) REFERENCES custom_evaluation_traits_table (id_customevaluationtraitsid)  
	, CONSTRAINT fk_animal_evaluation_table_trait_score_20 FOREIGN KEY (trait_score20) REFERENCES custom_evaluation_traits_table (id_customevaluationtraitsid)
	, CONSTRAINT check_animal_evaluation_table_animal_rank_and_number_animals_ranked CHECK((number_animals_ranked IS NULL AND animal_rank IS NULL) OR (number_animals_ranked IS NOT NULL AND animal_rank IS NOT NULL))
	, CONSTRAINT check_animal_evaluation_table_trait_01_entry CHECK(trait_score01 IS NULL OR trait_name01 IS NOT NULL)  
	, CONSTRAINT check_animal_evaluation_table_trait_02_entry CHECK(trait_score02 IS NULL OR trait_name02 IS NOT NULL)  
	, CONSTRAINT check_animal_evaluation_table_trait_03_entry CHECK(trait_score03 IS NULL OR trait_name03 IS NOT NULL)  
	, CONSTRAINT check_animal_evaluation_table_trait_04_entry CHECK(trait_score04 IS NULL OR trait_name04 IS NOT NULL)  
	, CONSTRAINT check_animal_evaluation_table_trait_05_entry CHECK(trait_score05 IS NULL OR trait_name05 IS NOT NULL)  
	, CONSTRAINT check_animal_evaluation_table_trait_06_entry CHECK(trait_score06 IS NULL OR trait_name06 IS NOT NULL)  
	, CONSTRAINT check_animal_evaluation_table_trait_07_entry CHECK(trait_score07 IS NULL OR trait_name07 IS NOT NULL)  
	, CONSTRAINT check_animal_evaluation_table_trait_08_entry CHECK(trait_score08 IS NULL OR trait_name08 IS NOT NULL)  
	, CONSTRAINT check_animal_evaluation_table_trait_09_entry CHECK(trait_score09 IS NULL OR trait_name09 IS NOT NULL)  
	, CONSTRAINT check_animal_evaluation_table_trait_10_entry CHECK(trait_score10 IS NULL OR trait_name10 IS NOT NULL)  
	, CONSTRAINT check_animal_evaluation_table_trait_11_entry CHECK((trait_name11 IS NOT NULL AND trait_units11 IS NOT NULL) OR (trait_name11 IS NULL AND trait_units11 IS NULL AND trait_score11 IS NULL))  
	, CONSTRAINT check_animal_evaluation_table_trait_12_entry CHECK((trait_name12 IS NOT NULL AND trait_units12 IS NOT NULL) OR (trait_name12 IS NULL AND trait_units12 IS NULL AND trait_score12 IS NULL))  
	, CONSTRAINT check_animal_evaluation_table_trait_13_entry CHECK((trait_name13 IS NOT NULL AND trait_units13 IS NOT NULL) OR (trait_name13 IS NULL AND trait_units13 IS NULL AND trait_score13 IS NULL))  
	, CONSTRAINT check_animal_evaluation_table_trait_14_entry CHECK((trait_name14 IS NOT NULL AND trait_units14 IS NOT NULL) OR (trait_name14 IS NULL AND trait_units14 IS NULL AND trait_score14 IS NULL))  
	, CONSTRAINT check_animal_evaluation_table_trait_15_entry CHECK((trait_name15 IS NOT NULL AND trait_units15 IS NOT NULL) OR (trait_name15 IS NULL AND trait_units15 IS NULL AND trait_score15 IS NULL))  
	, CONSTRAINT check_animal_evaluation_table_trait_16_entry CHECK(trait_score16 IS NULL OR trait_name16 IS NOT NULL)  
	, CONSTRAINT check_animal_evaluation_table_trait_17_entry CHECK(trait_score17 IS NULL OR trait_name17 IS NOT NULL)  
	, CONSTRAINT check_animal_evaluation_table_trait_18_entry CHECK(trait_score18 IS NULL OR trait_name18 IS NOT NULL)  
	, CONSTRAINT check_animal_evaluation_table_trait_19_entry CHECK(trait_score19 IS NULL OR trait_name19 IS NOT NULL)  
	, CONSTRAINT check_animal_evaluation_table_trait_20_entry CHECK(trait_score20 IS NULL OR trait_name20 IS NOT NULL)
	);	
	
CREATE TABLE "animal_external_file_table" 
	( "id_animalexternalfileid" TEXT PRIMARY KEY
	, "id_animalid" TEXT NOT NULL
	, "animal_external_file_name" TEXT NOT NULL
	, "animalexternal_file_relative_path" TEXT NOT NULL -- UNIX style names
	, "animalexternal_file_date" TEXT NOT NULL CONSTRAINT check_animal_external_file_table_animal_external_file_date CHECK (animalexternal_file_date IS DATE (animalexternal_file_date))
	, "animalexternal_file_time" TEXT NOT NULL CONSTRAINT check_animal_external_file_table_animal_external_file_time CHECK (animalexternal_file_time IS TIME (animalexternal_file_time))
	, "id_externalfiletypeid" TEXT NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_animal_external_file_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_animal_external_file_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_animal_external_file_table_animal_id FOREIGN KEY (id_animalid) REFERENCES animal_table(id_animalid)
	, CONSTRAINT fk_animal_external_file_table_external_file_type_id FOREIGN KEY (id_externalfiletypeid) REFERENCES external_file_type_table(id_externalfiletypeid)
	);
	
CREATE TABLE "animal_farm_location_history_table"
	("id_animalfarmlocationhistoryid" TEXT PRIMARY KEY
	, "id_animalid" TEXT NOT NULL 
	, "id_farmlocationid" TEXT NOT NULL 
	, "farm_location_date_in" TEXT NOT NULL CONSTRAINT check_animal_farm_location_history_table_farm_location_date_in CHECK (farm_location_date_in IS DATE (farm_location_date_in))
	, "farm_location_date_out" TEXT CONSTRAINT check_animal_farm_location_history_table_farm_location_date_out CHECK (farm_location_date_out IS NULL OR farm_location_date_out IS DATE (farm_location_date_out))
	, "created" TEXT NOT NULL CONSTRAINT check_animal_farm_location_history_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_animal_farm_location_history_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_animal_farm_location_history_table_animal_id FOREIGN KEY (id_animalid) REFERENCES animal_table(id_animalid)
	, CONSTRAINT fk_animal_farm_location_history_table_farm_location_id FOREIGN KEY (id_farmlocationid) REFERENCES farm_location_table(id_farmlocationid)
	);
	
CREATE TABLE "animal_female_breeding_table" 
	("id_animalfemalebreedingid" TEXT PRIMARY KEY
	, "id_animalid" TEXT NOT NULL -- the mother
	, "birthing_date" TEXT CONSTRAINT check_animal_female_breeding_table_birthing_date CHECK (birthing_date IS NULL OR birthing_date IS DATE (birthing_date))-- is either date of parturition or date when she was declared barren for this year
	, "birthing_time" TEXT CONSTRAINT check_animal_female_breeding_table_birthing_time CHECK (birthing_time IS NULL OR birthing_time IS TIME (birthing_time))
	, "birthing_notes" TEXT -- related to her birth notes not the individual offspring notes
	, "number_animals_born" INTEGER NOT NULL CONSTRAINT check_animal_female_breeding_table_number_animals_born CHECK (number_animals_born >= 0)-- total number born including stillborn animals
	, "number_animals_weaned" INTEGER NOT NULL CONSTRAINT check_animal_female_breeding_table_number_animals_weaned CHECK (number_animals_weaned >= 0)-- total number of animals weaned
	, "gestation_length" INTEGER  CONSTRAINT check_animal_female_breeding_table_gestation_length CHECK (gestation_length IS NULL OR gestation_length > 0)-- Calculated from first mating date
	, "id_animalmalebreedingid" TEXT -- which mating corresponds to this pregnancy For group matings we cannot determine the sire except with DNA on offspring so no male breeding entry is possible. 
	, "created" TEXT NOT NULL CONSTRAINT check_animal_female_breeding_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_animal_female_breeding_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_animal_female_breeding_table_animal_id FOREIGN KEY (id_animalid) REFERENCES animal_table(id_animalid)
	, CONSTRAINT fk_animal_female_breeding_table_animal_male_breeding_id FOREIGN KEY (id_animalmalebreedingid) REFERENCES animal_male_breeding_table(id_animalmalebreedingid)
	);
	
CREATE TABLE "animal_flock_prefix_table"
	("id_animalflockprefixid" TEXT PRIMARY KEY
	, "id_animalid" TEXT NOT NULL 
	, "id_flockprefixid" TEXT NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_animal_flock_prefix_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_animal_flock_prefix_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_animal_flock_prefix_table_animal_id FOREIGN KEY (id_animalid) REFERENCES animal_table(id_animalid)
	, CONSTRAINT fk_animal_flock_prefix_table_flock_prefix_id FOREIGN KEY (id_flockprefixid) REFERENCES flock_prefix_table(id_flockprefixid)
	);
	
CREATE TABLE "animal_for_sale_table"
	("id_animalforsaleid" TEXT PRIMARY KEY
	, "id_animalid" TEXT NOT NULL 
	, "sale_price" REAL CONSTRAINT check_animal_for_sale_table_sale_price CHECK (sale_price IS NULL OR sale_price >= 0.0)
	, "sale_price_id_unitsid" TEXT 
	, "sale_notes" TEXT
	, "created" TEXT NOT NULL CONSTRAINT check_animal_for_sale_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_animal_for_sale_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_animal_for_sale_table_animal_id FOREIGN KEY (id_animalid) REFERENCES animal_table(id_animalid)
	, CONSTRAINT fk_animal_for_sale_table_sale_price_units_id FOREIGN KEY (sale_price_id_unitsid) REFERENCES units_table(id_unitsid)
	, CONSTRAINT check_animal_for_sale_table_sale_price_and_units CHECK ((sale_price IS NULL AND sale_price_id_unitsid IS NULL) OR (sale_price IS NOT NULL AND sale_price_id_unitsid IS NOT NULL))
	);
	
CREATE TABLE "animal_genetic_characteristic_table"
-- id_geneticcharacteristicvalueid is a foreign key but what table it is references varies based on the data in id_geneticcharacteristictableid
	("id_animalgeneticcharacteristicid" TEXT PRIMARY KEY
	, "id_animalid" TEXT NOT NULL
	, "id_geneticcharacteristictableid" TEXT NOT NULL
	, "id_geneticcharacteristicvalueid" TEXT NOT NULL
	, "id_geneticcharacteristiccalculationmethodid" TEXT NOT NULL
	, "genetic_characteristic_date" TEXT NOT NULL CONSTRAINT check_animal_genetic_characteristic_table_genetic_characteristic_date CHECK (genetic_characteristic_date IS DATE (genetic_characteristic_date))
	, "genetic_characteristic_time" TEXT CONSTRAINT check_animal_genetic_characteristic_table_genetic_characteristic_time CHECK (genetic_characteristic_time IS NULL OR genetic_characteristic_time IS TIME (genetic_characteristic_time))
	, "created" TEXT NOT NULL CONSTRAINT check_animal_genetic_characteristic_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_animal_genetic_characteristic_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_animal_genetic_characteristic_table_animal_id FOREIGN KEY (id_animalid) REFERENCES animal_table(id_animalid)
	, CONSTRAINT fk_animal_genetic_characteristic_table_genetic_characteristic_table_id FOREIGN KEY (id_geneticcharacteristictableid) REFERENCES genetic_characteristic_table(id_geneticcharacteristicid)
	, CONSTRAINT fk_animal_genetic_characteristic_table_genetic_characteristic_calculation_method_id FOREIGN KEY (id_geneticcharacteristiccalculationmethodid) REFERENCES genetic_characteristic_calculation_method_table(id_geneticcharacteristiccalculationmethodid)
	);
	
CREATE TABLE "animal_id_info_table" 
	("id_animalidinfoid" TEXT PRIMARY KEY 
	, "id_animalid" TEXT NOT NULL 
	, "id_idtypeid" TEXT NOT NULL
	, "id_male_id_idcolorid" TEXT NOT NULL -- Color of the male portion of a 2 part tag. Single part tags have the same color both both of these fields
	, "id_female_id_idcolorid" TEXT NOT NULL -- Color of the female portion of a 2 part tag. Single part tags have the same color both both of these fields
	, "id_idlocationid" TEXT NOT NULL
	, "id_date_on" TEXT NOT NULL CONSTRAINT check_animal_id_info_table_id_date_on CHECK (id_date_on IS DATE (id_date_on))
	, "id_time_on" TEXT NOT NULL CONSTRAINT check_animal_id_info_table_id_time_on CHECK (id_time_on IS TIME (id_time_on))
	, "id_date_off" TEXT CONSTRAINT check_animal_id_info_table_id_date_off CHECK (id_date_off IS DATE (id_date_off))
	, "id_time_off" TEXT CONSTRAINT check_animal_id_info_table_id_time_off CHECK (id_time_off IS TIME (id_time_off))
	, "id_number" TEXT NOT NULL
	, "id_scrapieflockid" TEXT
	, "official_id" INTEGER NOT NULL CONSTRAINT check_animal_id_info_table_official_id CHECK (official_id = 0 OR official_id = 1)  -- Boolean 1 = TRUE indicates ID is an official ID
	, "id_idremovereasonid" TEXT
	, "created" TEXT NOT NULL CONSTRAINT check_animal_id_info_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_animal_id_info_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT check_animal_id_info_table_animal_id FOREIGN KEY (id_animalid) REFERENCES animal_table(id_animalid)  
	, CONSTRAINT check_animal_id_info_table_id_type_id FOREIGN KEY (id_idtypeid) REFERENCES id_type_table(id_idtypeid)  
	, CONSTRAINT check_animal_id_info_table_male_id_color_id FOREIGN KEY (id_male_id_idcolorid) REFERENCES id_color_table(id_idcolorid)  
	, CONSTRAINT check_animal_id_info_table_female_id_color_id FOREIGN KEY (id_female_id_idcolorid) REFERENCES id_color_table(id_idcolorid)  
	, CONSTRAINT check_animal_id_info_table_id_location_id FOREIGN KEY (id_idlocationid) REFERENCES id_location_table(id_idlocationid)  
	, CONSTRAINT check_animal_id_info_table_scrapie_flock_id FOREIGN KEY (id_scrapieflockid) REFERENCES scrapie_flock_number_table(id_scrapieflocknumberid)  
	, CONSTRAINT check_animal_id_info_table_id_remove_reason_id FOREIGN KEY (id_idremovereasonid) REFERENCES id_remove_reason_table(id_idremovereasonid)
	, CONSTRAINT check_animal_id_info_table_id_date_off_and_id_time_off CHECK ((id_date_off IS NULL AND id_time_off IS NULL) OR (id_date_off IS NOT NULL AND id_time_off IS NOT NULL))
	);
	
CREATE TABLE "animal_inbreeding_table" 
	("id_animalinbreedingid" TEXT PRIMARY KEY
	, "id_animalid" TEXT NOT NULL 
	, "inbreeding" REAL NOT NULL CONSTRAINT check_animal_inbreeding_table_inbreeding CHECK (inbreeding >=0 AND inbreeding <= 1.0)
	, "inbreeding_date" TEXT NOT NULL CONSTRAINT check_animal_inbreeding_table_inbreeding_date CHECK (inbreeding_date IS DATE (inbreeding_date))
	, "id_inbreedingcalculationtypeid" TEXT NOT NULL 
	, "created" TEXT NOT NULL CONSTRAINT check_animal_inbreeding_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_animal_inbreeding_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_animal_inbreeding_table_animal_id FOREIGN KEY (id_animalid) REFERENCES animal_table(id_animalid)
	, CONSTRAINT fk_animal_inbreeding_table_inbreeding_calculation_type_id FOREIGN KEY (id_inbreedingcalculationtypeid) REFERENCES inbreeding_calculation_type_table(id_inbreedingcalculationtypeid)
	);
	
CREATE TABLE "animal_location_history_table" 
-- Animals go from location of null at birth to the location of the dam or surrogate dam when born. 
-- Then the chain continues as they are moved. 
-- When animals die they go from the last location to Null to indicate they are nowhere
	("id_animallocationhistoryid" TEXT PRIMARY KEY
	, "id_animalid" TEXT NOT NULL 
	, "movement_date" TEXT NOT NULL CONSTRAINT check_animal_location_history_table_movement_date CHECK (movement_date IS DATE (movement_date))
	, "from_id_premiseid" TEXT
	, "to_id_premiseid" TEXT
	, "created" TEXT NOT NULL CONSTRAINT check_animal_location_history_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_animal_location_history_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_animal_location_history_table_animal_id FOREIGN KEY (id_animalid) REFERENCES animal_table(id_animalid)
	, CONSTRAINT fk_animal_location_history_table_from_premise_id FOREIGN KEY (from_id_premiseid) REFERENCES premise_table(id_premiseid)
	, CONSTRAINT fk_animal_location_history_table_to_premise_id FOREIGN KEY (to_id_premiseid) REFERENCES premise_table(id_premiseid)
	, CONSTRAINT check_animal_location_history_table_from_premise_id_and_to_premise_id CHECK (from_id_premiseid IS NOT NULL OR to_id_premiseid IS NOT NULL)
	);
	
CREATE TABLE "animal_male_breeding_table" 
	("id_animalmalebreedingid" TEXT PRIMARY KEY
	, "id_animalid" TEXT NOT NULL
	, "date_male_in" TEXT NOT NULL CONSTRAINT check_animal_male_breeding_table_date_male_in CHECK (date_male_in IS DATE (date_male_in))
	, "time_male_in" TEXT NOT NULL CONSTRAINT check_animal_male_breeding_table_time_male_in CHECK (time_male_in IS TIME (time_male_in))
	, "date_male_out" TEXT CONSTRAINT check_animal_male_breeding_table_date_male_out CHECK (date_male_out IS DATE (date_male_out))
	, "time_male_out" TEXT CONSTRAINT check_animal_male_breeding_table_time_male_out CHECK (time_male_out IS TIME (time_male_out))
	, "id_servicetypeid" TEXT NOT NULL
	, "id_animalstoredsemenid" TEXT
	, "created" TEXT NOT NULL CONSTRAINT check_animal_male_breeding_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_animal_male_breeding_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_animal_male_breeding_table_animal_id FOREIGN KEY (id_animalid) REFERENCES animal_table(id_animalid)
	, CONSTRAINT fk_animal_male_breeding_table_service_type_id FOREIGN KEY (id_servicetypeid) REFERENCES service_type_table(id_servicetypeid)
	, CONSTRAINT fk_animal_male_breeding_table_animal_stored_semen_id FOREIGN KEY (id_animalstoredsemenid) REFERENCES animal_stored_semen_table(id_animalstoredsemenid)
	);
	
CREATE TABLE "animal_note_table" 
	("id_animalnoteid" TEXT PRIMARY KEY
	, "id_animalid" TEXT NOT NULL 
	, "note_text" TEXT 
	, "note_date" TEXT NOT NULL CONSTRAINT check_animal_note_table_note_date CHECK (note_date IS DATE (note_date))
	, "note_time" TEXT NOT NULL CONSTRAINT check_animal_note_table_note_time CHECK (note_time IS TIME (note_time))
	, "id_predefinednotesid" TEXT
	, "created" TEXT NOT NULL CONSTRAINT check_animal_note_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_animal_note_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_animal_note_table_animal_id FOREIGN KEY (id_animalid) REFERENCES animal_table(id_animalid)
	, CONSTRAINT fk_animal_note_table_predefined_not_id FOREIGN KEY (id_predefinednotesid) REFERENCES predefined_notes_table(id_predefinednotesid)
	, CONSTRAINT check_animal_note_table_note_text_and_predefined_note_id CHECK (note_text IS NOT NULL OR id_predefinednotesid IS NOT NULL)
	);

CREATE TABLE "animal_on_lease_table"
-- Breeding leases also require an acompanying animal_location_history record
	("id_animalonleaseid" TEXT PRIMARY KEY
	, "id_animalid" TEXT NOT NULL 
	, "from_id_contactid" TEXT
	, "to_id_contactid" TEXT 
	, "from_id_companyid" TEXT 
	, "to_id_companyid" TEXT
	, "start_lease_date" TEXT NOT NULL CONSTRAINT check_animal_on_lease_table_start_lease_date CHECK (start_lease_date IS DATE (start_lease_date))
	, "end_lease_date" TEXT CONSTRAINT check_animal_on_lease_table_end_lease_date CHECK (end_lease_date IS DATE (end_lease_date))
	, "created" TEXT NOT NULL CONSTRAINT check_animal_on_lease_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_animal_on_lease_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_animal_on_lease_table_animal_id FOREIGN KEY (id_animalid) REFERENCES animal_table(id_animalid)
	, CONSTRAINT fk_animal_on_lease_table_from_contact_id FOREIGN KEY (from_id_contactid) REFERENCES contact_table (id_contactid)
	, CONSTRAINT fk_animal_on_lease_table_to_contact_id FOREIGN KEY (to_id_contactid) REFERENCES contact_table (id_contactid)
	, CONSTRAINT fk_animal_on_lease_table_from_company_id FOREIGN KEY (from_id_companyid) REFERENCES company_table (id_companyid)
	, CONSTRAINT fk_animal_on_lease_table_to_company_id FOREIGN KEY (to_id_companyid) REFERENCES company_table (id_companyid)
	, CONSTRAINT check_animal_on_lease_table_from_contact_id_and_to_contact_id CHECK ((from_id_contactid IS NULL AND from_id_companyid IS NOT NULL) OR (from_id_contactid IS NOT NULL AND from_id_companyid IS NULL))
	, CONSTRAINT check_animal_on_lease_table_from_company_id_and_to_company_id CHECK ((to_id_contactid IS NULL AND to_id_companyid IS NOT NULL) OR (to_id_contactid IS NOT NULL AND to_id_companyid IS NULL))
	);
	
CREATE TABLE "animal_ownership_history_table" 
-- Animals go from ownership of NULL at birth to the first owner and then continue with changes as they are transferred. 
-- The last owner is the one who owned the animal at death.
	("id_animalownershiphistoryid" TEXT PRIMARY KEY
	, "id_animalid" TEXT NOT NULL 
	, "transfer_date" TEXT NOT NULL CONSTRAINT check_animal_ownership_history_table_transter_date CHECK (transfer_date IS DATE (transfer_date))
	, "from_id_contactid" TEXT
	, "to_id_contactid" TEXT  
	, "from_id_companyid" TEXT 
	, "to_id_companyid" TEXT 
	, "id_transferreasonid" TEXT NOT NULL
	, "sale_price" REAL
	, "sale_price_id_unitsid" TEXT 
	, "created" TEXT NOT NULL CONSTRAINT check_animal_ownership_history_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_animal_ownership_history_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_animal_ownership_history_table_animal_id FOREIGN KEY (id_animalid) REFERENCES animal_table (id_animalid)  
	, CONSTRAINT fk_animal_ownership_history_table_from_contact_id FOREIGN KEY (from_id_contactid) REFERENCES contact_table (id_contactid)  
	, CONSTRAINT fk_animal_ownership_history_table_to_contact_id FOREIGN KEY (to_id_contactid) REFERENCES contact_table (id_contactid)  
	, CONSTRAINT fk_animal_ownership_history_table_from_company_id FOREIGN KEY (from_id_companyid) REFERENCES company_table (id_companyid)  
	, CONSTRAINT fk_animal_ownership_history_table_to_company_id FOREIGN KEY (to_id_companyid) REFERENCES company_table (id_companyid)  
	, CONSTRAINT fk_animal_ownership_history_table_transfer_reason_id FOREIGN KEY (id_transferreasonid) REFERENCES transfer_reason_table (id_transferreasonid)  
	, CONSTRAINT fk_animal_ownership_history_table_sale_price_units_id FOREIGN KEY (sale_price_id_unitsid) REFERENCES units_table (id_unitsid)
	, CONSTRAINT check_animal_ownership_history_table_from_contact_id_and_from_company_id CHECK ((from_id_contactid IS NULL AND from_id_companyid IS NULL) OR (from_id_contactid IS NULL AND from_id_companyid IS NOT NULL) OR (from_id_contactid IS NOT NULL AND from_id_companyid IS NULL))  
	, CONSTRAINT check_animal_ownership_history_table_to_contact_id_and_to_contact_id CHECK ((to_id_contactid IS NULL AND to_id_companyid IS NOT NULL) OR (to_id_contactid IS NOT NULL AND to_id_companyid IS NULL))  
	, CONSTRAINT check_animal_ownership_history_table_sale_price_and_units CHECK ((sale_price IS NULL AND sale_price_id_unitsid IS NULL) OR (sale_price IS NOT NULL AND sale_price_id_unitsid IS NOT NULL))	);
	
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
	, "registration_date" TEXT CONSTRAINT check_animal_registration_table_registration_date CHECK (registration_date IS NULL OR registration_date IS DATE (registration_date)) -- birth date for unregistered animals
	, "registration_description" TEXT
	, "id_breeder_id_contactid" TEXT
	, "id_breeder_id_companyid" TEXT
	, "created" TEXT NOT NULL CONSTRAINT check_animal_registration_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_animal_registration_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_animal_registration_table_animal_id FOREIGN KEY (id_animalid) REFERENCES animal_table(id_animalid)  
	, CONSTRAINT fk_animal_registration_table_registry_company_id FOREIGN KEY (id_registry_id_companyid) REFERENCES company_table (id_companyid)  
	, CONSTRAINT fk_animal_registration_table_animal_registration_type_id FOREIGN KEY (id_animalregistrationtypeid) REFERENCES registration_type_table (id_registrationtypeid)  
	, CONSTRAINT fk_animal_registration_table_flock_book_id FOREIGN KEY (id_flockbookid) REFERENCES flock_book_table (id_flockbookid)  
	, CONSTRAINT fk_animal_registration_table_breeder_contact_id FOREIGN KEY (id_breeder_id_contactid) REFERENCES contact_table (id_contactid)  
	, CONSTRAINT fk_animal_registration_table_breeder_company_id FOREIGN KEY (id_breeder_id_companyid) REFERENCES company_table (id_companyid)
	, CONSTRAINT check_animal_registration_table_breeder_contact_id_and_breeder_company_id CHECK ((id_breeder_id_contactid IS NULL AND id_breeder_id_companyid IS NOT NULL) OR (id_breeder_id_contactid IS NOT NULL AND id_breeder_id_companyid IS NULL))
	, CONSTRAINT check_animal_registration_table_registration_number_and_registry_company_id_and_registration_type_and_flock_book_id CHECK((registration_number IS NULL AND id_registry_id_companyid IS NULL AND id_animalregistrationtypeid IS NULL AND id_flockbookid IS NULL) OR (registration_number IS NOT NULL AND id_registry_id_companyid IS NOT NULL AND id_animalregistrationtypeid IS NOT NULL AND id_flockbookid IS NOT NULL))
	, CONSTRAINT unique_registry_company_id_and_registration_type_and_registration_number_and_flock_book_id UNIQUE (id_registry_id_companyid, id_animalregistrationtypeid, registration_number, id_flockbookid)	
);

CREATE TABLE "animal_stored_embryo_table" 
	("id_animalstoredembryoid" TEXT PRIMARY KEY
	, "sire_id" TEXT NOT NULL
	, "dam_id" TEXT NOT NULL
	, "number_embryos_stored" INTEGER NOT NULL  CONSTRAINT check_animal_stored_embryo_table_number_embryos_stored CHECK (number_embryos_stored >= 0)
	, "number_embryos_used" INTEGER NOT NULL CONSTRAINT check_animal_stored_embryo_table_number_embryos_used CHECK (number_embryos_used >= 0 AND number_embryos_used <= number_embryos_stored) DEFAULT 0
	, "number_embryos_per_straw" INTEGER NOT NULL CONSTRAINT check_animal_stored_embryo_table_number_embryos_per_straw CHECK (number_embryos_per_straw >= 1)
	, "goblet_identifier" TEXT NOT NULL
	, "id_locationcollectedid" TEXT NOT NULL
	, "id_locationstoredid" TEXT NOT NULL
	, "date_collected" TEXT NOT NULL CONSTRAINT check_animal_stored_embryo_table_date_collected CHECK (date_collected IS DATE (date_collected))
	, "time_collected" TEXT CONSTRAINT check_animal_stored_embryo_table_time_collected CHECK (time_collected IS TIME (time_collected))
	, "date_female_estrus" TEXT CONSTRAINT check_animal_stored_embryo_table_date_female_estrus CHECK (date_female_estrus IS DATE (date_female_estrus))
	, "id_embryofreezingmethodid" TEXT NOT NULL
	, "id_embryogradeid" TEXT NOT NULL
	, "id_embryostageid" TEXT NOT NULL
	, "id_vetcollectedid" TEXT NOT NULL
	, "id_animalfemalebreedingid" TEXT NOT NULL -- Breeding that produced the embryos
	, "owner_at_collection_id_contactid" TEXT
	, "owner_at_collection_id_companyid" TEXT
	, "owner_id_contactid" TEXT
	, "owner_id_companyid" TEXT
	, "created" TEXT NOT NULL CONSTRAINT check_animal_stored_embryo_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_animal_stored_embryo_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_animal_stored_embryo_table_sire_id FOREIGN KEY (sire_id) REFERENCES animal_table(id_animalid)  
	, CONSTRAINT fk_animal_stored_embryo_table_dam_id FOREIGN KEY (dam_id) REFERENCES animal_table(id_animalid)  
	, CONSTRAINT fk_animal_stored_embryo_table_location_collected_id FOREIGN KEY (id_locationcollectedid) REFERENCES premise_table (id_premiseid)  
	, CONSTRAINT fk_animal_stored_embryo_table_location_stored_id FOREIGN KEY (id_locationstoredid) REFERENCES premise_table (id_premiseid)  
	, CONSTRAINT fk_animal_stored_embryo_table_embryo_freezing_method_id FOREIGN KEY (id_embryofreezingmethodid) REFERENCES embryo_freezing_method_table (id_embryofreezingmethodid)  
	, CONSTRAINT fk_animal_stored_embryo_table_embryo_grade_id FOREIGN KEY (id_embryogradeid) REFERENCES embryo_grade_table (id_embryogradeid)  
	, CONSTRAINT fk_animal_stored_embryo_table_embryo_stage_id FOREIGN KEY (id_embryostageid) REFERENCES embryo_stage_table (id_embryostageid)  
	, CONSTRAINT fk_animal_stored_embryo_table_vet_collected_id FOREIGN KEY (id_vetcollectedid) REFERENCES contact_veterinarian_table (id_contactveterinarianid)  
	, CONSTRAINT fk_animal_stored_embryo_table_animal_femal_breeding_id FOREIGN KEY (id_animalfemalebreedingid) REFERENCES animal_female_breeding_table (id_animalfemalebreedingid)  
	, CONSTRAINT fk_animal_stored_embryo_table_owner_at_collection_contact_id FOREIGN KEY (owner_at_collection_id_contactid) REFERENCES contact_table (id_contactid)  
	, CONSTRAINT fk_animal_stored_embryo_table_owner_at_collection_company_id FOREIGN KEY (owner_at_collection_id_companyid) REFERENCES company_table (id_companyid)  
	, CONSTRAINT fk_animal_stored_embryo_table_owner_contact_id FOREIGN KEY (owner_id_contactid) REFERENCES contact_table (id_contactid)  
	, CONSTRAINT fk_animal_stored_embryo_table_owner_company_id FOREIGN KEY (owner_id_companyid) REFERENCES company_table (id_companyid)
	, CONSTRAINT check_animal_stored_embryo_table_owner_at_collection_contact_id_and_owner_at_collection_company_id CHECK ((owner_at_collection_id_contactid IS NULL AND owner_at_collection_id_companyid IS NOT NULL) OR (owner_at_collection_id_contactid IS NOT NULL AND owner_at_collection_id_companyid IS NULL))
	, CONSTRAINT check_animal_stored_embryo_table_owner_contact_id_and_owner_company_id CHECK ((owner_id_contactid IS NULL AND owner_id_companyid IS NOT NULL) OR (owner_id_contactid IS NOT NULL AND owner_id_companyid IS NULL))	
	);
	
CREATE TABLE "animal_stored_semen_table" 
	("id_animalstoredsemenid" TEXT PRIMARY KEY
	, "id_animalid" TEXT NOT NULL 
	, "number_straws_stored" INTEGER NOT NULL CONSTRAINT check_animal_stored_semen_table_number_straws_stored CHECK (number_straws_stored >= 0)
	, "number_straws_used" INTEGER NOT NULL CONSTRAINT check_animal_stored_semen_table_number_straws_used CHECK (number_straws_used >= 0 AND number_straws_used <= number_straws_stored) DEFAULT "0"
	, "straws_per_insemination" REAL NOT NULL CONSTRAINT check_animal_stored_semen_table_straws_per_insemination CHECK (number_straws_stored >= 0.0)
	, "id_semenextenderid" TEXT NOT NULL
	, "post_thaw_motility" REAL CONSTRAINT check_animal_stored_semen_table_post_thaw_motility CHECK (post_thaw_motility IS NULL OR post_thaw_motility >= 0.0)
	, "post_thaw_progressive_motility" REAL CONSTRAINT check_animal_stored_semen_table_post_thaw_progressive_motility CHECK (post_thaw_progressive_motility IS NULL OR post_thaw_progressive_motility >= 0.0)
	, "motile_sperm_per_insemination" REAL CONSTRAINT check_animal_stored_semen_table_motile_sperm_per_insemination CHECK (motile_sperm_per_insemination IS NULL OR motile_sperm_per_insemination >= 0.0)
	, "goblet_identifier" TEXT NOT NULL
	, "id_locationcollectedid" TEXT NOT NULL
	, "date_collected" TEXT NOT NULL CONSTRAINT check_animal_stored_semen_table_date_collected CHECK (date_collected IS DATE (date_collected))
	, "time_collected" TEXT CONSTRAINT check_animal_stored_semen_table_time_collected CHECK (time_collected IS TIME (time_collected))
	, "owner_at_collection_id_contactid" TEXT
	, "owner_at_collection_id_companyid" TEXT
	, "owner_id_contactid" TEXT
	, "owner_id_companyid" TEXT
	, "created" TEXT NOT NULL CONSTRAINT check_animal_stored_semen_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_animal_stored_semen_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_animal_stored_semen_table_animal_id FOREIGN KEY (id_animalid) REFERENCES animal_table (id_animalid)  
	, CONSTRAINT fk_animal_stored_semen_table_semen_extender_id FOREIGN KEY (id_semenextenderid) REFERENCES semen_extender_table (id_semenextenderid)  
	, CONSTRAINT fk_animal_stored_semen_table_location_collected_id FOREIGN KEY (id_locationcollectedid) REFERENCES premise_table (id_premiseid)  
	, CONSTRAINT fk_animal_stored_semen_table_owner_at_collection_contact_id FOREIGN KEY (owner_at_collection_id_contactid) REFERENCES contact_table (id_contactid)  
	, CONSTRAINT fk_animal_stored_semen_table_owner_at_collection_company_id FOREIGN KEY (owner_at_collection_id_companyid) REFERENCES company_table (id_companyid)  
	, CONSTRAINT fk_animal_stored_semen_table_owner_contact_id FOREIGN KEY (owner_id_contactid) REFERENCES contact_table (id_contactid)  
	, CONSTRAINT fk_animal_stored_semen_table_owner_company_id FOREIGN KEY (owner_id_companyid) REFERENCES company_table (id_companyid)
	, CONSTRAINT check_animal_stored_semen_table_owner_at_collection_contact_id_and_owner_at_collection_company_id CHECK ((owner_at_collection_id_contactid IS NULL AND owner_at_collection_id_companyid IS NOT NULL) OR (owner_at_collection_id_contactid IS NOT NULL AND owner_at_collection_id_companyid IS NULL))
	, CONSTRAINT check_animal_stored_semen_table_owner_contact_id_and_owner_company_id CHECK ((owner_id_contactid IS NULL AND owner_id_companyid IS NOT NULL) OR (owner_id_contactid IS NOT NULL AND owner_id_companyid IS NULL))	
	);
	
CREATE TABLE "animal_table" 
	("id_animalid" TEXT PRIMARY KEY
	, "animal_name" TEXT NOT NULL -- This name is the call or farm name. 
	--Registered animals may have different registered names for each registry they are in.
	--This is the name field that can be queried to locate sheep records on the farm app. 
	--Other registered names may be searchable in the desktop but cannot be searched on the mobile app. 
	, "id_sexid" TEXT NOT NULL -- The current sex of the animal. This will change if the animal is spayed or castrated. 
	, "sex_change_date" TEXT CONSTRAINT check_animal_table_sex_change_date CHECK (sex_change_date IS DATE (sex_change_date))
	, "birth_date" TEXT CONSTRAINT check_animal_table_birth_date CHECK (birth_date IS DATE (birth_date)) -- NULL is an Unknown birthdate. If only a year is given we make it 1 January. If a year and month we make it the first of that month so that all dates are considered dates.
	, "birth_time" TEXT CONSTRAINT check_animal_table_birth_time CHECK (birth_time IS TIME (birth_time))
	, "id_birthtypeid" TEXT NOT NULL DEFAULT "7585ea2e-dcdf-41cb-94c1-4d133d624c1e" -- Set to unknown as a default
	, "birth_weight" REAL CONSTRAINT check_animal_table_birth_weight CHECK (birth_weight IS NULL OR birth_weight > 0.0)
	, "birth_weight_id_unitsid" TEXT
	, "birth_order" INTEGER CONSTRAINT check_animal_table_birth_order CHECK (birth_order IS NULL OR birth_order > 0)
	, "rear_type" TEXT
	, "weaned_date" TEXT CONSTRAINT check_animal_table_weaned_date CHECK (weaned_date IS DATE (weaned_date))
	, "death_date" TEXT CONSTRAINT check_animal_table_death_date CHECK (death_date IS DATE (death_date))
	, "id_deathreasonid" TEXT 
	, "sire_id" TEXT -- genetic sire
	, "dam_id" TEXT -- genetic dam
	, "foster_dam_id" TEXT -- after birth dam that raised the animal
	, "surrogate_dam_id" TEXT --embryo transfer recipient dam
	, "hand_reared" INTEGER  NOT NULL DEFAULT 0 CONSTRAINT check_animal_table_hand_reared CHECK (hand_reared = 0 OR hand_reared = 1) -- Boolean 1 = TRUE indicates the animal was hand reared
	, "id_managementgroupid" TEXT
	, "created" TEXT NOT NULL CONSTRAINT check_animal_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_animal_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_animal_table_sex_id FOREIGN KEY (id_sexid) REFERENCES sex_table(id_sexid)  
	, CONSTRAINT fk_animal_table_birth_type_id FOREIGN KEY (id_birthtypeid) REFERENCES birth_type_table (id_birthtypeid)  
	, CONSTRAINT fk_animal_table_birth_weight_units_id FOREIGN KEY (birth_weight_id_unitsid) REFERENCES units_table (id_unitsid)  
	, CONSTRAINT fk_animal_table_rear_type_id FOREIGN KEY (rear_type) REFERENCES birth_type_table (id_birthtypeid)  
	, CONSTRAINT fk_animal_table_death_reason_id FOREIGN KEY (id_deathreasonid) REFERENCES death_reason_table (id_deathreasonid)  
	, CONSTRAINT fk_animal_table_sire_id FOREIGN KEY (sire_id) REFERENCES animal_table (id_animalid)  
	, CONSTRAINT fk_animal_table_dam_id FOREIGN KEY (dam_id) REFERENCES animal_table (id_animalid)  
	, CONSTRAINT fk_animal_table_foster_dam_id FOREIGN KEY (foster_dam_id) REFERENCES animal_table (id_animalid)  
	, CONSTRAINT fk_animal_table_surrogate_dam_id FOREIGN KEY (surrogate_dam_id) REFERENCES animal_table (id_animalid)  
	, CONSTRAINT fk_animal_table_management_group_id FOREIGN KEY (id_managementgroupid) REFERENCES management_group_table (id_managementgroupid)
	, CONSTRAINT check_animal_table_birth_weight_and_units CHECK ((birth_weight IS NULL AND birth_weight_id_unitsid IS NULL) OR (birth_weight IS NOT NULL AND birth_weight_id_unitsid IS NOT NULL))
	, CONSTRAINT check_animal_table_death_date_and_reason CHECK ((death_date IS NULL AND id_deathreasonid IS NULL) OR (death_date IS NOT NULL AND id_deathreasonid IS NOT NULL))
	);
	
CREATE TABLE "animal_tissue_sample_taken_table"
	( "id_animaltissuesampletakenid" TEXT PRIMARY KEY
	, "id_animalid" TEXT NOT NULL 
	, "id_tissuesampletypeid" TEXT NOT NULL
	, "tissue_sample_date" TEXT NOT NULL CONSTRAINT check_animal_tissue_sample_taken_table_tissue_sample_date CHECK (tissue_sample_date IS DATE (tissue_sample_date))
	, "tissue_sample_time" TEXT CONSTRAINT check_animal_tissue_sample_taken_table_tissue_sample_time CHECK (tissue_sample_time IS TIME (tissue_sample_time))
	, "id_tissuesamplecontainertypeid" TEXT NOT NULL
	, "tissue_sample_container_id" TEXT
	, "tissue_sample_container_exp_date" TEXT CONSTRAINT check_animal_tissue_sample_taken_table_tissue_sample_container_exp_date CHECK (tissue_sample_container_exp_date IS DATE (tissue_sample_container_exp_date))
	, "created" TEXT NOT NULL CONSTRAINT check_animal_tissue_sample_taken_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_animal_tissue_sample_taken_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_animal_tissue_sample_taken_table_animal_id FOREIGN KEY (id_animalid) REFERENCES animal_table (id_animalid)
	, CONSTRAINT fk_animal_tissue_sample_taken_table_tissue_sample_type_id FOREIGN KEY (id_tissuesampletypeid) REFERENCES tissue_sample_type_table (id_tissuesampletypeid)
	, CONSTRAINT fk_animal_tissue_sample_taken_table_tissue_sample_container_type_id FOREIGN KEY (id_tissuesamplecontainertypeid) REFERENCES tissue_sample_container_type_table (id_tissuesamplecontainertypeid)
	);
	
CREATE TABLE "animal_tissue_test_request_table"
	( "id_animaltissuetestrequestid" TEXT PRIMARY KEY
	, "id_animaltissuesampletakenid" TEXT NOT NULL
	, "id_tissuetestid" TEXT NOT NULL
	, "id_companylaboratoryid" TEXT NOT NULL
	, "tissue_sample_lab_accession_id" TEXT
	, "tissue_test_results" TEXT
	, "tissue_test_results_date" TEXT CONSTRAINT check_animal_tissue_test_request_table_tissue_test_results_date CHECK (tissue_test_results_date IS DATE (tissue_test_results_date))
	, "tissue_test_results_time" TEXT CONSTRAINT check_animal_tissue_test_request_table_tissue_test_results_time CHECK (tissue_test_results_time IS TIME (tissue_test_results_time))
	, "id_tissue_test_results_id_animalexternalfileid" TEXT
	, "created" TEXT NOT NULL CONSTRAINT check_animal_tissue_test_request_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_animal_tissue_test_request_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_animal_tissue_test_request_table_animal_tissue_sample_take_id FOREIGN KEY (id_animaltissuesampletakenid) REFERENCES animal_tissue_sample_taken_table (id_animaltissuesampletakenid)
	, CONSTRAINT fk_animal_tissue_test_request_table_tissue_test_id FOREIGN KEY (id_tissuetestid) REFERENCES tissue_test_table (id_tissuetestid)
	, CONSTRAINT fk_animal_tissue_test_request_table_company_laboratory_id FOREIGN KEY (id_companylaboratoryid) REFERENCES company_laboratory_table (id_companylaboratoryid)
	, CONSTRAINT fk_animal_tissue_test_request_table_tissue_test_results_animal_external_file_id FOREIGN KEY (id_tissue_test_results_id_animalexternalfileid) REFERENCES animal_external_file_table (id_animalexternalfileid)
	);
	
CREATE TABLE "animaltrakker_default_settings_table" 
--	Most of these are pointers into the referenced table
-- All the color fields are pointers into the id_color_table
--	All the location fields are pointers into the id_location_table
-- All the contact and company fields are pointers into the contact or company tables
	("id_animaltrakkerdefaultsettingsid" TEXT PRIMARY KEY
	, "default_settings_name" TEXT NOT NULL CONSTRAINT unique_animaltrakker_default_settings_table_default_settings_name UNIQUE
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
	, "id_flockprefixid" TEXT
	, "id_breedid" TEXT NOT NULL 
	, "id_sexid" TEXT NOT NULL	
	, "id_idtypeid_primary" TEXT NOT NULL 
	, "id_idtypeid_secondary" TEXT
	, "id_idtypeid_tertiary" TEXT
	, "id_eid_tag_male_color_female_color_same" INTEGER NOT NULL CONSTRAINT check_animaltrakker_default_settings_table_id_eid_tag_male_color_female_color_same CHECK (id_eid_tag_male_color_female_color_same = 0 OR id_eid_tag_male_color_female_color_same = 1) -- Boolean 1 = true
	, "eid_tag_color_male" TEXT
	, "eid_tag_color_female" TEXT
	, "eid_tag_location" TEXT
	, "id_farm_tag_male_color_female_color_same" INTEGER NOT NULL CONSTRAINT check_animaltrakker_default_settings_table_id_farm_tag_male_color_female_color_same CHECK (id_farm_tag_male_color_female_color_same = 0 OR id_farm_tag_male_color_female_color_same = 1) -- Boolean 1 = true
	, "farm_tag_based_on_eid_tag" INTEGER NOT NULL CONSTRAINT check_animaltrakker_default_settings_table_farm_tag_based_on_eid_tag CHECK (farm_tag_based_on_eid_tag = 0 OR farm_tag_based_on_eid_tag = 1) -- Boolean 1 = true
	, "farm_tag_number_digits_from_eid" INTEGER
	, "farm_tag_color_male" TEXT
	, "farm_tag_color_female" TEXT
	, "farm_tag_location" TEXT
	, "id_fed_tag_male_color_female_color_same" INTEGER NOT NULL CONSTRAINT check_animaltrakker_default_settings_table_id_fed_tag_male_color_female_color_same CHECK (id_fed_tag_male_color_female_color_same = 0 OR id_fed_tag_male_color_female_color_same = 1) -- Boolean 1 = true
	, "fed_tag_color_male" TEXT
	, "fed_tag_color_female" TEXT
	, "fed_tag_location" TEXT
	, "id_nues_tag_male_color_female_color_same" INTEGER NOT NULL CONSTRAINT check_animaltrakker_default_settings_table_id_nues_tag_male_color_female_color_same CHECK (id_nues_tag_male_color_female_color_same = 0 OR id_nues_tag_male_color_female_color_same = 1) -- Boolean 1 = true
	, "nues_tag_color_male" TEXT
	, "nues_tag_color_female" TEXT
	, "nues_tag_location" TEXT
	, "id_trich_tag_male_color_female_color_same" INTEGER NOT NULL CONSTRAINT check_animaltrakker_default_settings_table_id_trich_tag_male_color_female_color_same CHECK (id_trich_tag_male_color_female_color_same = 0 OR id_trich_tag_male_color_female_color_same = 1) -- Boolean 1 = true
	, "trich_tag_color_male" TEXT
	, "trich_tag_color_female" TEXT
	, "trich_tag_location" TEXT
	, "trich_tag_auto_increment" INTEGER NOT NULL CONSTRAINT check_animaltrakker_default_settings_table_trich_tag_auto_increment CHECK (trich_tag_auto_increment = 0 OR trich_tag_auto_increment = 1) -- Boolean 1 = true
	, "trich_tag_next_tag_number" INTEGER 
	, "id_bangs_tag_male_color_female_color_same" TEXT NOT NULL CONSTRAINT check_animaltrakker_default_settings_table_id_bangs_tag_male_color_female_color_same CHECK (id_bangs_tag_male_color_female_color_same = 0 OR id_bangs_tag_male_color_female_color_same = 1) -- Boolean 1 = true
	, "bangs_tag_color_male" TEXT
	, "bangs_tag_color_female" TEXT
	, "bangs_tag_location" TEXT
	, "id_sale_order_tag_male_color_female_color_same" INTEGER NOT NULL CONSTRAINT check_animaltrakker_default_settings_table_id_sale_order_tag_male_color_female_color_same CHECK (id_sale_order_tag_male_color_female_color_same = 0 OR id_sale_order_tag_male_color_female_color_same = 1) -- Boolean 1 = true
	, "sale_order_tag_color_male" TEXT
	, "sale_order_tag_color_female" TEXT
	, "sale_order_tag_location" TEXT
	, "use_paint_marks" INTEGER NOT NULL CONSTRAINT check_animaltrakker_default_settings_table_use_paint_marks CHECK (use_paint_marks = 0 OR use_paint_marks = 1) -- Boolean 1 = true
	, "paint_mark_color" TEXT
	, "paint_mark_location" TEXT
	, "tattoo_color" TEXT
	, "tattoo_location" TEXT
	, "freeze_brand_location" TEXT
	, "id_idremovereasonid" TEXT NOT NULL	
	, "id_tissuesampletypeid" TEXT
	, "id_tissuetestid" TEXT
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
	, "created" TEXT NOT NULL CONSTRAINT check_animaltrakker_default_settings_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_animaltrakker_default_settings_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_animaltrakker_default_settings_table_owner_contact_id FOREIGN KEY (owner_id_contactid) REFERENCES contact_table (id_contactid)  
	, CONSTRAINT fk_animaltrakker_default_settings_table_owner_company_id FOREIGN KEY (owner_id_companyid) REFERENCES company_table (id_companyid)  
	, CONSTRAINT fk_animaltrakker_default_settings_table_owner_premise_id FOREIGN KEY (owner_id_premiseid) REFERENCES premise_table (id_premiseid)  
	, CONSTRAINT fk_animaltrakker_default_settings_table_breeder_contact_id FOREIGN KEY (breeder_id_contactid) REFERENCES contact_table (id_contactid)  
	, CONSTRAINT fk_animaltrakker_default_settings_table_breeder_company_id FOREIGN KEY (breeder_id_companyid) REFERENCES company_table (id_companyid)  
	, CONSTRAINT fk_animaltrakker_default_settings_table_breeder_premise_id FOREIGN KEY (breeder_id_premiseid) REFERENCES premise_table (id_premiseid)  
	, CONSTRAINT fk_animaltrakker_default_settings_table_vet_contact_id FOREIGN KEY (vet_id_contactid) REFERENCES contact_table (id_contactid)  
	, CONSTRAINT fk_animaltrakker_default_settings_table_vet_premise_id FOREIGN KEY (vet_id_premiseid) REFERENCES premise_table (id_premiseid)  
	, CONSTRAINT fk_animaltrakker_default_settings_table_lab_company_id FOREIGN KEY (lab_id_companyid) REFERENCES company_table (id_companyid)  
	, CONSTRAINT fk_animaltrakker_default_settings_table_lab_premise_id FOREIGN KEY (lab_id_premiseid) REFERENCES premise_table (id_premiseid)  
	, CONSTRAINT fk_animaltrakker_default_settings_table_registry_company_id FOREIGN KEY (id_registry_id_companyid) REFERENCES company_table (id_companyid)  
	, CONSTRAINT fk_animaltrakker_default_settings_table_registry_premise_id FOREIGN KEY (registry_id_premiseid) REFERENCES premise_table (id_premiseid)  
	, CONSTRAINT fk_animaltrakker_default_settings_table_flock_prefix_id FOREIGN KEY (id_flockprefixid) REFERENCES flock_prefix_table(id_flockprefixid)  
	, CONSTRAINT fk_animaltrakker_default_settings_table_breed_id FOREIGN KEY (id_breedid) REFERENCES breed_table (id_breedid)  
	, CONSTRAINT fk_animaltrakker_default_settings_table_sex_id FOREIGN KEY (id_sexid) REFERENCES sex_table (id_sexid)  
	, CONSTRAINT fk_animaltrakker_default_settings_table_id_type_id_primary FOREIGN KEY (id_idtypeid_primary) REFERENCES id_type_table (id_idtypeid)  
	, CONSTRAINT fk_animaltrakker_default_settings_table_id_type_id_secondary FOREIGN KEY (id_idtypeid_secondary) REFERENCES id_type_table (id_idtypeid)  
	, CONSTRAINT fk_animaltrakker_default_settings_table_id_type_id_tertiary FOREIGN KEY (id_idtypeid_tertiary) REFERENCES id_type_table (id_idtypeid)  
	, CONSTRAINT fk_animaltrakker_default_settings_table_eid_tag_color_male FOREIGN KEY (eid_tag_color_male) REFERENCES id_color_table (id_idcolorid)  
	, CONSTRAINT fk_animaltrakker_default_settings_table_eid_tag_color_female FOREIGN KEY (eid_tag_color_female) REFERENCES id_color_table (id_idcolorid)  
	, CONSTRAINT fk_animaltrakker_default_settings_table_eid_tag_location FOREIGN KEY (eid_tag_location) REFERENCES id_location_table (id_idlocationid)  
	, CONSTRAINT fk_animaltrakker_default_settings_table_farm_tag_color_male FOREIGN KEY (farm_tag_color_male) REFERENCES id_color_table (id_idcolorid)  
	, CONSTRAINT fk_animaltrakker_default_settings_table_farm_tag_color_female FOREIGN KEY (farm_tag_color_female) REFERENCES id_color_table (id_idcolorid)  
	, CONSTRAINT fk_animaltrakker_default_settings_table_farm_tag_location FOREIGN KEY (farm_tag_location) REFERENCES id_location_table (id_idlocationid)  
	, CONSTRAINT fk_animaltrakker_default_settings_table_fed_tag_color_male FOREIGN KEY (fed_tag_color_male) REFERENCES id_color_table (id_idcolorid)  
	, CONSTRAINT fk_animaltrakker_default_settings_table_fed_tag_color_female FOREIGN KEY (fed_tag_color_female) REFERENCES id_color_table (id_idcolorid)  
	, CONSTRAINT fk_animaltrakker_default_settings_table_fed_tag_location FOREIGN KEY (fed_tag_location) REFERENCES id_location_table (id_idlocationid)  
	, CONSTRAINT fk_animaltrakker_default_settings_table_nues_tag_color_male FOREIGN KEY (nues_tag_color_male) REFERENCES id_color_table (id_idcolorid)  
	, CONSTRAINT fk_animaltrakker_default_settings_table_nues_tag_color_female FOREIGN KEY (nues_tag_color_female) REFERENCES id_color_table (id_idcolorid)  
	, CONSTRAINT fk_animaltrakker_default_settings_table_nues_tag_location FOREIGN KEY (nues_tag_location) REFERENCES id_location_table (id_idlocationid)  
	, CONSTRAINT fk_animaltrakker_default_settings_table_trich_tag_color_male FOREIGN KEY (trich_tag_color_male) REFERENCES id_color_table (id_idcolorid)  
	, CONSTRAINT fk_animaltrakker_default_settings_table_trich_tag_color_female FOREIGN KEY (trich_tag_color_female) REFERENCES id_color_table (id_idcolorid)  
	, CONSTRAINT fk_animaltrakker_default_settings_table_trich_tag_location FOREIGN KEY (trich_tag_location) REFERENCES id_location_table (id_idlocationid)  
	, CONSTRAINT fk_animaltrakker_default_settings_table_bangs_tag_color_male FOREIGN KEY (bangs_tag_color_male) REFERENCES id_color_table (id_idcolorid)  
	, CONSTRAINT fk_animaltrakker_default_settings_table_bangs_tag_color_female FOREIGN KEY (bangs_tag_color_female) REFERENCES id_color_table (id_idcolorid)  
	, CONSTRAINT fk_animaltrakker_default_settings_table_bangs_tag_location FOREIGN KEY (bangs_tag_location) REFERENCES id_location_table (id_idlocationid)  
	, CONSTRAINT fk_animaltrakker_default_settings_table_sale_order_tag_color_male FOREIGN KEY (sale_order_tag_color_male) REFERENCES id_color_table (id_idcolorid)  
	, CONSTRAINT fk_animaltrakker_default_settings_table_sale_order_tag_color_female FOREIGN KEY (sale_order_tag_color_female) REFERENCES id_color_table (id_idcolorid)  
	, CONSTRAINT fk_animaltrakker_default_settings_table_sale_order_tag_location FOREIGN KEY (sale_order_tag_location) REFERENCES id_location_table (id_idlocationid)  
	, CONSTRAINT fk_animaltrakker_default_settings_table_paint_mark_color FOREIGN KEY (paint_mark_color) REFERENCES id_color_table (id_idcolorid)  
	, CONSTRAINT fk_animaltrakker_default_settings_table_paint_mark_location FOREIGN KEY (paint_mark_location) REFERENCES id_location_table (id_idlocationid)  
	, CONSTRAINT fk_animaltrakker_default_settings_table_tatoo_color FOREIGN KEY (tattoo_color) REFERENCES id_color_table (id_idcolorid)  
	, CONSTRAINT fk_animaltrakker_default_settings_table_tatoo_location FOREIGN KEY (tattoo_location) REFERENCES id_location_table (id_idlocationid)  
	, CONSTRAINT fk_animaltrakker_default_settings_table_freeze_branch_location FOREIGN KEY (freeze_brand_location) REFERENCES id_location_table (id_idlocationid)  
	, CONSTRAINT fk_animaltrakker_default_settings_table_id_remove_reason_id FOREIGN KEY (id_idremovereasonid) REFERENCES id_remove_reason_table (id_idremovereasonid)  
	, CONSTRAINT fk_animaltrakker_default_settings_table_tissue_sample_type_id FOREIGN KEY (id_tissuesampletypeid) REFERENCES tissue_sample_type_table (id_tissuesampletypeid)  
	, CONSTRAINT fk_animaltrakker_default_settings_table_tissue_test_id FOREIGN KEY (id_tissuetestid) REFERENCES tissue_test_table (id_tissuetestid)  
	, CONSTRAINT fk_animaltrakker_default_settings_table_tissue_sample_container_type_id FOREIGN KEY (id_tissuesamplecontainertypeid) REFERENCES tissue_sample_container_type_table (id_tissuesamplecontainertypeid)  
	, CONSTRAINT fk_animaltrakker_default_settings_table_birth_type_id FOREIGN KEY (birth_type) REFERENCES birth_type_table (id_birthtypeid)  
	, CONSTRAINT fk_animaltrakker_default_settings_table_rear_type_id FOREIGN KEY (rear_type) REFERENCES birth_type_table (id_birthtypeid)  
	, CONSTRAINT fk_animaltrakker_default_settings_table_birth_weight_units_id FOREIGN KEY (birth_weight_id_unitsid) REFERENCES units_table (id_unitsid)  
	, CONSTRAINT fk_animaltrakker_default_settings_table_weight_units_id FOREIGN KEY (weight_id_unitsid) REFERENCES units_table (id_unitsid)  
	, CONSTRAINT fk_animaltrakker_default_settings_table_sale_price_units_id FOREIGN KEY (sale_price_id_unitsid) REFERENCES units_table (id_unitsid)  
	, CONSTRAINT fk_animaltrakker_default_settings_table_death_reason_id FOREIGN KEY (id_deathreasonid) REFERENCES death_reason_table (id_deathreasonid)  
	, CONSTRAINT fk_animaltrakker_default_settings_table_transfer_reason_id FOREIGN KEY (id_transferreasonid) REFERENCES transfer_reason_table (id_transferreasonid)
	, CONSTRAINT check_animaltrakker_default_settings_table_owner_contact_id_and_owner_company_id CHECK ((owner_id_contactid IS NULL AND owner_id_companyid IS NOT NULL) OR (owner_id_contactid IS NOT NULL AND owner_id_companyid IS NULL))  
	, CONSTRAINT check_animaltrakker_default_settings_table_breeder_contact_id_and_breeder_company_id CHECK ((breeder_id_contactid IS NULL AND breeder_id_companyid IS NOT NULL) OR (breeder_id_contactid IS NOT NULL AND breeder_id_companyid IS NULL))  
	, CONSTRAINT check_animaltrakker_default_settings_table_vet_contact_id_and_vet_premise_id CHECK ((vet_id_contactid IS NULL AND vet_id_premiseid IS NULL) OR (vet_id_contactid IS NOT NULL AND vet_id_premiseid IS NOT NULL))  
	, CONSTRAINT check_animaltrakker_default_settings_table_lab_company_id_and_lab_premise_id CHECK ((lab_id_companyid IS NULL AND lab_id_premiseid IS NULL) OR (lab_id_companyid IS NOT NULL AND lab_id_premiseid IS NOT NULL))  
	, CONSTRAINT check_animaltrakker_default_settings_table_registry_company_id_and_registry_premise_id CHECK ((id_registry_id_companyid IS NULL AND registry_id_premiseid IS NULL) OR (id_registry_id_companyid IS NOT NULL AND registry_id_premiseid IS NOT NULL))  
	, CONSTRAINT check_animaltrakker_default_settings_table_farm_based_on_eid_tag_and_farm_tag_eid_digits CHECK ((farm_tag_based_on_eid_tag = 0 AND farm_tag_number_digits_from_eid IS NULL) OR (farm_tag_based_on_eid_tag = 1 AND 0 < farm_tag_number_digits_from_eid))  
	, CONSTRAINT check_animaltrakker_default_settings_table_trich_auto_increment_and_trich_tag_next_number CHECK (trich_tag_auto_increment = 0 OR (trich_tag_auto_increment = 1 AND trich_tag_next_tag_number IS NOT NULL))  
	, CONSTRAINT check_animaltrakker_default_settings_table_eid_tag_male_female_same_color CHECK (id_eid_tag_male_color_female_color_same = 0  OR eid_tag_color_male = eid_tag_color_female)  
	, CONSTRAINT check_animaltrakker_default_settings_table_farm_tag_male_female_same_color CHECK (id_farm_tag_male_color_female_color_same = 0  OR farm_tag_color_male = farm_tag_color_female)  
	, CONSTRAINT check_animaltrakker_default_settings_table_fed_tag_male_female_same_color CHECK (id_fed_tag_male_color_female_color_same = 0  OR fed_tag_color_male = fed_tag_color_female)  
	, CONSTRAINT check_animaltrakker_default_settings_table_nues_tag_male_female_same_color CHECK (id_nues_tag_male_color_female_color_same = 0  OR nues_tag_color_male = nues_tag_color_female)  
	, CONSTRAINT check_animaltrakker_default_settings_table_trich_tag_male_female_same_color CHECK (id_trich_tag_male_color_female_color_same = 0  OR trich_tag_color_male = trich_tag_color_female)  
	, CONSTRAINT check_animaltrakker_default_settings_table_bangs_tag_male_female_same_color CHECK (id_bangs_tag_male_color_female_color_same = 0  OR bangs_tag_color_male = bangs_tag_color_female)  
	, CONSTRAINT check_animaltrakker_default_settings_table_sale_order_tag_male_female_same_color CHECK (id_sale_order_tag_male_color_female_color_same = 0  OR sale_order_tag_color_male = sale_order_tag_color_female)
	);
	
CREATE TABLE "animaltrakker_metadata_table"
	( "id_animaltrakkermetadataid" TEXT PRIMARY KEY
	, "database_version" TEXT NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_animaltrakker_metadata_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_animaltrakker_metadata_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	);
	
CREATE TABLE "birth_type_table" 
	( "id_birthtypeid" TEXT PRIMARY KEY
	, "birth_type" TEXT NOT NULL CONSTRAINT unique_birth_type_table_birth_type UNIQUE
	, "birth_type_abbrev" TEXT NOT NULL CONSTRAINT unique_birth_type_table_birth_type_abbrev UNIQUE
	, "birth_type_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_birth_type_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_birth_type_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	);
	
CREATE TABLE "breed_table" 
	("id_breedid" TEXT PRIMARY KEY
	, "breed_name" TEXT NOT NULL
	, "breed_abbrev" TEXT NOT NULL
	, "breed_display_order" INTEGER NOT NULL
	, "id_speciesid" TEXT NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_breed_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_breed_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT unique_breed_table_species_id_and_breed_name UNIQUE(id_speciesid, breed_name)
	, CONSTRAINT unique_breed_table_species_id_and_breed_abbrev UNIQUE(id_speciesid, breed_abbrev)
	);
	
CREATE TABLE "cluster_calculation_type_table" 
	( "id_clustercalculationtypeid" TEXT PRIMARY KEY
	, "cluster_calculation_type" TEXT NOT NULL CONSTRAINT unique_cluster_calculation_type_table_cluster_calculation_type UNIQUE
	, "cluster_calculation_type_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_cluster_calculation_type_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_cluster_calculation_type_table_modified_timestamp CHECK (modified IS DATETIME (modified))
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
	, "created" TEXT NOT NULL CONSTRAINT check_cluster_evaluation_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_cluster_evaluation_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_cluster_evaluation_table_cluster_calculation_type_id FOREIGN KEY (id_clustercalculationtypeid) REFERENCES cluster_calculation_type_table (id_clustercalculationtypeid)
	, CONSTRAINT fk_cluster_evaluation_table_cluster_calculation_contact_id FOREIGN KEY (cluster_calculation_id_contactid) REFERENCES contact_table (id_contactid)
	, CONSTRAINT fk_cluster_evaluation_table_cluster_calculation_company_id FOREIGN KEY (cluster_calculation_id_companyid) REFERENCES company_table (id_companyid)
	, CONSTRAINT check_cluster_evaluation_table_cluster_calculation_contact_id_and_cluster_calculation_company_id CHECK ((cluster_calculation_id_contactid IS NULL AND cluster_calculation_id_companyid IS NOT NULL) OR (cluster_calculation_id_contactid IS NOT NULL AND cluster_calculation_id_companyid IS NULL))
	);

CREATE TABLE "cluster_name_table"
	("id_clusternameid" TEXT PRIMARY KEY
	, "cluster_name" TEXT NOT NULL
	, "id_clusterevaluationid" TEXT NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_cluster_name_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_cluster_name_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_cluster_name_table_cluster_evaluation_id FOREIGN KEY (id_clusterevaluationid) REFERENCES cluster_evaluation_table(id_clusterevaluationid)
	);
	
CREATE TABLE "company_email_table" 
	("id_companyemailid" TEXT PRIMARY KEY
	, "id_companyid" TEXT NOT NULL
	, "id_emailtypeid" TEXT NOT NULL
	, "company_email" TEXT NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_company_email_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_company_email_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_company_email_table_company_id FOREIGN KEY (id_companyid) REFERENCES company_table (id_companyid)
	, CONSTRAINT fk_company_email_table_email_type_id FOREIGN KEY (id_emailtypeid) REFERENCES email_type_table (id_emailtypeid)
	);
	
CREATE TABLE "company_laboratory_table" 
	("id_companylaboratoryid" TEXT PRIMARY KEY
	, "id_companyid" TEXT NOT NULL
	, "laboratory_display_order" INTEGER NOT NULL
	, "lab_license_number" TEXT
	, "created" TEXT NOT NULL CONSTRAINT check_company_laboratory_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_company_laboratory_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_company_laboratory_table_company_id FOREIGN KEY (id_companyid) REFERENCES company_table (id_companyid)
	);
	
CREATE TABLE "company_note_table" 
	("id_companynoteid" TEXT PRIMARY KEY
	, "id_companyid" TEXT NOT NULL
	, "company_note_date" TEXT NOT NULL CHECK (company_note_date IS DATE (company_note_date))
	, "company_note_time" TEXT NOT NULL CHECK (company_note_time IS TIME (company_note_time))
	, "company_note" TEXT NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_company_note_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_company_note_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_company_laboratory_table_company_id FOREIGN KEY (id_companyid) REFERENCES company_table (id_companyid)
	);
	
CREATE TABLE "company_phone_table" 
	("id_companyphoneid" TEXT PRIMARY KEY
	, "id_companyid" TEXT NOT NULL
	, "id_phonetypeid"TEXT NOT NULL
	, "company_phone" TEXT NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_company_phone_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_company_phone_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_company_phone_table_company_id FOREIGN KEY (id_companyid) REFERENCES company_table(id_companyid)
	, CONSTRAINT fk_company_phone_table_phone_type_id FOREIGN KEY (id_phonetypeid) REFERENCES phone_type_table(id_phonetypeid)
	);
	
CREATE TABLE "company_premise_table" 
	("id_companypremiseid" TEXT PRIMARY KEY
	, "id_companyid" TEXT NOT NULL
	, "id_premiseid" TEXT NOT NULL
	, "start_premise_use" TEXT NOT NULL CONSTRAINT check_company_premise_table_start_premise_use CHECK (start_premise_use IS DATE (start_premise_use))
	, "end_premise_use" TEXT CONSTRAINT check_company_premise_table_end_premise_use CHECK (end_premise_use IS DATE (end_premise_use))
	, "created" TEXT NOT NULL CONSTRAINT check_company_premise_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_company_premise_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_company_premise_table_company_id FOREIGN KEY (id_companyid) REFERENCES company_table (id_companyid)
	, CONSTRAINT fk_company_premise_table_premise_id FOREIGN KEY (id_premiseid) REFERENCES premise_table (id_premiseid)
	);
	
CREATE TABLE "company_table" 
	( "id_companyid" TEXT PRIMARY KEY
	, "company" TEXT NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_company_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_company_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	);
	
CREATE TABLE "company_website_table" 
	("id_companywebsiteid" TEXT PRIMARY KEY
	, "id_companyid" TEXT NOT NULL
	, "company_website" TEXT NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_company_website_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_company_website_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_company_website_table_company_id FOREIGN KEY (id_companyid) REFERENCES company_table(id_companyid)
	);
	
CREATE TABLE "contact_company_table" 
	("id_contactcompanyid" TEXT PRIMARY KEY
	, "id_contactid" TEXT NOT NULL
	, "id_companyid" TEXT NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_contact_company_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_contact_company_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_contact_company_table_contact_id FOREIGN KEY (id_contactid) REFERENCES contact_table (id_contactid)
	, CONSTRAINT fk_contact_company_table_company_id FOREIGN KEY (id_companyid) REFERENCES company_table (id_companyid)
	);
	
CREATE TABLE "contact_email_table" 
	("id_contactemailid" TEXT PRIMARY KEY
	, "id_contactid" TEXT NOT NULL
	, "id_emailtypeid"TEXT NOT NULL
	, "contact_email" TEXT NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_contact_email_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_contact_email_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_contact_email_table_contact_id FOREIGN KEY (id_contactid) REFERENCES contact_table (id_contactid)
	, CONSTRAINT fk_contact_email_table_email_type_id FOREIGN KEY (id_emailtypeid) REFERENCES email_type_table (id_emailtypeid)
	);
	
CREATE TABLE "contact_note_table" 
	("id_contactnoteid" TEXT PRIMARY KEY
	, "id_contactid" TEXT NOT NULL
	, "contact_note_date" TEXT NOT NULL CONSTRAINT check_contact_note_table_contact_note_date CHECK (contact_note_date IS DATE (contact_note_date))
	, "contact_note_time" TEXT NOT NULL CONSTRAINT check_contact_note_table_contact_note_time CHECK (contact_note_time IS TIME (contact_note_time))
	, "contact_note" TEXT NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_contact_note_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_contact_note_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_contact_note_table_contact_id FOREIGN KEY (id_contactid) REFERENCES contact_table (id_contactid)
	);
	
CREATE TABLE "contact_phone_table" 
	("id_contactphoneid" TEXT PRIMARY KEY
	, "id_contactid" TEXT NOT NULL
	, "id_phonetypeid" TEXT NOT NULL
	, "contact_phone" TEXT NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_contact_phone_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_contact_phone_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_contact_phone_table_contact_id FOREIGN KEY (id_contactid) REFERENCES contact_table(id_contactid)
	, CONSTRAINT fk_contact_phone_table_phone_type_id FOREIGN KEY (id_phonetypeid) REFERENCES phone_type_table(id_phonetypeid)
	);
	
CREATE TABLE "contact_premise_table" 
	("id_contactpremiseid" TEXT PRIMARY KEY
	, "id_contactid" TEXT NOT NULL
	, "id_premiseid" TEXT NOT NULL
	, "start_premise_use" TEXT NOT NULL CONSTRAINT check_contact_premise_table_start_premise_use CHECK (start_premise_use IS DATE (start_premise_use))
	, "end_premise_use" TEXT CONSTRAINT check_contact_premise_table_end_premise_use CHECK (end_premise_use IS DATE (end_premise_use))
	, "created" TEXT NOT NULL CONSTRAINT check_contact_premise_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_contact_premise_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_contact_premise_table_contact_id FOREIGN KEY (id_contactid) REFERENCES contact_table (id_contactid)
	, CONSTRAINT fk_contact_premise_table_premise_id FOREIGN KEY (id_premiseid) REFERENCES premise_table (id_premiseid)
	);
	
CREATE TABLE "contact_table" 
	("id_contactid" TEXT PRIMARY KEY
	, "contact_last_name" TEXT NOT NULL
	, "contact_first_name" TEXT NOT NULL
	, "contact_middle_name" TEXT
	, "id_contacttitleid" TEXT
	, "created" TEXT NOT NULL CONSTRAINT check_contact_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_contact_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_contact_table_contact_title_id FOREIGN KEY (id_contacttitleid) REFERENCES contact_title_table (id_contacttitleid)
	);
	
CREATE TABLE "contact_title_table" 
	("id_contacttitleid" TEXT PRIMARY KEY
	, "contact_title" TEXT NOT NULL CONSTRAINT unique_contact_title_table_contact_title UNIQUE
	, "contact_title_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_contact_title_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_contact_title_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	);
	
CREATE TABLE "contact_veterinarian_license_table" 
	("id_contactveterinarianlicenseid" TEXT PRIMARY KEY
	, "id_contactid" TEXT NOT NULL
	, "id_contactveterinarianlicensetypeid" TEXT NOT NULL
	, "vet_license_number" TEXT NOT NULL
	, "vet_license_state_submission_status" TEXT NOT NULL
	, "vet_license_state" TEXT NOT NULL
	, "vet_license_expiration_date" TEXT NOT NULL CONSTRAINT check_contact_veterinarian_license_table_vet_license_expiration_date CHECK (vet_license_expiration_date IS DATE (vet_license_expiration_date))
	, "created" TEXT NOT NULL CONSTRAINT check_contact_veterinarian_license_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_contact_veterinarian_license_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_contact_veterinarian_license_table_contact_id FOREIGN KEY (id_contactid) REFERENCES contact_table (id_contactid)	
	, CONSTRAINT fk_contact_veterinarian_license_table_contact_veterinarian_license_type_id FOREIGN KEY (id_contactveterinarianlicensetypeid) REFERENCES contact_veterinarian_license_type_table (id_contactveterinarianlicensetypeid)	
	, CONSTRAINT fk_contact_veterinarian_license_table_vet_license_state FOREIGN KEY (vet_license_state) REFERENCES state_table (id_stateid)
	);
	
CREATE TABLE "contact_veterinarian_license_type_table" 
	("id_contactveterinarianlicensetypeid" TEXT PRIMARY KEY
	, "vet_license_type" TEXT NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_contact_veterinarian_license_type_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_contact_veterinarian_license_type_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	);
	
CREATE TABLE "contact_veterinarian_table" 
	("id_contactveterinarianid" TEXT PRIMARY KEY
	, "id_contactid" TEXT NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_contact_veterinarian_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_contact_veterinarian_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_contact_veterinarian_table_contact_id FOREIGN KEY (id_contactid) REFERENCES contact_table (id_contactid)
	);
	
CREATE TABLE "contact_website_table" 
	("id_contactwebsiteid" TEXT PRIMARY KEY
	, "id_contactid" TEXT NOT NULL
	, "contact_website" TEXT NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_contact_website_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_contact_website_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_contact_website_table_contact_id FOREIGN KEY (id_contactid) REFERENCES contact_table( id_contactid)
	);
	
CREATE TABLE "country_table" 
	("id_countryid" TEXT PRIMARY KEY
	, "country_name" TEXT NOT NULL CONSTRAINT unique_country_table_country_name UNIQUE
	, "country_abbrev" TEXT NOT NULL CONSTRAINT unique_country_abbrev UNIQUE
	, "country_eid_prefix" TEXT NOT NULL CONSTRAINT check_country_table_country_eid_prefix CHECK (LENGTH (country_eid_prefix) = 3) -- Future consider how to limit to digits only.
	, "country_name_display_order" INTEGER NOT NULL 
	, "created" TEXT NOT NULL CONSTRAINT check_country_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_country_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	);
	
CREATE TABLE "county_table" 
	("id_countyid" TEXT PRIMARY KEY
	, "county_name" TEXT NOT NULL
	, "county_abbrev" TEXT NOT NULL
	, "id_stateid"  TEXT NOT NULL
	, "county_name_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_county_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_county_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_county_table_state_id FOREIGN KEY (id_stateid) REFERENCES state_table (id_stateid)
	, CONSTRAINT unique_county_table_state_id_and_county_name UNIQUE(id_stateid, county_name)
	, CONSTRAINT unique_county_table_state_id_and_county_abbrev UNIQUE(id_stateid, county_abbrev)
	);
	
CREATE TABLE "custom_evaluation_traits_table" 
	("id_customevaluationtraitsid" TEXT PRIMARY KEY
	, "id_evaluationtraitid" TEXT NOT NULL
	, "custom_evaluation_item" TEXT NOT NULL
	, "custom_evaluation_abbrev" TEXT NOT NULL
	, "custom_evaluation_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_custom_evaluation_traits_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_custom_evaluation_traits_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_custom_evaluation_traits_table_evaluation_trait_id FOREIGN KEY (id_evaluationtraitid) REFERENCES evaluation_trait_table (id_evaluationtraitid)
	, CONSTRAINT unique_custom_evaluation_traits_table_evaluation_trait_id_and_custom_evaluation_item_and_custom_evaluation_abbrev UNIQUE(id_evaluationtraitid, custom_evaluation_item, custom_evaluation_abbrev)
	);
	
CREATE TABLE "death_reason_table" 
	("id_deathreasonid" TEXT PRIMARY KEY
	, "death_reason" TEXT NOT NULL
	, "id_contactid" TEXT 
	, "id_companyid" TEXT 
	, "death_reason_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_death_reason_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_death_reason_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_death_reason_table_contact_id FOREIGN KEY (id_contactid) REFERENCES contact_table (id_contactid)
	, CONSTRAINT fk_death_reason_table_company_id FOREIGN KEY (id_companyid) REFERENCES company_table (id_companyid)
	, CONSTRAINT check_death_reason_table_contact_id_and_company_id CHECK ((id_contactid IS NULL AND id_companyid IS NOT NULL) OR (id_contactid IS NOT NULL AND id_companyid IS NULL))
	, CONSTRAINT unique_death_reason_table_contact_id_and_death_reason UNIQUE(id_contactid, death_reason)
	, CONSTRAINT unique_death_reason_table_company_id_and_death_reason UNIQUE(id_companyid, death_reason)
	);
	
CREATE TABLE "drug_location_table" 
	("id_druglocationid" TEXT PRIMARY KEY
	, "drug_location_name" TEXT NOT NULL CONSTRAINT unique_drug_location_table_drug_location_name UNIQUE
	, "drug_location_abbrev" TEXT NOT NULL CONSTRAINT unique_drug_location_table_drug_location_abbrev UNIQUE
	, "drug_location_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_drug_location_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_drug_location_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	);
	
CREATE TABLE "drug_lot_table" 
	("id_druglotid" TEXT PRIMARY KEY
	, "id_drugid" TEXT NOT NULL
	-- Drug lots with no lot number but we know there should have been one will have Unknown. 
	-- Drugs with no lot number at all will have NULL in the lot number field.
	, "drug_lot" TEXT
	-- Drugs that never expire will have NULL in the drug_expire_date
	-- Drugs where we never got the info but we know they do expire will have Unknown.
	, "drug_expire_date" TEXT CONSTRAINT check_drug_lot_table_drug_expire_date CHECK(drug_expire_date IS NULL OR drug_expire_date = 'Unknown' OR drug_expire_date IS DATE(drug_expire_date))
	, "drug_purchase_date" TEXT CONSTRAINT check_drug_lot_table_drug_purchase_date CHECK(drug_purchase_date IS DATE(drug_purchase_date))
	, "drug_amount_purchased" TEXT
	, "drug_cost" REAL CONSTRAINT check_drug_lot_table_drug_cost CHECK(0.0 <= drug_cost)
	, "id_drug_cost_id_unitsid" TEXT 
	, "drug_dispose_date" TEXT CONSTRAINT check_drug_lot_table_drug_dispose_date CHECK(drug_dispose_date IS DATE(drug_dispose_date))
	, "drug_gone" INTEGER NOT NULL DEFAULT 0 CONSTRAINT check_drug_lot_table_drug_gone CHECK (drug_gone = 0 OR drug_gone = 1) --BOOLEAN TRUE = 1 for all gone
	, "created" TEXT NOT NULL CONSTRAINT check_drug_lot_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_drug_lot_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_drug_lot_table_drug_id FOREIGN KEY (id_drugid) REFERENCES drug_table (id_drugid)
	, CONSTRAINT fk_drug_lot_table_drug_cost_units_id FOREIGN KEY (id_drug_cost_id_unitsid) REFERENCES units_table (id_unitsid)
	, CONSTRAINT check_drug_lot_table_drug_cost_and_units CHECK ((drug_cost IS NULL AND id_drug_cost_id_unitsid IS NULL) OR (drug_cost IS NOT NULL AND id_drug_cost_id_unitsid IS NOT NULL))
	);

CREATE TABLE "drug_off_label_table"
	("id_drugofflabelid" TEXT PRIMARY KEY
	, "id_drugid" TEXT NOT NULL
	, "id_speciesid" TEXT NOT NULL
	, "off_label_id_contactveterinarianid" TEXT NOT NULL
	, "off_label_drug_dosage" TEXT NOT NULL
	, "start_off_label_use" TEXT NOT NULL CONSTRAINT check_drug_off_label_table_start_off_label_use CHECK(start_off_label_use IS DATE(start_off_label_use))
	, "end_off_label_use" TEXT CONSTRAINT check_drug_off_label_table_end_off_label_use CHECK(end_off_label_use IS DATE(end_off_label_use))
	, "off_label_note" TEXT
	, "created" TEXT NOT NULL CONSTRAINT check_drug_off_label_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_drug_off_label_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_drug_off_label_table_drug_id FOREIGN KEY (id_drugid) REFERENCES drug_table (id_drugid)
	, CONSTRAINT fk_drug_off_label_table_species_id FOREIGN KEY (id_speciesid) REFERENCES species_table (id_speciesid)
	, CONSTRAINT fk_drug_off_label_table_off_label_contact_veterinarian_id FOREIGN KEY (off_label_id_contactveterinarianid) REFERENCES contact_veterinarian_table (id_contactveterinarianid)		
	);
	
CREATE TABLE "drug_table" 
	("id_drugid" TEXT PRIMARY KEY
	, "id_drugtypeid" TEXT NOT NULL
	, "trade_drug_name" TEXT NOT NULL
	, "generic_drug_name" TEXT NOT NULL
	, "drug_removable" INTEGER  NOT NULL DEFAULT 0 CONSTRAINT check_drug_table_drug_removable CHECK (drug_removable = 0 OR drug_removable = 1) -- 1 for removable, 0 for not removable
	, "created" TEXT NOT NULL CONSTRAINT check_drug_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_drug_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_drug_table_drug_type_id FOREIGN KEY (id_drugtypeid) REFERENCES drug_type_table (id_drugtypeid)
	);
	
CREATE TABLE "drug_type_table" 
	("id_drugtypeid" TEXT PRIMARY KEY
	, "drug_type" TEXT NOT NULL CONSTRAINT unique_drug_type_table_drug_type UNIQUE
	, "drug_type_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_drug_type_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_drug_type_table_modified_timestamp CHECK (modified IS DATETIME (modified))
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
	, "created" TEXT NOT NULL CONSTRAINT check_drug_withdrawal_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_drug_withdrawal_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_drug_withdrawal_table_drug_id FOREIGN KEY (id_drugid) REFERENCES drug_table (id_drugid)
	, CONSTRAINT fk_drug_withdrawal_table_species_id FOREIGN KEY (id_speciesid) REFERENCES species_table (id_speciesid)
	, CONSTRAINT fk_drug_withdrawal_table_meat_withdrawal_units_id FOREIGN KEY (id_meat_withdrawal_id_unitsid) REFERENCES units_table (id_unitsid)
	, CONSTRAINT fk_drug_withdrawal_table_milk_withdrawal_units_id FOREIGN KEY (id_milk_withdrawal_id_unitsid) REFERENCES units_table (id_unitsid)
	, CONSTRAINT check_drug_withdrawal_table_meat_withdrawal_entry CHECK((drug_meat_withdrawal IS NULL AND user_meat_withdrawal IS NULL AND id_meat_withdrawal_id_unitsid IS NULL) OR (drug_meat_withdrawal IS NOT NULL AND user_meat_withdrawal IS NOT NULL AND id_meat_withdrawal_id_unitsid IS NOT NULL AND 0 < drug_meat_withdrawal AND drug_meat_withdrawal <= user_meat_withdrawal))
	, CONSTRAINT check_drug_withdrawal_table_milk_withdrawal_entry CHECK((drug_milk_withdrawal IS NULL AND user_milk_withdrawal IS NULL AND id_milk_withdrawal_id_unitsid IS NULL) OR (drug_milk_withdrawal IS NOT NULL AND user_milk_withdrawal IS NOT NULL AND id_milk_withdrawal_id_unitsid IS NOT NULL AND 0 < drug_milk_withdrawal AND drug_milk_withdrawal <= user_milk_withdrawal))
	);

CREATE TABLE "ebv_calculation_method_table"
	("id_ebvcalculationmethodid" TEXT PRIMARY KEY
	, "ebv_table_name" TEXT NOT NULL
	, "ebv_calculation_method_abbreviation" TEXT NOT NULL
	, "ebv_calculation_method_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_ebv_calculation_method_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_ebv_calculation_method_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	);

CREATE TABLE "ebv_date_ranges_table" 
	("id_ebvdaterangesid" TEXT PRIMARY KEY
	, "id_ebvcalculationmethodid" TEXT NOT NULL
	, "age_name" TEXT NOT NULL 
	, "ebv_minimum_days" INTEGER NOT NULL CONSTRAINT check_ebv_date_ranges_table_ebv_minimum_days CHECK(0 <= ebv_minimum_days)
	, "ebv_maximum_days" INTEGER NOT NULL CONSTRAINT check_ebv_date_ranges_table_ebv_maximum_days CHECK(ebv_minimum_days <= ebv_maximum_days)
	, "ebv_optimal_days" INTEGER 
	, "created" TEXT NOT NULL CONSTRAINT check_ebv_date_ranges_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_ebv_date_ranges_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_ebv_date_ranges_table_ebv_calculation_method_id FOREIGN KEY (id_ebvcalculationmethodid) REFERENCES ebv_calculation_method_table (id_ebvcalculationmethodid)
	, CONSTRAINT unique_ebv_date_ranges_table_ebv_calculation_method_id_and_age_name UNIQUE (id_ebvcalculationmethodid, age_name)
	);
		
CREATE TABLE "email_type_table" 
	("id_emailtypeid" TEXT PRIMARY KEY
	, "email_type" TEXT NOT NULL CONSTRAINT unique_email_type_table_email_type UNIQUE
	, "email_type_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_email_type_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_email_type_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	);
	
CREATE TABLE "embryo_freezing_method_table" 
	("id_embryofreezingmethodid" TEXT PRIMARY KEY
	, "embryo_freezing_method_name" TEXT NOT NULL CONSTRAINT unique_embryo_freezing_method_table_embryo_freezing_method_name UNIQUE
	, "embryo_freezing_method_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_embryo_freezing_method_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_embryo_freezing_method_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	);
	
CREATE TABLE "embryo_grade_table" 
	("id_embryogradeid" TEXT PRIMARY KEY
	, "embryo_grade_name" TEXT NOT NULL CONSTRAINT unique_embryo_grade_table_embryo_grade_name UNIQUE 
	, "embryo_grade_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_embryo_grade_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_embryo_grade_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	);
	
CREATE TABLE "embryo_stage_table" 
	("id_embryostageid" TEXT PRIMARY KEY
	, "embryo_stage_name" TEXT NOT NULL CONSTRAINT unique_embryo_stage_table_embryo_stage_name UNIQUE
	, "embryo_stage_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_embryo_stage_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_embryo_stage_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	);
	
CREATE TABLE "evaluation_trait_table" 
	("id_evaluationtraitid" TEXT PRIMARY KEY
	, "trait_name" TEXT NOT NULL CONSTRAINT unique_evaluation_trait_table_trait_name UNIQUE
	, "trait_abbrev" TEXT NOT NULL CONSTRAINT unique_evaluation_trait_table_trait_abbrev UNIQUE
	, "id_evaluationtraittypeid" TEXT NOT NULL
	, "evaluation_trait_display_order" INTEGER NOT NULL
	, "id_unitstypeid" TEXT
	, "created" TEXT NOT NULL CONSTRAINT check_evaluation_trait_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_evaluation_trait_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_evaluation_trait_table_evaluation_trait_type_id FOREIGN KEY (id_evaluationtraittypeid) REFERENCES evaluation_trait_type_table (id_evaluationtraittypeid)
	, CONSTRAINT fk_evaluation_trait_table_units_type_id FOREIGN KEY (id_unitstypeid) REFERENCES units_type_table (id_unitstypeid)
	--Consider adding CHECK to constrain id_unitstypeid to NOT NULL if of type units trait type.
	);
	
CREATE TABLE "evaluation_trait_type_table" 
	("id_evaluationtraittypeid" TEXT PRIMARY KEY
	, "trait_type" TEXT NOT NULL CONSTRAINT unique_evaluation_trait_type_table_trait_type UNIQUE
	, "trait_type_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_evaluation_trait_type_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_evaluation_trait_type_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	);
	
CREATE TABLE "external_file_root_folder_table"
	( "id_externalfilerootfolderid" TEXT PRIMARY KEY
	, "id_contactid" TEXT
	, "id_companyid" TEXT
	, "absolute_path_root" TEXT NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_external_file_root_folder_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_external_file_root_folder_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_external_file_root_folder_table_contact_id FOREIGN KEY (id_contactid) REFERENCES contact_table (id_contactid)
	, CONSTRAINT fk_external_file_root_folder_table_company_id FOREIGN KEY (id_companyid) REFERENCES company_table (id_companyid)
	, CONSTRAINT check_external_file_root_folder_table_contact_id_and_company_id CHECK((id_contactid IS NULL AND id_companyid IS NOT NULL) OR (id_contactid IS NOT NULL AND id_companyid IS NULL))
	);
	
CREATE TABLE "external_file_type_table" 
	("id_externalfiletypeid" TEXT PRIMARY KEY
	, "external_file_type" TEXT NOT NULL
	, "external_file_type_suffix" TEXT NOT NULL
	, "external_file_type_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_external_file_type_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_external_file_type_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	);
	
CREATE TABLE "farm_location_table" 
	("id_farmlocationid" TEXT PRIMARY KEY
	, "farm_location_name" TEXT NOT NULL
	, "farm_location_abbreviation" TEXT NOT NULL
	, "id_premiseid" TEXT NOT NULL
	, "farm_location_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_farm_location_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_farm_location_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_farm_location_table_premise_id FOREIGN KEY (id_premiseid) REFERENCES premise_table (id_premiseid)
	, CONSTRAINT unique_farm_location_table_premise_id_and_farm_location_name UNIQUE (id_premiseid, farm_location_name)
	, CONSTRAINT unique_premise_id_and_farm_location_abbreviation UNIQUE (id_premiseid, farm_location_abbreviation)
	);
	
CREATE TABLE "flock_book_table" 
	("id_flockbookid" TEXT PRIMARY KEY
	, "registry_id_companyid" TEXT NOT NULL
	, "flock_book_volume_name" TEXT NOT NULL
	, "flock_book_publication_date" TEXT CONSTRAINT check_flock_book_table_flock_book_publication_date CHECK (flock_book_publication_date IS DATE (flock_book_publication_date))
	, "flock_book_volume_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_flock_book_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_flock_book_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_flock_book_table_registry_company_id FOREIGN KEY (registry_id_companyid) REFERENCES company_table (id_companyid)
	, CONSTRAINT unique_flock_book_table_registry_company_id_and_flock_book_volume_name UNIQUE(registry_id_companyid, flock_book_volume_name)
	);
	
CREATE TABLE "flock_prefix_table" 
	("id_flockprefixid" TEXT PRIMARY KEY
	, "flock_prefix" TEXT NOT NULL 
	, "id_prefixowner_id_contactid" TEXT
	, "id_prefixowner_id_companyid" TEXT
	, "id_registry_id_companyid" TEXT NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_flock_prefix_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_flock_prefix_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_flock_prefix_table_prefix_owner_contact_id FOREIGN KEY (id_prefixowner_id_contactid) REFERENCES contact_table (id_contactid)
	, CONSTRAINT fk_flock_prefix_table_prefix_owner_company_id FOREIGN KEY (id_prefixowner_id_companyid) REFERENCES company_table (id_companyid)
	, CONSTRAINT fk_flock_prefix_table_registry_company_id FOREIGN KEY (id_registry_id_companyid) REFERENCES company_table (id_companyid)	
	, CONSTRAINT check_flock_prefix_table_prefix_owner_contact_id_and_prefix_owner_company_id CHECK ((id_prefixowner_id_contactid IS NULL AND id_prefixowner_id_companyid IS NOT NULL) OR (id_prefixowner_id_contactid IS NOT NULL AND id_prefixowner_id_companyid IS NULL))
	);
	
CREATE TABLE "genetic_characteristic_calculation_method_table"
	("id_geneticcharacteristiccalculationmethodid" TEXT PRIMARY KEY
	, "genetic_characteristic_calculation_method" TEXT NOT NULL CONSTRAINT unique_genetic_characteristic_calculation_method_table_genetic_characteristic_calculation_method UNIQUE
	, "genetic_characteristic_calculation_method_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_genetic_characteristic_calculation_method_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_genetic_characteristic_calculation_method_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	);
	
CREATE TABLE "genetic_characteristic_table"
	("id_geneticcharacteristicid" TEXT PRIMARY KEY
	, "genetic_characteristic_table_name" TEXT NOT NULL CONSTRAINT unique_genetic_characteristic_table_genetic_characteristic_table_name UNIQUE
	, "genetic_characteristic_table_display_name" TEXT NOT NULL CONSTRAINT unique_genetic_characteristic_table_genetic_characteristic_display_name UNIQUE
	, "genetic_characteristic_table_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_genetic_characteristic_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_genetic_characteristic_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	);
	
CREATE TABLE "genetic_coat_color_table" 
	("id_geneticcoatcolorid" TEXT PRIMARY KEY
	, "id_registry_id_companyid" TEXT NOT NULL 
	, "coat_color" TEXT NOT NULL
	, "coat_color_abbrev" TEXT NOT NULL
	, "coat_color_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_genetic_coat_color_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_genetic_coat_color_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_genetic_coat_color_table_registry_company_id FOREIGN KEY (id_registry_id_companyid) REFERENCES company_table (id_companyid)
	, CONSTRAINT unique_genetic_coat_color_table_registry_company_id_and_coat_color UNIQUE(id_registry_id_companyid, coat_color)
	, CONSTRAINT unique_genetic_coat_color_table_registry_company_id_and_coat_color_abbrev UNIQUE(id_registry_id_companyid, coat_color_abbrev)
	);
	
CREATE TABLE "genetic_coat_marking_table" 
	("id_geneticcoatmarkingid" TEXT PRIMARY KEY
	, "id_registry_id_companyid" TEXT NOT NULL 
	, "coat_marking" TEXT NOT NULL
	, "coat_marking_abbrev" TEXT NOT NULL
	, "coat_marking_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (id_registry_id_companyid) REFERENCES company_table (id_companyid)
	, UNIQUE(id_registry_id_companyid, coat_marking)
	, UNIQUE(id_registry_id_companyid, coat_marking_abbrev)
	);

CREATE TABLE "genetic_coat_pattern_table" 
	("id_geneticcoatpatternid" TEXT PRIMARY KEY
	, "id_registry_id_companyid" TEXT NOT NULL 
	, "coat_pattern" TEXT NOT NULL
	, "coat_pattern_abbrev" TEXT NOT NULL
	, "coat_pattern_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (id_registry_id_companyid) REFERENCES company_table (id_companyid)
	, UNIQUE(id_registry_id_companyid, coat_pattern)
	, UNIQUE(id_registry_id_companyid, coat_pattern_abbrev)
	);
	
CREATE TABLE "genetic_codon112_table" 
	("id_geneticcodon112id" TEXT PRIMARY KEY
	, "codon112_alleles" TEXT NOT NULL CONSTRAINT unique_genetic_codon112_table_codon112_alleles UNIQUE
	, "codon112_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_genetic_codon112_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_genetic_codon112_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	);
	
CREATE TABLE "genetic_codon136_table" 
	("id_geneticcodon136id" TEXT PRIMARY KEY
	, "codon136_alleles" TEXT NOT NULL CONSTRAINT unique_genetic_codon136_table_codon136_alleles UNIQUE
	, "codon136_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_genetic_codon136_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_genetic_codon136_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	);
	
CREATE TABLE "genetic_codon141_table" 
	("id_geneticcodon141id" TEXT PRIMARY KEY
	, "codon141_alleles" TEXT NOT NULL CONSTRAINT unique_genetic_codon141_table_codon141_alleles UNIQUE
	, "codon141_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_genetic_codon141_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_genetic_codon141_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	);
	
CREATE TABLE "genetic_codon154_table" 
	("id_geneticcodon154id" TEXT PRIMARY KEY
	, "codon154_alleles" TEXT NOT NULL CONSTRAINT unique_genetic_codon154_table_codon154_alleles UNIQUE
	, "codon154_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_genetic_codon154_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_genetic_codon154_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	);
	
CREATE TABLE "genetic_codon171_table" 
	("id_geneticcodon171id" TEXT PRIMARY KEY
	, "codon171_alleles" TEXT NOT NULL CONSTRAINT unique_genetic_codon171_table_codon171_alleles UNIQUE
	, "codon171_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_genetic_codon171_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_genetic_codon171_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	);
	
CREATE TABLE "genetic_horn_type_table" 
	("id_genetichorntypeid" TEXT PRIMARY KEY
	, "id_registry_id_companyid" TEXT NOT NULL 
	, "horn_type" TEXT NOT NULL
	, "horn_type_abbrev" TEXT NOT NULL
	, "horn_type_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_genetic_horn_type_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_genetic_horn_type_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_genetic_horn_type_table_registry_company_id FOREIGN KEY (id_registry_id_companyid) REFERENCES company_table (id_companyid)
	, CONSTRAINT unique_genetic_horn_type_table_registry_company_id_and_horn_type UNIQUE(id_registry_id_companyid, horn_type)
	, CONSTRAINT unique_genetic_horn_type_table_registry_company_id_and_horn_type_abbrev UNIQUE(id_registry_id_companyid, horn_type_abbrev)
	);

CREATE TABLE "genetic_spider_lamb_table" 
	("id_geneticspiderlambid" TEXT PRIMARY KEY
	, "spider_lamb_alleles" TEXT NOT NULL CONSTRAINT unique_genetic_spider_lamb_table_spider_lamb_alleles UNIQUE
	, "spider_lamb_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_genetic_spider_lamb_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_genetic_spider_lamb_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	);

CREATE TABLE "genetic_batten_disease_table" 
	("id_geneticbattendiseaseid" TEXT PRIMARY KEY
	, "batten_disease_alleles" TEXT NOT NULL CONSTRAINT unique_genetic_batten_disease_table_batten_disease_alleles UNIQUE
	, "batten_disease_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_genetic_batten_disease_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_genetic_batten_disease_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	);

CREATE TABLE "genetic_callipyge_table" 
	("id_geneticcallipygeid" TEXT PRIMARY KEY
	, "callipyge_alleles" TEXT NOT NULL CONSTRAINT unique_genetic_callipyge_table_callipyge_alleles UNIQUE
	, "callipyge_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_genetic_callipyge_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_genetic_callipyge_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	);

CREATE TABLE "genetic_chondrodysplasia_table" 
	("id_geneticchondrodysplasiaid" TEXT PRIMARY KEY
	, "chondrodysplasia_alleles" TEXT NOT NULL CONSTRAINT unique_genetic_chondrodysplasia_table_chondrodysplasia_alleles UNIQUE
	, "chondrodysplasia_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_genetic_chondrodysplasia_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_genetic_chondrodysplasia_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	);

CREATE TABLE "genetic_dermatosparaxis_table" 
	("id_geneticdermatosparaxisid" TEXT PRIMARY KEY
	, "dermatosparaxis_alleles" TEXT NOT NULL CONSTRAINT unique_genetic_dermatosparaxis_table_dermatosparaxis_alleles UNIQUE
	, "dermatosparaxis_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_genetic_dermatosparaxis_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_genetic_dermatosparaxis_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	);

CREATE TABLE "genetic_epidermolysis_bullosa_junctionalis_table" 
	("id_geneticepidermolysisbullosajunctionalisid" TEXT PRIMARY KEY
	, "epidermolysis_bullosa_junctionalis_alleles" TEXT NOT NULL CONSTRAINT unique_genetic_epidermolysis_bullosa_junctionalis_table_epidermolysis_bullosa_junctionalis_alleles UNIQUE
	, "epidermolysis_bullosa_junctionalis_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_genetic_epidermolysis_bullosa_junctionalis_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_genetic_epidermolysis_bullosa_junctionalis_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	);

CREATE TABLE "genetic_fecundity_booroola_table" 
	("id_geneticfecunditybooroolaid" TEXT PRIMARY KEY
	, "fecundity_booroola_alleles" TEXT NOT NULL CONSTRAINT unique_genetic_fecundity_booroola_table_fecundity_booroola_alleles UNIQUE
	, "fecundity_booroola_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_genetic_fecundity_booroola_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_genetic_fecundity_booroola_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	);

CREATE TABLE "genetic_fecundity_gdf9_table" 
	("id_geneticfecunditygdf9id" TEXT PRIMARY KEY
	, "fecundity_gdf9_alleles" TEXT NOT NULL CONSTRAINT unique_genetic_fecundity_gdf9_table_fecundity_gdf9_alleles UNIQUE
	, "fecundity_gdf9_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_genetic_fecundity_gdf9_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_genetic_fecundity_gdf9_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	);

CREATE TABLE "genetic_gaucher_disease_table" 
	("id_geneticgaucherdiseaseid" TEXT PRIMARY KEY
	, "gaucher_disease_alleles" TEXT NOT NULL CONSTRAINT unique_genetic_gaucher_disease_table_gaucher_disease_alleles UNIQUE
	, "gaucher_disease_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_genetic_gaucher_disease_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_genetic_gaucher_disease_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	);

CREATE TABLE "genetic_glycogen_storage_disease_v_table" 
	("id_geneticglycogenstoragediseasevid" TEXT PRIMARY KEY
	, "glycogen_storage_disease_v_alleles" TEXT NOT NULL CONSTRAINT unique_genetic_glycogen_storage_disease_v_table_glycogen_storage_disease_v_alleles UNIQUE
	, "glycogen_storage_disease_v_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_genetic_glycogen_storage_disease_v_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_genetic_glycogen_storage_disease_v_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	);

CREATE TABLE "genetic_gm1_table" 
	("id_geneticgm1id" TEXT PRIMARY KEY
	, "gm1_alleles" TEXT NOT NULL CONSTRAINT unique_genetic_gm1_table_gm1_alleles UNIQUE
	, "gm1_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_genetic_gm1_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_genetic_gm1_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	);

CREATE TABLE "genetic_hypotrichosis_table" 
	("id_genetichypotrichosisid" TEXT PRIMARY KEY
	, "hypotrichosis_alleles" TEXT NOT NULL CONSTRAINT unique_genetic_hypotrichosis_table_hypotrichosis_alleles UNIQUE
	, "hypotrichosis_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_genetic_hypotrichosis_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_genetic_hypotrichosis_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	);

CREATE TABLE "genetic_lissencephaly_cerebellar_hypoplasia_table" 
	("id_geneticlissencephalycerebellarhypoplasiaid" TEXT PRIMARY KEY
	, "lissencephaly_cerebellar_hypoplasia_alleles" TEXT NOT NULL CONSTRAINT unique_genetic_lissencephaly_cerebellar_hypoplasia_table_lissencephaly_cerebellar_hypoplasia_alleles UNIQUE
	, "lissencephaly_cerebellar_hypoplasia_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_genetic_lissencephaly_cerebellar_hypoplasia_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_genetic_lissencephaly_cerebellar_hypoplasia_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	);

CREATE TABLE "genetic_motor_neuron_disease_table" 
	("id_geneticmotorneurondiseaseid" TEXT PRIMARY KEY
	, "motor_neuron_disease_alleles" TEXT NOT NULL CONSTRAINT unique_genetic_motor_neuron_disease_table_motor_neuron_disease_alleles UNIQUE
	, "motor_neuron_disease_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_genetic_motor_neuron_disease_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_genetic_motor_neuron_disease_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	);

CREATE TABLE "genetic_myotonia_table" 
	("id_geneticmyotoniaid" TEXT PRIMARY KEY
	, "myotonia_alleles" TEXT NOT NULL CONSTRAINT unique_genetic_myotonia_table_myotonia_alleles UNIQUE
	, "myotonia_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_genetic_myotonia_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_genetic_myotonia_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	);

CREATE TABLE "genetic_neuronal_ceroid_lipofuscinosis_table" 
	("id_geneticneuronalceroidlipofuscinosisid" TEXT PRIMARY KEY
	, "neuronal_ceroid_lipofuscinosis_alleles" TEXT NOT NULL CONSTRAINT unique_genetic_neuronal_ceroid_lipofuscinosis_table_neuronal_ceroid_lipofuscinosis_alleles UNIQUE
	, "neuronal_ceroid_lipofuscinosis_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_genetic_neuronal_ceroid_lipofuscinosis_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_genetic_neuronal_ceroid_lipofuscinosis_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	);

CREATE TABLE "genetic_porphyria_cutanea_tarda_table" 
	("id_geneticporphyriacutaneatardaid" TEXT PRIMARY KEY
	, "porphyria_cutanea_tarda_alleles" TEXT NOT NULL CONSTRAINT unique_genetic_porphyria_cutanea_tarda_table_porphyria_cutanea_tarda_alleles UNIQUE
	, "porphyria_cutanea_tarda_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_genetic_porphyria_cutanea_tarda_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_genetic_porphyria_cutanea_tarda_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	);

CREATE TABLE "genetic_rickets_table" 
	("id_geneticricketsid" TEXT PRIMARY KEY
	, "rickets_alleles" TEXT NOT NULL CONSTRAINT unique_genetic_rickets_table_rickets_alleles UNIQUE
	, "rickets_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_genetic_rickets_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_genetic_rickets_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	);

CREATE TABLE "genetic_vitamin_k_dependent_blood_coagulation_factors_table" 
	("id_geneticvitaminkdependentbloodcoagulationfactorsid" TEXT PRIMARY KEY
	, "vitamin_k_dependent_blood_coagulation_factors_alleles" TEXT NOT NULL CONSTRAINT unique_genetic_vitamin_k_dependent_blood_coagulation_factors_table_vitamin_k_dependent_blood_coagulation_factors_alleles UNIQUE
	, "vitamin_k_dependent_blood_coagulation_factors_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_genetic_vitamin_k_dependent_blood_coagulation_factors_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_genetic_vitamin_k_dependent_blood_coagulation_factors_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	);

CREATE TABLE "id_color_table" 
	( "id_idcolorid" TEXT PRIMARY KEY
	, "id_color_name" TEXT NOT NULL CONSTRAINT unique_id_color_table_id_color_name UNIQUE
	, "id_color_abbrev" TEXT NOT NULL CONSTRAINT unique_id_color_table_id_color_abbrev UNIQUE
	, "id_color_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_id_color_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_id_color_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	);
	
CREATE TABLE "id_location_table" 
	("id_idlocationid" TEXT PRIMARY KEY
	, "id_location_name" TEXT NOT NULL CONSTRAINT unique_id_location_table_id_location_name UNIQUE
	, "id_location_abbrev" TEXT (2) NOT NULL CONSTRAINT unique_id_location_table_id_location_abbrev UNIQUE
	, "id_location_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_id_location_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_id_location_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	);
	
CREATE TABLE "id_remove_reason_table" 
	("id_idremovereasonid" TEXT PRIMARY KEY
	, "id_remove_reason" TEXT NOT NULL CONSTRAINT unique_id_remove_reason_table_id_remove_reason UNIQUE
	, "id_remove_reason_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_id_remove_reason_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_id_remove_reason_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	);
	
CREATE TABLE "id_type_table" 
	("id_idtypeid" TEXT PRIMARY KEY
	, "id_type_name" TEXT NOT NULL CONSTRAINT unique_id_type_table_id_type_name UNIQUE
	, "id_type_abbrev" TEXT NOT NULL CONSTRAINT unique_id_type_table_id_type_abbrev UNIQUE
	, "id_type_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_id_type_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_id_type_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	);
	
CREATE TABLE "inbreeding_calculation_type_table"
	("id_inbreedingcalculationtypeid" TEXT PRIMARY KEY
	, "inbreeding_calculation_type" TEXT NOT NULL CONSTRAINT unique_inbreeding_calculation_type_table_inbreeding_calculation_type UNIQUE
	, "inbreeding_calculation_type_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_inbreeding_calculation_type_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_inbreeding_calculation_type_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	);
	
CREATE TABLE "lab_test_external_submission_form_table" 
	("id_labtestexternalsubmissionformid" TEXT PRIMARY KEY
	, "id_externalfiletypeid" TEXT NOT NULL
	, "id_tissuetestid" TEXT NOT NULL
	, "id_companyid" TEXT NOT NULL -- The lab that uses this specific form
	, "lab_submission_form_filename" TEXT NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_lab_test_external_submission_form_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_lab_test_external_submission_form_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_lab_test_external_submission_form_table_external_file_type_id FOREIGN KEY (id_externalfiletypeid) REFERENCES external_file_type_table(id_externalfiletypeid)
	, CONSTRAINT fk_lab_test_external_submission_form_table_tissue_test_id FOREIGN KEY (id_tissuetestid) REFERENCES tissue_test_table(id_tissuetestid)
	, CONSTRAINT fk_lab_test_external_submission_form_table_company_id FOREIGN KEY (id_companyid) REFERENCES company_table(id_companyid)
	);
	
CREATE TABLE "management_group_table" 
	("id_managementgroupid" TEXT PRIMARY KEY 
	, "management_group" TEXT NOT NULL
	, "management_group_display_order" INTEGER NOT NULL
	, "id_contactid" TEXT
	, "id_companyid" TEXT
	, "created" TEXT NOT NULL CONSTRAINT check_management_group_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_management_group_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_management_group_table_contact_id FOREIGN KEY (id_contactid) REFERENCES contact_table (id_contactid)
	, CONSTRAINT fk_management_group_table_company_id FOREIGN KEY (id_companyid) REFERENCES company_table (id_companyid)
	, CONSTRAINT check_management_group_table_contact_id_and_company_id CHECK ((id_contactid IS NULL AND id_companyid IS NOT NULL) OR (id_contactid IS NOT NULL AND id_companyid IS NULL))
	, CONSTRAINT unique_management_group_table_contact_id_and_management_group UNIQUE(id_contactid, management_group)
	, CONSTRAINT unique_management_group_table_company_id_and_management_group UNIQUE(id_companyid, management_group)
	);
	
CREATE TABLE "metadata_table"
	("id_metadataid" TEXT PRIMARY KEY
	, "property_name" TEXT UNIQUE
	, "property_value" TEXT
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, CHECK ((property_name IS NOT NULL) AND (property_value IS NOT NULL))
	);
	
CREATE TABLE "owner_note_table" 
-- Similar to the contacts_note_table but this one is for the registrar
--	to enter notes on individual owners
	("id_ownernoteid" TEXT PRIMARY KEY 
	, "id_owner_id_contactid" TEXT
	, "id_owner_id_companyid" TEXT
	, "owner_note_date" TEXT NOT NULL CONSTRAINT check_owner_note_table_owner_note_date CHECK (owner_note_date IS DATE (owner_note_date))
	, "owner_note_text" TEXT NOT NULL
	, "id_registry_id_companyid" TEXT NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_owner_note_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_owner_note_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_owner_note_table_owner_contact_id FOREIGN KEY (id_owner_id_contactid) REFERENCES contact_table (id_contactid)
	, CONSTRAINT fk_owner_note_table_owner_company_id FOREIGN KEY (id_owner_id_companyid) REFERENCES company_table (id_companyid)
	, CONSTRAINT fk_owner_note_table_registry_company_id FOREIGN KEY (id_registry_id_companyid) REFERENCES company_table (id_companyid)
	, CONSTRAINT check_owner_note_table_owner_contact_id_and_owner_company_id CHECK ((id_owner_id_contactid IS NULL AND id_owner_id_companyid IS NOT NULL) OR (id_owner_id_contactid IS NOT NULL AND id_owner_id_companyid IS NULL))
	);
	
CREATE TABLE "owner_registration_table" 
	("id_ownerregistrationid" TEXT PRIMARY KEY
	, "membership_number" TEXT NOT NULL
	, "id_contactid" TEXT
	, "id_companyid" TEXT
	, "id_registry_id_companyid" TEXT NOT NULL 
	, "date_joined" TEXT CONSTRAINT check_owner_registration_table_date_joined CHECK (date_joined IS DATE (date_joined))
	, "dues_paid_until" TEXT CONSTRAINT check_owner_registration_table_dues_paid_until CHECK (dues_paid_until IS DATE (dues_paid_until))
	, "date_resigned" TEXT CONSTRAINT check_owner_registration_table_date_resigned CHECK (date_resigned IS DATE (date_resigned))
	, "online_password" TEXT --Note that access to on-line cannot make changes to the real database
	, "id_registrymembershipregionid" TEXT
	, "id_flockprefixid" TEXT
	, "id_registrymembershipstatusid" TEXT
	, "id_registrymembershiptypeid" TEXT
	, "board_member" INTEGER NOT NULL DEFAULT 0 CONSTRAINT check_owner_registration_table_board_member CHECK (board_member = 0 OR board_member = 1) --BOOLEAN TRUE = 1 for members of the Board of Directors of this registry
	, "last_census" TEXT CONSTRAINT check_owner_registration_table_last_census CHECK (last_census IS DATE (last_census))
	, "id_registryprivacyid" TEXT
	, "created" TEXT NOT NULL CONSTRAINT check_owner_registration_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_owner_registration_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_owner_registration_table_contact_id FOREIGN KEY (id_contactid) REFERENCES contact_table (id_contactid)
	, CONSTRAINT fk_owner_registration_table_company_id FOREIGN KEY (id_companyid) REFERENCES company_table (id_companyid)
	, CONSTRAINT fk_owner_registration_table_registry_company_id FOREIGN KEY (id_registry_id_companyid) REFERENCES company_table (id_companyid)
	, CONSTRAINT fk_owner_registration_table_registry_membership_region_id FOREIGN KEY (id_registrymembershipregionid) REFERENCES registry_membership_region_table (id_registrymembershipregionid)
	, CONSTRAINT fk_owner_registration_table_flock_prefix_id FOREIGN KEY (id_flockprefixid) REFERENCES flock_prefix_table (id_flockprefixid)
	, CONSTRAINT fk_owner_registration_table_registry_membership_status_id FOREIGN KEY (id_registrymembershipstatusid) REFERENCES registry_membership_status_table (id_registrymembershipstatusid)
	, CONSTRAINT fk_owner_registration_table_registry_membership_type_id FOREIGN KEY (id_registrymembershiptypeid) REFERENCES registry_membership_type_table (id_registrymembershiptypeid)
	, CONSTRAINT fk_owner_registration_table_registry_privacy_id FOREIGN KEY (id_registryprivacyid) REFERENCES registry_privacy_table (id_registryprivacyid)
	, CONSTRAINT check_owner_registration_table_contactid_and_company_id CHECK ((id_contactid IS NULL AND id_companyid IS NOT NULL) OR (id_contactid IS NOT NULL AND id_companyid IS NULL))
	);
	
CREATE TABLE "phone_type_table" 
	("id_phonetypeid" TEXT PRIMARY KEY
	, "phone_type" TEXT NOT NULL CONSTRAINT unique_phone_type_table_phone_type UNIQUE
	, "phone_type_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_phone_type_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_phone_type_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	);
	
CREATE TABLE "predefined_notes_table" 
	("id_predefinednotesid" TEXT PRIMARY KEY 
	, "predefined_note_text" TEXT NOT NULL
	, "id_contactid" TEXT
	, "id_companyid" TEXT
	, "predefined_note_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_predefined_notes_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_predefined_notes_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_predefined_notes_table_contact_id FOREIGN KEY (id_contactid) REFERENCES contact_table (id_contactid)
	, CONSTRAINT fk_predefined_notes_table_company_id FOREIGN KEY (id_companyid) REFERENCES company_table (id_companyid)
	, CONSTRAINT check_predefined_notes_table_contact_id_and_company_id CHECK ((id_contactid IS NULL AND id_companyid IS NOT NULL) OR (id_contactid IS NOT NULL AND id_companyid IS NULL))
	, CONSTRAINT unique_predefined_notes_table_contact_id_and_predefined_note_text UNIQUE(id_contactid, predefined_note_text)
	, CONSTRAINT unique_predefined_notes_table_company_id_and_predefined_note_text UNIQUE(id_companyid, predefined_note_text)
	);
	
CREATE TABLE "premise_jurisdiction_table"
	("id_premisejurisdictionid" TEXT PRIMARY KEY
	, "premise_jurisdiction" TEXT NOT NULL CONSTRAINT unique_premise_jurisdiction_table_premise_jurisdiction UNIQUE
	, "premise_jurisdiction_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_premise_jurisdiction_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_premise_jurisdiction_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	);

CREATE TABLE "premise_nickname_table" 
	("id_premisenicknameid" TEXT PRIMARY KEY
	, "id_premiseid" TEXT NOT NULL 
	, "premise_nickname" TEXT NOT NULL 
	, "id_contactid" TEXT
	, "id_companyid" TEXT
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (id_premiseid) REFERENCES premise_table (id_premiseid)
	, FOREIGN KEY (id_companyid) REFERENCES company_table( id_companyid)
	, FOREIGN KEY (id_contactid) REFERENCES contact_table (id_contactid)
	, CHECK ((id_contactid IS NULL AND id_companyid IS NOT NULL) OR (id_contactid IS NOT NULL AND id_companyid IS NULL))
	);
	
CREATE TABLE "premise_table" 
	("id_premiseid" TEXT PRIMARY KEY
	, "id_premisetypeid" TEXT NOT NULL 
	, "id_premisejurisdictionid" TEXT
	, "premise_number" TEXT
	, "premise_lat_long_id_unitsid" TEXT
	, "premise_latitude" REAL
	, "premise_longitude" REAL
	, "premise_address1" TEXT
	, "premise_address2" TEXT
	, "premise_city" TEXT
	, "premise_id_stateid" TEXT 
	, "premise_postcode" TEXT
	, "premise_id_countyid" TEXT
	, "premise_id_countryid" TEXT 
	, "created" TEXT NOT NULL CONSTRAINT check_premise_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_premise_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_premise_table_premise_type_id FOREIGN KEY (id_premisetypeid) REFERENCES premise_type_table (id_premisetypeid)
	, CONSTRAINT fk_premise_table_premise_jurisdiction_id FOREIGN KEY (id_premisejurisdictionid) REFERENCES premise_jurisdiction_table(id_premisejurisdictionid)
	, CONSTRAINT fk_premise_table_premise_lat_long_units_id FOREIGN KEY (premise_lat_long_id_unitsid) REFERENCES units_table (id_unitsid)
	, CONSTRAINT fk_premise_table_premise_state_id FOREIGN KEY (premise_id_stateid) REFERENCES state_table (id_stateid)
	, CONSTRAINT fk_premise_table_premise_county_id FOREIGN KEY (premise_id_countyid) REFERENCES county_table (id_countyid)
	, CONSTRAINT fk_premise_table_premise_country_id FOREIGN KEY (premise_id_countryid) REFERENCES country_table (id_countryid)
	, CONSTRAINT check_premise_table_premise_lat_long_entry CHECK ((premise_latitude IS NULL AND premise_longitude IS NULL AND premise_lat_long_id_unitsid IS NULL) OR (premise_latitude IS NOT NULL AND premise_longitude IS NOT NULL AND premise_lat_long_id_unitsid IS NOT NULL))
	, CONSTRAINT check_premise_table_address_fields_are_complete_or_address1_only CHECK ((premise_address2 IS NULL AND premise_city IS NULL AND premise_id_stateid IS NULL AND premise_id_countyid IS NULL AND premise_id_countryid IS NULL AND premise_postcode IS NULL) OR (premise_address1 IS NOT NULL AND premise_city IS NOT NULL AND premise_id_stateid IS NOT NULL AND premise_postcode IS NOT NULL AND premise_id_countryid IS NOT NULL))
	, CONSTRAINT check_premise_table_address1_required_for_address2 CHECK (premise_address1 IS NOT NULL OR premise_address2 IS NULL)
	, CONSTRAINT check_premise_table_state_required_for_county CHECK (premise_id_stateid IS NOT NULL OR premise_id_countyid IS NULL)
	, CONSTRAINT check_premise_table_jurisdiction_requires_premise_number CHECK (id_premisejurisdictionid IS NULL OR premise_number IS NOT NULL)
	, CONSTRAINT check_premise_table_physical_premise_type_has_address_or_lat_long CHECK ((id_premisetypeid = '7f58eb72-40bc-4dde-a929-611944eb291d' AND (premise_latitude is NOT NULL AND premise_longitude IS NOT NULL AND premise_lat_long_id_unitsid IS NOT NULL) OR (premise_address1 IS NOT NULL AND premise_city IS NOT NULL AND premise_id_stateid IS NOT NULL AND premise_id_countryid IS NOT NULL AND premise_postcode IS NOT NULL)) OR id_premisetypeid != '7f58eb72-40bc-4dde-a929-611944eb291d')
	, CONSTRAINT check_premise_table_mailing_premise_type_has_address CHECK ((id_premisetypeid = '25ddcb3e-10a5-4afc-b4a0-4d1fafe8a7f2' AND premise_address1 IS NOT NULL AND premise_city IS NOT NULL AND premise_id_stateid IS NOT NULL AND premise_id_countryid is NOT NULL AND premise_postcode IS NOT NULL) OR id_premisetypeid != '25ddcb3e-10a5-4afc-b4a0-4d1fafe8a7f2')
	, CONSTRAINT check_premise_table_physical_and_mailing_type_has_address CHECK ((id_premisetypeid = '28e2b327-5ced-4f39-bc60-90450bc719c6' AND premise_address1 IS NOT NULL AND premise_city IS NOT NULL AND premise_id_stateid IS NOT NULL AND premise_id_countryid is NOT NULL AND premise_postcode IS NOT NULL) OR id_premisetypeid != '28e2b327-5ced-4f39-bc60-90450bc719c6')
	, CONSTRAINT check_premise_table_unknown_type_has_no_premise_data CHECK((id_premisetypeid = 'c16e3020-f394-42f3-9b5d-4b36833551f6' AND premise_number IS NULL AND id_premisejurisdictionid IS NULL AND premise_lat_long_id_unitsid IS NULL AND premise_latitude IS NULL AND premise_longitude IS NULL AND premise_address2 IS NULL AND premise_city IS NULL AND premise_id_stateid IS NULL AND premise_postcode IS NULL AND premise_id_countyid IS NULL AND premise_id_countryid IS NULL) OR id_premisetypeid != 'c16e3020-f394-42f3-9b5d-4b36833551f6')
	, CONSTRAINT check_premise_table_only_unknown_premise_has_unknown_type CHECK ((id_premiseid = '4a04fcfe-889f-4cd9-8abe-bdd59807ad07' AND id_premisetypeid = 'c16e3020-f394-42f3-9b5d-4b36833551f6') OR  id_premisetypeid != 'c16e3020-f394-42f3-9b5d-4b36833551f6')
	);
	
CREATE TABLE "premise_type_table"
	("id_premisetypeid" TEXT PRIMARY KEY
	, "premise_type" TEXT NOT NULL CONSTRAINT unique_premise_type_table_premise_type UNIQUE
	, "premise_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_premise_type_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_premise_type_table_modified_timestamp CHECK (modified IS DATETIME (modified))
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
	, "created" TEXT NOT NULL CONSTRAINT check_registration_type_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_registration_type_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_registration_type_table_registry_company_id FOREIGN KEY ("id_registry_id_companyid") REFERENCES company_table (id_companyid)
	, CONSTRAINT fk_registration_type_table_registration_certificate_external_file_type_id FOREIGN KEY ("registration_certificate_id_externalfiletypeid") REFERENCES external_file_type_table(id_externalfiletypeid)
	, CONSTRAINT unique_registration_type_table_registry_company_id_and_registration_type UNIQUE (id_registry_id_companyid, registration_type)
	, CONSTRAINT unique_registration_type_table_registry_company_id_and_registration_type_abbrev UNIQUE (id_registry_id_companyid, registration_type_abbrev)
	);
	
CREATE TABLE "registry_certificate_print_table" 
	("id_registrycertificateprintid" TEXT PRIMARY KEY
	, "id_companyid" TEXT NOT NULL
	, "id_animalid" TEXT NOT NULL
	, "id_registrationtypeid" TEXT NOT NULL
	, "printed" INTEGER NOT NULL DEFAULT 0 CONSTRAINT check_registry_certificate_print_table_printed CHECK (printed = 0 OR printed = 1) --Boolean 1 means registration certificate has been printed 0 means it's ready to print
	, "created" TEXT NOT NULL CONSTRAINT check_registry_certificate_print_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_registry_certificate_print_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_registry_certificate_print_table_company_id FOREIGN KEY (id_companyid) REFERENCES company_table (id_companyid)
	, CONSTRAINT fk_registry_certificate_print_table_animal_id FOREIGN KEY (id_animalid) REFERENCES animal_table (id_animalid)
	, CONSTRAINT fk_registry_certificate_print_table_registration_type_id FOREIGN KEY (id_registrationtypeid) REFERENCES registration_type_table (id_registrationtypeid)
	);

CREATE TABLE "registry_default_settings_table" 
	("id_registrydefaultsettingsid" TEXT PRIMARY KEY
	, "id_companyid" TEXT NOT NULL
	, "current_id_flockbookid" TEXT NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_registry_default_settings_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_registry_default_settings_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_registry_default_settings_table_company_id FOREIGN KEY (id_companyid) REFERENCES company_table (id_companyid)
	, CONSTRAINT fk_registry_default_settings_table_current_flock_book_id FOREIGN KEY (current_id_flockbookid) REFERENCES flock_book_table (id_flockbookid)
	);
	
CREATE TABLE "registry_info_table" 
	("id_registryinfoid" TEXT PRIMARY KEY
	, "id_companyid" TEXT NOT NULL
	, "registry_founded_date" TEXT NOT NULL CONSTRAINT check_registry_info_table_registry_founded_date CHECK (registry_founded_date IS DATE (registry_founded_date))
	, "registry_closed_date" TEXT CONSTRAINT check_registry_info_table_registry_closed_date CHECK (registry_closed_date IS DATE (registry_closed_date))
	, "registry_abbrev" TEXT NOT NULL
	, "id_breedid" TEXT
	, "created" TEXT NOT NULL CONSTRAINT check_registry_info_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_registry_info_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_registry_info_table_company_id FOREIGN KEY (id_companyid) REFERENCES company_table (id_companyid)
	, CONSTRAINT fk_registry_info_table_breed_id FOREIGN KEY (id_breedid) REFERENCES breed_table (id_breedid)
	, CONSTRAINT unique_registry_info_table_company_id_and_registry_abbrev UNIQUE(id_companyid, registry_abbrev)
	);
	
CREATE TABLE "registry_membership_region_table" 
	("id_registrymembershipregionid" TEXT PRIMARY KEY
	, "registry_id_companyid" TEXT NOT NULL
	, "membership_region" TEXT NOT NULL
	, "membership_region_number" INTEGER
	, "membership_region_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_registry_membership_region_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_registry_membership_region_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_registry_membership_region_table_registry_company_id FOREIGN KEY (registry_id_companyid) REFERENCES company_table (id_companyid)
	, CONSTRAINT unique_registry_membership_region_table_registry_company_id_and_membership_region UNIQUE(registry_id_companyid, membership_region)
	, CONSTRAINT unique_registry_membership_region_table_registry_company_id_and_membership_region_number UNIQUE(registry_id_companyid, membership_region_number)
	);
	
CREATE TABLE "registry_membership_status_table" 
	("id_registrymembershipstatusid" TEXT PRIMARY KEY
	, "registry_id_companyid" TEXT NOT NULL
	, "membership_status" TEXT NOT NULL
	, "membership_status_abbrev" TEXT NOT NULL
	, "membership_status_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_registry_membership_status_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_registry_membership_status_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_registry_membership_status_table_registry_company_id FOREIGN KEY (registry_id_companyid) REFERENCES company_table (id_companyid)
	, CONSTRAINT unique_registry_membership_status_table_registry_company_id_and_membership_status UNIQUE(registry_id_companyid, membership_status)
	, CONSTRAINT unique_registry_membership_status_table_registry_company_id_and_membership_status_abbrev UNIQUE(registry_id_companyid, membership_status_abbrev)
	);
	
CREATE TABLE "registry_membership_type_table"
	("id_registrymembershiptypeid" TEXT PRIMARY KEY
	, "registry_id_companyid" TEXT NOT NULL
	, "membership_type" TEXT NOT NULL
	, "membership_type_abbrev" TEXT NOT NULL
	, "membership_type_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_registry_membership_type_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_registry_membership_type_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_registry_membership_type_table_registry_company_id FOREIGN KEY (registry_id_companyid) REFERENCES company_table (id_companyid)
	, CONSTRAINT unique_registry_membership_type_table_registry_company_id_and_membership_type UNIQUE(registry_id_companyid, membership_type)
	, CONSTRAINT unique_registry_membership_type_table_registry_company_id_and_membership_type_abbrev UNIQUE(registry_id_companyid, membership_type_abbrev)
	);
	
CREATE TABLE "registry_privacy_table" 
	("id_registryprivacyid" TEXT PRIMARY KEY
	, "registry_id_companyid" TEXT NOT NULL
	, "registry_privacy" TEXT NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_registry_privacy_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_registry_privacy_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_registry_privacy_table_registry_company_id FOREIGN KEY (registry_id_companyid) REFERENCES company_table (id_companyid)
	);
	
CREATE TABLE "related_registry_table"
	("primary_registry_id_companyid" TEXT  NOT NULL
	, "related_registry_id_companyid" TEXT  NOT NULL
	, "pedigree_fallback_priority" INTEGER  NOT NULL
	, "created" TEXT NOT NULL CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CHECK (modified IS DATETIME (modified))
	, FOREIGN KEY (primary_registry_id_companyid) REFERENCES company_table (id_companyid)
	, FOREIGN KEY (related_registry_id_companyid) REFERENCES company_table (id_companyid)
	, PRIMARY KEY (primary_registry_id_companyid, related_registry_id_companyid)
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
	, "trait_name01_deferred"	INTEGER NOT NULL DEFAULT 0 CONSTRAINT check_saved_evaluations_table_trait_01_deferred CHECK (trait_name01_deferred = 0 OR trait_name01_deferred = 1)
	, "trait_name02_deferred"	INTEGER NOT NULL DEFAULT 0 CONSTRAINT check_saved_evaluations_table_trait_02_deferred CHECK (trait_name02_deferred = 0 OR trait_name02_deferred = 1)
	, "trait_name03_deferred"	INTEGER NOT NULL DEFAULT 0 CONSTRAINT check_saved_evaluations_table_trait_03_deferred CHECK (trait_name03_deferred = 0 OR trait_name03_deferred = 1)
	, "trait_name04_deferred"	INTEGER NOT NULL DEFAULT 0 CONSTRAINT check_saved_evaluations_table_trait_04_deferred CHECK (trait_name04_deferred = 0 OR trait_name04_deferred = 1)
	, "trait_name05_deferred"	INTEGER NOT NULL DEFAULT 0 CONSTRAINT check_saved_evaluations_table_trait_05_deferred CHECK (trait_name05_deferred = 0 OR trait_name05_deferred = 1)
	, "trait_name06_deferred"	INTEGER NOT NULL DEFAULT 0 CONSTRAINT check_saved_evaluations_table_trait_06_deferred CHECK (trait_name06_deferred = 0 OR trait_name06_deferred = 1)
	, "trait_name07_deferred"	INTEGER NOT NULL DEFAULT 0 CONSTRAINT check_saved_evaluations_table_trait_07_deferred CHECK (trait_name07_deferred = 0 OR trait_name07_deferred = 1)
	, "trait_name08_deferred"	INTEGER NOT NULL DEFAULT 0 CONSTRAINT check_saved_evaluations_table_trait_08_deferred CHECK (trait_name08_deferred = 0 OR trait_name08_deferred = 1)
	, "trait_name09_deferred"	INTEGER NOT NULL DEFAULT 0 CONSTRAINT check_saved_evaluations_table_trait_09_deferred CHECK (trait_name09_deferred = 0 OR trait_name09_deferred = 1)
	, "trait_name10_deferred"	INTEGER NOT NULL DEFAULT 0 CONSTRAINT check_saved_evaluations_table_trait_10_deferred CHECK (trait_name10_deferred = 0 OR trait_name10_deferred = 1)
	, "trait_name11_deferred"	INTEGER NOT NULL DEFAULT 0 CONSTRAINT check_saved_evaluations_table_trait_11_deferred CHECK (trait_name11_deferred = 0 OR trait_name11_deferred = 1)
	, "trait_name12_deferred"	INTEGER NOT NULL DEFAULT 0 CONSTRAINT check_saved_evaluations_table_trait_12_deferred CHECK (trait_name12_deferred = 0 OR trait_name12_deferred = 1)
	, "trait_name13_deferred"	INTEGER NOT NULL DEFAULT 0 CONSTRAINT check_saved_evaluations_table_trait_13_deferred CHECK (trait_name13_deferred = 0 OR trait_name13_deferred = 1)
	, "trait_name14_deferred"	INTEGER NOT NULL DEFAULT 0 CONSTRAINT check_saved_evaluations_table_trait_14_deferred CHECK (trait_name14_deferred = 0 OR trait_name14_deferred = 1)
	, "trait_name15_deferred"	INTEGER NOT NULL DEFAULT 0 CONSTRAINT check_saved_evaluations_table_trait_15_deferred CHECK (trait_name15_deferred = 0 OR trait_name15_deferred = 1)
	, "trait_name16_deferred"	INTEGER NOT NULL DEFAULT 0 CONSTRAINT check_saved_evaluations_table_trait_16_deferred CHECK (trait_name16_deferred = 0 OR trait_name16_deferred = 1)
	, "trait_name17_deferred"	INTEGER NOT NULL DEFAULT 0 CONSTRAINT check_saved_evaluations_table_trait_17_deferred CHECK (trait_name17_deferred = 0 OR trait_name17_deferred = 1)
	, "trait_name18_deferred"	INTEGER NOT NULL DEFAULT 0 CONSTRAINT check_saved_evaluations_table_trait_18_deferred CHECK (trait_name18_deferred = 0 OR trait_name18_deferred = 1)
	, "trait_name19_deferred"	INTEGER NOT NULL DEFAULT 0 CONSTRAINT check_saved_evaluations_table_trait_19_deferred CHECK (trait_name19_deferred = 0 OR trait_name19_deferred = 1)
	, "trait_name20_deferred"	INTEGER NOT NULL DEFAULT 0 CONSTRAINT check_saved_evaluations_table_trait_20_deferred CHECK (trait_name20_deferred = 0 OR trait_name20_deferred = 1)
	, "trait_name01_optional"	INTEGER NOT NULL DEFAULT 0 CONSTRAINT check_saved_evaluations_table_trait_01_optional CHECK (trait_name01_optional = 0 OR trait_name01_optional = 1)
	, "trait_name02_optional"	INTEGER NOT NULL DEFAULT 0 CONSTRAINT check_saved_evaluations_table_trait_02_optional CHECK (trait_name02_optional = 0 OR trait_name02_optional = 1)
	, "trait_name03_optional"	INTEGER NOT NULL DEFAULT 0 CONSTRAINT check_saved_evaluations_table_trait_03_optional CHECK (trait_name03_optional = 0 OR trait_name03_optional = 1)
	, "trait_name04_optional"	INTEGER NOT NULL DEFAULT 0 CONSTRAINT check_saved_evaluations_table_trait_04_optional CHECK (trait_name04_optional = 0 OR trait_name04_optional = 1)
	, "trait_name05_optional"	INTEGER NOT NULL DEFAULT 0 CONSTRAINT check_saved_evaluations_table_trait_05_optional CHECK (trait_name05_optional = 0 OR trait_name05_optional = 1)
	, "trait_name06_optional"	INTEGER NOT NULL DEFAULT 0 CONSTRAINT check_saved_evaluations_table_trait_06_optional CHECK (trait_name06_optional = 0 OR trait_name06_optional = 1)
	, "trait_name07_optional"	INTEGER NOT NULL DEFAULT 0 CONSTRAINT check_saved_evaluations_table_trait_07_optional CHECK (trait_name07_optional = 0 OR trait_name07_optional = 1)
	, "trait_name08_optional"	INTEGER NOT NULL DEFAULT 0 CONSTRAINT check_saved_evaluations_table_trait_08_optional CHECK (trait_name08_optional = 0 OR trait_name08_optional = 1)
	, "trait_name09_optional"	INTEGER NOT NULL DEFAULT 0 CONSTRAINT check_saved_evaluations_table_trait_09_optional CHECK (trait_name09_optional = 0 OR trait_name09_optional = 1)
	, "trait_name10_optional"	INTEGER NOT NULL DEFAULT 0 CONSTRAINT check_saved_evaluations_table_trait_10_optional CHECK (trait_name10_optional = 0 OR trait_name10_optional = 1)
	, "trait_name11_optional"	INTEGER NOT NULL DEFAULT 0 CONSTRAINT check_saved_evaluations_table_trait_11_optional CHECK (trait_name11_optional = 0 OR trait_name11_optional = 1)
	, "trait_name12_optional"	INTEGER NOT NULL DEFAULT 0 CONSTRAINT check_saved_evaluations_table_trait_12_optional CHECK (trait_name12_optional = 0 OR trait_name12_optional = 1)
	, "trait_name13_optional"	INTEGER NOT NULL DEFAULT 0 CONSTRAINT check_saved_evaluations_table_trait_13_optional CHECK (trait_name13_optional = 0 OR trait_name13_optional = 1)
	, "trait_name14_optional"	INTEGER NOT NULL DEFAULT 0 CONSTRAINT check_saved_evaluations_table_trait_14_optional CHECK (trait_name14_optional = 0 OR trait_name14_optional = 1)
	, "trait_name15_optional"	INTEGER NOT NULL DEFAULT 0 CONSTRAINT check_saved_evaluations_table_trait_15_optional CHECK (trait_name15_optional = 0 OR trait_name15_optional = 1)
	, "trait_name16_optional"	INTEGER NOT NULL DEFAULT 0 CONSTRAINT check_saved_evaluations_table_trait_16_optional CHECK (trait_name16_optional = 0 OR trait_name16_optional = 1)
	, "trait_name17_optional"	INTEGER NOT NULL DEFAULT 0 CONSTRAINT check_saved_evaluations_table_trait_17_optional CHECK (trait_name17_optional = 0 OR trait_name17_optional = 1)
	, "trait_name18_optional"	INTEGER NOT NULL DEFAULT 0 CONSTRAINT check_saved_evaluations_table_trait_18_optional CHECK (trait_name18_optional = 0 OR trait_name18_optional = 1)
	, "trait_name19_optional"	INTEGER NOT NULL DEFAULT 0 CONSTRAINT check_saved_evaluations_table_trait_19_optional CHECK (trait_name19_optional = 0 OR trait_name19_optional = 1)
	, "trait_name20_optional"	INTEGER NOT NULL DEFAULT 0 CONSTRAINT check_saved_evaluations_table_trait_20_optional CHECK (trait_name20_optional = 0 OR trait_name20_optional = 1)
	, "add_alert_summary"	INTEGER NOT NULL DEFAULT 0 CONSTRAINT check_saved_evaluations_table_add_alert_summary CHECK (add_alert_summary = 0 OR add_alert_summary = 1) -- Boolean 1 = TRUE Add an alert with the data form the evaluation
	, "created" TEXT NOT NULL CONSTRAINT check_saved_evaluations_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_saved_evaluations_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, "is_system_only"	INTEGER NOT NULL DEFAULT 0 CONSTRAINT check_saved_evaluations_table_is_system_only CHECK (is_system_only = 0 OR is_system_only = 1)
	, CONSTRAINT fk_saved_evaluations_table_saved_evaluation_company_id FOREIGN KEY("saved_evaluation_id_companyid") REFERENCES "company_table"("id_companyid")  
	, CONSTRAINT fk_saved_evaluations_table_saved_evaluation_contact_id FOREIGN KEY("saved_evaluation_id_contactid") REFERENCES "contact_table"("id_contactid")  
	, CONSTRAINT fk_saved_evaluations_table_trait_name_01 FOREIGN KEY("trait_name01") REFERENCES "evaluation_trait_table"("id_evaluationtraitid")  
	, CONSTRAINT fk_saved_evaluations_table_trait_name_02 FOREIGN KEY("trait_name02") REFERENCES "evaluation_trait_table"("id_evaluationtraitid")  
	, CONSTRAINT fk_saved_evaluations_table_trait_name_03 FOREIGN KEY("trait_name03") REFERENCES "evaluation_trait_table"("id_evaluationtraitid")  
	, CONSTRAINT fk_saved_evaluations_table_trait_name_04 FOREIGN KEY("trait_name04") REFERENCES "evaluation_trait_table"("id_evaluationtraitid")  
	, CONSTRAINT fk_saved_evaluations_table_trait_name_05 FOREIGN KEY("trait_name05") REFERENCES "evaluation_trait_table"("id_evaluationtraitid")  
	, CONSTRAINT fk_saved_evaluations_table_trait_name_06 FOREIGN KEY("trait_name06") REFERENCES "evaluation_trait_table"("id_evaluationtraitid")  
	, CONSTRAINT fk_saved_evaluations_table_trait_name_07 FOREIGN KEY("trait_name07") REFERENCES "evaluation_trait_table"("id_evaluationtraitid")  
	, CONSTRAINT fk_saved_evaluations_table_trait_name_08 FOREIGN KEY("trait_name08") REFERENCES "evaluation_trait_table"("id_evaluationtraitid")  
	, CONSTRAINT fk_saved_evaluations_table_trait_name_09 FOREIGN KEY("trait_name09") REFERENCES "evaluation_trait_table"("id_evaluationtraitid")  
	, CONSTRAINT fk_saved_evaluations_table_trait_name_10 FOREIGN KEY("trait_name10") REFERENCES "evaluation_trait_table"("id_evaluationtraitid")  
	, CONSTRAINT fk_saved_evaluations_table_trait_name_11 FOREIGN KEY("trait_name11") REFERENCES "evaluation_trait_table"("id_evaluationtraitid")  
	, CONSTRAINT fk_saved_evaluations_table_trait_name_12 FOREIGN KEY("trait_name12") REFERENCES "evaluation_trait_table"("id_evaluationtraitid")  
	, CONSTRAINT fk_saved_evaluations_table_trait_name_13 FOREIGN KEY("trait_name13") REFERENCES "evaluation_trait_table"("id_evaluationtraitid")  
	, CONSTRAINT fk_saved_evaluations_table_trait_name_14 FOREIGN KEY("trait_name14") REFERENCES "evaluation_trait_table"("id_evaluationtraitid")  
	, CONSTRAINT fk_saved_evaluations_table_trait_name_15 FOREIGN KEY("trait_name15") REFERENCES "evaluation_trait_table"("id_evaluationtraitid")  
	, CONSTRAINT fk_saved_evaluations_table_trait_name_16 FOREIGN KEY("trait_name16") REFERENCES "evaluation_trait_table"("id_evaluationtraitid")  
	, CONSTRAINT fk_saved_evaluations_table_trait_name_17 FOREIGN KEY("trait_name17") REFERENCES "evaluation_trait_table"("id_evaluationtraitid")  
	, CONSTRAINT fk_saved_evaluations_table_trait_name_18 FOREIGN KEY("trait_name18") REFERENCES "evaluation_trait_table"("id_evaluationtraitid")  
	, CONSTRAINT fk_saved_evaluations_table_trait_name_19 FOREIGN KEY("trait_name19") REFERENCES "evaluation_trait_table"("id_evaluationtraitid")  
	, CONSTRAINT fk_saved_evaluations_table_trait_name_20 FOREIGN KEY("trait_name20") REFERENCES "evaluation_trait_table"("id_evaluationtraitid")	, FOREIGN KEY("trait_units11") REFERENCES "units_table"("id_unitsid")
	, CONSTRAINT fk_saved_evaluations_table_trait_units_12 FOREIGN KEY("trait_units12") REFERENCES "units_table"("id_unitsid")  
	, CONSTRAINT fk_saved_evaluations_table_trait_units_13 FOREIGN KEY("trait_units13") REFERENCES "units_table"("id_unitsid")  
	, CONSTRAINT fk_saved_evaluations_table_trait_units_14 FOREIGN KEY("trait_units14") REFERENCES "units_table"("id_unitsid")  
	, CONSTRAINT fk_saved_evaluations_table_trait_units_15 FOREIGN KEY("trait_units15") REFERENCES "units_table"("id_unitsid")
	, CONSTRAINT check_saved_evaluations_table_saved_evaluation_contact_id_and_saved_evaluation_company_id CHECK ((saved_evaluation_id_contactid IS NULL AND saved_evaluation_id_companyid IS NOT NULL) OR (saved_evaluation_id_contactid IS NOT NULL AND saved_evaluation_id_companyid IS NULL))
	, CONSTRAINT check_saved_evaluations_table_trait_11_entry CHECK((trait_name11 IS NULL AND trait_units11 IS NULL) OR (trait_name11 IS NOT NULL AND trait_units11 IS NOT NULL))  
	, CONSTRAINT check_saved_evaluations_table_trait_12_entry CHECK((trait_name12 IS NULL AND trait_units12 IS NULL) OR (trait_name12 IS NOT NULL AND trait_units12 IS NOT NULL))  
	, CONSTRAINT check_saved_evaluations_table_trait_13_entry CHECK((trait_name13 IS NULL AND trait_units13 IS NULL) OR (trait_name13 IS NOT NULL AND trait_units13 IS NOT NULL))  
	, CONSTRAINT check_saved_evaluations_table_trait_14_entry CHECK((trait_name14 IS NULL AND trait_units14 IS NULL) OR (trait_name14 IS NOT NULL AND trait_units14 IS NOT NULL))  
	, CONSTRAINT check_saved_evaluations_table_trait_15_entry CHECK((trait_name15 IS NULL AND trait_units15 IS NULL) OR (trait_name15 IS NOT NULL AND trait_units15 IS NOT NULL))
	, CONSTRAINT unique_saved_evaluations_table_saved_evaluation_contact_id_and_saved_evaluation_company_id_and_evaluation_name UNIQUE(saved_evaluation_id_contactid, saved_evaluation_id_companyid, evaluation_name)
);

CREATE TABLE "scrapie_flock_number_table" 
	("id_scrapieflocknumberid" TEXT PRIMARY KEY
	, "scrapie_flockid" TEXT NOT NULL CONSTRAINT unique_scrapie_flock_number_table_scrapie_flock_id UNIQUE
	, "scrapie_flock_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_scrapie_flock_number_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_scrapie_flock_number_table_modified_timestamp CHECK (modified IS DATETIME (modified))
		);

CREATE TABLE "scrapie_flock_owner_table" 
	("id_scrapieflockownerid" TEXT PRIMARY KEY
	, "owner_id_contactid" TEXT
	, "owner_id_companyid" TEXT
	, "owner_scrapie_flock_note" TEXT -- Used for underage owners who use their parents scrapie flock ID.
	, "id_scrapieflocknumberid" TEXT NOT NULL
	, "start_scrapie_flock_use" TEXT NOT NULL CONSTRAINT check_scrapie_flock_owner_table_start_scrapie_flock_use CHECK (start_scrapie_flock_use IS DATE (start_scrapie_flock_use))
	, "end_scrapie_flock_use" TEXT CONSTRAINT check_scrapie_flock_owner_table_end_scrapie_flock_use CHECK (end_scrapie_flock_use IS DATE (end_scrapie_flock_use))
	, "created" TEXT NOT NULL CONSTRAINT check_scrapie_flock_owner_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_scrapie_flock_owner_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_scrapie_flock_owner_table_owner_contact_id FOREIGN KEY (owner_id_contactid) REFERENCES contact_table (id_contactid)
	, CONSTRAINT fk_scrapie_flock_owner_table_owner_company_id FOREIGN KEY (owner_id_companyid) REFERENCES company_table (id_companyid)
	, CONSTRAINT check_scrapie_flock_owner_table_owner_contact_id_and_owner_company_id CHECK ((owner_id_contactid IS NULL AND owner_id_companyid IS NOT NULL) OR (owner_id_contactid IS NOT NULL AND owner_id_companyid IS NULL))
	);

CREATE TABLE "semen_extender_table" (
	"id_semenextenderid" TEXT PRIMARY KEY
	, "semen_extender_name" TEXT NOT NULL CONSTRAINT unique_semen_extender_table_semen_extender_name UNIQUE
	, "semen_extender_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_semen_extender_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_semen_extender_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	);
	
CREATE TABLE "service_type_table" 
	("id_servicetypeid" TEXT PRIMARY KEY
	, "service_type" TEXT NOT NULL CONSTRAINT unique_service_type_table_service_type UNIQUE
	, "service_abbrev" TEXT NOT NULL CONSTRAINT unique_service_type_table_service_abbrev UNIQUE
	, "service_type_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_service_type_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_service_type_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	);
	
CREATE TABLE "sex_table" 
	("id_sexid" TEXT PRIMARY KEY
	, "sex_name" TEXT NOT NULL 
	, "sex_abbrev" TEXT NOT NULL
	, "sex_standard" TEXT NOT NULL
	, "sex_abbrev_standard" TEXT NOT NULL
	, "sex_display_order" INTEGER NOT NULL
	, "id_speciesid" TEXT NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_sex_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_sex_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_sex_table_species_id FOREIGN KEY (id_speciesid) REFERENCES species_table (id_speciesid)
	);
	
CREATE TABLE "sheep_ebv_nsip_lambplan_cross_reference_table" 
	("id_sheepebvnsiplambplancrossreferenceid" TEXT PRIMARY KEY
	, "animaltrakker_table_name" TEXT NOT NULL
	, "animaltrakker_field_name" TEXT NOT NULL
	, "lambplan_field_name" TEXT NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_sheep_ebv_nsip_lambplan_cross_reference_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_sheep_ebv_nsip_lambplan_cross_reference_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	);
	
CREATE TABLE "sheep_fleece_weight_adjustment_table" 
	("id_sheepfleeceweightadjustmentid" TEXT PRIMARY KEY
	, "adjustment_name" TEXT NOT NULL CONSTRAINT unique_sheep_fleece_weight_adjustment_table_adjustment_name UNIQUE
	, "ewe_age_2yr" REAL NOT NULL CONSTRAINT check_sheep_fleece_weight_adjustment_table_ewe_age_2yr CHECK(0.0 < ewe_age_2yr)
	, "ewe_age_3yr" REAL NOT NULL CONSTRAINT check_sheep_fleece_weight_adjustment_table_ewe_age_3yr CHECK(0.0 < ewe_age_3yr)
	, "ewe_age_4_5yr" REAL NOT NULL CONSTRAINT check_sheep_fleece_weight_adjustment_table_ewe_age_4_5yr CHECK(0.0 < ewe_age_4_5yr)
	, "ewe_age_6_7yr" REAL NOT NULL CONSTRAINT check_sheep_fleece_weight_adjustment_table_ewe_6_7yr CHECK(0.0 < ewe_age_6_7yr)
	, "ewe_age_8yr_up" REAL NOT NULL CONSTRAINT check_sheep_fleece_weight_adjustment_table_ewe_age_8yr_up CHECK(0.0 < ewe_age_8yr_up)
	, "source_reference" TEXT NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_sheep_fleece_weight_adjustment_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_sheep_fleece_weight_adjustment_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	);
	
CREATE TABLE "sheep_lambs_born_adjustment_table" 
	("id_sheeplambsbornadjustmentid" TEXT PRIMARY KEY
	, "adjustment_name" TEXT NOT NULL CONSTRAINT unique_sheep_lambs_born_adjustment_table_adjustment_name UNIQUE
	, "ewe_age_1yr" REAL NOT NULL CONSTRAINT check_sheep_lambs_born_adjustment_table_ewe_age_1yr CHECK(0.0 < ewe_age_1yr)
	, "ewe_age_2yr" REAL NOT NULL CONSTRAINT check_sheep_lambs_born_adjustment_table_ewe_age_2yr CHECK(0.0 < ewe_age_2yr)
	, "ewe_age_3yr" REAL NOT NULL CONSTRAINT check_sheep_lambs_born_adjustment_table_ewe_age_3yr CHECK(0.0 < ewe_age_3yr)
	, "ewe_age_4yr" REAL NOT NULL CONSTRAINT check_sheep_lambs_born_adjustment_table_ewe_age_4yr CHECK(0.0 < ewe_age_4yr)
	, "ewe_age_5yr" REAL NOT NULL CONSTRAINT check_sheep_lambs_born_adjustment_table_ewe_age_5yr CHECK(0.0 < ewe_age_5yr)
	, "ewe_age_6yr" REAL NOT NULL CONSTRAINT check_sheep_lambs_born_adjustment_table_ewe_age_6yr CHECK(0.0 < ewe_age_6yr)
	, "ewe_age_7yr" REAL NOT NULL CONSTRAINT check_sheep_lambs_born_adjustment_table_ewe_age_7yr CHECK(0.0 < ewe_age_7yr)
	, "ewe_age_8yr" REAL NOT NULL CONSTRAINT check_sheep_lambs_born_adjustment_table_ewe_age_8yr CHECK(0.0 < ewe_age_8yr)
	, "ewe_age_9yr_up" REAL NOT NULL CONSTRAINT check_sheep_lambs_born_adjustment_table_ewe_9yr_up CHECK(0.0 < ewe_age_9yr_up)
	, "source_reference" TEXT NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_sheep_lambs_born_adjustment_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_sheep_lambs_born_adjustment_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	);
	
CREATE TABLE "sheep_nsip_ebv_table" 
	("id_sheepnsipebvid" TEXT PRIMARY KEY
	, "id_animalid" TEXT NOT NULL
	, "ebv_date" TEXT NOT NULL CONSTRAINT check_sheep_nsip_ebv_table_ebv_date CHECK (ebv_date IS DATE (ebv_date))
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
	, "created" TEXT NOT NULL CONSTRAINT check_sheep_nsip_ebv_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_sheep_nsip_ebv_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_sheep_nsip_ebv_table_animal_id FOREIGN KEY (id_animalid) REFERENCES animal_table(id_animalid)
	, CONSTRAINT fk_sheep_nsip_ebv_table_ebv_calculation_method_id FOREIGN KEY (id_ebvcalculationmethodid) REFERENCES ebv_calculation_method_table(id_ebvcalculationmethodid)
	);
	
CREATE TABLE "sheep_weaning_adjustment_table" 
	("id_sheepweaningadjustmentid" TEXT PRIMARY KEY
	, "adjustment_name" TEXT NOT NULL CONSTRAINT unique_sheep_weaning_adjustment_table_adjustment_name UNIQUE
	, "ewe_age_1yr" REAL NOT NULL CONSTRAINT check_sheep_weaning_adjustment_table_ewe_age_1yr CHECK(0.0 < ewe_age_1yr)
	, "ewe_age_2yr" REAL NOT NULL CONSTRAINT check_sheep_weaning_adjustment_table_ewe_age_2yr CHECK(0.0 < ewe_age_2yr)
	, "ewe_age_3_6yr" REAL NOT NULL CONSTRAINT check_sheep_weaning_adjustment_table_ewe_age_3_6yr CHECK(0.0 < ewe_age_3_6yr)
	, "ewe_age_over_6yr" REAL NOT NULL CONSTRAINT check_sheep_weaning_adjustment_table_ewe_age_over_6yr CHECK(0.0 < ewe_age_over_6yr)
	, "lamb_sex_ram" REAL NOT NULL CONSTRAINT check_sheep_weaning_adjustment_table_lamb_sex_ram CHECK(0.0 < lamb_sex_ram)
	, "lamb_sex_ewe" REAL NOT NULL CONSTRAINT check_sheep_weaning_adjustment_table_lamb_sex_ewe CHECK(0.0 < lamb_sex_ewe)
	, "lamb_sex_wether" REAL NOT NULL CONSTRAINT check_sheep_weaning_adjustment_table_lamb_sex_wether CHECK(0.0 < lamb_sex_wether)
	, "birth_and_rear_11" REAL NOT NULL CONSTRAINT check_sheep_weaning_adjustment_table_birth_and_rear_11 CHECK(0.0 < birth_and_rear_11)
	, "birth_and_rear_12" REAL NOT NULL CONSTRAINT check_sheep_weaning_adjustment_table_birth_and_rear_12 CHECK(0.0 < birth_and_rear_12)
	, "birth_and_rear_21" REAL NOT NULL CONSTRAINT check_sheep_weaning_adjustment_table_birth_and_rear_21 CHECK(0.0 < birth_and_rear_21)
	, "birth_and_rear_22" REAL NOT NULL CONSTRAINT check_sheep_weaning_adjustment_table_birth_and_rear_22 CHECK(0.0 < birth_and_rear_22)
	, "birth_and_rear_31" REAL NOT NULL CONSTRAINT check_sheep_weaning_adjustment_table_birth_and_rear_31 CHECK(0.0 < birth_and_rear_31)
	, "birth_and_rear_32" REAL NOT NULL CONSTRAINT check_sheep_weaning_adjustment_table_birth_and_rear_32 CHECK(0.0 < birth_and_rear_32)
	, "birth_and_rear_33" REAL NOT NULL CONSTRAINT check_sheep_weaning_adjustment_table_birth_and_rear_33 CHECK(0.0 < birth_and_rear_33)
	, "source_reference" TEXT NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_sheep_weaning_adjustment_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_sheep_weaning_adjustment_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT unique_sheep_weaning_adjustment_table_adjustment_name_and_source_reference UNIQUE (adjustment_name, source_reference)
	);
	
CREATE TABLE "species_table" 
	("id_speciesid" TEXT PRIMARY KEY
	, "species_common_name" TEXT NOT NULL
	, "species_generic_name" TEXT NOT NULL
	, "species_scientific_family" TEXT NOT NULL
	, "species_scientific_sub_family" TEXT
	, "species_scientific_name" TEXT NOT NULL
	, "early_male_breeding_age_days" INTEGER NOT NULL CONSTRAINT check_species_table_early_male_breeding_age_days CHECK(0 < early_male_breeding_age_days)
	, "early_female_breeding_age_days" INTEGER NOT NULL CONSTRAINT check_species_table_early_female_breeding_age_days CHECK(0 < early_female_breeding_age_days)
	, "early_gestation_length_days" INTEGER NOT NULL CONSTRAINT check_species_table_early_gestation_length_days CHECK(0 < early_gestation_length_days)
	, "late_gestation_length_days" INTEGER NOT NULL CONSTRAINT check_species_table_late_gestation_length_days CHECK(0 < late_gestation_length_days)
	, "typical_gestation_length_days" INTEGER NOT NULL CONSTRAINT check_species_table_typical_gestation_length_days CHECK(0 < typical_gestation_length_days)
	, "created" TEXT NOT NULL CONSTRAINT check_species_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_species_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT check_species_table_early_gestation_length_days_and_late_gestation_length_days CHECK(early_gestation_length_days < late_gestation_length_days)
	, CONSTRAINT check_species_table_early_gestation_length_days_and_typeical_gestation_length_days_and_late_gestation_length_days CHECK(early_gestation_length_days <= typical_gestation_length_days AND typical_gestation_length_days <= late_gestation_length_days)
	);	
	
CREATE TABLE "state_table" 
	("id_stateid" TEXT PRIMARY KEY
	, "state_name" TEXT NOT NULL
	, "state_abbrev" TEXT NOT NULL
	, "id_countryid" TEXT NOT NULL
	, "state_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_state_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_state_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_state_table_country_id FOREIGN KEY (id_countryid) REFERENCES country_table (id_countryid)
	, CONSTRAINT unique_country_id_and_state_name UNIQUE(id_countryid, state_name)
	, CONSTRAINT unique_state_table_country_id_and_state_abbrev UNIQUE(id_countryid, state_abbrev)
	);
	
CREATE TABLE "tissue_sample_container_type_table"
	( "id_tissuesamplecontainertypeid" TEXT PRIMARY KEY
	, "tissue_sample_container_name" TEXT NOT NULL CONSTRAINT unique_tissue_sample_container_type_table_tissue_sample_container_name UNIQUE
	, "tissue_sample_container_abbrev" TEXT NOT NULL CONSTRAINT unique_tissue_sample_container_type_table_tissue_sample_container_abbrev UNIQUE
	, "tissue_sample_container_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_tissue_sample_container_type_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_tissue_sample_container_type_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	);
	
CREATE TABLE "tissue_sample_type_table"
	( "id_tissuesampletypeid" TEXT PRIMARY KEY
	, "tissue_sample_type_name" TEXT NOT NULL CONSTRAINT unique_tissue_sample_type_table_tissue_sample_type_name UNIQUE
	, "tissue_sample_type_abbrev" TEXT NOT NULL CONSTRAINT unique_tissue_sample_type_table_tissue_sample_type_abbrev UNIQUE
	, "tissue_sample_type_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_tissue_sample_type_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_tissue_sample_type_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	);
	
CREATE TABLE "tissue_test_table"
	( "id_tissuetestid" TEXT PRIMARY KEY
	, "tissue_test_name" TEXT NOT NULL CONSTRAINT unique_tissue_test_table_tissue_test_name UNIQUE
	, "tissue_test_abbrev" TEXT NOT NULL CONSTRAINT unique_tissue_test_table_tissue_test_abbrev UNIQUE
	, "tissue_test_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_tissue_test_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_tissue_test_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	);
	
CREATE TABLE "transfer_reason_table" 
	("id_transferreasonid" TEXT PRIMARY KEY
	, "transfer_reason" TEXT NOT NULL
	, "id_registry_id_companyid" TEXT NOT NULL
	, "transfer_reason_display_order" INTEGER NOT NULL 
	, "created" TEXT NOT NULL CONSTRAINT check_transfer_reason_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_transfer_reason_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_transfer_reason_table_registry_company_id FOREIGN KEY (id_registry_id_companyid) REFERENCES company_table (id_companyid)
	, CONSTRAINT unique_transfer_reason_table_registry_company_id_and_transfer_reason UNIQUE(id_registry_id_companyid, transfer_reason)
	);
	
CREATE TABLE "units_table" 
	("id_unitsid" TEXT PRIMARY KEY
	, "units_name" TEXT NOT NULL
	, "units_abbrev" TEXT NOT NULL
	, "id_unitstypeid" TEXT NOT NULL
	, "units_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_units_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_units_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	, CONSTRAINT fk_units_table_units_type_id FOREIGN KEY (id_unitstypeid) REFERENCES units_type_table (id_unitstypeid)
	);
	
CREATE TABLE "units_type_table" 
	("id_unitstypeid" TEXT PRIMARY KEY
	, "unit_type_name" TEXT NOT NULL CONSTRAINT unique_units_type_table_unit_type_name UNIQUE
	, "units_type_display_order" INTEGER NOT NULL
	, "created" TEXT NOT NULL CONSTRAINT check_units_type_table_created_timestamp CHECK (created IS DATETIME (created))
	, "modified" TEXT NOT NULL CONSTRAINT check_units_type_table_modified_timestamp CHECK (modified IS DATETIME (modified))
	);

```