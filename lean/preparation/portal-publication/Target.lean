import Mathlib

open scoped BigOperators Matrix Matrix.Norms.L2Operator ComplexOrder in
def wishpool_target_prop : Prop :=
  let isPOVM := fun (d n : Nat) (A : Fin n → Matrix (Fin d) (Fin d) Complex) =>
    (∀ x, (A x).PosSemidef) ∧ (∑ x, A x) = 1
  let coherence := fun (d n : Nat) (A : Fin n → Matrix (Fin d) (Fin d) Complex) =>
    sInf {r : Real | ∃ B : Fin n → Matrix (Fin d) (Fin d) Complex,
      isPOVM d n B ∧ (∀ x, (B x).IsDiag) ∧
        r = (1 / 2) * ∑ x, ‖A x - B x‖}
  let maximalCoherence := fun (d n : Nat) (A : Fin n → Matrix (Fin d) (Fin d) Complex) =>
    sSup {r : Real | ∃ U ∈ Matrix.unitaryGroup (Fin d) Complex,
      r = coherence d n (fun x => Uᴴ * A x * U)}
  ∃ (d n k : Nat) (A : Fin n → Matrix (Fin d) (Fin d) Complex)
    (K : Fin k → Matrix (Fin d) (Fin d) Complex)
    (alpha : Real) (q : Fin n → Real),
    0 < d ∧ 2 < n ∧ isPOVM d n A ∧
      (∑ j, (K j)ᴴ * K j) = 1 ∧
      0 ≤ alpha ∧ alpha ≤ 1 ∧ (∀ x, 0 ≤ q x) ∧ (∑ x, q x) = 1 ∧
      maximalCoherence d n A <
        maximalCoherence d n (fun x =>
          (alpha : Complex) • (∑ j, (K j)ᴴ * A x * K j) +
            (((1 - alpha) * q x : Real) : Complex) • (1 : Matrix (Fin d) (Fin d) Complex))
