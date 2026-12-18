import OMAStatements.S_mo_464189

/-!
# Zeros of the Riemann zeta function along a horizontal line

The question asks, for the positive ordinates `t_n` of the nontrivial zeros of the Riemann zeta
function, whether `t_{n+1} - t_n > 0` always holds, that is, whether the ordinates are strictly
increasing even when every zero is counted with its multiplicity. Zeros are restricted to the
open critical strip `0 < Re s < 1`.

The target is a conjunction of two independent claims, one per conjunct of the statement:

* `H1` (uniqueness): at every height `t > 0` there is at most one zero in the open strip.
  This is the form of the Riemann hypothesis for horizontal lines: an off-line zero `s` would give
  the distinct zero `1 - conj s` at the same height, and conversely.
* `H2` (simplicity): every zero in the open strip with positive ordinate has nonzero derivative of
  `riemannZeta`, i.e. is a simple zero. By reflection in the real axis this says that all nontrivial
  zeros are simple.

Neither hypothesis implies the other, and `main` is exactly the conjunction of the two.
-/

namespace OMA.R_mo_464189_R1

open OMA.S_mo_464189

/-- Uniqueness: for every height `t > 0`, any two zeros of the Riemann zeta function in the open
critical strip at that height coincide. -/
def H1 : Prop := ∀ t : ℝ, 0 < t → ∀ z w : ZerosAt t, z = w

/-- Simplicity: every zero of the Riemann zeta function in the open critical strip with positive
imaginary part is simple. -/
def H2 : Prop := ∀ t : ℝ, 0 < t → ∀ z : ZerosAt t, deriv riemannZeta z.val ≠ 0


theorem main : H1 → H2 → type_of% @OMA.S_mo_464189.main := by
  intro h1 h2 t ht
  exact ⟨h1 t ht, h2 t ht⟩

end OMA.R_mo_464189_R1
