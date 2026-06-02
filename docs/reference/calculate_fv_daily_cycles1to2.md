# Daily fruit and vegetable consumption in a year - cycles 1-2

This function calculates the daily fruit and vegetable consumption in a
year for respondent in the Canadian Health Measures Survey (CHMS) cycles
1-2. It takes seven parameters, each representing the number of times
per year a specific fruit or vegetable item was consumed. The function
then sums up the consumption frequencies of all these items and divides
the total by 365 to obtain the average daily consumption of fruits and
vegetables in a year.

## Usage

``` r
calculate_fv_daily_cycles1to2(
  wsdd14y,
  gfvd17y,
  gfvd18y,
  gfvd19y,
  gfvd20y,
  gfvd22y,
  gfvd23y
)
```

## Arguments

- wsdd14y:

  [numeric](https://rdrr.io/r/base/numeric.html) A numeric vector
  representing the number of times per year fruit juice was consumed.

- gfvd17y:

  [numeric](https://rdrr.io/r/base/numeric.html) A numeric vector
  representing the number of times per year fruit (excluding juice) was
  consumed.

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

[`calculate_fv_daily_cycles3to6()`](https://big-life-lab.github.io/chmsflow/reference/calculate_fv_daily_cycles3to6.md)
for cycles 3-6 fruit and vegetable consumption,
[`categorize_diet_quality()`](https://big-life-lab.github.io/chmsflow/reference/categorize_diet_quality.md)
for overall diet quality

## Examples

``` r
# Scalar usage: Single respondent
# Example: Calculate average daily fruit and vegetable consumption for a cycle 1-2 respondent.
calculate_fv_daily_cycles1to2(
  wsdd14y = 50, gfvd17y = 150, gfvd18y = 200, gfvd19y = 100, gfvd20y = 80,
  gfvd22y = 120, gfvd23y = 90
)
#> [1] 2.164384
# Output: 2.164384

# Example: Respondent has non-response values for all inputs.
result <- calculate_fv_daily_cycles1to2(
  wsdd14y = 9998, gfvd17y = 9998, gfvd18y = 9998, gfvd19y = 9998, gfvd20y = 9998,
  gfvd22y = 9998, gfvd23y = 9998
)
result # Shows: NA
#> [1] NA
haven::is_tagged_na(result, "b") # Shows: TRUE (confirms it's tagged NA(b))
#> [1] TRUE
format(result, tag = TRUE) # Shows: "NA(b)" (displays the tag)
#> [1] "NA"

# Multiple respondents
calculate_fv_daily_cycles1to2(
  wsdd14y = c(50, 60), gfvd17y = c(150, 160), gfvd18y = c(200, 210), gfvd19y = c(100, 110),
  gfvd20y = c(80, 90), gfvd22y = c(120, 130), gfvd23y = c(90, 100)
)
#> [1] 2.164384 2.356164
# Returns: c(2.164384, 2.356164)

# Database usage: Applied to survey datasets
library(dplyr)
cycle2 |>
  mutate(total_fv = calculate_fv_daily_cycles1to2(
    wsdd14y, gfvd17y, gfvd18y,
    gfvd19y, gfvd20y, gfvd22y, gfvd23y
  )) |>
  head()
#>   clinicid alc_11 alc_17 alc_18 alcdwky ammdmva1 ammdmva2 ammdmva3 ammdmva4
#> 1        1      1      2      1      78       84      278      103      298
#> 2        2      1      1      2      23      364      269      308       38
#> 3        3      1      1      2       6      193      365      318      236
#> 4        4      2      1      1      78      106      133      198      164
#> 5        5      1      1      2      22       76      346      209      106
#> 6        6      2      2      2      25      197      128      348       32
#>   ammdmva5 ammdmva6 ammdmva7 bir_14 bpmdpbpd bpmdpbps ccc_32 ccc_51 ccc_61
#> 1      201      203      370   5213       95      140      2      1      2
#> 2       15      210      157   4275       85      130      1      2      2
#> 3      196      218      188   2409      996      996      8      8      8
#> 4      177      183      310   1746       65      110      1      2      2
#> 5      176      351      188   3480       95      140      2      1      2
#> 6       11      154       56   1616       85      130      1      2      2
#>   ccc_63 ccc_81 clc_age clc_sex dhh_ms dhhdhsz edudr04 fmh_11 fmh_12 fmh_13
#> 1      2      1      20       1      5       9       1      1     45      2
#> 2      2      2      30       2      1      11       3      2     58      1
#> 3      8      8      40       1      2      13       1      2     77      2
#> 4      2      1      50       2      3       4       1      1      6      2
#> 5      2      1      20       1      1      10       3      2     73      2
#> 6      2      2      30       2      1       9       1      2     58      2
#>   fmh_14 fmh_15 gendhdi gendmhi gen_15 gen_18 gen_20 gfvd17y gfvd18y gfvd19y
#> 1     10      2       1       0      2      2      2    4625    1468     959
#> 2     67      2       1       0      5      4      1    3524     552     544
#> 3     11      2       3       3      4      4      2    3003    3608     151
#> 4     27      1       0       2      1      4      2      34    2286       8
#> 5      4      1       0       4      5      3      1     197    2379     351
#> 6     13      2       1       1      5      2      2    3754    2557     705
#>   gfvd20y gfvd22y gfvd23y hwm_11cm hwm_13kg hwm_14cx hwmdbmi  inc_21 incfimp4
#> 1     143     174      26      133      154      103      29 3314071        1
#> 2     456    1628    1419      116       79      158      10 2747217        2
#> 3     638     233    1072      198       99       96      31 1543159        1
#> 4     701    1295    1159      138       79      155      27  483007        3
#> 5      68     992     853      119       44       63      27 3906575        1
#> 6     119    1166     900       88       77       65      21 3874350        3
#>   lab_alkp lab_alt lab_bcre   lab_bpb   lab_ca lab_chol lab_ggt lab_hba1
#> 1       63     258       20 0.3736059 2.719105        7      61    0.070
#> 2      145      44       30 0.8400649 2.193910        6     583    0.060
#> 3       92     224     9997 0.9175158 2.139553        9     385    9.997
#> 4      117     322       50 0.6152745 2.102859       12     590    0.040
#> 5       98     214       20 0.2774855 2.413914        4     617    0.070
#> 6       46     108       30 0.2048727 2.763222        9     221    0.060
#>     lab_hdl lab_vitd lbf_soc lbfdwsl lbfdhpw mdcd11y phc_11 sdcdcgt sdcfimm
#> 1 1.5674200  95.0413    8645       3      67    2857      1       1       2
#> 2 2.7123669 267.6764    3214       3      91    2885      2       1       2
#> 3 2.9852664 186.9566     785       2      62    2755      2      96       2
#> 4 2.6124105 228.7261    1139       3     123    2858      1       2       2
#> 5 3.5248630 211.7103    8922       5      42     102      2       1       1
#> 6 0.5014268 196.4104    1884       1      93    1726      2       1       1
#>   slp_11 slp_12 smk_11 smk_21 smk_31 smk_41 smk_42 smk_52 smk_53 smk_54 smkdsty
#> 1      8      5      1     38     26     18      4     15     27     23       2
#> 2      9      5      1     43     14      4     12     20     67     21       4
#> 3     17      3      1     32      8     18     16     41      5     73       2
#> 4     13      1      1      9     22     12     21     13     18     21       4
#> 5     11      2      1     33     15     17     27     20     56     13       5
#> 6      9      3      2     25     30     11     29     21     30     37       6
#>   wgt_full wsdd14y total_fv
#> 1       16    1500 24.36986
#> 2       50    2785 29.88493
#> 3       30    1467 27.86849
#> 4       21    2742 22.53425
#> 5       36    1357 16.97808
#> 6       25     131 25.56712
```
