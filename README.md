



## Version 4 (2024-04-27)

### Features
- Added GeneCheck and Flock 54 as labs in the Contacts for sheep genetic testing.
- Added predefined contacts for current Vets and AnimalTrakker support
- Added Optimal Ag Ram Breeding Soundness Exam as an option for the main display.
- Added Optimal Ag evaluation trait Scrotal Palpation as scored 1-5 trait for future ram semen testing use. 
- Added Custom Evaluation of Simple Sort to collect Keep vs Ship data quickly.
- Added Subcutaneous Neck as an option for drug locations for when which side the vaccine is given on is not tracked. 
- Updated standard name for the Western Slope Lab to include CSU in the name
- Added Predefined notes for OptimalAg evaluations
- Added predefined coat colors of Red and Black with a contact of Unknown
- Added lab_test_external_submission_form_table to link each lab with their custom form for each type of test. Added a dummy record into this table for testing purposes. 
- Added Black Face Cross as a sheep breed
### Bug Fixes
- Remove AUTOINCREMENT from primary keys in most tables
- Remove UNIQUE from primary key, redundant
- Added some foreign key definitions
### Breaking Changes
- Changed primary key for the animal_drug_table to comply with our naming conventions.


## Version 3 (2022-09-04)
### Features
### Bug Fixes
- Changed the abbreviation for Beefalo to be "BE" from "be"
- Correct Florida Cracker Sheep to be display order 59 and Coopworth Sheep to be display order 60 to solve crash on breed display.

## Version 2 (2022-05-22)
### Features
- Added many of the cattle, sheep, goat, pig, donkey and horse breeds that are currently in MIMS to the breeds table.
- Added the cattle, sheep, goat, pig, donkey and horse breeds that are on the Livestock Conservancy Conservation Priority List to the breeds table.
- Adjusted the abbreviations of breeds to match MIMS
- Added Bangs tag as a possible id type
### Bug Fixes
### Breaking Changes
- Added a county table and pre-filled with all the Colorado counties
- Changed contacts table structure to include both mailing and physical county in addresses.
- Changed animal_id_info table structure to include time tag on and time tag off data.

## Version 1 (2022-01-25)
### Features
### Bug Fixes
- Pre-Loaded reference tables with some of the data that is standard like states, tag colors, some breeds, etc.
- Reference tables created with clean create statements
### Breaking Changes

## Version 0 (2021-08-16)
### Features
- Initial conversion of LambTracker tables into new schema with consistent table and field names.
### Bug Fixes
### Breaking Changes
- Cannot be used with any LambTracker code. Requires AnimalTrakker® software of one form or another. 