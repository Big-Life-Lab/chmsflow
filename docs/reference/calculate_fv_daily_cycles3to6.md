# Daily fruit and vegetable consumption in a year - cycles 3-6

This function calculates the daily fruit and vegetable consumption in a
year for respondents in the Canadian Health Measures Survey (CHMS)
cycles 3-6. It takes eleven parameters, each representing the number of
times per year a specific fruit or vegetable item was consumed. The
function then sums up the consumption frequencies of all these items and
divides the total by 365 to obtain the average daily consumption of
fruits and vegetables in a year.

## Usage

``` r
calculate_fv_daily_cycles3to6(
  wsdd34y,
  wsdd35y,
  gfvd17ay,
  gfvd17by,
  gfvd17cy,
  gfvd17dy,
  gfvd18y,
  gfvd19y,
  gfvd20y,
  gfvd22y,
  gfvd23y
)
```

## Arguments

- wsdd34y:

  [numeric](https://rdrr.io/r/base/numeric.html) A numeric vector
  representing the number of times per year orange or grapefruit juice
  was consumed.

- wsdd35y:

  [numeric](https://rdrr.io/r/base/numeric.html) A numeric vector
  representing the number of times per year other fruit juices were
  consumed.

- gfvd17ay:

  [numeric](https://rdrr.io/r/base/numeric.html) A numeric vector
  representing the number of times per year citrus fruits were consumed.

- gfvd17by:

  [numeric](https://rdrr.io/r/base/numeric.html) A numeric vector
  representing the number of times per year strawberries were consumed
  (in summer).

- gfvd17cy:

  [numeric](https://rdrr.io/r/base/numeric.html) A numeric vector
  representing the number of times per year strawberries were consumed
  (outside summer).

- gfvd17dy:

  [numeric](https://rdrr.io/r/base/numeric.html) A numeric vector
  representing the number of times per year other fruits were consumed.

- gfvd18y:

  [numeric](https://rdrr.io/r/base/numeric.html) A numeric vector
  representing the number of times per year tomato or tomato sauce was
  consumed.

- gfvd19y:

  [numeric](https://rdrr.io/r/base/numeric.html) A numeric vector
  representing the number of times per year lettuce or green leafy salad
  was consumed.

- gfvd20y:

  [numeric](https://rdrr.io/r/base/numeric.html) A numeric vector
  representing the number of times per year spinach, mustard greens, and
  cabbage were consumed.

- gfvd22y:

  [numeric](https://rdrr.io/r/base/numeric.html) A numeric vector
  representing the number of times per year potatoes were consumed.

- gfvd23y:

  [numeric](https://rdrr.io/r/base/numeric.html) A numeric vector
  representing the number of times per year other vegetables were
  consumed.

## Value

[numeric](https://rdrr.io/r/base/numeric.html) The average times per day
fruits and vegetables were consumed in a year. If inputs are invalid or
out of bounds, the function returns a tagged NA.

## Details

The function calculates the total consumption of fruits and vegetables
in a year by summing up the consumption frequencies of all the input
items. It then divides the total by 365 to obtain the average daily
consumption of fruits and vegetables in a year.

         **Missing Data Codes:**
         - For all input variables:
           - `9996`: Valid skip. Handled as `haven::tagged_na("a")`.
           - `9997-9999`: Don't know, refusal, or not stated. Handled as `haven::tagged_na("b")`.

## See also

[`calculate_fv_daily_cycles1to2()`](https://big-life-lab.github.io/chmsflow/reference/calculate_fv_daily_cycles1to2.md)
for cycles 1-2 fruit and vegetable consumption,
[`categorize_diet_quality()`](https://big-life-lab.github.io/chmsflow/reference/categorize_diet_quality.md)
for overall diet quality

## Examples

``` r
# Scalar usage: Single respondent
# Example: Calculate average daily fruit and vegetable consumption for a cycle 3-6 respondent
calculate_fv_daily_cycles3to6(
  wsdd34y = 50, wsdd35y = 100, gfvd17ay = 150, gfvd17by = 80, gfvd17cy = 40,
  gfvd17dy = 200, gfvd18y = 100, gfvd19y = 80, gfvd20y = 60, gfvd22y = 120, gfvd23y = 90
)
#> [1] 2.931507
# Output: 2.931507

# Example: Respondent has non-response values for all inputs.
result <- calculate_fv_daily_cycles3to6(
  wsdd34y = 9998, wsdd35y = 9998, gfvd17ay = 9998, gfvd17by = 9998, gfvd17cy = 9998,
  gfvd17dy = 9998, gfvd18y = 9998, gfvd19y = 9998, gfvd20y = 9998, gfvd22y = 9998, gfvd23y = 9998
)
result # Shows: NA
#> [1] NA
haven::is_tagged_na(result, "b") # Shows: TRUE (confirms it's tagged NA(b))
#> [1] TRUE
format(result, tag = TRUE) # Shows: "NA(b)" (displays the tag)
#> [1] "NA"

# Multiple respondents
calculate_fv_daily_cycles3to6(
  wsdd34y = c(50, 60), wsdd35y = c(100, 110), gfvd17ay = c(150, 160), gfvd17by = c(80, 90),
  gfvd17cy = c(40, 50), gfvd17dy = c(200, 210), gfvd18y = c(100, 110), gfvd19y = c(80, 90),
  gfvd20y = c(60, 70), gfvd22y = c(120, 130), gfvd23y = c(90, 100)
)
#> [1] 2.931507 3.232877
# Returns: c(2.931507, 3.232877)

# Database usage: Applied to survey datasets
library(dplyr)
cycle4 |>
  mutate(total_fv = calculate_fv_daily_cycles3to6(
    wsdd34y, wsdd35y, gfvd17ay,
    gfvd17by, gfvd17cy, gfvd17dy, gfvd18y, gfvd19y, gfvd20y, gfvd22y, gfvd23y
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
#>   smkdsty  thi_01 thifimp4 wgt_full wsdd34y wsdd35y total_fv
#> 1       6 3880516        1       28     808    1476 20.76712
#> 2       6 3541903        3       16    1024      82 26.10137
#> 3       5 3058812        2       22    1343    2495 26.73973
#> 4       2 3767858        1       21     504     318 30.30959
#> 5       2  556059        4       29     673     290 21.41918
#> 6       4   20785        1       32     753    1057 31.31507
```
