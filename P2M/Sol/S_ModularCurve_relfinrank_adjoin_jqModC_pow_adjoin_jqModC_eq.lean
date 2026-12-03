import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.Relrank
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.CMField
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.CategoryTheory.Category.Bipointed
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
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.Commutator.Finite
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.Cyclotomic.Embeddings
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.NumberField.Units.Regulator
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.PowerSeries.PiTopology
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_ModularCurve_JqCoeff
import Theorems.Thm_ModularCurve_transcendental_jqModC
namespace P2MW.S_ModularCurve_relfinrank_adjoin_jqModC_pow_adjoin_jqModC_eq

set_option autoImplicit false

namespace FrobDegE96

open Polynomial IntermediateField

variable {κ E : Type*} [Field κ] [Field E] [Algebra κ E]

theorem not_mem_adjoin_pow {t : E} (ht : Transcendental κ t) {p : ℕ} (hp : 2 ≤ p) :
    t ∉ IntermediateField.adjoin κ ({t ^ p} : Set E) := by
  intro hmem
  rw [IntermediateField.mem_adjoin_simple_iff] at hmem
  obtain ⟨f, g, hfg⟩ := hmem
  have hp0 : 0 < p := by omega
  by_cases hg : Polynomial.aeval (t ^ p) g = 0
  · rw [hg, div_zero] at hfg
    exact ht (hfg ▸ isAlgebraic_zero)
  · have h1 : t * Polynomial.aeval (t ^ p) g = Polynomial.aeval (t ^ p) f := (eq_div_iff hg).mp hfg
    have h2 : Polynomial.aeval t (X * expand κ p g) = Polynomial.aeval t (expand κ p f) := by
      rw [map_mul, aeval_X, expand_aeval, expand_aeval, h1]
    have hinj : Function.Injective (Polynomial.aeval t : κ[X] →ₐ[κ] E) :=
      transcendental_iff_injective.mp ht
    have h3 : X * expand κ p g = expand κ p f := hinj h2
    have hg0 : g ≠ 0 := by rintro rfl; exact hg (by simp)
    have hexp : expand κ p g ≠ 0 := fun h => hg0 ((expand_eq_zero hp0).mp h)
    have hdeg := congrArg Polynomial.natDegree h3
    rw [natDegree_X_mul hexp, natDegree_expand, natDegree_expand] at hdeg

    have hmod := congrArg (· % p) hdeg
    simp only [Nat.mul_mod_left, Nat.mul_add_mod'] at hmod
    rw [Nat.mod_eq_of_lt (by omega : 1 < p)] at hmod
    exact one_ne_zero hmod

theorem relfinrank_adjoin_pow_eq (t : E) (ht : Transcendental κ t) (p : ℕ) [hp : Fact p.Prime] [CharP κ p] :
    IntermediateField.relfinrank (IntermediateField.adjoin κ ({t ^ p} : Set E))
      (IntermediateField.adjoin κ ({t} : Set E)) = p := by
  haveI : CharP E p := charP_of_injective_algebraMap (algebraMap κ E).injective p
  set S : IntermediateField κ E := IntermediateField.adjoin κ ({t ^ p} : Set E) with hS
  have htS : t ^ p ∈ S := IntermediateField.mem_adjoin_simple_self κ (t ^ p)
  have hle : S ≤ IntermediateField.adjoin κ ({t} : Set E) :=
    IntermediateField.adjoin_simple_le_iff.mpr (pow_mem (IntermediateField.mem_adjoin_simple_self κ t) p)
  rw [IntermediateField.relfinrank_eq_finrank_of_le hle]

  have hext : IntermediateField.extendScalars hle = IntermediateField.adjoin ↥S ({t} : Set E) := by
    apply le_antisymm
    · intro x hx
      rw [IntermediateField.mem_extendScalars] at hx
      have hsub : IntermediateField.adjoin κ ({t} : Set E) ≤
          (IntermediateField.adjoin ↥S ({t} : Set E)).restrictScalars κ :=
        IntermediateField.adjoin_le_iff.mpr
          (Set.singleton_subset_iff.mpr (IntermediateField.mem_adjoin_simple_self (↥S) t))
      exact hsub hx
    · exact IntermediateField.adjoin_le_iff.mpr
        (Set.singleton_subset_iff.mpr
          ((IntermediateField.mem_extendScalars hle).mpr (IntermediateField.mem_adjoin_simple_self κ t)))
  rw [hext]

  set s : ↥S := ⟨t ^ p, htS⟩ with hs
  have hnot : t ∉ S := not_mem_adjoin_pow ht hp.out.two_le
  have hirr : Irreducible (X ^ p - C s : (↥S)[X]) := by
    apply X_pow_sub_C_irreducible_of_prime hp.out
    intro b hb
    have hb' : ((b : E)) ^ p = t ^ p := by
      have := congrArg (fun z : ↥S => (z : E)) hb
      simpa using this
    have hbt : ((b : E) - t) ^ p = 0 := by rw [sub_pow_char, hb', sub_self]
    have hbt' : (b : E) = t := sub_eq_zero.mp (pow_eq_zero_iff (hp.out.ne_zero) |>.mp hbt)
    exact hnot (hbt' ▸ b.2)
  have hmonic : (X ^ p - C s : (↥S)[X]).Monic := monic_X_pow_sub_C s hp.out.ne_zero
  have haeval : Polynomial.aeval t (X ^ p - C s : (↥S)[X]) = 0 := by
    simp [hs, sub_self]
  have hint : IsIntegral (↥S) t := ⟨X ^ p - C s, hmonic, by simpa using haeval⟩
  rw [IntermediateField.adjoin.finrank hint, ← minpoly.eq_of_irreducible_of_monic hirr haeval hmonic,
    natDegree_X_pow_sub_C]

end FrobDegE96

theorem solution
    (κ : Type) [Field κ] (p : ℕ) [Fact p.Prime] [CharP κ p] :
    IntermediateField.relfinrank
        (IntermediateField.adjoin κ ({ModularCurve.jqModC κ ^ p} : Set (LaurentSeries κ)))
        (IntermediateField.adjoin κ ({ModularCurve.jqModC κ} : Set (LaurentSeries κ))) = p :=
  FrobDegE96.relfinrank_adjoin_pow_eq (ModularCurve.jqModC κ) (ModularCurve.transcendental_jqModC κ) p
