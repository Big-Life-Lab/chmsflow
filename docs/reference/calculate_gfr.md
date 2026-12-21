# Estimated glomerular filtration rate (GFR)

This function calculates the estimated glomerular filtration rate (GFR)
according to Finlay's formula, where serum creatine is in mg/dL. The
calculation takes into account the respondent's ethnicity, sex, and age.

## Usage

``` r
calculate_gfr(lab_bcre, pgdcgt, clc_sex, clc_age)
```

## Arguments

- lab_bcre:

  [numeric](https://rdrr.io/r/base/numeric.html) Blood creatine
  (umol/L). It should be a numeric between 14 and 785.

- pgdcgt:

  [integer](https://rdrr.io/r/base/integer.html) Ethnicity (13
  categories). It should be an integer between 1 and 13.

- clc_sex:

  [integer](https://rdrr.io/r/base/integer.html) Sex (Male = 1, Female =
  2). It should be an integer of either 1 or 2.

- clc_age:

  [numeric](https://rdrr.io/r/base/numeric.html) Age (years). It should
  be a numeric between 3 and 79.

## Value

[numeric](https://rdrr.io/r/base/numeric.html) The calculated GFR. If
inputs are invalid or out of bounds, the function returns a tagged NA.

## Details

This function implements the Modification of Diet in Renal Disease
(MDRD) equation to estimate glomerular filtration rate, a key indicator
of kidney function.

         **Clinical Significance:**
         GFR estimates are essential for:
         - Chronic kidney disease (CKD) classification
         - Medication dosing adjustments
         - Cardiovascular risk assessment

         **Formula Application:**
         Base: GFR = 175 x (creatinine^-1.154) x (age^-0.203)
         Adjustments:
         - Female: x 0.742
         - Black ethnicity: x 1.210

         **Unit Conversion:**
         Serum creatinine converted from umol/L to mg/dL (/ 88.4)

         **Missing Data Codes:**
         - `lab_bcre`: `9996` (Not applicable), `9997-9999` (Missing)
         - `pgdcgt`: `96` (Not applicable), `97-99` (Missing)
         - `clc_sex`: `6` (Not applicable), `7-9` (Missing)
         - `clc_age`: `96` (Not applicable), `97-99` (Missing)

## See also

[`categorize_ckd()`](https://big-life-lab.github.io/chmsflow/reference/categorize_ckd.md)
for CKD classification based on GFR values

## Examples

``` r
# Scalar usage: Single respondent
# Example 1: Calculate gfr for a 45-year-old white female with serum creatine of 80 umol/L.
calculate_gfr(lab_bcre = 80, pgdcgt = 1, clc_sex = 2, clc_age = 45)
#> [1] 67.27905
# Output: 67.27905

# Example 2: Respondent has non-response values for all inputs.
result <- calculate_gfr(lab_bcre = 9998, pgdcgt = 98, clc_sex = 8, clc_age = 98)
result # Shows: NA
#> [1] NA
haven::is_tagged_na(result, "b") # Shows: TRUE (confirms it's tagged NA(b))
#> [1] TRUE
format(result, tag = TRUE) # Shows: "NA(b)" (displays the tag)
#> [1] "NA"

# Multiple respondents
calculate_gfr(
  lab_bcre = c(80, 70, 90), pgdcgt = c(1, 2, 1),
  clc_sex = c(2, 2, 1), clc_age = c(45, 35, 50)
)
#> [1] 67.27905 99.94114 77.47422
# Returns: c(67.27905, 99.94114, 70.38001)

# Database usage: Applied to survey datasets
library(dplyr)
cycle4 |>
  mutate(gfr = calculate_gfr(lab_bcre, pgdcgt, clc_sex, clc_age)) |>
  head()
#>   alc_11 alc_17 alc_18 alcdwky ammdmva1 ammdmva2 ammdmva3 ammdmva4 ammdmva5
#> 1      1      2      1      78       84      278      103      298      201
#> 2      1      1      2      23      364      269      308       38       15
#> 3      1      1      2       6      193      365      318      236      196
#> 4      2      1      1      78      106      133      198      164      177
#> 5      1      1      2      22       76      346      209      106      176
#> 6      2      2      2      25      197      128      348       32       11
#>   ammdmva6 ammdmva7 bir_14 bpmdpbpd bpmdpbps ccc_32 ccc_51 ccc_61 ccc_63 ccc_81
#> 1      203      370   5213      142      207      2      2      1      2      1
#> 2      210      157   4275      137      101      2      1      1      2      1
#> 3      218      188   2409       58       92      2      1      2      1      2
#> 4      183      310   1746      131      196      2      2      1      1      1
#> 5      351      188   3480      100      152      2      1      2      2      2
#> 6      154       56   1616       98       79      2      2      2      1      1
#>   clc_age clc_sex clinicid dhh_ms dhhdhsz edudr04 fmh_11 fmh_12 fmh_13 fmh_14
#> 1      73       2        1      6       5       2      2     62      1     51
#> 2      33       2        2      6       7       3      1     74      2     72
#> 3      22       2        3      3      10       1      2      7      2     42
#> 4      47       2        4      6      11       3      2     65      2     76
#> 5      74       2        5      3       9       3      2     76      2     62
#> 6      22       2        6      4       7       3      2     43      1     36
#>   fmh_15 gen_15 gen_18 gen_20 gendhdi gendmhi gfvd17ay gfvd17by gfvd17cy
#> 1      1      5      4      2       2       4     1657      544      658
#> 2      1      2      2      2       0       2     2673      543      844
#> 3      1      5      2      2       0       1     1153      248       32
#> 4      1      1      1      2       2       3     1434      299      805
#> 5      1      3      2      1       2       4     1278      189     1599
#> 6      1      4      1      2       1       0     1853       39     1188
#>   gfvd17dy gfvd18y gfvd19y gfvd20y gfvd22y gfvd23y hwm_11cm hwm_13kg hwm_14cx
#> 1      178     527     416     167     719     430      133       25       88
#> 2      407    2819     270     570      34     261      106      113      128
#> 3      855     166     996      29    2162     281      177      114       43
#> 4      327    3169     778     143     882    2404      120      160      133
#> 5      827     957     280      63     788     874      174      109       48
#> 6      379    2907     645     686    1573     350       90       71      123
#>   hwmdbmi imm_03 lab_alkp lab_alt lab_bcre    lab_bpb   lab_ca lab_chol lab_ggt
#> 1      37      1      104      90      263 0.61386603 2.535263       12     564
#> 2      19      1       99     229       46 0.07984738 2.590313        7     345
#> 3      13      2      107     250       60 0.93098104 2.412856       10     425
#> 4      20      2      112     358      335 0.25066651 2.717288        7     399
#> 5      11      1      120     191       51 1.02948880 2.769821       13     190
#> 6      46      2      126     329      335 0.61992978 2.373934       10     484
#>   lab_hba1   lab_hdl  lab_vids lafcoc11 lafdwsl lfh_16 mdcd04y paadtot pgdcgt
#> 1     0.05 1.8021970  17.82886     2095       2     98    1331     158      6
#> 2     0.06 1.0455869 104.30167     5300       3    100    2041     178      5
#> 3     0.06 2.1772798  46.85069     2371       4     33    2886     372     13
#> 4     0.04 2.3891745 103.97487      682       5     90    1054      55     11
#> 5     0.06 0.7502541 145.47574     7259       3      3     892     425     11
#> 6     0.06 2.8589332 223.05394     1813       4     93     542     146      3
#>   phc_11 slp_11 slp_12 smk_11 smk_21 smk_31 smk_41 smk_42 smk_52 smk_53 smk_54
#> 1      2      4      1      1     27      4     24     15     41     14     21
#> 2      1      4      2      2     25     27     19      5     58     16     51
#> 3      2      6      2      1      5     36      5      9     46     14     16
#> 4      2      6      2      2     26     12     15     15     39     63     19
#> 5      1     16      3      2      8      9     19      7     44     31     14
#> 6      2      5      3      1     31     16     22      9     23     17     38
#>   smkdsty  thi_01 thifimp4 wgt_full wsdd34y wsdd35y       gfr
#> 1       6 3880516        1       28     808    1476  15.44416
#> 2       6 3541903        3       16    1024      82 135.69599
#> 3       5 3058812        2       22    1343    2495 108.43002
#> 4       2 3767858        1       21     504     318  12.77351
#> 5       2  556059        4       29     673     290 102.24871
#> 6       4   20785        1       32     753    1057  14.90165
```
