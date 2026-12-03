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
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.Lemmas
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.HeightOneSpectrum
import Mathlib.NumberTheory.Padics.Hensel
import Mathlib.NumberTheory.Padics.ValuativeRel
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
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
import Mathlib.CategoryTheory.Limits.Filtered
import Mathlib.CategoryTheory.MarkovCategory.Basic
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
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
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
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
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Rat_exists_sq_eq_adicCompletion_of_isSquare_zmod_of_odd

set_option autoImplicit false

open IsDedekindDomain NumberField Polynomial

namespace HenselOddChi

theorem exists_sq_eq_padicInt (p : ℕ) [hp : Fact p.Prime] (hp2 : p ≠ 2) (u : ℤ) (hu : ¬ (p : ℤ) ∣ u)
    (hsq : IsSquare (u : ZMod p)) : ∃ z : ℤ_[p], z ^ 2 = (u : ℤ_[p]) := by

  obtain ⟨tbar, htbar⟩ := hsq
  obtain ⟨t, rfl⟩ := ZMod.intCast_surjective tbar
  have hdvd : (p : ℤ) ∣ t * t - u := by
    rw [← ZMod.intCast_zmod_eq_zero_iff_dvd]
    push_cast
    rw [← htbar]; ring
  have hpt : ¬ (p : ℤ) ∣ t := by
    intro h
    apply hu
    have htt : (p : ℤ) ∣ t * t := dvd_mul_of_dvd_left h t
    have : u = t * t - (t * t - u) := by ring
    rw [this]
    exact dvd_sub htt hdvd
  let F : Polynomial ℤ := X ^ 2 - C u
  have hF : ∀ a : ℤ_[p], F.aeval a = a ^ 2 - (u : ℤ_[p]) := by intro a; simp [F]
  have hF' : ∀ a : ℤ_[p], F.derivative.aeval a = 2 * a := by
    intro a
    have hd : F.derivative = C (2 : ℤ) * X := by
      simp only [F, derivative_sub, derivative_X_pow, derivative_C, sub_zero, Nat.cast_ofNat, pow_one]
      norm_num
    rw [hd, map_mul, aeval_C, aeval_X, eq_intCast]
    push_cast
    rfl
  have hnorm : ‖F.aeval (t : ℤ_[p])‖ < ‖F.derivative.aeval (t : ℤ_[p])‖ ^ 2 := by
    rw [hF, hF']
    have h1 : ‖(t : ℤ_[p]) ^ 2 - (u : ℤ_[p])‖ < 1 := by
      have : ((t : ℤ_[p]) ^ 2 - (u : ℤ_[p])) = ((t * t - u : ℤ) : ℤ_[p]) := by push_cast; ring
      rw [this, PadicInt.norm_int_lt_one_iff_dvd]
      exact hdvd
    have h2 : ‖(2 : ℤ_[p]) * (t : ℤ_[p])‖ = 1 := by
      have : ((2 : ℤ_[p]) * (t : ℤ_[p])) = ((2 * t : ℤ) : ℤ_[p]) := by push_cast; ring
      rw [this]

      have hn : ¬ (p : ℤ) ∣ 2 * t := by
        intro h
        rcases (Int.Prime.dvd_mul' hp.out h) with h | h
        · have : (p : ℤ) ∣ 2 := h
          have hp2' : p ∣ 2 := by exact_mod_cast this
          exact hp2 ((Nat.prime_dvd_prime_iff_eq hp.out Nat.prime_two).mp hp2')
        · exact hpt h
      have hle := PadicInt.norm_le_one ((2 * t : ℤ) : ℤ_[p])
      have hlt : ¬ ‖((2 * t : ℤ) : ℤ_[p])‖ < 1 := by rw [PadicInt.norm_int_lt_one_iff_dvd]; exact hn
      exact le_antisymm hle (not_lt.mp hlt)
    rw [h2, one_pow]
    exact h1
  obtain ⟨z, hz, -⟩ := hensels_lemma hnorm
  refine ⟨z, ?_⟩
  rw [hF] at hz
  exact sub_eq_zero.mp hz

theorem eq_primesEquiv_symm (p : ℕ) (hp : p.Prime) (v : HeightOneSpectrum (𝓞 ℚ)) (hv : (p : 𝓞 ℚ) ∈ v.asIdeal) :
    v = (Rat.HeightOneSpectrum.primesEquiv (R := 𝓞 ℚ)).symm ⟨p, hp⟩ := by
  apply (Rat.HeightOneSpectrum.primesEquiv (R := 𝓞 ℚ)).injective
  rw [Equiv.apply_symm_apply]
  apply Subtype.ext
  show Rat.HeightOneSpectrum.natGenerator v = p
  have hdvd : Rat.HeightOneSpectrum.natGenerator v ∣ p := by
    rw [Rat.HeightOneSpectrum.natGenerator_dvd_iff]
    have := Ideal.mem_map_of_mem (Rat.IsIntegralClosure.intEquiv (𝓞 ℚ)) hv
    rw [map_natCast] at this
    exact_mod_cast this
  exact (Nat.prime_dvd_prime_iff_eq (Rat.HeightOneSpectrum.prime_natGenerator v) hp).mp hdvd

theorem main (p : ℕ) (hp : p.Prime) (hp2 : p ≠ 2) (v : HeightOneSpectrum (𝓞 ℚ)) (hv : (p : 𝓞 ℚ) ∈ v.asIdeal)
    (u : ℤ) (hu : ¬ (p : ℤ) ∣ u) (hsq : IsSquare (u : ZMod p)) :
    ∃ s : v.adicCompletion ℚ, s ^ 2 = algebraMap ℚ (v.adicCompletion ℚ) (u : ℚ) := by
  haveI : Fact p.Prime := ⟨hp⟩
  obtain ⟨z, hz⟩ := exists_sq_eq_padicInt p hp2 u hu hsq
  have hv' := eq_primesEquiv_symm p hp v hv
  subst hv'
  let e := Padic.adicCompletionEquiv (𝓞 ℚ) ⟨p, hp⟩
  refine ⟨e (z : ℚ_[p]), ?_⟩
  rw [← map_pow]
  have hz' : ((z : ℚ_[p])) ^ 2 = algebraMap ℚ ℚ_[p] (u : ℚ) := by
    rw [← PadicInt.coe_pow, hz]
    simp
  rw [hz']
  exact e.toAlgEquiv.commutes (u : ℚ)

end HenselOddChi

theorem solution
    (p : ℕ) (hp : p.Prime) (hp2 : p ≠ 2) (v : IsDedekindDomain.HeightOneSpectrum (NumberField.RingOfIntegers ℚ))
    (hv : (p : NumberField.RingOfIntegers ℚ) ∈ v.asIdeal)
    (u : ℤ) (hu : ¬ (p : ℤ) ∣ u) (hsq : IsSquare (u : ZMod p)) :
    ∃ s : v.adicCompletion ℚ, s ^ 2 = algebraMap ℚ (v.adicCompletion ℚ) (u : ℚ) :=
  HenselOddChi.main p hp hp2 v hv u hu hsq

end S_Rat_exists_sq_eq_adicCompletion_of_isSquare_zmod_of_odd
end P2MW

-- merged from Theorems/Thm_Rat_exists_sq_eq_adicCompletion_of_isSquare_zmod_of_odd.lean
section
set_option autoImplicit false

open IsDedekindDomain NumberField

theorem Rat.exists_sq_eq_adicCompletion_of_isSquare_zmod_of_odd
    (p : ℕ) (hp : p.Prime) (hp2 : p ≠ 2) (v : HeightOneSpectrum (𝓞 ℚ)) (hv : (p : 𝓞 ℚ) ∈ v.asIdeal)
    (u : ℤ) (hu : ¬ (p : ℤ) ∣ u) (hsq : IsSquare (u : ZMod p)) :
    ∃ s : v.adicCompletion ℚ, s ^ 2 = algebraMap ℚ (v.adicCompletion ℚ) (u : ℚ) := by p2m_exact_reverting @_root_.P2MW.S_Rat_exists_sq_eq_adicCompletion_of_isSquare_zmod_of_odd.solution

end
