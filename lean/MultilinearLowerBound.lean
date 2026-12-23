import CslibFrontier.Computability.Circuit.Boolean.IncidenceCNF.ArbitraryCharacteristic

/-!
# The main theorem of the paper, restated

The statements are written out in full here, so that reading them depends only on the
definitions of `Circuit`, `IsSyntacticallyMultilinear`, `ComputesMultilinear`, `size` and
`fn` (the 2-CNF `H_n`, with inputs numbered `0, …, N - 1` for `N = n + n.choose 2`), and
not on the names of intermediate bounds. Each statement is checked by a proof from the
pinned library, and the `#print axioms` lines list what the proofs rest on.
-/

open Filter Cslib.Circuits Cslib.Circuits.IncidenceCNF

namespace MultilinearLowerBound

/-- **Main theorem.** Over every field `F` there is a `δ > 0` such that, for all large `n`,
every syntactically multilinear arithmetic circuit that computes the multilinear
representative `P_n` of `H_n` on `N = n + n.choose 2` inputs has at least `2 ^ (N ^ δ)`
gates. -/
theorem main (F : Type*) [Field F] :
    ∃ δ : ℝ, δ > 0 ∧ ∀ᶠ n : ℕ in atTop, ∀ A : Circuit (arithSignature F) (n + n.choose 2) 1,
      A.IsSyntacticallyMultilinear → A.ComputesMultilinear (fn n) →
        (2 : ℝ) ^ (((n + n.choose 2 : ℕ) : ℝ) ^ δ) ≤ A.size :=
  exists_rpow_le_size F

/-- **Uniform form.** For each characteristic `p`, zero or a prime, one exponent and one
threshold work for every field of characteristic `p`. -/
theorem main_uniform (p : ℕ) (hp : p.Prime ∨ p = 0) :
    ∃ δ : ℝ, δ > 0 ∧ ∀ᶠ n : ℕ in atTop, ∀ (F : Type*) [Field F] [CharP F p],
      ∀ A : Circuit (arithSignature F) (n + n.choose 2) 1,
        A.IsSyntacticallyMultilinear → A.ComputesMultilinear (fn n) →
          (2 : ℝ) ^ (((n + n.choose 2 : ℕ) : ℝ) ^ δ) ≤ A.size :=
  exists_uniform_rpow_le_size p hp

end MultilinearLowerBound

#print axioms MultilinearLowerBound.main
#print axioms MultilinearLowerBound.main_uniform
