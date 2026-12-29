# ============================================================
# LIVING THE BALTIC
# V01-02 - Reproduction
# Deterministic model verification
# ============================================================

# 01. Import data ----

data <- read.csv(
  "verification/V01-deterministic/raw-data/V01-02-reproduction-control.csv",
  skip = 6,
  check.names = FALSE
)

# 02. Expected results ----

expected_population <- c(100, 120, 144, 173, 208, 250)
expected_births <- c(0, 20, 24, 29, 35, 42)

# 03. Verification checks ----

checks <- c(
  Correct_repetitions = setequal(data[["[run number]"]], 1:3),
  
  Correct_observations = nrow(data) == 18,
  
  Complete_runs = all(table(
    factor(data[["[run number]"]], levels = 1:3),
    factor(data[["ticks"]], levels = 0:5)
  ) == 1),
  
  Initial_population = all(data[["initial-seal-population"]] == 100),
  Reproduction_rate = all(data[["reproduction-rate"]] == 0.20),
  Ice_persistence = all(data[["ice-persistence"]] == 1),
  Natural_mortality_rate = all(data[["natural-mortality-rate"]] == 0),
  Hunting_pressure_rate = all(data[["hunting-pressure-rate"]] == 0),
  
  Population_abundance = all(
    data[["count seals"]] == expected_population[data[["ticks"]] + 1]
  ),
  
  Births_control = all(
    data[["births"]] == expected_births[data[["ticks"]] + 1]
  ),
  
  Pup_deaths_control = all(data[["pup-deaths"]] == 0),
  Natural_deaths_control = all(data[["natural-deaths"]] == 0),
  Hunting_deaths_control = all(data[["hunting-deaths"]] == 0)
)

# 04. Verification results ----

verification_results <- data.frame(
  Check = names(checks),
  Passed = unname(checks)
)

print(verification_results)

# 05. Final assessment ----

if (isTRUE(all(checks))) {
  print("V01-02: PASSED")
} else {
  print("V01-02: FAILED")
}

# 06. Export verification results ----

write.csv(
  verification_results,
  "verification/V01-deterministic/results/V01-02-verification-results.csv",
  row.names = FALSE
)