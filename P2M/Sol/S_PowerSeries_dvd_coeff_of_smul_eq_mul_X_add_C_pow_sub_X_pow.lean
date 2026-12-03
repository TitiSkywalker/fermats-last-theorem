import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.Lemmas
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PowerSeries.Order
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.Linarith.NNRealPreprocessor
import Mathlib.Tactic.NormNum.Irrational
import Mathlib.Tactic.NormNum.IsCoprime
import Mathlib.Tactic.NormNum.IsSquare
import Mathlib.Tactic.NormNum.LegendreSymbol
import Mathlib.Tactic.NormNum.ModEq
import Mathlib.Tactic.NormNum.NatFib
import Mathlib.Tactic.NormNum.NatLog
import Mathlib.Tactic.NormNum.NatSqrt
import Mathlib.Tactic.NormNum.Ordinal
import Mathlib.Tactic.NormNum.Parity
import Mathlib.Tactic.NormNum.Prime
import Mathlib.Tactic.NormNum.RealSqrt
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.CopyDiscardCategory.Deterministic
import Mathlib.CategoryTheory.Limits.Filtered
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.MarkovCategory.Basic
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Bitwise
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Nat.PSub
import Mathlib.Data.Nat.Size
import Mathlib.Data.Num.Bitwise
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.FDRep
import Mathlib.RepresentationTheory.Rep.Res
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.MvPowerSeries.Order
import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_PowerSeries_dvd_coeff_of_smul_eq_mul_X_add_C_pow_sub_X_pow

set_option autoImplicit false

p2m_open "IsLocalRing PowerSeries P2MW.S_PowerSeries_dvd_coeff_of_smul_eq_mul_X_add_C_pow_sub_X_pow.PowerSeries"

namespace PowerSeries
p2m_export "PowerSeries" "coeff_mul_X_pow' constantCoeff coeff_C_mul order C coeff X"
p2m_open "PowerSeries"

variable {A : Type*} [CommRing A]

theorem exists_X_add_C_pow_succ_eq_add_mul_sq (d : A) (N : ℕ) :
    ∃ R : A⟦X⟧, (X + C d) ^ (N + 1) =
      X ^ (N + 1) + C ((N + 1 : A) * d) * X ^ N + C (d ^ 2) * R := by
  induction N with
  | zero => exact ⟨0, by simp⟩
  | succ N ih =>
    obtain ⟨R, hR⟩ := ih
    refine ⟨(X + C d) * R + C ((N + 1 : A)) * X ^ N, ?_⟩
    rw [pow_succ, hR]
    simp only [map_mul, map_pow, map_add, map_one, map_natCast, Nat.cast_add, Nat.cast_one]
    ring

theorem exists_coeff_eq_of_smul_eq_mul_X_add_C_pow_sub_X_pow {N : ℕ} {d e : A} {u F : A⟦X⟧}
    (hF : e • F = u * (X + C d) ^ (N + 1) - X ^ (N + 1)) :
    ∃ R : A⟦X⟧,
      (∀ j, j + 1 ≤ N → e * coeff j F = d ^ 2 * coeff j (u * R)) ∧
      e * coeff N F = d * ((N + 1 : A) * constantCoeff u + d * coeff N (u * R)) ∧
      e * coeff (N + 1) F =
        (constantCoeff u - 1) + d * ((N + 1 : A) * coeff 1 u + d * coeff (N + 1) (u * R)) := by
  obtain ⟨R, hR⟩ := exists_X_add_C_pow_succ_eq_add_mul_sq d N
  have hP : u * (X + C d) ^ (N + 1) - X ^ (N + 1) =
      (u - 1) * X ^ (N + 1) + C ((N + 1 : A) * d) * (u * X ^ N) + C (d ^ 2) * (u * R) := by
    rw [hR]; ring
  have hc : ∀ i, e * coeff i F = coeff i ((u - 1) * X ^ (N + 1)) +
      (N + 1 : A) * d * coeff i (u * X ^ N) + d ^ 2 * coeff i (u * R) := by
    intro i
    have h := congr_arg (coeff i) hF
    rw [hP] at h
    simpa only [map_smul, smul_eq_mul, map_add, coeff_C_mul] using h
  refine ⟨R, ?_, ?_, ?_⟩
  · intro j hj
    have h1 : ¬ (N + 1 ≤ j) := by omega
    have h2 : ¬ (N ≤ j) := by omega
    rw [hc j]
    simp [coeff_mul_X_pow', h1, h2]
  · rw [hc N]
    simp [coeff_mul_X_pow']
    ring
  · rw [hc (N + 1)]
    simp [coeff_mul_X_pow']
    ring

end PowerSeries

theorem solution
    {A : Type*} [CommRing A] [IsLocalRing A] [IsDomain A]
    {n : ℕ} (hn : IsUnit (n : A)) {d e : A} (hd : d ∈ maximalIdeal A) (he : e ≠ 0)
    {u F : A⟦X⟧} (hF : e • F = u * (X + C d) ^ n - X ^ n) {j : ℕ} (hj : j + 2 ≤ n) :
    d ∣ coeff j F := by
  obtain ⟨N, rfl⟩ : ∃ N, n = N + 1 := ⟨n - 1, by omega⟩
  obtain ⟨R, hlow, hN, hN1⟩ := exists_coeff_eq_of_smul_eq_mul_X_add_C_pow_sub_X_pow hF
  have ej : e * coeff j F = d ^ 2 * coeff j (u * R) := hlow j (by omega)
  by_cases hu : IsUnit (constantCoeff u)
  ·
    have hv : IsUnit ((N + 1 : A) * constantCoeff u + d * coeff N (u * R)) := by
      have h1 : IsUnit ((N + 1 : A) * constantCoeff u) := by
        have : IsUnit ((N + 1 : ℕ) : A) := hn
        exact_mod_cast this.mul hu
      by_contra h
      have hmem : (N + 1 : A) * constantCoeff u + d * coeff N (u * R) ∈ maximalIdeal A := h
      have h2 : (N + 1 : A) * constantCoeff u ∈ maximalIdeal A := by
        simpa using sub_mem hmem (Ideal.mul_mem_right (coeff N (u * R)) _ hd)
      exact h2 h1
    obtain ⟨v, hv'⟩ := hv
    rw [← hv'] at hN

    have hdw : d = e * (coeff N F * ↑v⁻¹) := by
      calc d = d * ↑v * ↑v⁻¹ := by simp
        _ = e * coeff N F * ↑v⁻¹ := by rw [hN]
        _ = e * (coeff N F * ↑v⁻¹) := by ring
    refine ⟨coeff N F * ↑v⁻¹ * coeff j (u * R), mul_left_cancel₀ he ?_⟩
    rw [ej]
    calc d ^ 2 * coeff j (u * R) = d * d * coeff j (u * R) := by ring
      _ = d * (e * (coeff N F * ↑v⁻¹)) * coeff j (u * R) := by rw [← hdw]
      _ = e * (d * (coeff N F * ↑v⁻¹ * coeff j (u * R))) := by ring
  ·
    have hm : constantCoeff u + d * ((N + 1 : A) * coeff 1 u + d * coeff (N + 1) (u * R)) ∈
        maximalIdeal A :=
      add_mem hu (Ideal.mul_mem_right _ _ hd)
    have hunit : IsUnit (e * coeff (N + 1) F) := by
      rw [hN1]
      have : constantCoeff u - 1 + d * ((N + 1 : A) * coeff 1 u + d * coeff (N + 1) (u * R)) =
          -(1 - (constantCoeff u + d * ((N + 1 : A) * coeff 1 u + d * coeff (N + 1) (u * R)))) := by
        ring
      rw [this]
      exact (isUnit_one_sub_self_of_mem_nonunits _ hm).neg
    obtain ⟨eu, heu⟩ := isUnit_of_mul_isUnit_left hunit
    refine ⟨↑eu⁻¹ * d * coeff j (u * R), ?_⟩
    calc coeff j F = ↑eu⁻¹ * (↑eu * coeff j F) := (Units.inv_mul_cancel_left _ _).symm
      _ = ↑eu⁻¹ * (d ^ 2 * coeff j (u * R)) := by rw [heu, ej]
      _ = d * (↑eu⁻¹ * d * coeff j (u * R)) := by ring

end S_PowerSeries_dvd_coeff_of_smul_eq_mul_X_add_C_pow_sub_X_pow
end P2MW

-- merged from Theorems/Thm_PowerSeries_dvd_coeff_of_smul_eq_mul_X_add_C_pow_sub_X_pow.lean
section
set_option autoImplicit false

open IsLocalRing PowerSeries

theorem PowerSeries.dvd_coeff_of_smul_eq_mul_X_add_C_pow_sub_X_pow
    {A : Type*} [CommRing A] [IsLocalRing A] [IsDomain A]
    {n : ℕ} (hn : IsUnit (n : A)) {d e : A} (hd : d ∈ maximalIdeal A) (he : e ≠ 0)
    {u F : A⟦X⟧} (hF : e • F = u * (X + C d) ^ n - X ^ n) {j : ℕ} (hj : j + 2 ≤ n) :
    d ∣ coeff j F := by p2m_exact_reverting @_root_.P2MW.S_PowerSeries_dvd_coeff_of_smul_eq_mul_X_add_C_pow_sub_X_pow.solution

end
