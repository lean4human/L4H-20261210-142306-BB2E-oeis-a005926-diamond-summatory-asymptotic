-- trureturing-ref: 5c944556f920f3b2806b458e82866ad0544e7b5b
import Target
import D5.S3.Analytic.Asymptotics.OeisA005926Diamond

open D5.S3.Analytic.Asymptotics.OeisA005926Diamond

private theorem a005926Psi_eq_upstream : a005926Psi = psi := by
  classical
  apply PowerSeries.ext
  intro n
  have hdegree : (∃ j, a005926Triangular j = n) ↔ (∃ j, triangular j = n) := by
    simp only [a005926Triangular, triangular]
  by_cases h : ∃ j, triangular j = n
  · have htarget := hdegree.mpr h
    simp only [a005926Psi, psi, PowerSeries.coeff_mk, if_pos htarget, if_pos h]
  · have htarget : ¬ (∃ j, a005926Triangular j = n) := fun hj => h (hdegree.mp hj)
    simp only [a005926Psi, psi, PowerSeries.coeff_mk, if_neg htarget, if_neg h]

private theorem a005926Coefficient_eq_upstream (n : ℕ) :
    a005926Coefficient n = thetaCoefficient n := by
  simp only [a005926Coefficient, thetaCoefficient, a005926ThetaSeries, thetaSeries,
    a005926Substitute, substitute, a005926Psi_eq_upstream]

theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop, a005926Coefficient_eq_upstream] using
    D5.S3.Analytic.Asymptotics.OeisA005926Diamond.result
