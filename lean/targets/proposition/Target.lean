import Mathlib

open scoped BigOperators

/-- The two coordinates represent the scalar part and the coefficient of the
sum of the three quaternion generators, whose square is minus three. -/
abbrev telveenusRing (n : ℕ) := QuadraticAlgebra (R := ZMod n) (-3) 0

/-- Product of the residue field sizes above a prime. -/
def telveenusResidueCard (p : ℕ) : ℕ :=
  if p = 2 ∨ p = 3 then p else p * p

/-- Product of the residue field weights above a prime, with `b` forbidden slopes. -/
noncomputable def telveenusResidueWeight (p b : ℕ) : ℕ := by
  classical
  exact
    if p = 2 ∨ p = 3 then p * (p - b)
    else if IsSquare (-3 : ZMod p) then (p * (p - b)) ^ 2
    else p ^ 2 * (p ^ 2 - b)

/-- The two total counts in Telveenus's cubic question. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 2 < n →
    let K := n ^ 2 / (∏ p : n.primeFactors, telveenusResidueCard p)
    let η : ℕ := if 3 ∣ n then 2 else 1
    (Nat.card {f : Polynomial (telveenusRing n) //
        f.natDegree = 3 ∧ Function.Bijective f.eval} =
      K ^ 3 * (η * K - 1) * (∏ p : n.primeFactors, telveenusResidueWeight p 1)) ∧
    (Nat.card {f : Polynomial (telveenusRing n) //
        f.natDegree = 3 ∧ Function.Bijective f.eval ∧
          Function.Bijective (f + Polynomial.X).eval} =
      K ^ 3 * (K - 1) * (∏ p : n.primeFactors, telveenusResidueWeight p 2))
