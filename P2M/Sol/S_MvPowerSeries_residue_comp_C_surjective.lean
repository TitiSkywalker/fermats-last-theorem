import Mathlib.RingTheory.MvPowerSeries.Inverse
import Mathlib.Algebra.Star.StarAlgHom
import Mathlib.Data.Nat.Totient
import Mathlib.Data.Rat.Floor
import Mathlib.RingTheory.LocalRing.ResidueField.Basic
import Mathlib.Tactic.Continuity
import Mathlib.Tactic.ContinuousFunctionalCalculus
import Mathlib.Tactic.NormNum.GCD
import Mathlib.Tactic.Positivity.Finset
import Lean.Elab.Declaration
import Mathlib.Algebra.Order.AbsoluteValue.Basic
import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Finset
import Mathlib.Algebra.Order.Round
import Mathlib.Algebra.Star.StarRingHom
import Mathlib.Data.Finset.Density
import Mathlib.Data.Nat.Cast.Field
import Mathlib.Data.Nat.Factorization.Basic
import Mathlib.Data.Nat.Factorization.Induction
import Mathlib.Data.Nat.Periodic
import Mathlib.RingTheory.Finiteness.Cardinality
import Mathlib.RingTheory.Ideal.Over
import Mathlib.RingTheory.LocalRing.ResidueField.Defs
import Mathlib.RingTheory.LocalRing.RingHom.Basic
import Mathlib.Tactic.Continuity.Init
import P2M.Util

namespace P2MW.S_MvPowerSeries_residue_comp_C_surjective

set_option autoImplicit false

universe u v w

namespace M4cP4PS

open MvPowerSeries IsLocalRing

variable {σ : Type u} {R : Type v} [CommRing R]

theorem maximalIdeal_eq_comap [IsLocalRing R] :
    maximalIdeal (MvPowerSeries σ R) = (maximalIdeal R).comap (constantCoeff (σ := σ) (R := R)) := by
  ext φ
  rw [Ideal.mem_comap, mem_maximalIdeal, mem_maximalIdeal, mem_nonunits_iff, mem_nonunits_iff,
    isUnit_iff_constantCoeff]

theorem residue_comp_C_surjective [IsLocalRing R] :
    Function.Surjective (⇑(residue (MvPowerSeries σ R)) ∘ ⇑(C (σ := σ) (R := R))) := by
  intro x
  obtain ⟨φ, rfl⟩ := residue_surjective x
  refine ⟨constantCoeff φ, ?_⟩
  simp only [Function.comp_apply]
  rw [residue_def, residue_def]
  refine (Ideal.Quotient.eq (I := maximalIdeal (MvPowerSeries σ R))).mpr ?_
  rw [maximalIdeal_eq_comap, Ideal.mem_comap, map_sub, constantCoeff_C, sub_self]
  exact Ideal.zero_mem _

end M4cP4PS

theorem solution {σ : Type u} {R : Type v} [CommRing R]
    [IsLocalRing R] :
    Function.Surjective (⇑(IsLocalRing.residue (MvPowerSeries σ R)) ∘ ⇑(MvPowerSeries.C (σ := σ) (R := R))) :=
  M4cP4PS.residue_comp_C_surjective

end S_MvPowerSeries_residue_comp_C_surjective
end P2MW

-- merged from Theorems/Thm_MvPowerSeries_residue_comp_C_surjective.lean
section
universe u v w
theorem MvPowerSeries.residue_comp_C_surjective {σ : Type u} {R : Type v} [CommRing R] [IsLocalRing R] : Function.Surjective (⇑(IsLocalRing.residue (MvPowerSeries σ R)) ∘ ⇑(MvPowerSeries.C (σ := σ) (R := R))) := by p2m_exact_reverting @_root_.P2MW.S_MvPowerSeries_residue_comp_C_surjective.solution

end
