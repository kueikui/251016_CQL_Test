library test10142 version '1.0.0' //名稱 版本
using FHIR version '4.0.1' //使用R4
include FHIRHelpers version '4.0.1' //引入資料庫 FHIRHelpers(提供額外的日期/時間、數值運算函數)

//代碼系統(Vocabulary>codesystem)
codesystem "LOINC": 'http://loinc.org'
codesystem "ICD-10-CM": 'http://hl7.org/fhir/sid/icd-10-cm'
codesystem "SNOMED": 'http://snomed.info/sct'

//宣告特定檢驗代碼
code "HgA1C": '4548-4' from "LOINC" display 'HgA1C'
code "IFG-ICD10": 'R73.01' from "ICD-10-CM" display 'IFG-ICD10'
code "IFG-SNOMED": '44054006' from "SNOMED" display 'IFG-SNOMED'
code "BMI": '39156-5' from "LOINC" display 'BMI'

//將不同系統的 IFG 代碼整合成一個概念集合
concept "IFG":{"IFG-ICD10", "IFG-SNOMED"}

// 指定CQL的context為Patient，之後所有define都是以Patient為主體
context Patient

define femaleandAge45up:
  AgeInYearsAt(Now()) > 45
  and Patient.gender = 'female'

define BMIup25:
  [Observation: code = "BMI"] O
    where FHIRHelpers.ToQuantity(O.value).value >= 25
//value是多型態(Observation.value[x])，CQL 本身是靜態語言，要用 FHIRHelpers幫忙

define HgA1CTestInLast6Months:
  [Observation: code = "HgA1C"] O
  where months between O.effective and Now() <= 6

define IFGTestinLast1Year:
  [Condition: code = "IFG"] C
  where months between C.onset and Now() <= 12

define NumberofHgA1CTest:
  Count(HgA1CTestInLast6Months)

define NumberofIFGTest:
  Count(IFGTestinLast1Year)

//排除條件
define PatientExclusion:
  (NumberofHgA1CTest + NumberofIFGTest)>0

//納入條件
define PatientInclusion:
  exists BMIup25 and femaleandAge45up


//輸出摘要文字
define Summary:
  'Patient has ' +ToString(NumberofHgA1CTest)+' HgA1C tests in last 6 months and ' + ToString(NumberofIFGTest)+' IFG tests in last 1 year.'