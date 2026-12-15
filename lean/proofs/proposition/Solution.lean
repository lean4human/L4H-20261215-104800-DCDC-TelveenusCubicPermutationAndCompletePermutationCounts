-- trureturing-ref: 5c622ead9d0188279e054c5b89e81fedfe101f9c
import Target
import D5.S3.Algebra.FiniteRings.Telveenus.Counts

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  intro n hn
  constructor
  · simpa only [telveenusRing, D5.S3.Algebra.FiniteRings.Telveenus.Quadratic.S,
      telveenusResidueCard, D5.S3.Algebra.FiniteRings.Telveenus.Kernels.residueCard,
      telveenusResidueWeight, D5.S3.Algebra.FiniteRings.Telveenus.permutationContribution,
      D5.S3.Algebra.FiniteRings.Telveenus.PrimePowerCounts.residueWeight] using
      (D5.S3.Algebra.FiniteRings.Telveenus.cubic_permutation_card (n := n) hn)
  · simpa only [telveenusRing, D5.S3.Algebra.FiniteRings.Telveenus.Quadratic.S,
      telveenusResidueCard, D5.S3.Algebra.FiniteRings.Telveenus.Kernels.residueCard,
      telveenusResidueWeight, D5.S3.Algebra.FiniteRings.Telveenus.completeContribution,
      D5.S3.Algebra.FiniteRings.Telveenus.PrimePowerCounts.residueWeight] using
      (D5.S3.Algebra.FiniteRings.Telveenus.cubic_complete_card (n := n) hn)
