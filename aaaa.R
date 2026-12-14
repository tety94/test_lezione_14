# Project configuration (alscurve_apc). Paths are relative to this file.
# Cohorts: every sub-folder of data_dir that contains a cohort.yaml (folders starting with "_" are ignored),
# or an explicit list, e.g.  cohorts: [PARALS, ERRALS]
data_dir: data
output_dir: output
cohorts: auto
seed: 2026
logging: {level: INFO}
figures: {formats: [png, svg], dpi: 300}
dssdfas
analysis:<dzxdfzdsfsz
  class_width: 5                      # years per age class
  age_variable: age_at_diagnosis      # age_at_diagnosis | age_at_onset (to be confirmed for the study)
  age_range: [15, 84]
  strata:
    sexes: [total, M, F]
    phenotypes: [bulbar, spinal]      # site of onset; each is analysed in total, M and F
  model:
    p_bounds: [-0.6, 2.0]             # p = lower + (upper - lower) * expit(eta_p)
    initial: {alpha: -9.9, log_beta: -2.25, pi: 0.001, p: 1.0}
    starts: 12                        # multi-start runs of the constant-parameter fit
  apc:
    # "age" is not a default term: with both pi and p, age effects are not identifiable together with alpha, beta.
    pi: {terms: [drift, period, cohort], knots: {age: 1, period: 2, cohort: 3}}
    p:  {terms: [drift, cohort],         knots: {age: null, period: 1, cohort: 1}}
    spline_degree: 2
    flexible: false                   # spline APC with ridge penalty: slow and often weakly identified (formal tests always run)
    lambda_grid: [5.0, 50.0, 500.0, 5000.0]     # ridge penalty on curvature coefficients, chosen by AIC (edf)
    nested_models: ["0", A, AD, AP, AC, APC]
    phenotype_models: ["0", A, AD]
    phenotype_final: true
  uncertainty: {ci_level: 0.95, hessian_step: 0.001}
  formal_tests:                      # nested panel: drift and quadratic curvature of period/cohort, LR tests
    enabled: true
    extra_starts: 5                  # random restarts per model in addition to the starts from simpler fits
    alpha_sensitivity: true          # also fit models with a drift of alpha (checks that a drift of pi, p is not a drift of alpha)
  net_change: {enabled: true, draws: 500}   # expected incidence by age at first and last year, from the drift model
  profile_p: {enabled: true, grid: [-0.5, 1.9, 0.1]}
  min_cases_stratum: 150              # fewer cases: stratum skipped
  min_cases_apc_stratum: 300          # fewer cases: no period/cohort curvature
analysis:
  class_width: 5                      # years per age class
  age_variable: age_at_diagnosis      # age_at_diagnosis | age_at_onset (to be confirmed for the study)
  age_range: [15, 84]
  strata:
    sexes: [total, M, F]
    phenotypes: [bulbar, spinal]      # site of onset; each is analysed in total, M and F
  model:
    p_bounds: [-0.6, 2.0]             # p = lower + (upper - lower) * expit(eta_p)
    initial: {alpha: -9.9, log_beta: -2.25, pi: 0.001, p: 1.0}
    starts: 12                        # multi-start runs of the constant-parameter fit
  apc:
    # "age" is not a default term: with both pi and p, age effects are not identifiable together with alpha, beta.
    pi: {terms: [drift, period, cohort], knots: {age: 1, period: 2, cohort: 3}}
    p:  {terms: [drift, cohort],         knots: {age: null, period: 1, cohort: 1}}
    spline_degree: 2
    flexible: false                   # spline APC with ridge penalty: slow and often weakly identified (formal tests always run)
    lambda_grid: [5.0, 50.0, 500.0, 5000.0]     # ridge penalty on curvature coefficients, chosen by AIC (edf)
    nested_models: ["0", A, AD, AP, AC, APC]
    phenotype_models: ["0", A, AD]
    phenotype_final: true
  uncertainty: {ci_level: 0.95, hessian_step: 0.001}
  formal_tests:                      # nested panel: drift and quadratic curvature of period/cohort, LR tests
    enabled: true
    extra_starts: 5                  # random restarts per model in addition to the starts from simpler fits
    alpha_sensitivity: true          # also fit models with a drift of alpha (checks that a drift of pi, p is not a drift of alpha)
  net_change: {enabled: true, draws: 500}   # expected incidence by age at first and last year, from the drift model
  profile_p: {enabled: true, grid: [-0.5, 1.9, 0.1]}
  min_cases_stratum: 150              # fewer cases: stratum skipped
  min_cases_apc_stratum: 300          # fewer cases: no period/cohort curvature
