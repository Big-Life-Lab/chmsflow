#' @title Average daily minutes of moderate-to-vigorous physical activity (MVPA) from accelerometer data
#'
#' @description This function calculates the average daily minutes of moderate-to-vigorous physical activity (MVPA)
#' across a week of accelerometer measurement. It takes seven parameters, each representing the MVPA minutes on a
#' specific day (Day 1 to Day 7). The function computes the daily average across the week.
#'
#' @param ammdmva1 [numeric] A numeric representing minutes of moderate-to-vigorous physical activity (MVPA) on Day 1 of accelerometer measurement.
#' @param ammdmva2 [numeric] A numeric representing minutes of MVPA on Day 2 of accelerometer measurement.
#' @param ammdmva3 [numeric] A numeric representing minutes of MVPA on Day 3 of accelerometer measurement.
#' @param ammdmva4 [numeric] A numeric representing minutes of MVPA on Day 4 of accelerometer measurement.
#' @param ammdmva5 [numeric] A numeric representing minutes of MVPA on Day 5 of accelerometer measurement.
#' @param ammdmva6 [numeric] A numeric representing minutes of MVPA on Day 6 of accelerometer measurement.
#' @param ammdmva7 [numeric] A numeric representing minutes of MVPA on Day 7 of accelerometer measurement.
#'
#' @return [numeric] The average daily minutes of MVPA across a week of accelerometer use. If inputs are invalid or out of bounds, the function returns a tagged NA.
#'
#' @details This function processes physical activity data from accelerometer measurements
#'          to create a weekly activity summary.
#'
#'          **Data Quality Requirements:**
#'          - Requires complete 7-day data (missing days result in tagged NA)
#'          - This conservative approach ensures reliable activity estimates
#'          - Zero values are preserved (represent valid no-activity days)
#'
#'          **Missing Data Codes:**
#'          - For all input variables:
#'            - `9996`: Valid skip. Handled as `haven::tagged_na("a")`.
#'            - `9997-9999`: Don't know, refusal, or not stated. Handled as `haven::tagged_na("b")`.
#'
#' @examples
#' # Scalar usage: Single respondent
#' # Example: Calculate the average minutes of exercise per day for a week of accelerometer data.
#' calculate_exercise_daily_avg(30, 40, 25, 35, 20, 45, 50)
#' # Output: 35
#'
#' # Example: Respondent has non-response values for all inputs.
#' result <- calculate_exercise_daily_avg(9998, 9998, 9998, 9998, 9998, 9998, 9998)
#' result # Shows: NA
#' haven::is_tagged_na(result, "b") # Shows: TRUE (confirms it's tagged NA(b))
#' format(result, tag = TRUE) # Shows: "NA(b)" (displays the tag)
#'
#' # Multiple respondents
#' calculate_exercise_daily_avg(
#'   c(30, 20), c(40, 30), c(25, 35), c(35, 45),
#'   c(20, 25), c(45, 55), c(50, 60)
#' )
#' # Returns: c(35, 39.28571)
#'
#' # Database usage: Applied to survey datasets
#' library(dplyr)
#' cycle4 |>
#'   mutate(avg_exercise = calculate_exercise_daily_avg(
#'     ammdmva1, ammdmva2,
#'     ammdmva3, ammdmva4, ammdmva5, ammdmva6, ammdmva7
#'   )) |>
#'   head()
#'
#' @seealso [calculate_exercise_weekly()] for activity unit conversion, [categorize_exercise()] for activity level classification
#' @export
calculate_exercise_daily_avg <- function(ammdmva1, ammdmva2, ammdmva3, ammdmva4, ammdmva5, ammdmva6, ammdmva7) {
  # Combine all measurements into a data frame
  measurements <- data.frame(ammdmva1, ammdmva2, ammdmva3, ammdmva4, ammdmva5, ammdmva6, ammdmva7)

  # Replace missing data codes with NA
  measurements[measurements == 9996] <- haven::tagged_na("a") # Valid skip
  measurements[measurements >= 9997] <- haven::tagged_na("b") # Don't know, refusal, not stated

  # Calculate the average minutes of moderate-to-vigorous physical activity
  mvpa_min <- rowMeans(measurements, na.rm = FALSE)

  # Handle cases with all missing data or negative values
  dplyr::case_when(
    rowSums(is.na(measurements)) == ncol(measurements) ~ haven::tagged_na("b"),
    rowSums(measurements < 0, na.rm = TRUE) > 0 ~ haven::tagged_na("b"),
    TRUE ~ mvpa_min
  )
}

#' @title Weekly minutes of moderate-to-vigorous physical activity (MVPA) from daily average
#'
#' @description This function takes the average daily minutes of moderate-to-vigorous physical activity (MVPA) across
#' a week of accelerometer use as an input (`mvpa_min`) and calculates the equivalent weekly MVPA minutes. The
#' result is returned as a numeric value.
#'
#' @param mvpa_min [numeric] A numeric representing the average daily minutes of moderate-to-vigorous physical activity (MVPA) across a week of accelerometer use.
#'
#' @return [numeric] The total weekly minutes of MVPA. If inputs are invalid or out of bounds, the function returns a tagged NA.
#'
#' @details The function multiplies the average daily MVPA minutes (`mvpa_min`) by 7 to obtain the equivalent
#'          weekly MVPA minutes.
#'
#'          **Missing Data Codes:**
#'          - Propagates tagged NAs from the input `mvpa_min`.
#'
#' @examples
#' # Scalar usage: Single respondent
#' # Example: Convert average daily MVPA minutes to weekly MVPA minutes.
#' calculate_exercise_weekly(35)
#' # Output: 245
#'
#' # Multiple respondents
#' calculate_exercise_weekly(c(35, 40, 20))
#' # Returns: c(245, 280, 140)
#'
#' # Database usage: Applied to survey datasets
#' library(dplyr)
#' cycle4 |>
#'   mutate(avg_exercise = calculate_exercise_daily_avg(
#'     ammdmva1, ammdmva2,
#'     ammdmva3, ammdmva4, ammdmva5, ammdmva6, ammdmva7
#'   )) |>
#'   mutate(min_per_week = calculate_exercise_weekly(avg_exercise)) |>
#'   head()
#'
#' @seealso [calculate_exercise_daily_avg()], [categorize_exercise()]
#' @export
calculate_exercise_weekly <- function(mvpa_min) {
  # Calculate minutes per week
  exercise_min_week <- mvpa_min * 7

  # Handle tagged NAs and negative values
  dplyr::case_when(
    # Valid skip
    haven::is_tagged_na(mvpa_min, "a") ~ haven::tagged_na("a"),
    # Don't know, refusal, not stated
    haven::is_tagged_na(mvpa_min, "b") | mvpa_min < 0 ~ haven::tagged_na("b"),
    TRUE ~ exercise_min_week
  )
}

#' @title Categorical weekly moderate-to-vigorous physical activity (MVPA) indicator
#'
#' @description This function categorizes individuals' weekly moderate-to-vigorous physical activity (MVPA)
#' levels against the 150 minutes/week guideline.
#'
#' @param exercise_min_week [numeric] A numeric representing an individual's minutes of moderate-to-vigorous
#'   physical activity (MVPA) per week.
#'
#' @return [integer] A categorical indicating the MVPA category:
#'   - 1: Meets or exceeds the recommended 150 minutes of MVPA per week (exercise_min_week >= 150)
#'   - 2: Below the recommended 150 minutes of MVPA per week (exercise_min_week < 150)
#'   - `haven::tagged_na("a")`: Not applicable
#'   - `haven::tagged_na("b")`: Missing
#'
#' @details This function applies the national physical activity guideline of 150 minutes of moderate-to-vigorous physical activity (MVPA) per week.
#'
#'          **Missing Data Codes:**
#'          - Propagates tagged NAs from the input `exercise_min_week`.
#'
#' @examples
#' # Scalar usage: Single respondent
#' # Example 1: Categorize 180 minutes of MVPA per week as meeting the recommendation
#' categorize_exercise(180)
#' # Output: 1
#'
#' # Example 2: Categorize 120 minutes of MVPA per week as below the recommendation
#' categorize_exercise(120)
#' # Output: 2
#'
#' # Multiple respondents
#' categorize_exercise(c(180, 120, 150))
#' # Returns: c(1, 2, 1)
#'
#' # Database usage: Applied to survey datasets
#' library(dplyr)
#' cycle4 |>
#'   mutate(avg_exercise = calculate_exercise_daily_avg(
#'     ammdmva1, ammdmva2,
#'     ammdmva3, ammdmva4, ammdmva5, ammdmva6, ammdmva7
#'   )) |>
#'   mutate(min_per_week = calculate_exercise_weekly(avg_exercise)) |>
#'   mutate(pa_category = categorize_exercise(min_per_week)) |>
#'   head()
#'
#' @seealso [calculate_exercise_weekly()]
#' @export
categorize_exercise <- function(exercise_min_week) {
  dplyr::case_when(
    # Valid skip
    haven::is_tagged_na(exercise_min_week, "a") ~ haven::tagged_na("a"),
    # Don't know, refusal, not stated
    haven::is_tagged_na(exercise_min_week, "b") | exercise_min_week < 0 ~ haven::tagged_na("b"),

    # Categorize physical activity level
    exercise_min_week >= 150 ~ 1,
    exercise_min_week < 150 ~ 2,

    # Handle any other cases
    .default = haven::tagged_na("b")
  )
}
