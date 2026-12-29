# ============================================================
# LIVING THE BALTIC
# V01-04 - Natural mortality
# Deterministic model verification
# ============================================================

# 01. Import data ----

data <- read.csv(
  "verification/V01-deterministic/raw-data/V01-04-natural-mortality.csv",
  skip = 6,
  check.names = FALSE
)

# 02. Expected results ----

expected_population <- c(100, 0)
expected_natural_deaths <- c(0, 100)

# 03. Verification checks ----

checks <- c(
  Correct_repetitions = setequal(data[["[run number]"]], 1:3),
  
  Correct_observations = nrow(data) == 6,
  
  Complete_runs = all(table(
    factor(data[["[run number]"]], levels = 1:3),
    factor(data[["ticks"]], levels = 0:1)
  ) == 1),
  
  Initial_population = all(data[["initial-seal-population"]] == 100),
  Reproduction_rate = all(data[["reproduction-rate"]] == 0),
  Ice_persistence = all(data[["ice-persistence"]] == 1),
  Natural_mortality_rate = all(data[["natural-mortality-rate"]] == 1),
  Hunting_pressure_rate = all(data[["hunting-pressure-rate"]] == 0),
  
  Population_abundance = all(
    data[["count seals"]] == expected_population[data[["ticks"]] + 1]
  ),
  
  Births_control = all(data[["births"]] == 0),
  Pup_deaths_control = all(data[["pup-deaths"]] == 0),
  
  Natural_deaths_control = all(
    data[["natural-deaths"]] == expected_natural_deaths[data[["ticks"]] + 1]
  ),
  
  Hunting_deaths_control = all(data[["hunting-deaths"]] == 0),
  
  Early_termination = all(data[["ticks"]] %in% 0:1)
)

# 04. Verification results ----

verification_results <- data.frame(
  Check = names(checks),
  Passed = unname(checks)
)

print(verification_results)

# 05. Final assessment ----

if (isTRUE(all(checks))) {
  print("V01-04: PASSED")
} else {
  print("V01-04: FAILED")
}

# 06. Export verification results ----

write.csv(
  verification_results,
  "verification/V01-deterministic/results/V01-04-verification-results.csv",
  row.names = FALSE
)