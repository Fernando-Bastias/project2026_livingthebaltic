# ============================================================
# LIVING THE BALTIC
# V01-01 - Population control
# Deterministic model verification
# ============================================================

# 01. Import data ----

data <- read.csv(
  "verification/V01-deterministic/raw-data/V01-01-population-control.csv",
  skip = 6,
  check.names = FALSE
)

# 02. Verification checks ----

checks <- c(
  Correct_repetitions = setequal(data[["[run number]"]], 1:3),
  Correct_observations = nrow(data) == 18,
  Complete_runs = all(table(
    factor(data[["[run number]"]], levels = 1:3),
    factor(data[["ticks"]], levels = 0:5)
  ) == 1),
  Initial_population = all(data[["initial-seal-population"]] == 100),
  Reproduction_rate = all(data[["reproduction-rate"]] == 0),
  Ice_persistence = all(data[["ice-persistence"]] == 1),
  Natural_mortality_rate = all(data[["natural-mortality-rate"]] == 0),
  Hunting_pressure_rate = all(data[["hunting-pressure-rate"]] == 0),
  Population_control = all(data[["count seals"]] == 100),
  Births_control = all(data[["births"]] == 0),
  Pup_deaths_control = all(data[["pup-deaths"]] == 0),
  Natural_deaths_control = all(data[["natural-deaths"]] == 0),
  Hunting_deaths_control = all(data[["hunting-deaths"]] == 0)
)

# 03. Verification results ----

verification_results <- data.frame(
  Check = names(checks),
  Passed = unname(checks)
)

print(verification_results)

# 04. Final assessment ----

if (isTRUE(all(checks))) {
  print("V01-01: PASSED")
} else {
  print("V01-01: FAILED")
}

# 05. Export verification results ----

write.csv(
  verification_results,
  "verification/V01-deterministic/results/V01-01-verification-results.csv",
  row.names = FALSE
)