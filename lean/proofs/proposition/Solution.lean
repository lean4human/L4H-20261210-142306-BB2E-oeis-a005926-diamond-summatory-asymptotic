-- trureturing-ref: 5c944556f920f3b2806b458e82866ad0544e7b5b
import Target
import D5.S3.Analytic.Asymptotics.OeisA005926Diamond

theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop, a005926Coefficient, a005926ThetaSeries,
    a005926Substitute, a005926Psi, a005926Triangular,
    D5.S3.Analytic.Asymptotics.OeisA005926Diamond.thetaCoefficient,
    D5.S3.Analytic.Asymptotics.OeisA005926Diamond.thetaSeries,
    D5.S3.Analytic.Asymptotics.OeisA005926Diamond.substitute,
    D5.S3.Analytic.Asymptotics.OeisA005926Diamond.psi,
    D5.S3.Analytic.Asymptotics.OeisA005926Diamond.triangular] using
    D5.S3.Analytic.Asymptotics.OeisA005926Diamond.result
