import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PiTensorProduct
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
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
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.PiTensorProduct.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Algebra_exists_forall_add_sub_eq_zero_of_map_mul_of_separabilityElement_tensor

set_option autoImplicit false

universe u v w

open scoped TensorProduct

namespace HKAux

variable {k : Type u} [CommRing k] {Λ : Type v} [Ring Λ] {P : Type w} [AddCommGroup P] [Module k P]

noncomputable def extK (φ : Λ →ₗ[ℤ] P) : k ⊗[ℤ] Λ →ₗ[k] P :=
  TensorProduct.AlgebraTensorModule.lift ((LinearMap.id : k →ₗ[k] k).smulRight φ)

@[scoped simp] theorem extK_tmul (φ : Λ →ₗ[ℤ] P) (c : k) (x : Λ) : extK φ (c ⊗ₜ[ℤ] x) = c • φ x := by
  rw [extK, TensorProduct.AlgebraTensorModule.lift_tmul]
  rfl

end HKAux
p2m_reactivate "P2MW.S_Algebra_exists_forall_add_sub_eq_zero_of_map_mul_of_separabilityElement_tensor.HKAux"

open HKAux in
theorem solution
    (k : Type u) [CommRing k] (Λ : Type v) [Ring Λ]

    (e : (k ⊗[ℤ] Λ) ⊗[k] (k ⊗[ℤ] Λ))
    (he₁ : LinearMap.mul' k (k ⊗[ℤ] Λ) e = 1)
    (he₂ : ∀ x : k ⊗[ℤ] Λ, _root_.TensorProduct.map (LinearMap.mulLeft k x) LinearMap.id e =
      _root_.TensorProduct.map LinearMap.id (LinearMap.mulRight k x) e)

    (M : Type w) [AddCommGroup M] [Module k M]
    (θ : Λ →+* Module.End k M) (ρ : Λᵐᵒᵖ →+* Module.End k M)
    (hθρ : ∀ (x : Λ) (y : Λᵐᵒᵖ), (θ x).comp (ρ y) = (ρ y).comp (θ x))

    (o : Λ →+ M) (ho : ∀ x y : Λ, o (x * y) = θ x (o y) + ρ (MulOpposite.op y) (o x)) :
    ∃ ξ : M, ∀ x : Λ, o x + θ x ξ - ρ (MulOpposite.op x) ξ = 0 := by
  classical

  let δ : k ⊗[ℤ] Λ →ₗ[k] M := extK o.toIntLinearMap
  let Θ : k ⊗[ℤ] Λ →ₗ[k] Module.End k M := extK θ.toAddMonoidHom.toIntLinearMap
  let Ρ : k ⊗[ℤ] Λ →ₗ[k] Module.End k M :=
    extK ((ρ.toAddMonoidHom.comp (MulOpposite.opAddEquiv : Λ ≃+ Λᵐᵒᵖ).toAddMonoidHom).toIntLinearMap)
  have hδ : ∀ (c : k) (x : Λ), δ (c ⊗ₜ[ℤ] x) = c • o x := fun c x => by
    simp only [δ, extK_tmul]; rfl
  have hΘ : ∀ (c : k) (x : Λ), Θ (c ⊗ₜ[ℤ] x) = c • θ x := fun c x => by
    simp only [Θ, extK_tmul]; rfl
  have hΡ : ∀ (c : k) (x : Λ), Ρ (c ⊗ₜ[ℤ] x) = c • ρ (MulOpposite.op x) := fun c x => by
    simp only [Ρ, extK_tmul]; rfl

  have hΡmul : ∀ a b : k ⊗[ℤ] Λ, Ρ (a * b) = Ρ b * Ρ a := by
    intro a b
    induction a using TensorProduct.induction_on with
    | zero => simp
    | add a₁ a₂ h₁ h₂ => simp only [add_mul, map_add, h₁, h₂, mul_add]
    | tmul c x =>
      induction b using TensorProduct.induction_on with
      | zero => simp
      | add b₁ b₂ h₁ h₂ => simp only [mul_add, map_add, h₁, h₂, add_mul]
      | tmul c' y =>
        rw [Algebra.TensorProduct.tmul_mul_tmul, hΡ, hΡ, hΡ, MulOpposite.op_mul, map_mul, smul_mul_smul_comm, mul_comm c' c]
  have hΡone : Ρ 1 = 1 := by
    rw [Algebra.TensorProduct.one_def, hΡ, one_smul, MulOpposite.op_one, map_one]

  have hcomm : ∀ a b : k ⊗[ℤ] Λ, Θ a * Ρ b = Ρ b * Θ a := by
    intro a b
    induction a using TensorProduct.induction_on with
    | zero => simp
    | add a₁ a₂ h₁ h₂ => simp only [map_add, add_mul, mul_add, h₁, h₂]
    | tmul c x =>
      induction b using TensorProduct.induction_on with
      | zero => simp
      | add b₁ b₂ h₁ h₂ => simp only [map_add, add_mul, mul_add, h₁, h₂]
      | tmul c' y =>
        rw [hΘ, hΡ, smul_mul_smul_comm, smul_mul_smul_comm, mul_comm c c']
        congr 1
        exact hθρ x (MulOpposite.op y)

  have hcoc : ∀ a b : k ⊗[ℤ] Λ, δ (a * b) = Θ a (δ b) + Ρ b (δ a) := by
    intro a b
    induction a using TensorProduct.induction_on with
    | zero => simp
    | add a₁ a₂ h₁ h₂ => simp only [add_mul, map_add, h₁, h₂, LinearMap.add_apply]; abel
    | tmul c x =>
      induction b using TensorProduct.induction_on with
      | zero => simp
      | add b₁ b₂ h₁ h₂ => simp only [mul_add, map_add, h₁, h₂, LinearMap.add_apply]; abel
      | tmul c' y =>
        rw [Algebra.TensorProduct.tmul_mul_tmul, hδ, hδ, hδ, hΘ, hΡ, ho, smul_add, LinearMap.smul_apply, LinearMap.smul_apply,
          map_smul, map_smul, smul_smul, smul_smul, mul_comm c' c]

  let B : (k ⊗[ℤ] Λ) →ₗ[k] (k ⊗[ℤ] Λ) →ₗ[k] M := LinearMap.mk₂ k (fun u v => Ρ v (δ u))
    (fun u₁ u₂ v => by rw [map_add, map_add])
    (fun c u v => by rw [map_smul, map_smul])
    (fun u v₁ v₂ => by rw [map_add, LinearMap.add_apply])
    (fun c u v => by rw [map_smul, LinearMap.smul_apply])
  let Φ : (k ⊗[ℤ] Λ) ⊗[k] (k ⊗[ℤ] Λ) →ₗ[k] M := TensorProduct.lift B
  have hΦ : ∀ u v, Φ (u ⊗ₜ[k] v) = Ρ v (δ u) := fun u v => TensorProduct.lift.tmul u v
  obtain ⟨T, hT⟩ := TensorProduct.exists_finset e
  set m' : M := ∑ p ∈ T, Ρ p.2 (δ p.1) with hm'
  have hsum1 : ∑ p ∈ T, p.1 * p.2 = 1 := by
    have h := he₁
    rw [hT, map_sum] at h
    simpa only [LinearMap.mul'_apply] using h

  have key : ∀ a : k ⊗[ℤ] Λ, Θ a m' + δ a = Ρ a m' := by
    intro a
    have hL : Φ (_root_.TensorProduct.map (LinearMap.mulLeft k a) LinearMap.id e) = Θ a m' + δ a := by
      rw [hT, map_sum, map_sum]
      simp only [TensorProduct.map_tmul, LinearMap.mulLeft_apply, LinearMap.id_apply, hΦ, hcoc, map_add]
      rw [Finset.sum_add_distrib]
      congr 1
      · rw [hm', map_sum]
        refine Finset.sum_congr rfl fun p _ => ?_
        rw [← Module.End.mul_apply, ← hcomm, Module.End.mul_apply]
      · have h1 : ∀ p ∈ T, Ρ p.2 (Ρ p.1 (δ a)) = Ρ (p.1 * p.2) (δ a) := by
          intro p _
          rw [hΡmul, Module.End.mul_apply]
        rw [Finset.sum_congr rfl h1, ← LinearMap.sum_apply, ← map_sum, hsum1, hΡone, Module.End.one_apply]
    have hR : Φ (_root_.TensorProduct.map LinearMap.id (LinearMap.mulRight k a) e) = Ρ a m' := by
      rw [hT, map_sum, map_sum]
      simp only [TensorProduct.map_tmul, LinearMap.mulRight_apply, LinearMap.id_apply, hΦ]
      rw [hm', map_sum]
      refine Finset.sum_congr rfl fun p _ => ?_
      rw [hΡmul, Module.End.mul_apply]
    rw [← hL, ← hR, he₂ a]
  refine ⟨m', fun x => ?_⟩
  have hx := key ((1 : k) ⊗ₜ[ℤ] x)
  rw [hΘ, hδ, hΡ, one_smul, one_smul, one_smul] at hx
  rw [← hx]
  abel

end S_Algebra_exists_forall_add_sub_eq_zero_of_map_mul_of_separabilityElement_tensor
end P2MW

-- merged from Theorems/Thm_Algebra_exists_forall_add_sub_eq_zero_of_map_mul_of_separabilityElement_tensor.lean
section
set_option autoImplicit false

universe u v w

open scoped TensorProduct

theorem Algebra.exists_forall_add_sub_eq_zero_of_map_mul_of_separabilityElement_tensor
    (k : Type u) [CommRing k] (Λ : Type v) [Ring Λ]

    (e : (k ⊗[ℤ] Λ) ⊗[k] (k ⊗[ℤ] Λ))
    (he₁ : LinearMap.mul' k (k ⊗[ℤ] Λ) e = 1)
    (he₂ : ∀ x : k ⊗[ℤ] Λ, _root_.TensorProduct.map (LinearMap.mulLeft k x) LinearMap.id e =
      _root_.TensorProduct.map LinearMap.id (LinearMap.mulRight k x) e)

    (M : Type w) [AddCommGroup M] [Module k M]
    (θ : Λ →+* Module.End k M) (ρ : Λᵐᵒᵖ →+* Module.End k M)
    (hθρ : ∀ (x : Λ) (y : Λᵐᵒᵖ), (θ x).comp (ρ y) = (ρ y).comp (θ x))

    (o : Λ →+ M) (ho : ∀ x y : Λ, o (x * y) = θ x (o y) + ρ (MulOpposite.op y) (o x)) :
    ∃ ξ : M, ∀ x : Λ, o x + θ x ξ - ρ (MulOpposite.op x) ξ = 0 := by p2m_exact_reverting @_root_.P2MW.S_Algebra_exists_forall_add_sub_eq_zero_of_map_mul_of_separabilityElement_tensor.solution

end
