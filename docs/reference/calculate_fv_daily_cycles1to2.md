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
#> 1      201      203      370   5213       71      157      2      1      1
#> 2       15      210      157   4275       77      109      2      2      1
#> 3      196      218      188   2409       75      159      2      1      1
#> 4      177      183      310   1746       61      156      2      1      2
#> 5      176      351      188   3480       77      112      2      2      1
#> 6       11      154       56   1616       58      145      2      1      2
#>   ccc_63 ccc_81 clc_age clc_sex dhh_ms dhhdhsz edudr04 fmh_11 fmh_12 fmh_13
#> 1      1      1      37       2      4      12       3      2     35      1
#> 2      2      1      73       2      6       5       2      2     62      1
#> 3      2      1      33       2      6       7       3      1     74      2
#> 4      1      2      22       2      3      10       1      2      7      2
#> 5      1      1      47       2      6      11       3      2     65      2
#> 6      2      2      74       2      3       9       3      2     76      2
#>   fmh_14 fmh_15 gendhdi gendmhi gen_15 gen_18 gen_20 gfvd17y gfvd18y gfvd19y
#> 1     17      1       1       1      4      4      1    4973    2591    1035
#> 2     51      1       4       1      3      2      1    2473     248     882
#> 3     72      1       1       1      4      2      2    3047     854     473
#> 4     42      1       4       4      2      3      2     181    1620     219
#> 5     76      1       0       4      4      4      1    2473    3371     502
#> 6     62      1       2       3      4      3      1    2230    2237     463
#>   gfvd20y gfvd22y gfvd23y hwm_11cm hwm_13kg hwm_14cx hwmdbmi  inc_21 incfimp4
#> 1     613     585    1954      178       72      139      54  375674        2
#> 2     250     242     263       90       27       90      18 3734082        1
#> 3     680    2241    1078      121      167       76      36 1348988        2
#> 4      91    1172     859      130      129       98      31  590436        1
#> 5     635    2183     620      127      117       91      23 1632357        1
#> 6     559     288    2433      146      162      115      47 1800000        1
#>   lab_alkp lab_alt lab_bcre    lab_bpb   lab_ca lab_chol lab_ggt lab_hba1
#> 1       23      11      364 0.47813778 2.114895        2     147    0.090
#> 2       23      50      159 0.96480376 2.874726        6     433    0.050
#> 3       78     167      103 0.27938659 2.581249        7     341    0.060
#> 4       88      17      367 0.09875067 2.751072        3     153    0.040
#> 5       76     340      372 0.93542232 2.397668        3     674    0.070
#> 6      121     288      124 0.80647666 2.842471       13     168    9.997
#>     lab_hdl  lab_vitd lbf_soc lbfdwsl lbfdhpw mdcd11y phc_11 sdcdcgt sdcfimm
#> 1 0.7435411 238.36812    4384       5      31    2664      1       2       2
#> 2 1.3054654 115.88654    6106       2      16    2660      1       5       1
#> 3 0.9478436 135.11039    1169       4      83     488      1       7       2
#> 4 1.6928729 170.13896    6646       3      62    1088      1       9       1
#> 5 0.9461877  45.59871    3759       5      30    1160      2      12       2
#> 6 2.3359892  12.09071    7162       4      99     361      2       7       2
#>   slp_11 slp_12 smk_11 smk_21 smk_31 smk_41 smk_42 smk_52 smk_53 smk_54 smkdsty
#> 1     15      5      1     13     21     14     12     29     47     29       6
#> 2     18      4      2     44     36     20      8     25     54     56       4
#> 3     12      2      2     29      8     17      7     42      7     49       1
#> 4     15      2      1     46      7      6     22     52     16     47       6
#> 5      9      1      1     38     33      4      4     10      5     30       1
#> 6     11      4      1     38     34     24      1     61     24     26       6
#>   wgt_full wsdd14y total_fv
#> 1       18     742 34.22740
#> 2       34    3459 21.41644
#> 3        4    2945 31.00822
#> 4       41    1689 15.97534
#> 5       47    3283 35.80000
#> 6        2     635 24.23288
```
