library test10141 version '1.0.0'
using FHIR version '4.0.1'
include FHIRHelpers version '4.0.1' called FHIRHelpers
//codesystem "LOINC": 'http://loinc.org'
//codesystem "ICD-10-CM": 'http://hl7.org/fhir/sid/icd-10-cm'
//code system "SNOMED":http://snomed.info/sct

//code "HgA1C":'4548-4' from "LOINC" display 'HgA1C'
//code "IFG":'R73.01' from "ICD-10-CM" display 'IFG'

context Patient

define "femaleandAge45up":
  AgeInYearsAt(Now()) > 45
  and Patient.gender = 'female'

define HelloWorld:
  'Your CQL extension works if you see this text in the output HelloWorld.TXT file'