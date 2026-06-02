# Categorical weekly moderate-to-vigorous physical activity (MVPA) indicator

This function categorizes individuals' weekly moderate-to-vigorous
physical activity (MVPA) levels against the 150 minutes/week guideline.

## Usage

``` r
categorize_exercise(exercise_min_week)
```

## Arguments

- exercise_min_week:

  [numeric](https://rdrr.io/r/base/numeric.html) A numeric representing
  an individual's minutes of moderate-to-vigorous physical activity
  (MVPA) per week.

## Value

[integer](https://rdrr.io/r/base/integer.html) A categorical indicating
the MVPA category:

- 1: Meets or exceeds the recommended 150 minutes of MVPA per week
  (exercise_min_week \>= 150)

- 2: Below the recommended 150 minutes of MVPA per week
  (exercise_min_week \< 150)

- `haven::tagged_na("a")`: Not applicable

- `haven::tagged_na("b")`: Missing

## Details

This function applies the national physical activity guideline of 150
minutes of moderate-to-vigorous physical activity (MVPA) per week.

         **Missing Data Codes:**
         - Propagates tagged NAs from the input `exercise_min_week`.

## See also

[`calculate_exercise_weekly()`](https://big-life-lab.github.io/chmsflow/reference/calculate_exercise_weekly.md)

## Examples

``` r
# Scalar usage: Single respondent
# Example 1: Categorize 180 minutes of MVPA per week as meeting the recommendation
categorize_exercise(180)
#> [1] 1
# Output: 1

# Example 2: Categorize 120 minutes of MVPA per week as below the recommendation
categorize_exercise(120)
#> [1] 2
# Output: 2

# Multiple respondents
categorize_exercise(c(180, 120, 150))
#> [1] 1 2 1
# Returns: c(1, 2, 1)

# Database usage: Applied to survey datasets
library(dplyr)
cycle4 |>
  mutate(avg_exercise = calculate_exercise_daily_avg(
    ammdmva1, ammdmva2,
    ammdmva3, ammdmva4, ammdmva5, ammdmva6, ammdmva7
  )) |>
  mutate(min_per_week = calculate_exercise_weekly(avg_exercise)) |>
  mutate(pa_category = categorize_exercise(min_per_week)) |>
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
#>   lab_hba1  lab_hdl lab_vids lafcoc11 lafdwsl lfh_16 mdcd04y paadtot pgdcgt
#> 1     0.08 2.047616 229.2268     4897       1     71    1102      77     76
#> 2     0.09 2.040716 278.9997     5129       2     36     660     169     55
#> 3     0.05 3.189097 183.7168     1761       4     98    1331      45      7
#> 4     0.04 3.400627 132.3508     1085       4    100    2041     158     21
#> 5     0.08 2.364846 196.7635     2095       2     33    2886     178     89
#> 6     0.06 3.557334 254.7310     5300       3     90    1054     372     24
#>   phc_11 slp_11 slp_12 smk_11 smk_21 smk_31 smk_41 smk_42 smk_52 smk_53 smk_54
#> 1      2     11      3      1     31     15      4     20     32     41     15
#> 2      2      3      4      1      9     25      2     27     40     47     29
#> 3      1      3      2      2     26     40     16     26     20     66     33
#> 4      1      2      3      2     50     17     16      3     39     68     67
#> 5      2      9      5      1     48     22      8      4     46     12     42
#> 6      1      5      4      2     44     37     22      7     40     29     57
#>   smkdsty  thi_01 thifimp4 wgt_full wsdd34y wsdd35y avg_exercise min_per_week
#> 1       6 1418967        1       25    1868    1422     219.5714         1537
#> 2       2 1381944        1       16    1838    2264     194.4286         1361
#> 3       3 3312325        4       13    2086     245     244.8571         1714
#> 4       1 1590679        3       44    1464    2218     181.5714         1271
#> 5       2 3338905        2       26    1338     243     207.4286         1452
#> 6       4  129299        1       26     277    1329     132.2857          926
#>   pa_category
#> 1           1
#> 2           1
#> 3           1
#> 4           1
#> 5           1
#> 6           1
```
