# V01 — Deterministic Model Verification

## Purpose

This stage aims to verify whether the demographic mechanisms implemented in the baseline model behave according to their mathematical definitions under controlled experimental conditions.

These experiments are designed for model verification.  

## Model version

- **Model:** Living the Baltic
- **Baseline:** `model/verification-baseline-v1.nlogox`
- **NetLogo version:** 7.0.4

## Verification tests

| Test ID | Description | Status |
|---|---|---|
| V01-01 | Population control | :white_check_mark: |
| V01-02 | Reproduction | Pending |
| V01-03 | Ice-related pup mortality | Pending |
| V01-04 | Natural mortality | Pending |
| V01-05 | Hunting mortality | Pending |
| V01-06 | Empty population | Pending |
| V01-07 | Reproduction rounding | Pending |

## V01-01 — Population control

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

Verification conducted on 2026/12/29 using ´´´ NetLogo 7.0.4 ´´´. All three repetitions completed the five-tick experimental horizon, producing a total of 18 observations, including the initial conditions.  
Population abundance remained constant at 100 individuals throughout all repetitios. Births, pup deaths, natural deaths, and hunting deaths remained equal to zero.  
All observed values matched the predefined mathematical expectations exactly. No missing observations, duplicated run-tick combinations, or discrepancies were identified.

### Conclusion

The baseline model succesfully passed the population control test. Under the specified experimental conditions, population abundance remained constant in the absence of demographic events.  
This result provides evidence of correct model implementation under the tested conditions and does not constitute ecological or empirical validation.

## Methodological reference

Grimm, V., et al. (2014). Towards better modelling and decision support: Documenting model development, testing, and analysis using TRACE. *Ecological Modelling, 280*, 129–139. https://doi.org/10.1016/j.ecolmodel.2014.01.018
