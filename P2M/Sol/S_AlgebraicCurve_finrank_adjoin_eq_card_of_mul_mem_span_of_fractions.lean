import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Algebra.Basic
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Topology.Category.LightProfinite.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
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
import Mathlib.Analysis.Normed.Module.WeakDual
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Limits.Shapes.Countable
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.PiTensorProduct.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.AsLimit
import Mathlib.Topology.Category.Profinite.CofilteredLimit
import Mathlib.Topology.ClopenBox
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicCurve_finrank_adjoin_eq_card_of_mul_mem_span_of_fractions

set_option autoImplicit false

open Polynomial

universe u v

namespace AlgebraicCurve
namespace FinrankOrder

variable {k : Type u} {E : Type v} [Field k] [Field E] [Algebra k E] {n : ℕ}
  (y : E) (s : Fin n → E)

theorem aeval_mem_adjoin (c : k[X]) :
    Polynomial.aeval y c ∈ IntermediateField.adjoin k ({y} : Set E) := by
  refine IntermediateField.algebra_adjoin_le_adjoin k _ ?_
  rw [Algebra.adjoin_singleton_eq_range_aeval]
  exact ⟨c, rfl⟩

theorem linearIndependent_algebraAdjoin
    (hind : ∀ c : Fin n → k[X], ∑ i, Polynomial.aeval y (c i) * s i = 0 → c = 0) :
    LinearIndependent (Algebra.adjoin k ({y} : Set E)) s := by
  rw [Fintype.linearIndependent_iff]
  intro g hsum i
  have hg : ∀ i, ∃ p : k[X], Polynomial.aeval y p = (g i : E) := fun i => by
    have h : (g i : E) ∈ (Polynomial.aeval (R := k) y).range := by
      rw [← Algebra.adjoin_singleton_eq_range_aeval]; exact (g i).2
    exact (AlgHom.mem_range _).1 h
  choose p hp using hg
  have hsum' : ∑ i, Polynomial.aeval y (p i) * s i = 0 := by
    rw [← hsum]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [hp i, Subalgebra.smul_def, smul_eq_mul]
  have := congrFun (hind p hsum') i
  apply Subtype.ext
  rw [← hp i, this]
  simp

open scoped IntermediateField.algebraAdjoinAdjoin in

theorem linearIndependent_adjoin
    (hind : ∀ c : Fin n → k[X], ∑ i, Polynomial.aeval y (c i) * s i = 0 → c = 0) :
    LinearIndependent (IntermediateField.adjoin k ({y} : Set E)) s :=
  (LinearIndependent.iff_fractionRing (Algebra.adjoin k ({y} : Set E))
    (IntermediateField.adjoin k ({y} : Set E))).mp (linearIndependent_algebraAdjoin y s hind)

theorem mul_mem_span
    (hmul : ∀ i j, ∃ c : Fin n → k[X], s i * s j = ∑ l, Polynomial.aeval y (c l) * s l)
    {a b : E}
    (ha : a ∈ Submodule.span (IntermediateField.adjoin k ({y} : Set E)) (Set.range s))
    (hb : b ∈ Submodule.span (IntermediateField.adjoin k ({y} : Set E)) (Set.range s)) :
    a * b ∈ Submodule.span (IntermediateField.adjoin k ({y} : Set E)) (Set.range s) := by
  set K₀ := IntermediateField.adjoin k ({y} : Set E)
  obtain ⟨α, rfl⟩ := (Submodule.mem_span_range_iff_exists_fun K₀).mp ha
  obtain ⟨β, rfl⟩ := (Submodule.mem_span_range_iff_exists_fun K₀).mp hb
  rw [Finset.sum_mul]
  refine Submodule.sum_mem _ fun i _ => ?_
  rw [Finset.mul_sum]
  refine Submodule.sum_mem _ fun j _ => ?_
  have : α i • s i * (β j • s j) = (α i * β j) • (s i * s j) := by
    simp only [IntermediateField.smul_def, smul_eq_mul, IntermediateField.coe_mul]
    ring
  rw [this]
  refine Submodule.smul_mem _ _ ?_
  obtain ⟨c, hc⟩ := hmul i j
  rw [hc]
  refine Submodule.sum_mem _ fun l _ => ?_
  have : Polynomial.aeval y (c l) * s l = (⟨Polynomial.aeval y (c l), aeval_mem_adjoin y (c l)⟩ : K₀) • s l := by
    rw [IntermediateField.smul_def, smul_eq_mul]
  rw [this]
  exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨l, rfl⟩)

theorem span_eq_top
    (hmul : ∀ i j, ∃ c : Fin n → k[X], s i * s j = ∑ l, Polynomial.aeval y (c l) * s l)
    (hfrac : ∀ z : E, ∃ cu cv : Fin n → k[X],
      ∑ i, Polynomial.aeval y (cv i) * s i ≠ 0 ∧
        z * ∑ i, Polynomial.aeval y (cv i) * s i = ∑ i, Polynomial.aeval y (cu i) * s i) :
    Submodule.span (IntermediateField.adjoin k ({y} : Set E)) (Set.range s) = ⊤ := by
  set K₀ := IntermediateField.adjoin k ({y} : Set E)
  set W : Submodule K₀ E := Submodule.span K₀ (Set.range s) with hW

  have hpolyW : ∀ c : Fin n → k[X], ∑ i, Polynomial.aeval y (c i) * s i ∈ W := by
    intro c
    refine Submodule.sum_mem _ fun i _ => ?_
    have : Polynomial.aeval y (c i) * s i = (⟨Polynomial.aeval y (c i), aeval_mem_adjoin y (c i)⟩ : K₀) • s i := by
      rw [IntermediateField.smul_def, smul_eq_mul]
    rw [this]
    exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨i, rfl⟩)
  haveI : FiniteDimensional K₀ W := FiniteDimensional.span_of_finite K₀ (Set.finite_range s)

  have hsurj : ∀ v ∈ W, v ≠ 0 → ∀ w ∈ W, ∃ t ∈ W, v * t = w := by
    intro v hv hv0 w hw
    let φ : W →ₗ[K₀] W :=
      { toFun := fun t => ⟨v * t, mul_mem_span y s hmul hv t.2⟩
        map_add' := fun a b => by
          apply Subtype.ext
          simp [mul_add]
        map_smul' := fun c a => by
          apply Subtype.ext
          simp [IntermediateField.smul_def, smul_eq_mul, mul_left_comm] }
    have hinj : Function.Injective φ := by
      intro a b hab
      have : v * (a : E) = v * (b : E) := congrArg (fun z : W => (z : E)) hab
      exact Subtype.ext (mul_left_cancel₀ hv0 this)
    have hs : Function.Surjective φ := LinearMap.surjective_of_injective hinj
    obtain ⟨t, ht⟩ := hs ⟨w, hw⟩
    exact ⟨t, t.2, congrArg (fun z : W => (z : E)) ht⟩
  rw [eq_top_iff]
  rintro z -
  obtain ⟨cu, cv, hv0, hz⟩ := hfrac z
  set u := ∑ i, Polynomial.aeval y (cu i) * s i
  set v := ∑ i, Polynomial.aeval y (cv i) * s i
  have hu : u ∈ W := hpolyW cu
  have hv : v ∈ W := hpolyW cv

  obtain ⟨t₁, ht₁, hvt₁⟩ := hsurj v hv hv0 v hv
  have h1 : t₁ = 1 := by
    have : v * t₁ = v * 1 := by rw [hvt₁, mul_one]
    exact mul_left_cancel₀ hv0 this
  obtain ⟨t, ht, hvt⟩ := hsurj v hv hv0 t₁ ht₁
  rw [h1] at hvt
  have htinv : t = v⁻¹ := by
    have := congrArg (fun w => v⁻¹ * w) hvt
    simp only [← mul_assoc, inv_mul_cancel₀ hv0, one_mul, mul_one] at this
    exact this
  have hz' : z = u * t := by
    rw [htinv]
    field_simp
    exact hz
  rw [hz']
  exact mul_mem_span y s hmul hu ht

end AlgebraicCurve.FinrankOrder

open AlgebraicCurve.FinrankOrder in
theorem solution
    {k : Type u} {E : Type v} [Field k] [Field E] [Algebra k E] {n : ℕ}
    (y : E) (s : Fin n → E)
    (hmul : ∀ i j, ∃ c : Fin n → k[X], s i * s j = ∑ l, Polynomial.aeval y (c l) * s l)
    (hind : ∀ c : Fin n → k[X], ∑ i, Polynomial.aeval y (c i) * s i = 0 → c = 0)
    (hfrac : ∀ z : E, ∃ cu cv : Fin n → k[X],
      ∑ i, Polynomial.aeval y (cv i) * s i ≠ 0 ∧
        z * ∑ i, Polynomial.aeval y (cv i) * s i = ∑ i, Polynomial.aeval y (cu i) * s i) :
    FiniteDimensional (IntermediateField.adjoin k ({y} : Set E)) E ∧
      Module.finrank (IntermediateField.adjoin k ({y} : Set E)) E = n := by
  have hli := linearIndependent_adjoin y s hind
  have hsp := span_eq_top y s hmul hfrac
  let b : Module.Basis (Fin n) (IntermediateField.adjoin k ({y} : Set E)) E :=
    Module.Basis.mk hli (le_of_eq hsp.symm)
  exact ⟨Module.Finite.of_basis b, by rw [Module.finrank_eq_card_basis b, Fintype.card_fin]⟩

end S_AlgebraicCurve_finrank_adjoin_eq_card_of_mul_mem_span_of_fractions
end P2MW

-- merged from Theorems/Thm_AlgebraicCurve_finrank_adjoin_eq_card_of_mul_mem_span_of_fractions.lean
section
set_option autoImplicit false

open Polynomial

universe u v

theorem AlgebraicCurve.finrank_adjoin_eq_card_of_mul_mem_span_of_fractions
    {k : Type u} {E : Type v} [Field k] [Field E] [Algebra k E] {n : ℕ}
    (y : E) (s : Fin n → E)
    (hmul : ∀ i j, ∃ c : Fin n → k[X], s i * s j = ∑ l, Polynomial.aeval y (c l) * s l)
    (hind : ∀ c : Fin n → k[X], ∑ i, Polynomial.aeval y (c i) * s i = 0 → c = 0)
    (hfrac : ∀ z : E, ∃ cu cv : Fin n → k[X],
      ∑ i, Polynomial.aeval y (cv i) * s i ≠ 0 ∧
        z * ∑ i, Polynomial.aeval y (cv i) * s i = ∑ i, Polynomial.aeval y (cu i) * s i) :
    FiniteDimensional (IntermediateField.adjoin k ({y} : Set E)) E ∧
      Module.finrank (IntermediateField.adjoin k ({y} : Set E)) E = n := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicCurve_finrank_adjoin_eq_card_of_mul_mem_span_of_fractions.solution

end
