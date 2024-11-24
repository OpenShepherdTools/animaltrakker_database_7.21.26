BEGIN TRANSACTION;
DROP TABLE IF EXISTS "android_metadata";
CREATE TABLE android_metadata (locale TEXT);
DROP TABLE IF EXISTS "animal_breed_table";
CREATE TABLE "animal_breed_table" (
	"id_animalbreedid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "id_animalid" INTEGER NOT NULL
	, "id_breedid" TEXT NOT NULL
	, "breed_percentage" REAL  NOT NULL
	);
DROP TABLE IF EXISTS "animal_cluster_table";
CREATE TABLE "animal_cluster_table" (
	"id_animalclusterid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "id_animalid" INTEGER NOT NULL
	, "cluster_date" TEXT NOT NULL
	, "id_clusterid" INTEGER  NOT NULL
	);
DROP TABLE IF EXISTS "animal_drug_table";
CREATE TABLE "animal_drug_table"
	("id_animaldrugid" INTEGER PRIMARY KEY AUTOINCREMENT
	, "id_animalid" INTEGER NOT NULL
	, "id_drugid" INTEGER NOT NULL
	, "drug_date_on" TEXT NOT NULL
	, "drug_time_on" TEXT NOT NULL
	, "drug_date_off" TEXT NOT NULL
	, "drug_time_off" TEXT NOT NULL
	, "drug_dosage" TEXT NOT NULL
	, "id_druglocationid" INTEGER NOT NULL
	);
DROP TABLE IF EXISTS "animal_ebv_id_table";
CREATE TABLE "animal_ebv_id_table"
	("id_animalebvid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "id_animalid" INTEGER NOT NULL
	, "animal_ebv_id" TEXT NOT NULL
	, "id_ebvcalculationtypeid" INTEGER NOT NULL
	);
DROP TABLE IF EXISTS "animal_evaluation_table";
CREATE TABLE "animal_evaluation_table" 
	("id_animalevaluationid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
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
	);
DROP TABLE IF EXISTS "animal_external_file_table";
CREATE TABLE "animal_external_file_table" 
	( "id_animalexternalfileid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "id_animalid" INTEGER NOT NULL
	, "animal_external_file_name" TEXT NOT NULL
	, "animal_external_file_path_from_root" TEXT NOT NULL
	, "animalexternal_file_absolute_path" TEXT NOT NULL
	, "animalexternal_file_hash" TEXT NOT NULL
	, "animalexternal_file_date" TEXT NOT NULL
	, "animalexternal_file_time" TEXT NOT NULL
	, "id_animalexternalfiletypeid" INTEGER NOT NULL
	);
DROP TABLE IF EXISTS "animal_farm_location_history_table";
CREATE TABLE "animal_farm_location_history_table"
	("id_animalfarmlocationhistoryid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "id_animalid" INTEGER NOT NULL
	, "id_farmlocationid" INTEGER NOT NULL
	, "farm_location_date_in" TEXT NOT NULL 
	, "farm_location_date_out" TEXT NOT NULL
	);
DROP TABLE IF EXISTS "animal_feed_table";
CREATE TABLE "animal_feed_table" 
	("id_animalfeedid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "id_animalid" INTEGER NOT NULL 
	, "id_feedingredientid" INTEGER NOT NULL 
	, "start_date_feed" TEXT NOT NULL 
	, "end_date_feed" TEXT NOT NULL
	, "feed_serving_size" REAL NOT NULL
	, "feed_serving_size_id_unitsid" INTEGER NOT NULL
	);
DROP TABLE IF EXISTS "animal_flock_prefix_table";
CREATE TABLE "animal_flock_prefix_table"
	("id_animalflockprefixid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "id_animalid" INTEGER NOT NULL
	, "id_flockprefixid" INTEGER NOT NULL
	);
DROP TABLE IF EXISTS "animal_genetic_characteristic_table";
CREATE TABLE "animal_genetic_characteristic_table"
	("id_animalgeneticcharacteristicid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "id_animalid" INTEGER NOT NULL
	, "id_geneticcharacteristictableid" INTEGER NOT NULL
	, "id_geneticcharacteristicvalueid" INTEGER NOT NULL
	, "id_geneticcharacteristiccalculationmethodid" INTEGER NOT NULL
	, "genetic_characteristic_date" TEXT NOT NULL
	, "genetic_characteristic_time" TEXT NOT NULL
	);
DROP TABLE IF EXISTS "animal_horn_type_table";
CREATE TABLE "animal_horn_type_table"
	("id_animalhorntypeid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "id_animalid" INTEGER NOT NULL 
	, "id_horntypeid" INTEGER NOT NUll
	);
DROP TABLE IF EXISTS "animal_id_info_table";
CREATE TABLE "animal_id_info_table" 
	("id_animalidinfoid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE 
	, "id_animalid" INTEGER NOT NUll
	, "id_tagtypeid" INTEGER NOT NUll
	, "id_male_id_tagcolorid" INTEGER NOT NUll
	, "id_female_id_tagcolorid" INTEGER NOT NUll
	, "id_taglocationid" INTEGER NOT NUll
	, "tag_date_on" TEXT NOT NUll
	, "tag_time_on" TEXT NOT NUll
	, "tag_date_off" TEXT NOT NUll
	, "tag_time_off" TEXT NOT NUll
	, "tag_number" TEXT NOT NUll
	, "id_flockid" INTEGER NOT NUll
	, "official_id" INTEGER NOT NUll
	, "id_removetagreasonid" INTEGER NOT NUll
	);
DROP TABLE IF EXISTS "animal_location_history_table";
CREATE TABLE "animal_location_history_table" 
	("id_animallocationhistoryid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "id_animalid" INTEGER NOT NUll
	, "movement_date" TEXT NOT NUll
	, "from_id_contactsid" INTEGER NOT NUll
	, "to_id_contactsid" INTEGER NOT NUll
	);
DROP TABLE IF EXISTS "animal_note_table";
CREATE TABLE "animal_note_table" 
	("id_animalnoteid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "id_animalid" INTEGER NOT NUll
	, "note_text" TEXT NOT NUll
	, "note_date" TEXT NOT NUll
	, "note_time" TEXT NOT NUll
	, "id_predefinednotesid" INTEGER NOT NUll
	);
DROP TABLE IF EXISTS "animal_ownership_history_table";
CREATE TABLE "animal_ownership_history_table" 
	("id_animalownershiphistoryid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "id_animalid" INTEGER NOT NUll
	, "transfer_date" TEXT NOT NUll
	, "from_id_contactsid" INTEGER NOT NUll
	, "to_id_contactsid" INTEGER NOT NUll
	, "id_transferreasonid" INTEGER NOT NUll
	, "sell_price" REAL NOT NUll
	, "sell_price_id_unitsid" INTEGER NOT NUll
	);
DROP TABLE IF EXISTS "animal_registration_table";
CREATE TABLE "animal_registration_table" 
	("id_animalregistrationid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "id_animalid" INTEGER NOT NUll
	, "registration_number" TEXT NOT NUll
	, "registry_id_contactsid" INTEGER NOT NUll
	, "id_animalregistrationtypeid" INTEGER NOT NUll
	, "id_flockbookid" INTEGER NOT NUll
	, "registration_date" TEXT NOT NUll
	, "registration_description" TEXT NOT NUll
	);
DROP TABLE IF EXISTS "animal_table";
CREATE TABLE "animal_table" ("id_animalid" INTEGER PRIMARY KEY  NOT NULL 
	, "animal_name" TEXT NOT NULL 
	, "id_sexid" INTEGER NOT NULL 
	, "birth_date" TEXT NOT NULL 
	, "birth_time" TEXT NOT NULL 
	, "id_birthtypeid" INTEGER NOT NULL 
	, "birth_weight" REAL NOT NULL 
	, "birth_weight_id_unitsid" INTEGER NOT NULL 
	, "id_birthinghistoryid" INTEGER NOT NULL 
	, "rear_type" INTEGER NOT NULL 
	, "weaned_date" TEXT NOT NULL 
	, "death_date" TEXT NOT NULL 
	, "id_deathreasonid" INTEGER NOT NULL 
	, "sire_id" INTEGER NOT NULL 
	, "dam_id" INTEGER NOT NULL 
	, "inbreeding" REAL NOT NULL 
	, "id_breeder_id_contactsid" INTEGER NOT NULL 
	, "id_managementgroupid" INTEGER NOT NULL 
	, "alert" TEXT NOT NULL 
	);
DROP TABLE IF EXISTS "animal_tissue_sample_taken_table";
CREATE TABLE "animal_tissue_sample_taken_table"
	( "id_animaltissuesampletakenid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "id_animalid" INTEGER NOT NUll
	, "id_tissuesampletypeid" INTEGER NOT NUll
	, "tissue_sample_date" TEXT NOT NUll
	, "tissue_sample_time" TEXT NOT NUll
	, "id_tissuecontainertypeid" INTEGER NOT NUll
	, "tissue_sample_container_id" TEXT NOT NUll
	, "tissue_sample_container_exp_date" TEXT NOT NUll
	);
DROP TABLE IF EXISTS "animal_tissue_test_request_table";
CREATE TABLE "animal_tissue_test_request_table"
	( "id_animaltissuetestrequestid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "id_animaltissuesampletakenid" INTEGER NOT NUll
	, "id_tissuetestid" INTEGER NOT NUll
	, "id_lab_id_contactsid" INTEGER NOT NUll
	, "tissue_sample_lab_accession_id" TEXT NOT NUll
	, "tissue_test_results" TEXT NOT NUll
	, "tissue_test_results_date" TEXT NOT NUll
	, "tissue_test_results_time" TEXT NOT NUll
	, "id_tissue_test_results_id_animalexternalfileid" INTEGER NOT NUll
	);
DROP TABLE IF EXISTS "animals_born_table";
CREATE TABLE "animals_born_table" 
	("id_animalsbornid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "id_birthinghistoryid" INTEGER NOT NUll
	, "id_animalid" INTEGER NOT NULL 
	, "birth_order" INTEGER NOT NULL 
	, "id_fosterdamid" INTEGER NOT NUll
	, "hand_reared" INTEGER NOT NUll
	);
DROP TABLE IF EXISTS "animaltrakker_default_settings_table";
CREATE TABLE "animaltrakker_default_settings_table" 
	("id_animaltrakkerdefaultsettingsid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "owner_id_contactsid" INTEGER NOT NULL
	, "vet_id_contactsid" INTEGER NOT NULL
	, "lab_id_contactsid" INTEGER NOT NULL
	, "id_registry_id_contactsid" INTEGER NOT NULL
	, "id_contactsstateid" INTEGER NOT NULL
	, "id_flockprefixid" INTEGER NOT NULL	
	, "id_speciesid" INTEGER NOT NULL
	, "id_breedid" INTEGER NOT NULL
	, "id_sexid" INTEGER NOT NULL	
	, "early_gestation_length" INTEGER NOT NULL
	, "late_gestation_length" INTEGER NOT NULL
	, "typical_gestation_length" INTEGER NOT NULL
	, "id_idtypeid" INTEGER NOT NULL 
	, "id_eid_tag_male_color_female_color_same" INTEGER NOT NULL
	, "eid_tag_color_male" INTEGER NOT NULL
	, "eid_tag_color_female" INTEGER NOT NULL
	, "eid_tag_location" INTEGER NOT NULL	
	, "id_farm_tag_male_color_female_color_same" INTEGER NOT NULL
	, "farm_tag_based_on_eid_tag" INTEGER NOT NULL
	, "farm_tag_number_digits_from_eid" INTEGER NOT NULL
	, "farm_tag_color_male" INTEGER NOT NULL
	, "farm_tag_color_female" INTEGER NOT NULL
	, "farm_tag_location" INTEGER NOT NULL 
	, "id_fed_tag_male_color_female_color_same" INTEGER NOT NULL
	, "fed_tag_color_male" INTEGER NOT NULL
	, "fed_tag_color_female" INTEGER NOT NULL
	, "fed_tag_location" INTEGER NOT NULL 	
	, "id_nues_tag_male_color_female_color_same" INTEGER NOT NULL
	, "nues_tag_color_male" INTEGER NOT NULL
	, "nues_tag_color_female" INTEGER NOT NULL
	, "nues_tag_location" INTEGER NOT NULL 	 
	, "id_trich_tag_male_color_female_color_same" INTEGER NOT NULL
	, "trich_tag_color_male" INTEGER NOT NULL
	, "trich_tag_color_female" INTEGER NOT NULL
	, "trich_tag_location" INTEGER NOT NULL 
	, "trich_tag_auto_increment" INTEGER NOT NULL
	, "trich_tag_next_tag_number" INTEGER NOT NULL
	, "use_paint_marks" INTEGER NOT NULL
	, "paint_tag_color" INTEGER NOT NULL
	, "paint_tag_location" INTEGER NOT NULL 	
	, "id_idremovereasonid" INTEGER NOT NULL	
	, "tattoo_color" INTEGER NOT NULL
	, "tattoo_location" INTEGER NOT NULL 	 
	, "freeze_brand_location" INTEGER NOT NULL 	 
	, "id_tissuesampletypeid" INTEGER NOT NULL
	, "id_tissuetestid" INTEGER NOT NULL
	, "id_tissuesamplecontainertypeid" INTEGER NOT NULL	
	, "evaluation_update_alert" INTEGER NOT NULL
	, "weight_id_unitsid" INTEGER NOT NULL
	, "birth_type" INTEGER NOT NULL
	, "birth_weight_id_unitsid" INTEGER NOT NULL
	, "rear_type" INTEGER NOT NULL	 
	, "sale_price_id_unitsid" INTEGER NOT NULL
	, "bangs_tag_color_male" INTEGER NOT NULL
	, "bangs_tag_color_female" INTEGER NOT NULL
	, "bangs_tag_location" INTEGER NOT NULL 
	, "id_contactscountyid" INTEGER NOT NULL
	, "breeder_id_contactsid" INTEGER NOT NULL
	, "id_deathreasonid" INTEGER NOT NULL
	, "id_transferreasonid" INTEGER NOT NULL
	, "user_system_serial_number" INTEGER);
DROP TABLE IF EXISTS "birth_type_table";
CREATE TABLE "birth_type_table" 
	( "id_birthtypeid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE 
	, "birth_type" TEXT NOT NULL
	, "birth_type_abbrev" TEXT NOT NULL
	, "birth_type_display_order" INTEGER NOT NULL
	);
DROP TABLE IF EXISTS "birthing_history_table";
CREATE TABLE "birthing_history_table" 
	("id_birthinghistoryid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "birthing_date" TEXT NOT NUll
	, "birthing_time" TEXT NOT NUll
	, "dam_id" INTEGER NOT NUll
	, "sire_id" INTEGER NOT NUll
	, "birthing_notes" TEXT NOT NUll
	, "animals_born" INTEGER NOT NUll
	, "animals_weaned" INTEGER NOT NUll
	, "gestation_length" INTEGER NOT NUll
	, "birthing_id_contactsid" INTEGER NOT NUll
	, "id_malebreedingid" INTEGER NOT NUll
	);
DROP TABLE IF EXISTS "breed_table";
CREATE TABLE "breed_table" 
	("id_breedid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "breed_name" TEXT NOT NULL
	, "breed_abbrev" TEXT NOT NULL
	, "breed_display_order" INTEGER NOT NULL
	, "registry_id_contactsid" INTEGER NOT NULL
	, "id_speciesid" INTEGER NOT NULL
	);
DROP TABLE IF EXISTS "cluster_calculation_type_table";
CREATE TABLE "cluster_calculation_type_table" 
	( "id_clustercalculationtypeid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "cluster_calculation_type" TEXT NOT NULL
	, "cluster_calcultion_type_display_order" INTEGER NOT NULL
	);
DROP TABLE IF EXISTS "cluster_name_table";
CREATE TABLE "cluster_name_table"
	("id_clusternameid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "cluster_name" TEXT NOT NULL
	, "id_clustercalculationtypeid" INTEGER NOT NULL
	, "cluster_calculation_id_contactsid" INTEGER NOT NULL
	, "cluster_name_display_order" INTEGER NOT NULL
	);
DROP TABLE IF EXISTS "coat_color_table";
CREATE TABLE "coat_color_table" 
	("id_coatcolorid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "coat_color" TEXT
	, "coat_color_abbrev" TEXT
	, "id_registry_id_contactsid" INTEGER
	, "coat_color_display_order" INTEGER
	);
DROP TABLE IF EXISTS "codon136_table";
CREATE TABLE "codon136_table" 
	("id_codon136id" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "codon136_alleles" TEXT NOT NULL
	, "codon136_display_order" INTEGER NOT NULL
	);
DROP TABLE IF EXISTS "codon141_table";
CREATE TABLE "codon141_table" 
	("id_codon141id" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "codon141_alleles" TEXT NOT NULL
	, "codon141_display_order" INTEGER NOT NULL
	);
DROP TABLE IF EXISTS "codon154_table";
CREATE TABLE "codon154_table" 
	("id_codon154id" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	,"codon154_alleles" TEXT NOT NULL
	,"codon154_display_order" INTEGER NOT NULL
	);
DROP TABLE IF EXISTS "codon171_table";
CREATE TABLE "codon171_table" 
	("id_codon171id" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "codon171_alleles" TEXT NOT NULL
	, "codon171_display_order" INTEGER NOT NULL
	);
DROP TABLE IF EXISTS "contacts_country_table";
CREATE TABLE "contacts_country_table" 
	("id_contactscountryid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "country_name" TEXT NOT NULL
	, "country_abbrev" TEXT NOT NULL
	, "country_name_display_order" INTEGER NOT NULL 
	);
DROP TABLE IF EXISTS "contacts_county_table";
CREATE TABLE "contacts_county_table" 
	("id_contactscountyid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "county_name" TEXT NOT NULL
	, "county_abbrev" TEXT NOT NULL
	, "id_contactsstateid"  INTEGER NOT NULL
	, "contacts_county_display_order" INTEGER NOT NULL
	);
DROP TABLE IF EXISTS "contacts_laboratory_table";
CREATE TABLE "contacts_laboratory_table" 
	("id_contactslaboratoryid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "id_contactsid" TEXT NOT NUll
	, "laboratory_display_order" INTEGER NOT NUll
	, "lab_license_number" INTEGER NOT NUll
	);
DROP TABLE IF EXISTS "contacts_note_table";
CREATE TABLE "contacts_note_table" 
	("id_contactsnoteid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "id_contactsid" INTEGER NOT NUll
	, "contact_note_date" TEXT NOT NUll
	, "contact_note_time" TEXT NOT NUll
	, "contact_note" TEXT NOT NUll
	);
DROP TABLE IF EXISTS "contacts_premise_table";
CREATE TABLE "contacts_premise_table" 
	("id_contactspremiseid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "id_contactsid" TEXT NOT NUll
	, "id_contactsstateid" TEXT NOT NUll
	, "state_premise_id" INTEGER NOT NUll -- Boolean TRUE or 1 if the premise id is a state assigned id
	, "id_contactscountryid" TEXT NOT NUll
	, "country_premise_id" INTEGER NOT NUll -- Boolean TRUE or 1 if the premise id is a federal assigned id
	, "premise_number" TEXT NOT NUll
	, "premise_latitude" REAL NOT NUll
	, "latitude_units" INTEGER NOT NUll
	, "premise_longitude" REAL NOT NUll
	, "longitude_units" INTEGER NOT NUll
	, "premise_altitude" REAL NOT NUll
	, "altitude_units" INTEGER NOT NUll
	);
DROP TABLE IF EXISTS "contacts_state_table";
CREATE TABLE "contacts_state_table" 
	("id_contactsstateid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "state_name" TEXT NOT NULL
	, "state_abbrev" TEXT NOT NULL
	, "id_contactscountryid" INTEGER NOT NULL
	, "contacts_state_display_order" INTEGER NOT NULL
	);
DROP TABLE IF EXISTS "contacts_table";
CREATE TABLE "contacts_table" 
	("id_contactsid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NUll UNIQUE
	, "contact_last_name" TEXT NOT NUll
	, "contact_first_name" TEXT NOT NUll
	, "contact_middle_name" TEXT NOT NUll
	, "contact_title" INTEGER NOT NUll
	, "contact_company" TEXT NOT NUll
	, "contact_physical_address1" TEXT NOT NUll
	, "contact_physical_address2" TEXT NOT NUll
	, "contact_physical_city" TEXT NOT NUll
	-- state is a pointer into the contacts_state_table 
	-- It's named here because of the different physical and mailing addresses
	, "contact_physical_state" INTEGER NOT NUll 
	, "contact_physical_postcode" TEXT NOT NUll
	-- country is a pointer into the contacts_country_table 
	-- It's named here because of the different physical and mailing addresses
	, "id_contacts_physical_id_countryid" INTEGER NOT NUll
	, "id_contacts_physical_id_countyid" INTEGER NOT NULL 
	, "contact_mailing_address1" TEXT NOT NUll
	, "contact_mailing_address2" TEXT NOT NUll
	, "contact_mailing_city" TEXT NOT NUll
	, "contact_mailing_state" INTEGER NOT NUll
	, "contact_mailing_postcode" TEXT NOT NUll
	, "id_contacts_mailing_id_countryid" INTEGER NOT NUll
	, "id_contacts_mailing_id_countyid" INTEGER NOT NULL
	, "contact_main_phone" TEXT NOT NUll
	, "contact_cell_phone" TEXT NOT NUll
	, "contact_fax" TEXT NOT NUll
	, "contact_email1" TEXT NOT NUll
	, "contact_email2" TEXT NOT NUll
	, "contact_website" TEXT NOT NUll
	);
DROP TABLE IF EXISTS "contacts_title_table";
CREATE TABLE "contacts_title_table" 
	("id_contactstitleid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "contacts_title" TEXT NOT NULL
	, "contacts_title_display_order" INTEGER NOT NULL
	);
DROP TABLE IF EXISTS "contacts_veterinarian_license_table";
CREATE TABLE "contacts_veterinarian_license_table" 
	("id_contactsveterinarianlicenseid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "id_contactsid" TEXT NOT NUll
	, "vet_license_type" INTEGER NOT NULL
	, "vet_license_number" TEXT NOT NUll
	, "vet_license_state_submission_status" TEXT NOT NULL
	, "vet_license_state" INTEGER NOT NULL
	, "vet_license_expiration_date" TEXT NOT NULL
	);
DROP TABLE IF EXISTS "contacts_veterinarian_table";
CREATE TABLE "contacts_veterinarian_table" 
	("id_contactsveterinarianid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "id_contactsid" TEXT NOT NUll
	);
DROP TABLE IF EXISTS "custom_evaluation_number_options_table";
CREATE TABLE [custom_evaluation_number_options_table] 
	("id_customevaluationnumberoptionsid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "id_traitid" INTEGER NOT NULL
	, "custom_eval_number" Integer NOT NULL
	);
DROP TABLE IF EXISTS "custom_evaluation_traits_table";
CREATE TABLE "custom_evaluation_traits_table" 
	("id_custom_evaluationtraitsid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "id_traitid" INTEGER NOT NULL
	, "custom_evaluation_item" TEXT NOT NULL
	, "custom_evaluation_order" INTEGER NOT NULL
	);
DROP TABLE IF EXISTS "death_reason_table";
CREATE TABLE "death_reason_table" 
	("id_deathreasonid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "death_reason" TEXT NOT NULL
	, "id_registry_id_contactsid" INTEGER NOT NULL
	, "death_reason_display_order" INTEGER NOT NULL
	);
DROP TABLE IF EXISTS "drug_location_table";
CREATE TABLE "drug_location_table" 
	("id_druglocationid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "drug_location_name" TEXT NOT NULL
	, "drug_location_abbrev" TEXT NOT NULL
	, "drug_location_display_order" INTEGER NOT NULL
	);
DROP TABLE IF EXISTS "drug_table";
CREATE TABLE "drug_table" 
	("id_drugid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NUll UNIQUE
	, "id_drugtypeid" INTEGER NOT NUll
	, "official_drug_name" TEXT NOT NUll
	, "generic_drug_name" TEXT NOT NUll
	, "drug_lot" TEXT NOT NUll
	, "drug_expire_date" TEXT NOT NUll
	, "drug_purchase_date" TEXT NOT NUll
	, "drug_amount_purchased" TEXT NOT NUll
	, "drug_cost" REAL NOT NUll
	, "id_drug_cost_id_unitsid" INTEGER NOT NUll
	, "drug_dispose_date" TEXT NOT NUll
	, "drug_gone" INTEGER NOT NUll
	, "drug_removable" INTEGER NOT NUll
	, "drug_meat_withdrawal" INTEGER NOT NUll
	, "id_meat_withdrawal_id_unitsid" INTEGER NOT NUll
	, "user_meat_withdrawal" INTEGER NOT NUll
	, "drug_milk_withdrawal" INTEGER NOT NUll
	, "id_milk_withdrawal_id_unitsid" INTEGER NOT NUll
	, "user_milk_withdrawal" INTEGER NOT NUll
	, "official_drug_dosage" TEXT NOT NUll
	, "off_label" INTEGER NOT NUll
	, "off_label_vet_id_contactsid" INTEGER NOT NUll
	, "user_drug_dosage" TEXT NOT NUll
	, "user_task_name" TEXT NOT NUll
	);
DROP TABLE IF EXISTS "drug_type_table";
CREATE TABLE "drug_type_table" 
	("id_drugtypeid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "drug_type" TEXT NOT NULL
	, "drug_type_display_order" INTEGER NOT NULL
	);
DROP TABLE IF EXISTS "ebv_calculation_method_table";
CREATE TABLE "ebv_calculation_method_table"
	("id_ebvcalculationmethodid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "ebv_calculation_method" TEXT NOT NULL
	, "ebv_calculation_method_display_order" INTEGER NOT NULL
	);
DROP TABLE IF EXISTS "embryo_freezing_method_table";
CREATE TABLE "embryo_freezing_method_table" 
	("id_embryofreezingmethodid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "embryo_freezing_method_name" TEXT NOT NULL UNIQUE
	, "embryo_freezing_method_display_order" INTEGER NOT NULL
	);
DROP TABLE IF EXISTS "embryo_grade_table";
CREATE TABLE "embryo_grade_table" 
	("id_embryogradeid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "embryo_grade_name" TEXT NOT NULL UNIQUE 
	, "embryo_grade_display_order" INTEGER NOT NULL
	);
DROP TABLE IF EXISTS "embryo_stage_table";
CREATE TABLE "embryo_stage_table" 
	("id_embryostageid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE 
	, "embryo_stage_name" TEXT NOT NULL UNIQUE
	, "embryo_stage_display_order" INTEGER NOT NULL
	);
DROP TABLE IF EXISTS "evaluation_trait_table";
CREATE TABLE "evaluation_trait_table" 
	("id_evaluationtraitid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "trait_name" TEXT NOT NULL
	, "id_evaluationtraittypeid" INTEGER NOT NULL
	, "evaluation_trait_display_order" INTEGER NOT NULL
	);
DROP TABLE IF EXISTS "evaluation_trait_type_table";
CREATE TABLE "evaluation_trait_type_table" 
	("id_evaluationtraittypeid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "trait_type" TEXT NOT NULL
	, "trait_type_display_order" INTEGER NOT NULL
	);
DROP TABLE IF EXISTS "external_file_root_folder";
CREATE TABLE "external_file_root_folder"
	( "id_externalfilerootfolderid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "absolute_path_root" TEXT NOT NULL
	);
DROP TABLE IF EXISTS "external_file_type_table";
CREATE TABLE "external_file_type_table" 
	("id_externalfiletypeid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "external_file_type" TEXT NOT NULL
	, "external_file_type_suffix" TEXT NOT NULL
	, "external_file_type_display_order" INTEGER NOT NULL
	);
DROP TABLE IF EXISTS "farm_location_table";
CREATE TABLE "farm_location_table" 
	("id_farmlocationid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "farm_location_name" TEXT NOT NULL
	, "farm_location_abbreviation" TEXT NOT NULL
	, "id_contactsid" INTEGER NOT NULL
	, "farm_location_display_order" INTEGER NOT NULL
	);
DROP TABLE IF EXISTS "feed_external_file_table";
CREATE TABLE "feed_external_file_table" 
	("id_feedexternalfileid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE 
	, "id_feedingredientid" INTEGER NOT NULL
	, "feed_external_file_path" TEXT NOT NULL
	, "feed_external_file_date" TEXT NOT NULL
	, "feed_external_file_time" TEXT NOT NULL
	, "id_externalfiletypeid" INTEGER NOT NULL
	);
DROP TABLE IF EXISTS "feed_ingredient_table";
CREATE TABLE "feed_ingredient_table" 
	("id_feedingredientid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE 
	,"feed_ingredient_name" TEXT NOT NULL 
	,"feed_ingredient_contactsid" INTEGER NOT NULL
	,"feed_ingredient_cost" REAL NOT NULL
	,"feed_ingredient_cost_id_unitsid" INTEGER NOT NULL
	,"feed_ingredient_amount_purchased" INTEGER NOT NULL
	,"feed_ingredient_amount_id_unitsid" INTEGER NOT NULL
	,"feed_purchase_date" TEXT NOT NULL
	,"feed_remove_date" TEXT NOT NULL
	,"feed_gone" INTEGER NOT NULL
	);
DROP TABLE IF EXISTS "female_breeding_table";
CREATE TABLE "female_breeding_table" 
	("id_femalebreedingid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE 
	, "id_animalid" INTEGER NOT NUll
	, "id_malebreedingid" INTEGER NOT NUll
	);
DROP TABLE IF EXISTS "flock_book_table";
CREATE TABLE "flock_book_table" 
	("id_flockbookid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "id_registry_id_contactsid" INTEGER NOT NUll
	, "flock_book_volume_name" TEXT NOT NUll
	, "flock_book_publication_date" TEXT NOT NUll
	, "flock_book_volume_display_order" INTEGER NOT NUll
	);
DROP TABLE IF EXISTS "flock_prefix_table";
CREATE TABLE "flock_prefix_table" 
	("id_flockprefixid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "flock_prefix" TEXT NOT NULL 
	, "id_contactsid" INTEGER NOT NUll
	);
DROP TABLE IF EXISTS "genetic_characteristic_calculation_method_table";
CREATE TABLE "genetic_characteristic_calculation_method_table"
	("id_geneticcharacteristiccalculationmethodid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "genetic_characteristic_calculation_method" TEXT NOT NULL
	, "genetic_characteristic_calculation_method_display_order" INTEGER NOT NULL
	);
DROP TABLE IF EXISTS "genetic_characteristic_table";
CREATE TABLE "genetic_characteristic_table"
	("id_geneticcharacteristicid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "genetic_characteristic_table_name" TEXT NOT NULL
	, "genetic_characteristic_table_display_order" INTEGER NOT NULL
	);
DROP TABLE IF EXISTS "horn_type_table";
CREATE TABLE "horn_type_table" 
	("id_horntypeid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE 
	, "id_contactsid" INTEGER NOT NULL
	, "horn_type" TEXT NOT NULL
	, "horn_type_abbrev" TEXT NOT NULL
	, "horn_type_display_order" INTEGER NOT NULL
	);
DROP TABLE IF EXISTS "id_location_table";
CREATE TABLE "id_location_table" 
	("id_idlocationid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "id_location_name" TEXT NOT NULL DEFAULT ('Right Ear')
	, "id_location_abbrev" TEXT (2) NOT NULL DEFAULT ('RE')
	, "id_location_display_order" INTEGER NOT NULL
	);
DROP TABLE IF EXISTS "id_remove_reason_table";
CREATE TABLE "id_remove_reason_table" 
	("id_idremovereasonid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "id_remove_reason" TEXT NOT NULL
	, "id_remove_reason_display_order" INTEGER NOT NULL
	, "id_contactsid" INTEGER NOT NULL
	);
DROP TABLE IF EXISTS "id_type_table";
CREATE TABLE "id_type_table" 
	("id_idtypeid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "id_type_name" TEXT NOT NULL
	, "id_type_abbrev" TEXT NOT NULL
	, "id_type_display_order" INTEGER NOT NULL
	);
DROP TABLE IF EXISTS "lab_test_external_submission_form_table";
CREATE TABLE "lab_test_external_submission_form_table" 
	("id_labtestexternalsubmissionformid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "id_externalfiletypeid" TEXT NOT NULL
	, "id_tissuetestid" TEXT NOT NULL
	, "id_contactsid" TEXT NOT NULL
	, "lab_submission_form_filename" TEXT NOT NULL
	);
DROP TABLE IF EXISTS "last_evaluation_table";
CREATE TABLE "last_evaluation_table" 
	("id_lastevaluationid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE 
	, "id_traitid" INTEGER NOT NULL
	, "id_unitsid" INTEGER NOT NULL
	);
DROP TABLE IF EXISTS "male_breeding_table";
CREATE TABLE "male_breeding_table" 
	("id_malebreedingid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "id_animalid" INTEGER NOT NUll
	, "date_male_in" TEXT NOT NUll
	, "time_male_in" TEXT NOT NUll
	, "date_male_out" TEXT NOT NUll
	, "time_male_out" TEXT NOT NUll
	, "id_servicetypeid" INTEGER NOT NUll
	, "id_storedsemenid" INTEGER NOT NUll
	);
DROP TABLE IF EXISTS "management_group_table";
CREATE TABLE "management_group_table" 
	("id_managementgroupid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE 
	, "management_group" TEXT NOT NULL
	, "management_group_display_order" INTEGER NOT NULL
	, "id_contactsid" INTEGER NOT NULL
	);
DROP TABLE IF EXISTS "owner_note_table";
CREATE TABLE "owner_note_table" 
	("id_ownernoteid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE 
	, "id_contactsid" INTEGER NOT NUll
	, "owner_note_date" TEXT NOT NUll
	, "owner_note_text" TEXT NOT NUll
	, "id_registry_id_contactsid" INTEGER NOT NUll
	);
DROP TABLE IF EXISTS "owner_registration_table";
CREATE TABLE "owner_registration_table" 
	("id_ownerregistrationid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "id_contactsid" INTEGER NOT NULL 
	, "membership_number" TEXT NOT NULL
	, "id_registry_id_contactsid" INTEGER NOT NULL 
	, "date_joined" TEXT NOT NUll
	, "dues_paid_until" TEXT NOT NUll
	, "date_resigned" TEXT NOT NUll
	, "online_password" TEXT NOT NUll
	, "id_membershipregionid" INTEGER NOT NUll
	, "id_flockprefixid" INTEGER NOT NUll
	, "id_registrymembershipstatusid" INTEGER NOT NUll
	, "id_registrymembershiptypeid" INTEGER NOT NUll
	, "board_member" INTEGER NOT NUll
	, "last_census" TEXT NOT NUll
	);
DROP TABLE IF EXISTS "predefined_notes_table";
CREATE TABLE "predefined_notes_table" 
	("id_predefinednotesid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE 
	, "predefined_note_text" TEXT NOT NULL
	, "id_contactsid" INTEGER NOT NULL
	, "predefined_note_display_order" INTEGER NOT NULL
	);
DROP TABLE IF EXISTS "registration_type_table";
CREATE TABLE "registration_type_table" 
	("id_registrationtypeid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "id_contactsid" INTEGER NOT NUll
	, "registration_type" TEXT NOT NUll
	, "registration_type_abbrev" TEXT NOT NUll
	, "registration_type_display_order" INTEGER NOT NUll
	);
DROP TABLE IF EXISTS "registry_info_table";
CREATE TABLE "registry_info_table" 
	("id_registryinfoid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "id_contactsid" INTEGER NOT NUll
	, "registry_founded_date" TEXT NOT NUll
	, "registry_closed_date" TEXT NOT NUll
	, "registry_abbrev" TEXT NOT NUll
	, "id_speciesid" INTEGER NOT NUll
	);
DROP TABLE IF EXISTS "registry_membership_region_table";
CREATE TABLE "registry_membership_region_table" 
	("id_registrymembershipregionid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "id_contactsid" INTEGER NOT NUll
	, "membership_region" TEXT NOT NUll
	, "membership_region_number" INTEGER NOT NUll
	, "membership_region_display_order" INTEGER NOT NUll
	);
DROP TABLE IF EXISTS "registry_membership_status_table";
CREATE TABLE "registry_membership_status_table" 
	("id_registrymembershipstatusid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "id_contactsid" INTEGER NOT NUll
	, "membership_status" TEXT NOT NUll
	, "membership_status_abbrev" TEXT NOT NUll
	, "membership_status_display_order" INTEGER NOT NUll
	);
DROP TABLE IF EXISTS "registry_membership_type_table";
CREATE TABLE "registry_membership_type_table"
	("id_registrymembershiptypeid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "id_contactsid" INTEGER NOT NUll
	, "membership_type" TEXT NOT NUll
	, "membership_type_abbrev" TEXT NOT NUll
	, "membership_type_display_order" INTEGER NOT NUll
	);
DROP TABLE IF EXISTS "scrapie_flock_table";
CREATE TABLE "scrapie_flock_table" 
	("id_scrapieflockid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "scrapie_flockid" TEXT NOT NULL
	, "id_contactsid" INTEGER NOT NULL
	, "scrapie_flock_display_order" INTEGER NOT NULL
	);
DROP TABLE IF EXISTS "semen_extender_table";
CREATE TABLE "semen_extender_table" (
	"id_semenextenderid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "semen_extender_name" TEXT NOT NULL
	, "semen_extender_display_order" INTEGER NOT NULL
	);
DROP TABLE IF EXISTS "service_type_table";
CREATE TABLE "service_type_table" 
	("id_servicetypeid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "service_type" TEXT NOT NULL
	, "service_abbrev" TEXT NOT NULL
	, "service_type_display_order" INTEGER NOT NULL
	);
DROP TABLE IF EXISTS "sex_table";
CREATE TABLE "sex_table" 
	("id_sexid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "sex_name" TEXT NOT NULL 
	, "sex_abbrev" TEXT NOT NULL
	, "sex_standard" TEXT NOT NULL
	, "sex_abbrev_standard" TEXT NOT NULL
	, "sex_display_order" INTEGER NOT NULL
	, "id_speciesid" INTEGER NOT NULL
	);
DROP TABLE IF EXISTS "sheep_ebv_date_ranges_table";
CREATE TABLE "sheep_ebv_date_ranges_table" 
	("id_sheepebvdaterangesid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE 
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
	);
DROP TABLE IF EXISTS "sheep_ebv_nsip_cross_reference_table";
CREATE TABLE "sheep_ebv_nsip_cross_reference_table" 
	("id_sheepebvnsipcrossreferenceid" INTEGER PRIMARY KEY NOT NULL
	, "animaltrakker_table_name" TEXT NOT NULL
	, "animaltrakker_field_name" TEXT NOT NULL
	, "lambplan_field_name" TEXT NOT NULL
	);
DROP TABLE IF EXISTS "sheep_ebv_table";
CREATE TABLE "sheep_ebv_table" 
	("id_sheepebvid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "sheep_id" INTEGER NOT NULL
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
	);
DROP TABLE IF EXISTS "sheep_fleece_weight_adjustment_table";
CREATE TABLE "sheep_fleece_weight_adjustment_table" 
	("id_sheepfleeceweightadjustmentid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "adjustment_name" TEXT NOT NULL
	, "ewe_age_2yr" REAL NOT NULL
	, "ewe_age_3yr" REAL NOT NULL
	, "ewe_age_4_5yr" REAL NOT NULL
	, "ewe_age_6_7yr" REAL NOT NULL
	, "ewe_age_8yr_up" REAL NOT NULL
	, "source_reference" TEXT NOT NULL
	);
DROP TABLE IF EXISTS "sheep_lambs_born_adjustment_table";
CREATE TABLE "sheep_lambs_born_adjustment_table" 
	("id_sheeplambsbornadjustmentid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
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
	);
DROP TABLE IF EXISTS "sheep_weaning_adjustment_table";
CREATE TABLE "sheep_weaning_adjustment_table" 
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
	);
DROP TABLE IF EXISTS "species_table";
CREATE TABLE "species_table" 
	("id_speciesid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "species_common_name" TEXT NOT NULL
	, "species_generic_name" TEXT NOT NULL
	, "species_scientific_family" TEXT NOT NULL
	, "species_scientific_sub_family" TEXT NOT NULL
	, "species_scientific_name" TEXT NOT NULL
	);
DROP TABLE IF EXISTS "stored_embryo_table";
CREATE TABLE "stored_embryo_table" 
	("id_storedembryoid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE 
	, "sire_id" INTEGER NOT NUll
	, "dam_id" INTEGER NOT NUll
	, "number_embryos_total" INTEGER NOT NUll
	, "goblet_identifier" TEXT NOT NUll
	, "date_collected" TEXT NOT NUll
	, "time_collected" TEXT NOT NUll
	, "date_female_estrus" TEXT NOT NUll
	, "id_embryofreezingmethodid" INTEGER NOT NUll
	, "id_embryogradeid" INTEGER NOT NUll
	, "id_embryostageid" INTEGER NOT NUll
	, "id_locationcollectedid" INTEGER NOT NUll
	, "id_vetcollectedid" INTEGER NOT NUll
	, "number_embryos_per_straw" INTEGER NOT NUll
	, "id_femalebreedingid" INTEGER NOT NUll
	, "id_animalbreedid" INTEGER NOT NUll
	);
DROP TABLE IF EXISTS "stored_semen_table";
CREATE TABLE "stored_semen_table" 
	("id_storedsemenid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NUll UNIQUE
	, "id_animalid" INTEGER NOT NUll
	, "number_straws" INTEGER NOT NUll
	, "straws_per_insemination" TEXT NOT NUll 
	, "id_semenextenderid" INTEGER NOT NUll
	, "post_thaw_motility" REA NOT NUll
	, "post_thaw_progressive_motility" REAL NOT NUll
	, "motile_sperm_per_insemination" INTEGER NOT NUll
	, "goblet_identifier" TEXT NOT NUll
	, "date_collected" TEXT NOT NUll
	, "time_collected" TEXT NOT NUll
	, "owner_id_contactsid" INTEGER NOT NUll
	, "location_id_contactsid" INTEGER NOT NUll
	, "id_animalbreedid" INTEGER NOT NUll
	);
DROP TABLE IF EXISTS "tag_color_table";
CREATE TABLE "tag_color_table" 
	( "id_tagcolorid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "tag_color_name" TEXT NOT NULL
	, "tag_color_abbrev" TEXT NOT NULL
	, "tag_color_display_order" INTEGER NOT NULL
	);
DROP TABLE IF EXISTS "temp_registration_cross_ref_table";
CREATE TABLE "temp_registration_cross_ref_table" 
	("id_tempcrossrefid" INTEGER PRIMARY KEY  NOT NULL 
	, "id_animalid" INTEGER NOT NULL
	, "animal_reg_num" TEXT NOT NULL
	, "sire_reg_num" TEXT NOT NULL
	, "dam_reg_num" TEXT NOT NULL
	);
DROP TABLE IF EXISTS "tissue_sample_container_type_table";
CREATE TABLE "tissue_sample_container_type_table"
	( "id_tissuesamplecontainertypeid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "tissue_sample_container_name" TEXT NOT NULL
	, "tissue_sample_container_abbrev" TEXT NOT NULL
	, "tissue_sample_container_display_order" INTEGER NOT NULL
	);
DROP TABLE IF EXISTS "tissue_sample_type_table";
CREATE TABLE "tissue_sample_type_table"
	( "id_tissuesampletypeid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "tissue_sample_type_name" TEXT NOT NULL
	, "tissue_sample_type_abbrev" TEXT NOT NULL
	, "tissue_sample_type_display_order" INTEGER NOT NULL
	);
DROP TABLE IF EXISTS "tissue_test_table";
CREATE TABLE tissue_test_table
	( "id_tissuetestid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "tissue_test_name" TEXT NOT NULL
	, "tissue_test_abbrev" TEXT NOT NULL
	, "tissue_test_display_order" INTEGER NOT NULL
	);
DROP TABLE IF EXISTS "transfer_reason_table";
CREATE TABLE "transfer_reason_table" 
	("id_transferreasonid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "transfer_reason" TEXT NOT NULL
	, "id_contactsid" INTEGER NOT NULL
	, "transfer_reason_display_order" INTEGER NOT NULL 
	);
DROP TABLE IF EXISTS "units_table";
CREATE TABLE "units_table" 
	("id_unitsid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "units_name" TEXT NOT NULL
	, "units_abbrev" TEXT NOT NULL
	, "id_unitstypeid" INTEGER NOT NULL
	, "units_display_order" INTEGER NOT NULL
	);
DROP TABLE IF EXISTS "units_type_table";
CREATE TABLE "units_type_table" 
	("id_unitstypeid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "unit_type_name" TEXT NOT NULL
	, "units_type_display_order" INTEGER NOT NULL
	);
DROP TABLE IF EXISTS "veterinarian_license_type_table";
CREATE TABLE "veterinarian_license_type_table" 
	("id_veterinarianlicensetypeid" INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL UNIQUE
	, "vet_license_type" TEXT NOT NUll
	);
COMMIT;
