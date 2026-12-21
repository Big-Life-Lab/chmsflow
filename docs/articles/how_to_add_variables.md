# How to add variables to chmsflow

## Introduction

This vignette explains how you can add variables to the *chmsflow*
package. There are two types of variables that can be added:

1.  Existing CHMS variables to be harmonized across cycles.
2.  Derived variables based on harmonized CHMS cycles.

## How to add existing CHMS variables to chmsflow

When adding variables that already exist across CHMS cycles, there are
two worksheets that need to be specified:

1.  `variable_details.csv`: This worksheet maps variables across CHMS
    cycles.
2.  `variables.csv`: This worksheet lists all the variables that exist
    in *chmsflow*

### Example of an existing CHMS variable: Age

This example will show how the existing CHMS age variable was developed
using `variable_details.csv` and `variables.csv`. **Note** this variable
is different from the derived age variable that is also included in
*chmsflow*. For this article, a sample `variable_details.csv` &
`variables.csv` will be loaded to demonstrate how to add variables.

``` r

variables <- read.csv(system.file("extdata", "variables.csv", package = "chmsflow"))
variable_details <- read.csv(system.file("extdata", "variable-details.csv", package = "chmsflow"))
```

### Specifying the variable on `variable_details.csv`

- For this variable, there are 4 rows, 1 for the continuous “category”,
  1 for not applicable, 1 for missing, and 1 for else. In many instances
  there are changes in how variable categories are coded between CHMS
  cycles. But since the overall variable structure remains intact, extra
  rows can be used to help rectify this issue to make sure all values
  feed into the newly transformed variable.

### Columns

1.  **variable:** the most common variable name for age is `clc_age`.
    This should be written for each row.

| variable |
|:---------|
| clc_age  |
| clc_age  |
| clc_age  |
| clc_age  |

2.  **dummyVariable:** age is a continuous variable, so it does not have
    dummy variables.

|     | variable | dummyVariable |
|:----|:---------|:--------------|
| 293 | clc_age  | N/A           |
| 294 | clc_age  | N/A           |
| 295 | clc_age  | N/A           |
| 296 | clc_age  | N/A           |

3.  **typeEnd:** age was captured in the CHMS as a continuous variable.
    It does not make much sense to transform it into a categorical
    variable, so the typeEnd should be `cont` in each row of age.

|     | variable | dummyVariable | typeEnd |
|:----|:---------|:--------------|:--------|
| 293 | clc_age  | N/A           | cont    |
| 294 | clc_age  | N/A           | cont    |
| 295 | clc_age  | N/A           | cont    |
| 296 | clc_age  | N/A           | cont    |

4.  **databaseStart:** age was captured in all CHMS surveys between
    cycles 1–6, so in the first row with the continuous “category” and
    the else row, the CHMS identifiers will be listed this column:

|  | variable | dummyVariable | typeEnd | databaseStart |
|:---|:---|:---|:---|:---|
| 293 | clc_age | N/A | cont | cycle1, cycle2, cycle3, cycle4, cycle5, cycle6 |
| 294 | clc_age | N/A | cont | cycle1, cycle2, cycle3, cycle4, cycle5, cycle6 |
| 295 | clc_age | N/A | cont | cycle1, cycle2, cycle3, cycle4, cycle5, cycle6 |
| 296 | clc_age | N/A | cont | cycle1, cycle2, cycle3, cycle4, cycle5, cycle6 |

5.  **variableStart:** From cycles 1–6, the age variable is the same as
    the common name. Therefore for all the rows, the variableStart
    column will look like this:

|  | variable | dummyVariable | typeEnd | databaseStart | variableStart |
|:---|:---|:---|:---|:---|:---|
| 293 | clc_age | N/A | cont | cycle1, cycle2, cycle3, cycle4, cycle5, cycle6 | \[clc_age\] |
| 294 | clc_age | N/A | cont | cycle1, cycle2, cycle3, cycle4, cycle5, cycle6 | \[clc_age\] |
| 295 | clc_age | N/A | cont | cycle1, cycle2, cycle3, cycle4, cycle5, cycle6 | \[clc_age\] |
| 296 | clc_age | N/A | cont | cycle1, cycle2, cycle3, cycle4, cycle5, cycle6 | \[clc_age\] |

6.  **typeStart:** As mentioned previously, age was measured as a
    continuous variable in the CHMS, so the typeStart should be `cont`
    in each row of age.

|  | variable | dummyVariable | typeEnd | databaseStart | variableStart | typeStart |
|:---|:---|:---|:---|:---|:---|:---|
| 293 | clc_age | N/A | cont | cycle1, cycle2, cycle3, cycle4, cycle5, cycle6 | \[clc_age\] | cont |
| 294 | clc_age | N/A | cont | cycle1, cycle2, cycle3, cycle4, cycle5, cycle6 | \[clc_age\] | cont |
| 295 | clc_age | N/A | cont | cycle1, cycle2, cycle3, cycle4, cycle5, cycle6 | \[clc_age\] | cont |
| 296 | clc_age | N/A | cont | cycle1, cycle2, cycle3, cycle4, cycle5, cycle6 | \[clc_age\] | cont |

7.  **recEnd:** Since this is a continuous variable, the first row (the
    main “category”) has `copy` written. For the not applicable rows
    `NA::a` is written. For the missing and else rows `NA::b` is
    written. The `haven` package is used for tagging NA in numeric
    variables.

|  | variable | dummyVariable | typeEnd | databaseStart | variableStart | typeStart | recEnd |
|:---|:---|:---|:---|:---|:---|:---|:---|
| 293 | clc_age | N/A | cont | cycle1, cycle2, cycle3, cycle4, cycle5, cycle6 | \[clc_age\] | cont | copy |
| 294 | clc_age | N/A | cont | cycle1, cycle2, cycle3, cycle4, cycle5, cycle6 | \[clc_age\] | cont | NA::a |
| 295 | clc_age | N/A | cont | cycle1, cycle2, cycle3, cycle4, cycle5, cycle6 | \[clc_age\] | cont | NA::b |
| 296 | clc_age | N/A | cont | cycle1, cycle2, cycle3, cycle4, cycle5, cycle6 | \[clc_age\] | cont | NA::b |

8.  **numValidCat:** Since this is a continuous variable, there are no
    actual categories; so `N/A` is written in each row.

|  | variable | dummyVariable | typeEnd | databaseStart | variableStart | typeStart | recEnd | numValidCat |
|:---|:---|:---|:---|:---|:---|:---|:---|:---|
| 293 | clc_age | N/A | cont | cycle1, cycle2, cycle3, cycle4, cycle5, cycle6 | \[clc_age\] | cont | copy | N/A |
| 294 | clc_age | N/A | cont | cycle1, cycle2, cycle3, cycle4, cycle5, cycle6 | \[clc_age\] | cont | NA::a | N/A |
| 295 | clc_age | N/A | cont | cycle1, cycle2, cycle3, cycle4, cycle5, cycle6 | \[clc_age\] | cont | NA::b | N/A |
| 296 | clc_age | N/A | cont | cycle1, cycle2, cycle3, cycle4, cycle5, cycle6 | \[clc_age\] | cont | NA::b | N/A |

9.  **catLabel:** For the first row `Years` is written. Not applicable
    rows `not applicable` is written. Missing rows: `missing`. Else row:
    `missing`

|  | variable | dummyVariable | typeEnd | databaseStart | variableStart | typeStart | recEnd | numValidCat | catLabel |
|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|
| 293 | clc_age | N/A | cont | cycle1, cycle2, cycle3, cycle4, cycle5, cycle6 | \[clc_age\] | cont | copy | N/A | Years |
| 294 | clc_age | N/A | cont | cycle1, cycle2, cycle3, cycle4, cycle5, cycle6 | \[clc_age\] | cont | NA::a | N/A | not applicable |
| 295 | clc_age | N/A | cont | cycle1, cycle2, cycle3, cycle4, cycle5, cycle6 | \[clc_age\] | cont | NA::b | N/A | missing |
| 296 | clc_age | N/A | cont | cycle1, cycle2, cycle3, cycle4, cycle5, cycle6 | \[clc_age\] | cont | NA::b | N/A | missing |

10. **catLabelLong:** For the first row, `Years` is written to give
    further detail on what age is. The other rows remain the same.

|  | variable | dummyVariable | typeEnd | databaseStart | variableStart | typeStart | recEnd | numValidCat | catLabel | catLabelLong |
|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|
| 293 | clc_age | N/A | cont | cycle1, cycle2, cycle3, cycle4, cycle5, cycle6 | \[clc_age\] | cont | copy | N/A | Years | Years |
| 294 | clc_age | N/A | cont | cycle1, cycle2, cycle3, cycle4, cycle5, cycle6 | \[clc_age\] | cont | NA::a | N/A | not applicable | not applicable |
| 295 | clc_age | N/A | cont | cycle1, cycle2, cycle3, cycle4, cycle5, cycle6 | \[clc_age\] | cont | NA::b | N/A | missing | missing |
| 296 | clc_age | N/A | cont | cycle1, cycle2, cycle3, cycle4, cycle5, cycle6 | \[clc_age\] | cont | NA::b | N/A | missing | missing |

11. **units:** age is measured in years, so `years` is written in each
    row.

|  | variable | dummyVariable | typeEnd | databaseStart | variableStart | typeStart | recEnd | numValidCat | catLabel | catLabelLong | units |
|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|
| 293 | clc_age | N/A | cont | cycle1, cycle2, cycle3, cycle4, cycle5, cycle6 | \[clc_age\] | cont | copy | N/A | Years | Years | years |
| 294 | clc_age | N/A | cont | cycle1, cycle2, cycle3, cycle4, cycle5, cycle6 | \[clc_age\] | cont | NA::a | N/A | not applicable | not applicable | years |
| 295 | clc_age | N/A | cont | cycle1, cycle2, cycle3, cycle4, cycle5, cycle6 | \[clc_age\] | cont | NA::b | N/A | missing | missing | years |
| 296 | clc_age | N/A | cont | cycle1, cycle2, cycle3, cycle4, cycle5, cycle6 | \[clc_age\] | cont | NA::b | N/A | missing | missing | years |

12. **recStart:** Going through the CHMS data documentation from cycles
    1–6, it was found that the lowest age value was 3 and the highest
    age value was 80. Therefore the recStart for the first row is
    written as `[3,80]`. Not applicable was coded as 996 so the recStart
    for this row would be `996`. Similarly, don’t know was coded as 997,
    refusal was coded as 998, and not stated was coded as 999. Therefore
    the recStart for the missing row would be `[997,999]`. For the else
    row, just write `else`.

|  | variable | dummyVariable | typeEnd | databaseStart | variableStart | typeStart | recEnd | numValidCat | catLabel | catLabelLong | units | recStart |
|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|
| 293 | clc_age | N/A | cont | cycle1, cycle2, cycle3, cycle4, cycle5, cycle6 | \[clc_age\] | cont | copy | N/A | Years | Years | years | \[3, 80\] |
| 294 | clc_age | N/A | cont | cycle1, cycle2, cycle3, cycle4, cycle5, cycle6 | \[clc_age\] | cont | NA::a | N/A | not applicable | not applicable | years | 996 |
| 295 | clc_age | N/A | cont | cycle1, cycle2, cycle3, cycle4, cycle5, cycle6 | \[clc_age\] | cont | NA::b | N/A | missing | missing | years | \[997, 999\] |
| 296 | clc_age | N/A | cont | cycle1, cycle2, cycle3, cycle4, cycle5, cycle6 | \[clc_age\] | cont | NA::b | N/A | missing | missing | years | else |

13. **catStartLabel:** For the first row, `Years` is written as it is
    written in CHMS documentation. The other rows remain the same, and
    the values for each missing category are stated in the missing rows.

|  | variable | dummyVariable | typeEnd | databaseStart | variableStart | typeStart | recEnd | numValidCat | catLabel | catLabelLong | units | recStart | catStartLabel |
|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|
| 293 | clc_age | N/A | cont | cycle1, cycle2, cycle3, cycle4, cycle5, cycle6 | \[clc_age\] | cont | copy | N/A | Years | Years | years | \[3, 80\] | Years |
| 294 | clc_age | N/A | cont | cycle1, cycle2, cycle3, cycle4, cycle5, cycle6 | \[clc_age\] | cont | NA::a | N/A | not applicable | not applicable | years | 996 | Valid skip |
| 295 | clc_age | N/A | cont | cycle1, cycle2, cycle3, cycle4, cycle5, cycle6 | \[clc_age\] | cont | NA::b | N/A | missing | missing | years | \[997, 999\] | Don’t know (997); Refusal (998); Not stated (999) |
| 296 | clc_age | N/A | cont | cycle1, cycle2, cycle3, cycle4, cycle5, cycle6 | \[clc_age\] | cont | NA::b | N/A | missing | missing | years | else | else |

14. **variableStartShortLabel:** Writing `Age` for each row is
    sufficient for this variable.

|  | variable | dummyVariable | typeEnd | databaseStart | variableStart | typeStart | recEnd | numValidCat | catLabel | catLabelLong | units | recStart | catStartLabel | variableStartShortLabel |
|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|
| 293 | clc_age | N/A | cont | cycle1, cycle2, cycle3, cycle4, cycle5, cycle6 | \[clc_age\] | cont | copy | N/A | Years | Years | years | \[3, 80\] | Years | Age |
| 294 | clc_age | N/A | cont | cycle1, cycle2, cycle3, cycle4, cycle5, cycle6 | \[clc_age\] | cont | NA::a | N/A | not applicable | not applicable | years | 996 | Valid skip | Age |
| 295 | clc_age | N/A | cont | cycle1, cycle2, cycle3, cycle4, cycle5, cycle6 | \[clc_age\] | cont | NA::b | N/A | missing | missing | years | \[997, 999\] | Don’t know (997); Refusal (998); Not stated (999) | Age |
| 296 | clc_age | N/A | cont | cycle1, cycle2, cycle3, cycle4, cycle5, cycle6 | \[clc_age\] | cont | NA::b | N/A | missing | missing | years | else | else | Age |

15. **variableStartLabel:** As per CHMS documentation, the label for
    this variable is `Age at clinic visit`.

|  | variable | dummyVariable | typeEnd | databaseStart | variableStart | typeStart | recEnd | numValidCat | catLabel | catLabelLong | units | recStart | catStartLabel | variableStartShortLabel | variableStartLabel |
|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|
| 293 | clc_age | N/A | cont | cycle1, cycle2, cycle3, cycle4, cycle5, cycle6 | \[clc_age\] | cont | copy | N/A | Years | Years | years | \[3, 80\] | Years | Age | Age at clinic visit |
| 294 | clc_age | N/A | cont | cycle1, cycle2, cycle3, cycle4, cycle5, cycle6 | \[clc_age\] | cont | NA::a | N/A | not applicable | not applicable | years | 996 | Valid skip | Age | Age at clinic visit |
| 295 | clc_age | N/A | cont | cycle1, cycle2, cycle3, cycle4, cycle5, cycle6 | \[clc_age\] | cont | NA::b | N/A | missing | missing | years | \[997, 999\] | Don’t know (997); Refusal (998); Not stated (999) | Age | Age at clinic visit |
| 296 | clc_age | N/A | cont | cycle1, cycle2, cycle3, cycle4, cycle5, cycle6 | \[clc_age\] | cont | NA::b | N/A | missing | missing | years | else | else | Age | Age at clinic visit |

16. **notes:** Notes are used to identify issues that may be relevant
    when transforming the variable or category. There are no known
    issues regarding age.

|  | variable | dummyVariable | typeEnd | databaseStart | variableStart | typeStart | recEnd | numValidCat | catLabel | catLabelLong | units | recStart | catStartLabel | variableStartShortLabel | variableStartLabel | notes | X |
|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|
| 293 | clc_age | N/A | cont | cycle1, cycle2, cycle3, cycle4, cycle5, cycle6 | \[clc_age\] | cont | copy | N/A | Years | Years | years | \[3, 80\] | Years | Age | Age at clinic visit |  |  |
| 294 | clc_age | N/A | cont | cycle1, cycle2, cycle3, cycle4, cycle5, cycle6 | \[clc_age\] | cont | NA::a | N/A | not applicable | not applicable | years | 996 | Valid skip | Age | Age at clinic visit |  |  |
| 295 | clc_age | N/A | cont | cycle1, cycle2, cycle3, cycle4, cycle5, cycle6 | \[clc_age\] | cont | NA::b | N/A | missing | missing | years | \[997, 999\] | Don’t know (997); Refusal (998); Not stated (999) | Age | Age at clinic visit |  |  |
| 296 | clc_age | N/A | cont | cycle1, cycle2, cycle3, cycle4, cycle5, cycle6 | \[clc_age\] | cont | NA::b | N/A | missing | missing | years | else | else | Age | Age at clinic visit |  |  |

### Specifying the variable on `variables.csv`

Once mapped and specified on `variable_details.csv`, the age variable
can now be specified on `variables.csv`

|  | variable | label | labelLong | section | subject | variableType | units | databaseStart | variableStart |
|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|
| 72 | clc_age | Age | Age at clinic visit | Sociodemographics | Age | Continuous | years | cycle1, cycle2, cycle3, cycle4, cycle5, cycle6 | \[clc_age\] |

## How to create derived variables and add them to chmsflow

Along with specifying the variable on `variable_details.csv` and
`variables.csv`, a previous step is required in creating derived
variables and that is creating a custom function that creates the
derived variable from existing CHMS variables.

    CustomFunctionName <- function(Vars from variableStart following same order){
      outputVar <- {Code on passed vars that generates a single value output}

      return(outputVar)
    }

### Example of a derived variable: Smoking pack-years

Pack-years is a complex derived variable often used by researchers to
quantify the amount of cigarette use over a period of time. Even given
its complex nature, pack-years can still be calculated. This derived
variable incorporates numerous CHMS smoking variables, along with age.

### Step 1. Creating a derived function

With complex derived variables, the function computes the output from
multiple input variables using clinical or epidemiological logic. For
pack-years, the function uses smoking status (`smkdsty`), age, and
several smoking history variables to calculate cumulative cigarette
exposure.

The current implementation in chmsflow uses
[`dplyr::case_when()`](https://dplyr.tidyverse.org/reference/case-and-replace-when.html)
for clarity:

``` r

calculate_pack_years <- function(smkdsty, clc_age, smk_54, smk_52, smk_31, smk_41, smk_53, smk_42, smk_21, smk_11) {
  pack_years <- dplyr::case_when(
    # Age: valid skip
    clc_age == 96 ~ haven::tagged_na("a"),
    # Age: don't know, refusal, not stated
    clc_age < 0 | clc_age %in% 97:99 ~ haven::tagged_na("b"),

    # Pack-years by smoking status
    smkdsty == 1 ~ pmax(((clc_age - smk_52) * (smk_31 / 20)), 0.0137),
    smkdsty == 2 ~ pmax(((clc_age - smk_52 - (clc_age - smk_54)) * (smk_53 / 20)), 0.0137) +
      ((pmax((smk_41 * smk_42 / 30), 1) / 20) * (clc_age - smk_54)),
    smkdsty == 3 ~ (pmax((smk_41 * smk_42 / 30), 1) / 20) * (clc_age - smk_21),
    smkdsty == 4 ~ pmax(((smk_54 - smk_52) * (smk_53 / 20)), 0.0137),
    smkdsty == 5 & smk_11 == 1 ~ 0.0137,
    smkdsty == 5 & smk_11 == 2 ~ 0.007,
    smkdsty == 6 ~ 0,

    # Smoking status: valid skip
    smkdsty == 96 ~ haven::tagged_na("a"),
    # Smoking status: don't know, refusal, not stated
    smkdsty %in% 97:99 ~ haven::tagged_na("b"),
    .default = haven::tagged_na("b")
  )
  return(pack_years)
}
```

More information on what each smoking variable means can be found in the
[Reference](https://big-life-lab.github.io/chmsflow/reference/calculate_pack_years.md)
section.

### Steps 2 and 3. Specifying pack-years in `variable_details.csv` and `variables.csv`

This is how the `variable_details.csv` sheet would look for the derived
pack-years row

|  | variable | dummyVariable | typeEnd | databaseStart | variableStart | typeStart | recEnd | numValidCat | catLabel | catLabelLong | units | recStart | catStartLabel | variableStartShortLabel | variableStartLabel | notes | X |
|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|
| 992 | pack_years | N/A | cont | cycle1, cycle2, cycle3, cycle4, cycle5, cycle6 | DerivedVar::\[smkdsty, clc_age, smk_54, smk_52, smk_31, smk_41, smk_53, smk_42, smk_21, smk_11\] | N/A | Func::calculate_pack_years | N/A | N/A | N/A | years | N/A | N/A | Pack-years | Smoking pack-years |  |  |

And this is how the `variables.csv` sheet would look for the derived
pack-years row

|  | variable | label | labelLong | section | subject | variableType | units | databaseStart | variableStart |
|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|
| 188 | pack_years | Pack-years | Smoking pack-years | Health behaviour | Smoking | Continuous | years | cycle1, cycle2, cycle3, cycle4, cycle5, cycle6 | DerivedVar::\[smkdsty, clc_age, smk_54, smk_52, smk_31, smk_41, smk_53, smk_42, smk_21, smk_11\] |

### Adding labels to a derived variable

For a continuous derived variable like pack-years, the labels specified
in `variables.csv` are sufficient for the variable to be properly
labelled. For categorical derived variables, extra rows will need to be
added on `variable_details.csv` so that labels are generated for each
category. The example below shows how diab_status, a derived categorical
variable flagging respondents who have diabetes based on more inclusive
factors, is specified in `variable_details.csv`.

|  | variable | dummyVariable | typeEnd | databaseStart | variableStart | typeStart | recEnd | numValidCat | catLabel | catLabelLong | units | recStart | catStartLabel | variableStartShortLabel | variableStartLabel | notes | X |
|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|
| 345 | diab_status | N/A | cat | cycle1, cycle2, cycle3, cycle4, cycle5, cycle6 | DerivedVar::\[diab_a1c, ccc_51, diab_med\] | N/A | Func::derive_diabetes_status | N/A | N/A | N/A | N/A | N/A | N/A | Diabetes | Diabetes prevalence based on more inclusive classification |  |  |
| 346 | diab_status | diab_status_cat2_1 | cat | cycle1, cycle2, cycle3, cycle4, cycle5, cycle6 | DerivedVar::\[diab_a1c, ccc_51, diab_med\] | N/A | 1 | 2 | Yes | Yes | N/A | N/A | N/A | Diabetes | Diabetes prevalence based on more inclusive classification |  |  |
| 347 | diab_status | diab_status_cat2_2 | cat | cycle1, cycle2, cycle3, cycle4, cycle5, cycle6 | DerivedVar::\[diab_a1c, ccc_51, diab_med\] | N/A | 2 | 2 | No | No | N/A | N/A | N/A | Diabetes | Diabetes prevalence based on more inclusive classification |  |  |
| 348 | diab_status | diab_status_cat2_NAa | cat | cycle1, cycle2, cycle3, cycle4, cycle5, cycle6 | DerivedVar::\[diab_a1c, ccc_51, diab_med\] | N/A | NA::a | 2 | not applicable | not applicable | N/A | N/A | N/A | Diabetes | Diabetes prevalence based on more inclusive classification |  |  |
| 349 | diab_status | diab_status_cat2_NAb | cat | cycle1, cycle2, cycle3, cycle4, cycle5, cycle6 | DerivedVar::\[diab_a1c, ccc_51, diab_med\] | N/A | NA::b | 2 | missing | missing | N/A | N/A | N/A | Diabetes | Diabetes prevalence based on more inclusive classification |  |  |

As you can see, the first row for diab_status specifies the function for
the derived variable and the base variables included. The next two rows
specify the categories of the variable, which are then labelled. The
remaining rows handle not applicable and missing values.

### Creating a derived variable using derived variables

It is possible to create a derived variable that involves derived
variables. When creating the custom function for it, use the derived
variable name inside the function. Similarly, when specifying the
variable in `variable_details.csv` and `variables.csv`, use the derived
variable in the **variableStart** column. The example below shows how
diab_status uses the derived diabetes drug variable, is specified in
`variable_details.csv` and `variables.csv`.

|  | variable | dummyVariable | typeEnd | databaseStart | variableStart | typeStart | recEnd | numValidCat | catLabel | catLabelLong | units | recStart | catStartLabel | variableStartShortLabel | variableStartLabel | notes | X |
|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|
| 345 | diab_status | N/A | cat | cycle1, cycle2, cycle3, cycle4, cycle5, cycle6 | DerivedVar::\[diab_a1c, ccc_51, diab_med\] | N/A | Func::derive_diabetes_status | N/A | N/A | N/A | N/A | N/A | N/A | Diabetes | Diabetes prevalence based on more inclusive classification |  |  |
| 346 | diab_status | diab_status_cat2_1 | cat | cycle1, cycle2, cycle3, cycle4, cycle5, cycle6 | DerivedVar::\[diab_a1c, ccc_51, diab_med\] | N/A | 1 | 2 | Yes | Yes | N/A | N/A | N/A | Diabetes | Diabetes prevalence based on more inclusive classification |  |  |
| 347 | diab_status | diab_status_cat2_2 | cat | cycle1, cycle2, cycle3, cycle4, cycle5, cycle6 | DerivedVar::\[diab_a1c, ccc_51, diab_med\] | N/A | 2 | 2 | No | No | N/A | N/A | N/A | Diabetes | Diabetes prevalence based on more inclusive classification |  |  |
| 348 | diab_status | diab_status_cat2_NAa | cat | cycle1, cycle2, cycle3, cycle4, cycle5, cycle6 | DerivedVar::\[diab_a1c, ccc_51, diab_med\] | N/A | NA::a | 2 | not applicable | not applicable | N/A | N/A | N/A | Diabetes | Diabetes prevalence based on more inclusive classification |  |  |
| 349 | diab_status | diab_status_cat2_NAb | cat | cycle1, cycle2, cycle3, cycle4, cycle5, cycle6 | DerivedVar::\[diab_a1c, ccc_51, diab_med\] | N/A | NA::b | 2 | missing | missing | N/A | N/A | N/A | Diabetes | Diabetes prevalence based on more inclusive classification |  |  |

|  | variable | label | labelLong | section | subject | variableType | units | databaseStart | variableStart |
|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|
| 82 | diab_status | Diabetes | Diabetes prevalence based on more inclusive classification | Health status | Chronic disease | Categorical | N/A | cycle1, cycle2, cycle3, cycle4, cycle5, cycle6 | DerivedVar::\[diab_a1c, ccc_51, diab_med\] |

## Next steps

- **Understand the schema** – For a column-by-column reference of
  `variables.csv` and `variable-details.csv`, see [Variable schema
  reference](https://big-life-lab.github.io/chmsflow/articles/variables_and_variable_details.md).
- **See derived variables in context** – Learn how `Func::` and
  `DerivedVar::` entries are used in [Derived
  variables](https://big-life-lab.github.io/chmsflow/articles/derived_variables.md).
- **Contribute to chmsflow** – See the [contributing
  guide](https://github.com/Big-Life-Lab/chmsflow/blob/dev/CONTRIBUTING.md)
  for how to submit your additions.
