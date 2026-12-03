import Mathlib.Algebra.Lie.BaseChange
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.Semilat
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.HopfAlgebra.TensorProduct
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.TensorProduct.DirectLimitFG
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
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.TensorProduct
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Spec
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
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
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
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.TensorProduct
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.HopfAlgebra.Basic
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

namespace P2MW.S_Algebra_TensorProduct_exists_fg_subalgebra_surjective_map_of_surjective_map

set_option autoImplicit false

open TensorProduct

universe u

namespace SurjDescGC3

variable {R A D C : Type u} [CommRing R] [CommRing A] [CommRing D] [CommRing C] [Algebra R A] [Algebra R D] [Algebra R C]
  (φ : D →ₐ[R] C)

theorem rTensor_comp_map (T : Subalgebra R A) (w : ↥T ⊗[R] D) :
    (LinearMap.rTensor C T.val.toLinearMap) (Algebra.TensorProduct.map (AlgHom.id ↥T ↥T) φ w) =
      Algebra.TensorProduct.map (AlgHom.id A A) φ (LinearMap.rTensor D T.val.toLinearMap w) := by
  induction w using TensorProduct.induction_on with
  | zero => simp
  | tmul t d => simp
  | add x y hx hy => simp [map_add, hx, hy]

theorem rTensor_incl_map {T T' : Subalgebra R A} (h : T ≤ T') (w : ↥T ⊗[R] D) :
    (LinearMap.rTensor C (Subalgebra.inclusion h).toLinearMap) (Algebra.TensorProduct.map (AlgHom.id ↥T ↥T) φ w) =
      Algebra.TensorProduct.map (AlgHom.id ↥T' ↥T') φ (LinearMap.rTensor D (Subalgebra.inclusion h).toLinearMap w) := by
  induction w using TensorProduct.induction_on with
  | zero => simp
  | tmul t d => simp
  | add x y hx hy => simp [map_add, hx, hy]

theorem step (hA : Function.Surjective (Algebra.TensorProduct.map (AlgHom.id A A) φ))
    (T₀ : Subalgebra R A) (hT₀ : T₀.FG) (c : C) :
    ∃ (T : Subalgebra R A) (_ : T₀ ≤ T), T.FG ∧
      (1 : ↥T) ⊗ₜ[R] c ∈ Set.range (Algebra.TensorProduct.map (AlgHom.id ↥T ↥T) φ) := by
  classical
  obtain ⟨w, hw⟩ := hA ((1 : A) ⊗ₜ[R] c)
  obtain ⟨T₁, hT₁, ⟨w₁, hw₁⟩⟩ := TensorProduct.Algebra.exists_of_fg w

  let T₂ := T₀ ⊔ T₁
  have hT₂ : T₂.FG := hT₀.sup hT₁
  let w₂ : ↥T₂ ⊗[R] D := LinearMap.rTensor D (Subalgebra.inclusion (le_sup_right : T₁ ≤ T₂)).toLinearMap w₁

  have heq : LinearMap.rTensor C T₂.val.toLinearMap (Algebra.TensorProduct.map (AlgHom.id ↥T₂ ↥T₂) φ w₂) =
      LinearMap.rTensor C T₂.val.toLinearMap ((1 : ↥T₂) ⊗ₜ[R] c) := by
    rw [rTensor_comp_map]
    have : LinearMap.rTensor D T₂.val.toLinearMap w₂ = w := by
      rw [← hw₁]; show (LinearMap.rTensor D T₂.val.toLinearMap) ((LinearMap.rTensor D _) w₁) = _
      rw [← LinearMap.comp_apply, ← LinearMap.rTensor_comp]; rfl
    rw [this, hw]
    simp
  obtain ⟨T, hT₂T, hT, h⟩ := TensorProduct.Algebra.eq_of_fg_of_subtype_eq hT₂ heq
  refine ⟨T, le_sup_left.trans hT₂T, hT, ⟨LinearMap.rTensor D (Subalgebra.inclusion hT₂T).toLinearMap w₂, ?_⟩⟩
  rw [← rTensor_incl_map, h]
  simp

end SurjDescGC3

theorem solution
    {R A D C : Type u} [CommRing R] [CommRing A] [CommRing D] [CommRing C] [Algebra R A] [Algebra R D] [Algebra R C]
    (φ : D →ₐ[R] C) (hφ : φ.toRingHom.FiniteType)
    (hA : Function.Surjective (Algebra.TensorProduct.map (AlgHom.id A A) φ)) (s : Finset A) :
    ∃ (T : Subalgebra R A), T.FG ∧ (↑s : Set A) ⊆ T ∧
      Function.Surjective (Algebra.TensorProduct.map (AlgHom.id ↥T ↥T) φ) := by
  classical
  letI algDC : Algebra D C := φ.toRingHom.toAlgebra
  have hft : Algebra.FiniteType D C := hφ
  obtain ⟨gens, hgens⟩ := hft.out

  have key : ∀ (l : List C), ∃ (T : Subalgebra R A), Algebra.adjoin R (↑s : Set A) ≤ T ∧ T.FG ∧
      ∀ c ∈ l, (1 : ↥T) ⊗ₜ[R] c ∈ Set.range (Algebra.TensorProduct.map (AlgHom.id ↥T ↥T) φ) := by
    intro l
    induction l with
    | nil => exact ⟨Algebra.adjoin R (↑s : Set A), le_rfl, Subalgebra.fg_adjoin_finset _, fun c hc => by simp at hc⟩
    | cons c l ih =>
      obtain ⟨T₀, hsT₀, hT₀, hl⟩ := ih
      obtain ⟨T, hT₀T, hT, hc⟩ := SurjDescGC3.step φ hA T₀ hT₀ c
      refine ⟨T, hsT₀.trans hT₀T, hT, fun c' hc' => ?_⟩
      rcases List.mem_cons.mp hc' with rfl | hmem
      · exact hc
      · obtain ⟨w, hw⟩ := hl c' hmem
        refine ⟨LinearMap.rTensor D (Subalgebra.inclusion hT₀T).toLinearMap w, ?_⟩
        rw [← SurjDescGC3.rTensor_incl_map, hw]; simp
  obtain ⟨T, hsT, hT, hgen⟩ := key gens.toList
  refine ⟨T, hT, fun a ha => hsT (Algebra.subset_adjoin ha), ?_⟩

  let ψ := Algebra.TensorProduct.map (AlgHom.id ↥T ↥T) φ
  have h1c : ∀ c : C, (1 : ↥T) ⊗ₜ[R] c ∈ Set.range ψ := by
    intro c
    have hc : c ∈ Algebra.adjoin D (↑gens : Set C) := by rw [hgens]; trivial
    induction hc using Algebra.adjoin_induction with
    | mem x hx => exact hgen x (Finset.mem_toList.mpr hx)
    | algebraMap d => exact ⟨(1 : ↥T) ⊗ₜ[R] d, by simp [ψ]; rfl⟩
    | add x y _ _ hx hy =>
      obtain ⟨a, ha⟩ := hx; obtain ⟨b, hb⟩ := hy
      exact ⟨a + b, by rw [map_add, ha, hb, TensorProduct.tmul_add]⟩
    | mul x y _ _ hx hy =>
      obtain ⟨a, ha⟩ := hx; obtain ⟨b, hb⟩ := hy
      exact ⟨a * b, by rw [map_mul, ha, hb, Algebra.TensorProduct.tmul_mul_tmul, one_mul]⟩
  intro z
  induction z using TensorProduct.induction_on with
  | zero => exact ⟨0, map_zero _⟩
  | tmul t c =>
    obtain ⟨a, ha⟩ := h1c c
    refine ⟨(t ⊗ₜ[R] (1 : D)) * a, ?_⟩
    rw [map_mul, ha]
    simp [ψ, Algebra.TensorProduct.tmul_mul_tmul]
  | add x y hx hy =>
    obtain ⟨a, ha⟩ := hx; obtain ⟨b, hb⟩ := hy
    exact ⟨a + b, by rw [map_add, ha, hb]⟩

end S_Algebra_TensorProduct_exists_fg_subalgebra_surjective_map_of_surjective_map
end P2MW

-- merged from Theorems/Thm_Algebra_TensorProduct_exists_fg_subalgebra_surjective_map_of_surjective_map.lean
section
set_option autoImplicit false

open TensorProduct

universe u

theorem Algebra.TensorProduct.exists_fg_subalgebra_surjective_map_of_surjective_map
    {R A D C : Type u} [CommRing R] [CommRing A] [CommRing D] [CommRing C] [Algebra R A] [Algebra R D] [Algebra R C]
    (φ : D →ₐ[R] C) (hφ : φ.toRingHom.FiniteType)
    (hA : Function.Surjective (Algebra.TensorProduct.map (AlgHom.id A A) φ)) (s : Finset A) :
    ∃ (T : Subalgebra R A), T.FG ∧ (↑s : Set A) ⊆ T ∧
      Function.Surjective (Algebra.TensorProduct.map (AlgHom.id ↥T ↥T) φ) := by p2m_exact_reverting @_root_.P2MW.S_Algebra_TensorProduct_exists_fg_subalgebra_surjective_map_of_surjective_map.solution

end
