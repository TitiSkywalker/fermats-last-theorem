import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.Lemmas
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.HeightOneSpectrum
import Mathlib.NumberTheory.Padics.Hensel
import Mathlib.NumberTheory.Padics.ValuativeRel
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.CopyDiscardCategory.Deterministic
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
import Mathlib.LinearAlgebra.PerfectPairing.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.LinearAlgebra.Reflection
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.WithVal
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Rat_exists_sq_eq_adicCompletion_of_eight_dvd_sub_one

set_option autoImplicit false

open IsDedekindDomain NumberField Polynomial

namespace Hensel2Chi

theorem exists_sq_eq_padicInt (u : ℤ) (hu : (8 : ℤ) ∣ u - 1) : ∃ z : ℤ_[2], z ^ 2 = (u : ℤ_[2]) := by
  haveI : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  let F : Polynomial ℤ := X ^ 2 - C u
  have hF : ∀ a : ℤ_[2], F.aeval a = a ^ 2 - (u : ℤ_[2]) := by
    intro a; simp [F]
  have hF' : ∀ a : ℤ_[2], F.derivative.aeval a = 2 * a := by
    intro a
    have hd : F.derivative = C (2 : ℤ) * X := by
      simp only [F, derivative_sub, derivative_X_pow, derivative_C, sub_zero, Nat.cast_ofNat, pow_one]
      norm_num
    rw [hd, map_mul, aeval_C, aeval_X, eq_intCast]
    push_cast
    rfl
  have hnorm : ‖F.aeval (1 : ℤ_[2])‖ < ‖F.derivative.aeval (1 : ℤ_[2])‖ ^ 2 := by
    rw [hF, hF', one_pow, mul_one]

    have h1 : ‖(1 : ℤ_[2]) - (u : ℤ_[2])‖ ≤ (2 : ℝ) ^ (-3 : ℤ) := by
      have : ((1 : ℤ_[2]) - (u : ℤ_[2])) = ((1 - u : ℤ) : ℤ_[2]) := by push_cast; ring
      rw [this]
      have h8 : ((2 : ℕ) ^ 3 : ℤ) ∣ (1 - u) := by
        have : (8 : ℤ) ∣ (1 - u) := by
          have := hu.neg_right; simpa [neg_sub] using this
        simpa using this
      have := (PadicInt.norm_int_le_pow_iff_dvd (p := 2) (k := 1 - u) (n := 3)).mpr h8
      exact_mod_cast this
    have h2 : ‖(2 : ℤ_[2])‖ = (2 : ℝ)⁻¹ := by
      have := PadicInt.norm_p (p := 2)
      exact_mod_cast this
    rw [h2]
    calc ‖(1 : ℤ_[2]) - (u : ℤ_[2])‖ ≤ (2 : ℝ) ^ (-3 : ℤ) := h1
      _ < ((2 : ℝ)⁻¹) ^ 2 := by norm_num
  obtain ⟨z, hz, -⟩ := hensels_lemma hnorm
  refine ⟨z, ?_⟩
  rw [hF] at hz
  exact sub_eq_zero.mp hz

theorem eq_primesEquiv_symm_two (v : HeightOneSpectrum (𝓞 ℚ)) (hv : (2 : 𝓞 ℚ) ∈ v.asIdeal) :
    v = (Rat.HeightOneSpectrum.primesEquiv (R := 𝓞 ℚ)).symm ⟨2, Nat.prime_two⟩ := by
  apply (Rat.HeightOneSpectrum.primesEquiv (R := 𝓞 ℚ)).injective
  rw [Equiv.apply_symm_apply]
  apply Subtype.ext
  show Rat.HeightOneSpectrum.natGenerator v = 2
  have hdvd : Rat.HeightOneSpectrum.natGenerator v ∣ 2 := by
    rw [Rat.HeightOneSpectrum.natGenerator_dvd_iff]
    have := Ideal.mem_map_of_mem (Rat.IsIntegralClosure.intEquiv (𝓞 ℚ)) hv
    rw [map_ofNat] at this
    exact_mod_cast this
  exact (Nat.prime_dvd_prime_iff_eq (Rat.HeightOneSpectrum.prime_natGenerator v) Nat.prime_two).mp hdvd

theorem main (v : HeightOneSpectrum (𝓞 ℚ)) (hv : (2 : 𝓞 ℚ) ∈ v.asIdeal) (u : ℤ) (hu : (8 : ℤ) ∣ u - 1) :
    ∃ s : v.adicCompletion ℚ, s ^ 2 = algebraMap ℚ (v.adicCompletion ℚ) (u : ℚ) := by
  haveI : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  obtain ⟨z, hz⟩ := exists_sq_eq_padicInt u hu
  have hv' := eq_primesEquiv_symm_two v hv
  subst hv'
  let e := Padic.adicCompletionEquiv (𝓞 ℚ) ⟨2, Nat.prime_two⟩
  refine ⟨e (z : ℚ_[2]), ?_⟩
  rw [← map_pow]
  have hz' : ((z : ℚ_[2])) ^ 2 = algebraMap ℚ ℚ_[2] (u : ℚ) := by
    rw [← PadicInt.coe_pow, hz]
    simp
  rw [hz']
  exact e.toAlgEquiv.commutes (u : ℚ)

end Hensel2Chi

theorem solution
    (v : IsDedekindDomain.HeightOneSpectrum (NumberField.RingOfIntegers ℚ)) (hv : (2 : NumberField.RingOfIntegers ℚ) ∈ v.asIdeal)
    (u : ℤ) (hu : (8 : ℤ) ∣ u - 1) :
    ∃ s : v.adicCompletion ℚ, s ^ 2 = algebraMap ℚ (v.adicCompletion ℚ) (u : ℚ) :=
  Hensel2Chi.main v hv u hu

end S_Rat_exists_sq_eq_adicCompletion_of_eight_dvd_sub_one
end P2MW

-- merged from Theorems/Thm_Rat_exists_sq_eq_adicCompletion_of_eight_dvd_sub_one.lean
section
set_option autoImplicit false

open IsDedekindDomain NumberField

theorem Rat.exists_sq_eq_adicCompletion_of_eight_dvd_sub_one
    (v : HeightOneSpectrum (𝓞 ℚ)) (hv : (2 : 𝓞 ℚ) ∈ v.asIdeal) (u : ℤ) (hu : (8 : ℤ) ∣ u - 1) :
    ∃ s : v.adicCompletion ℚ, s ^ 2 = algebraMap ℚ (v.adicCompletion ℚ) (u : ℚ) := by p2m_exact_reverting @_root_.P2MW.S_Rat_exists_sq_eq_adicCompletion_of_eight_dvd_sub_one.solution

end
