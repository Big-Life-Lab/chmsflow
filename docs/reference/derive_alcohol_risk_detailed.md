# Low risk drinking score - former/never categories

Computes a categorical alcohol consumption score based on Canada's
Low-Risk Alcohol Drinking Guidelines (Step 1), while distinguishing
between never, former, light, moderate, and heavy drinkers. The function
uses information about weekly consumption, past-year use, lifetime
drinking, and history of heavy drinking.

## Usage

``` r
derive_alcohol_risk_detailed(clc_sex, alc_11, alcdwky, alc_17, alc_18)
```

## Arguments

- clc_sex:

  [integer](https://rdrr.io/r/base/integer.html) Respondent's sex (1 =
  male, 2 = female).

- alc_11:

  [integer](https://rdrr.io/r/base/integer.html) Whether the respondent
  drank alcohol in the past year (1 = Yes, 2 = No).

- alcdwky:

  [integer](https://rdrr.io/r/base/integer.html) Number of standard
  drinks consumed in a typical week (0-84).

- alc_17:

  [integer](https://rdrr.io/r/base/integer.html) Whether the respondent
  ever drank alcohol in their lifetime (1 = Yes, 2 = No).

- alc_18:

  [integer](https://rdrr.io/r/base/integer.html) Whether the respondent
  regularly drank more than 12 drinks per week (1 = Yes, 2 = No).

## Value

[integer](https://rdrr.io/r/base/integer.html) Score: 1 = Never drank, 2
= Low-risk (former or light) drinker, 3 = Moderate drinker (1–2 points),
4 = Heavy drinker (3–4 points). If inputs are invalid or out of bounds,
the function returns a tagged NA.

## Details

Step 1: Assign points based on weekly alcohol consumption.

- If the respondent drank in the past year (alc_11 == 1):

  - 0 to 10 drinks/week: 0 points

  - 11 to 15 drinks/week: 0 points for males, 1 point for females

  - 16 to 20 drinks/week: 1 point for males, 3 points for females

  - More than 20 drinks/week: 3 points for males, 5 points for females

- If they did not drink in the past year (alc_11 == 2): 0 points

Step 2: Determine the final categorical score.

- If the point score from Step 1 is 0, the final category is determined
  based on lifetime and past-year drinking habits:

  - A score of 1 (Never drinker) is assigned if the respondent either
    never drank alcohol in their lifetime or is a former drinker who did
    not regularly consume more than 12 drinks a week.

  - A score of 2 (Low-risk drinker) is assigned if the respondent drank
    in the past year (but still scored 0 points) or is a former drinker
    with a history of regularly consuming more than 12 drinks a week.

- If the point score from Step 1 is 1 or 2, the respondent is classified
  as a Moderate drinker (Score = 3).

- If the point score from Step 1 is 3 or more, the respondent is
  classified as a Heavy drinker (Score = 4). If inputs are invalid or
  out of bounds, the function returns a tagged NA.

## Note

This function uses only Step 1 of the guidelines, as Step 2 information
is unavailable in CHMS.

## References

Canada's Low-Risk Alcohol Drinking Guidelines, Health Canada

## See also

[`derive_alcohol_risk()`](https://big-life-lab.github.io/chmsflow/reference/derive_alcohol_risk.md)
for basic risk scoring without drinking history

## Examples

``` r
# Scalar usage: Single respondent
# Example: Male, drinks 3 drinks/week, drank in past year, no history of heavy drinking
derive_alcohol_risk_detailed(
  clc_sex = 1, alc_11 = 1, alcdwky = 3,
  alc_17 = 1, alc_18 = 2
)
#> [1] 2
# Expected output: 2

# Missing data examples showing tagged NA patterns
result <- derive_alcohol_risk_detailed(
  clc_sex = 1, alc_11 = 6, alcdwky = 5,
  alc_17 = 1, alc_18 = 2
)
result # Shows: NA
#> [1] NA
haven::is_tagged_na(result, "a") # Shows: TRUE (confirms it's tagged NA(a))
#> [1] TRUE
format(result, tag = TRUE) # Shows: "NA(a)" (displays the tag)
#> [1] "NA"

result <- derive_alcohol_risk_detailed(
  clc_sex = 1, alc_11 = 7, alcdwky = 5,
  alc_17 = 1, alc_18 = 2
)
result # Shows: NA
#> [1] NA
haven::is_tagged_na(result, "b") # Shows: TRUE (confirms it's tagged NA(b))
#> [1] TRUE
format(result, tag = TRUE) # Shows: "NA(b)" (displays the tag)
#> [1] "NA"

result <- derive_alcohol_risk_detailed(
  clc_sex = 1, alc_11 = 1, alcdwky = NA,
  alc_17 = 1, alc_18 = 2
)
result # Shows: NA
#> [1] NA
haven::is_tagged_na(result, "b") # Shows: TRUE (confirms it's tagged NA(b))
#> [1] TRUE
format(result, tag = TRUE) # Shows: "NA(b)" (displays the tag)
#> [1] "NA"

# Multiple respondents
derive_alcohol_risk_detailed(
  clc_sex = c(1, 2, 1), alc_11 = c(1, 1, 2),
  alcdwky = c(3, 12, NA), alc_17 = c(1, 1, 1), alc_18 = c(2, 2, 1)
)
#> [1] 2 3 2
# Returns: c(2, 3, 2)

# Database usage: Applied to survey datasets
library(dplyr)
cycle4 |>
  mutate(alc_detailed_risk_score = derive_alcohol_risk_detailed(
    clc_sex, alc_11, alcdwky, alc_17, alc_18
  )) |>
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
#>   smkdsty  thi_01 thifimp4 wgt_full wsdd34y wsdd35y alc_detailed_risk_score
#> 1       6 3880516        1       28     808    1476                       4
#> 2       6 3541903        3       16    1024      82                       4
#> 3       5 3058812        2       22    1343    2495                       2
#> 4       2 3767858        1       21     504     318                       4
#> 5       2  556059        4       29     673     290                       4
#> 6       4   20785        1       32     753    1057                       4
```
