# V01 — Deterministic Model Verification

## Purpose

This stage aims to verify whether the demographic mechanisms implemented in the baseline model behave according to their mathematical definitions under controlled experimental conditions.

These experiments are designed for model verification.  

## Model version

- **Baseline:** `model/verification-baseline-v1.nlogox`
- **NetLogo version:** 7.0.4

## Verification tests

| Test ID | Description | Status |
|---|---|---|
| [V01-01](#v01-01-population-control) | Population control | ✅ |
| [V01-02](#v01-02-reproduction) | Reproduction | ✅ |
| [V01-03](#v01-03-ice-related-pup-mortality) | Ice-related pup mortality | ✅ |
| [V01-04](#v01-04-natural-mortality) | Natural mortality | ✅ |
| [V01-05](v01-05-hunting-mortality) | Hunting mortality | ✅|
| [V01-06](#v01-06-internal-stop-condition) | Stop condition | ✅ |

## V01-01: Population control

### Objective

To verify that population abundance remains constant in the absence of demographic events.

### Experimental design
Using Behavior Space:
- Initial population: 100 individuals
- Reproduction rate: 0
- Ice persistence: 1
- Natural mortality rate: 0
- Hunting pressure rate: 0
- Repetitions: 3
- Time horizon: 5 ticks
- Random seeds: 1001, 1002, 1003

### Expected results

Population abundance must remain at 100 individuals throughout the simulation. All demographic counters must remain equal to zero.

### Acceptance criteria

All recorded observations across the three repetitions must match the expected results exactly.

### Observed results

Verification conducted on 2026/12/29 using ```NetLogo 7.0.4```. All three repetitions completed the five-tick experimental horizon, producing a total of 18 observations, including the initial conditions.  
Population abundance remained constant at 100 individuals throughout all repetitios. Births, pup deaths, natural deaths, and hunting deaths remained equal to zero.  
All observed values matched the predefined mathematical expectations exactly. No missing observations, duplicated run-tick combinations, or discrepancies were identified.

### Conclusion

The baseline model succesfully passed the population control test. Under the specified experimental conditions, population abundance remained constant in the absence of demographic events.  
This result provides evidence of correct model implementation under the tested conditions and does not constitute ecological or empirical validation.  

## V01-02: Reproduction

### Objective

To verify that the reproduction mechanism generates the exact number of births predicted by its mathematical definition and that newborn individuals are correctly incorporated into the population.  

### Experimental design
Using Behavior Space:
- Initial population: 100 individuals
- Reproduction rate: 0.20
- Ice persistence: 1
- Natural mortality rate: 0
- Hunting pressure rate: 0
- Repetitions: 3
- Time horizon: 5 ticks
- Random seeds: 1001, 1002, 1003

### Expected results

Population growth is determined by the reproduction rate and the rounding of the number of births at each tick. In the absence of mortality, population abundance must increase by exactly the number of newborn individuals.  

| Tick | Expected births | Expected population |
|---|---|---|
| 0 | 0 | 100 |
| 1 | 20 | 120 |
| 2 | 24 | 144 |
| 3 | 29 | 173 |
| 4 | 35 | 208 |
| 5 | 42 | 250 |  

### Acceptance criteria

All three repetitions must match the predefined population abundance and birth counts exactly at every tick. All mortality counters must remain equal to zero throughout the experiment.  

### Observed results

Verification conducted on 2026/12/29 using ```NetLogo 7.0.4``` and the ```verification-baseline-v1.nlogox``` model.  
All three repetitions completed the five-tick experimental horizon, producing a total of 18 observations, including the initial conditions.  
The observed population abundance and number of births matched the mathematical expectations exactly in all repetitions. Each simulation produced 150 cumulative births and reached a final population of 250 individuals. All mortality counters remained equal to zero.
No missing observations, duplicated run-tick combinations, or discrepancies were identified.  

### Conclusion

The baseline model successfully passed the deterministic reproduction test under the specified experimental conditions.  
The results provide evidence that the reproduction mechanism and the incorporation of surviving newborn individuals into subsequent reproductive cycles are consistent with the implemented mathematical rules.  
This verification does not establish the biological or ecological validity of the reproduction mechanism.  

## V01-03: Ice related pup mortality

### Objective

To verify that the ice-related pup mortality mechanism behaves according to its mathematical definition under extreme parameter conditions.  
The survival of all newborn individuals when ice persistence equals 1 was previously verified in V01-02. Therefore, this experiment focuses on the opposite extreme, where ice persistence equals 0.

### Experimental design
Using Behavior Space:
- Initial population: 100 individuals
- Reproduction rate: 0.20
- Ice persistence: 0
- Natural mortality rate: 0
- Hunting pressure rate: 0
- Repetitions: 3
- Time horizon: 5 ticks
- Random seeds: 1001, 1002, 1003

### Expected results

When ice persistence equals 0, all newborn individuals must die during the ice-related mortality procedure. Consequently, births and pup deaths must be equal at every tick, resulting in no net population change.  

| Tick | Expected births | Expected pup deaths | Expected population |
|---|---|---|---|
| 0 | 0 | 0 | 100 |
| 1 | 20 | 20 | 100 |
| 2 | 20 | 20 | 100 |
| 3 | 20 | 20 | 100 |
| 4 | 20 | 20 | 100 |
| 5 | 20 | 20 | 100 |  

### Acceptance criteria

All three repetitions must match the predefined mathematical expectations exactly. Population abundance must remain constant at 100 individuals, while births and pup deaths must equal 20 per tick after initialization.  
Natural mortality and hunting mortality counters must remain equal to zero throughout the experiment.  

### Observed results

Verification conducted on 2026/12/29 using ```NetLogo 7.0.4``` and the ```verification-baseline-v1.nlogox``` model.  
All three repetitions completed the five-tick experimental horizon, producing 18 observations, including the initial conditions.  
Each repetition produced 100 cumulative births and 100 cumulative pup deaths, resulting in a constant population of 100 individuals.  
All recorded demographic values matched the predefined mathematical expectations exactly. No missing observations, duplicated run-tick combinations, or discrepancies were identified.

### Conclusion

The baseline model successfully passed the deterministic ice-related pup mortality test.  
Together with the results of V01-02, this experiment provides evidence that the ice-related pup mortality mechanism behaves correctly at both extremes of the ice-persistence parameter.  
Intermediate parameter values will be examined during stochastic verification (V02).  

## V01-04: Natural mortality

### Objective

To verify that the natural-mortality mechanism behaves according to its mathematical definition under extreme parameter conditions.  
The absence of natural mortality when the natural mortality rate equals 0 was previously verified in V01-01, V01-02, and V01-03. Therefore, this experiment focuses on the opposite extreme, where the natural mortality rate equals 1.  

### Experimental design
Using Behavior Space:
- Initial population: 100 individuals
- Reproduction rate: 0
- Ice persistence: 1
- Natural mortality rate: 1
- Hunting pressure rate: 0
- Repetitions: 3
- Time horizon: 5 ticks
- Random seeds: 1001, 1002, 1003

### Expected results

When the natural mortality rate equals 1, all individuals exposed to natural mortality must die. In the absence of reproduction and other sources of mortality, population extirpation is expected to occur during the first tick.  

| Tick | Expected population | Expected natural deaths |
|---|---|---|
| 0 | 100 | 0 |
| 1 | 0 | 100 | 

### Acceptance criteria  

All three repetitions must match the predefined mathematical expectations exactly.  
Population extirpation must occur at tick 1, with exactly 100 natural deaths per repetition. All other demographic counters must remain equal to zero.  
Each repetition must produce exactly two observations, including the initial conditions, with no additional observations after extirpation.

### Observed results

Verification conducted on 2026/12/29 using ```NetLogo 7.0.4``` and the ```verification-baseline-v1.nlogox``` model.  
All three repetitions reached population extirpation at tick 1, producing six observations in total.  
Exactly 100 natural deaths were recorded per repetition, while all other demographic counters remained equal to zero.  
All observed values matched the predefined mathematical expectations. No missing observations, duplicated run-tick combinations, or discrepancies were identified.

### Conclusion

Together with the results of the previous verification experiments, these findings provide evidence that the natural mortality mechanism behaves correctly at both extremes of its parameter.  
The experiment also confirms that simulations terminate upon population extirpation under the specified BehaviorSpace configuration. However, it does not independently verify the internal stopping condition implemented in the go procedure.  
Intermediate natural mortality rates will be examined during stochastic verification (V02).  

## V01-05: Hunting mortality

### Objective

To verify that the hunting mortality mechanism behaves according to its mathematical definition under extreme parameter conditions.  
The absence of hunting mortality when hunting pressure equals 0 was previously verified in V01-01 through V01-04. Therefore, this experiment focuses on the opposite extreme, where hunting pressure equals 1.  

### Experimental design
Using Behavior Space:
- Initial population: 100 individuals
- Reproduction rate: 0
- Ice persistence: 1
- Natural mortality rate: 0
- Hunting pressure rate: 1
- Repetitions: 3
- Time horizon: 5 ticks
- Random seeds: 1001, 1002, 1003

### Expected results

When hunting pressure equals 1, all individuals exposed to hunting mortality must die. In the absence of reproduction and other sources of mortality, population extirpation is expected to occur during the first tick.  

| Tick | Expected population | Expected hunting deaths |
|---|---|---|
| 0 | 100 | 0 |
| 1 | 0 | 100 | 

### Acceptance criteria  

All three repetitions must match the predefined mathematical expectations exactly.  
Population extirpation must occur at tick 1, with exactly 100 hunting deaths per repetition. All other demographic counters must remain equal to zero.  
Each repetition must produce exactly two observations, including the initial conditions, with no additional observations after extirpation.  

### Observed results

Verification conducted on 2026/12/29 using ```NetLogo 7.0.4``` and the ```verification-baseline-v1.nlogox``` model.  
All three repetitions reached population extirpation at tick 1, producing six observations in total.  
Exactly 100 hunting deaths were recorded per repetition, while all other demographic counters remained equal to zero.  
All observed values matched the predefined mathematical expectations. No missing observations, duplicated run-tick combinations, or discrepancies were identified.

### Conclusion

The baseline model successfully passed the deterministic hunting mortality test.  
Together with the results of previous verification experiments, these findings provide evidence that the hunting mortality mechanism behaves correctly at both extremes of its parameter.  
Intermediate hunting pressure rates will be examined during stochastic verification (V02).  
These results provide evidence of correct model implementation under the tested conditions and do not establish the archaeological or ecological validity of the hunting mortality mechanism.    

## V01-06: Internal stop condition

### Objective

To verify that the internal stopping condition implemented in the go procedure correctly terminates the simulation when population abundance equals zero.  
Two complementary scenarios were designed to distinguish between an initially empty population and population extirpation occurring during simulation.  

### Experimental design
Using Behavior Space:
| Parameter | Scenario A | Scenario B |
|---|---|---|
| Initial population | 0 | 100 |
| Reproduction rate | 0.2 | 0.2 |
| Ice persistence | 1 | 1 |
| Natural mortality rate | 0 | 0 |
| Hunting pressure rate | 1 | 1 |
| Repetitions | 3 | 3 |
| Max. time | 5 ticks | 5 ticks |

- Total runs: 6
- Intended random seeds: 1001-1006
- BehaviorSpace external stop condition: disabled  

### Expected results

In Scenario A, the simulation must terminate immediately after initialization without advancing any ticks.  
In Scenario B, the initial population of 100 individuals must produce 20 newborn individuals during the first tick. All 120 individuals must subsequently die during the hunting mortality procedure. The simulation must terminate before advancing to tick 2.  

| Scenario | Tick | Population | Births | Hunting deaths
|---|---|---|---|---| 
| A | 0 | 0 | 0 |0|
| B | 0 | 100 | 0 | 0 |
| B | 1 | 0 | 20 |120|

### Acceptance criteria  

All repetitions must match the predefined mathematical expectations exactly.  
Scenario A must produce one observation per repetition, with no advancement beyond tick 0.  
Scenario B must produce two observations per repetition, with population extirpation occurring at tick 1 and no subsequent tick advancement.  
A total of nine observations is expected across the six repetitions.  
Both scenarios must terminate before reaching the maximum experimental time horizon.

### Observed results

Verification conducted on 2026/12/29 using ```NetLogo 7.0.4``` and the ```verification-baseline-v1.nlogox``` model.  
All six repetitions matched the predefined expectations, producing nine observations in total.  
In Scenario A, all three simulations terminated at tick 0 without demographic events.  
In Scenario B, all three simulations produced 20 births and 120 hunting deaths during the first tick, resulting in population extirpation. No subsequent ticks were recorded.  
No missing observations, duplicated run-tick combinations, or demographic discrepancies were identified.  

### Conclusion

The observed results are consistent with the expected behaviour of the internal stopping condition under both tested scenarios.  
Attribution of early termination to the internal stopping mechanism depends on confirmation of the experimental configuration, particularly the absence of an external BehaviorSpace stopping condition.  
The experiment also provides evidence that newborn individuals are exposed to hunting mortality within the same tick in which they are created.  

## Methodological reference

The structure of this document and the contents of the entire [verification folder](/verification) draw on the methodological guidelines provided by the TRACE and ODD protocols, without strictly adhering to their original structures.  
- _Grimm, V., et al. (2014). Towards better modelling and decision support: Documenting model development, testing, and analysis using TRACE. *Ecological Modelling, 280*, 129–139. https://doi.org/10.1016/j.ecolmodel.2014.01.018_
- _Grimm, V., et al. (2020). The ODD protocol for describing agent-based and other simulation models: A second update to improve clarity, replication, and structural realism. *Journal of Artificial Societies and Social Simulation, 23*(2), 7. https://doi.org/10.18564/jasss.4259_
