# ============================================================
# LIVING THE BALTIC
# V01-06 - Internal stopping condition
# Deterministic model verification
# ============================================================

# 01. Import data ----

data <- read.csv(
  "verification/V01-deterministic/raw-data/V01-06-internal-stop-condition.csv",
  skip = 6,
  check.names = FALSE
)

# 02. Expected results ----

scenario_A <- data[data[["initial-seal-population"]] == 0, ]
scenario_B <- data[data[["initial-seal-population"]] == 100, ]

expected_population_B <- c(100, 0)
expected_births_B <- c(0, 20)
expected_hunting_deaths_B <- c(0, 120)

# 03. Verification checks ----

checks <- c(
  Correct_repetitions = setequal(data[["[run number]"]], 1:6),
  
  Correct_observations = nrow(data) == 9,
  
  Initial_population = all(
    data[["initial-seal-population"]] %in% c(0, 100)
  ),
  
  Reproduction_rate = all(data[["reproduction-rate"]] == 0.20),
  Ice_persistence = all(data[["ice-persistence"]] == 1),
  Natural_mortality_rate = all(data[["natural-mortality-rate"]] == 0),
  Hunting_pressure_rate = all(data[["hunting-pressure-rate"]] == 1),
  
  # Scenario A ----
  
  A_correct_repetitions = setequal(scenario_A[["[run number]"]], 1:3),
  
  A_correct_observations = nrow(scenario_A) == 3,
  
  A_complete_runs = all(table(
    factor(scenario_A[["[run number]"]], levels = 1:3)
  ) == 1),
  
  A_immediate_termination = all(scenario_A[["ticks"]] == 0),
  
  A_population = all(scenario_A[["count seals"]] == 0),
  A_births = all(scenario_A[["births"]] == 0),
  A_hunting_deaths = all(scenario_A[["hunting-deaths"]] == 0),
  
  # Scenario B ----
  
  B_correct_repetitions = setequal(scenario_B[["[run number]"]], 4:6),
  
  B_correct_observations = nrow(scenario_B) == 6,
  
  B_complete_runs = all(table(
    factor(scenario_B[["[run number]"]], levels = 4:6),
    factor(scenario_B[["ticks"]], levels = 0:1)
  ) == 1),
  
  B_early_termination = all(scenario_B[["ticks"]] %in% 0:1),
  
  B_population = all(
    scenario_B[["count seals"]] ==
      expected_population_B[scenario_B[["ticks"]] + 1]
  ),
  
  B_births = all(
    scenario_B[["births"]] ==
      expected_births_B[scenario_B[["ticks"]] + 1]
  ),
  
  B_hunting_deaths = all(
    scenario_B[["hunting-deaths"]] ==
      expected_hunting_deaths_B[scenario_B[["ticks"]] + 1]
  ),
  
  # Common checks ----
  
  Pup_deaths_control = all(data[["pup-deaths"]] == 0),
  Natural_deaths_control = all(data[["natural-deaths"]] == 0),
  
  Step_tick_consistency = all(data[["[step]"]] == data[["ticks"]])
)

# 04. Verification results ----

verification_results <- data.frame(
  Check = names(checks),
  Passed = unname(checks)
)

print(verification_results)

# 05. Final assessment ----

if (isTRUE(all(checks))) {
  print("V01-06: PASSED")
} else {
  print("V01-06: FAILED")
}

# 06. Export verification results ----

write.csv(
  verification_results,
  "verification/V01-deterministic/results/V01-06-verification-results.csv",
  row.names = FALSE
)