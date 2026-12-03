import Mathlib.Algebra.Category.CoalgCat.ComonEquivalence
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quandle
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Group.Affine
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.Normed.Unbundled.AlgebraNorm
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Coalgebra.CoassocSimps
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CoalgCat.Basic
import Mathlib.Algebra.Category.CommHopfAlgCat
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Morphisms.FiniteType
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Unbundled.RingSeminorm
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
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
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_HopfAlgebra_exists_finiteFlat_model_prod

open scoped TensorProduct

set_option synthInstance.maxHeartbeats 1600000
set_option maxHeartbeats 3200000

theorem solution
    {R : Type} [CommRing R] {L : Type} [CommRing L] [Algebra R L]
    {Γ : Type} [Group Γ] [MulSemiringAction Γ L] [SMulCommClass Γ R L]
    {M₁ M₂ : Type} [AddCommGroup M₁] [AddCommGroup M₂] [DistribMulAction Γ M₁] [DistribMulAction Γ M₂]
    (H₁ : Type) [CommRing H₁] [HopfAlgebra R H₁] [Module.Finite R H₁] [Module.Flat R H₁]
    [Coalgebra.IsCocomm R H₁]
    (e₁ : WithConv (H₁ →ₐ[R] L) ≃ M₁)
    (he₁_add : ∀ f g, e₁ (f * g) = e₁ f + e₁ g)
    (he₁_act : ∀ (σ : Γ) (f g : WithConv (H₁ →ₐ[R] L)), (∀ x : H₁, g x = σ • (f x)) → e₁ g = σ • (e₁ f))
    (H₂ : Type) [CommRing H₂] [HopfAlgebra R H₂] [Module.Finite R H₂] [Module.Flat R H₂]
    [Coalgebra.IsCocomm R H₂]
    (e₂ : WithConv (H₂ →ₐ[R] L) ≃ M₂)
    (he₂_add : ∀ f g, e₂ (f * g) = e₂ f + e₂ g)
    (he₂_act : ∀ (σ : Γ) (f g : WithConv (H₂ →ₐ[R] L)), (∀ x : H₂, g x = σ • (f x)) → e₂ g = σ • (e₂ f)) :
    ∃ (H : Type) (_ : CommRing H) (_ : HopfAlgebra R H),
      Module.Finite R H ∧ Module.Flat R H ∧ Coalgebra.IsCocomm R H ∧
      ∃ e : WithConv (H →ₐ[R] L) ≃ M₁ × M₂,
        (∀ f g, e (f * g) = e f + e g) ∧
        ∀ (σ : Γ) (f g : WithConv (H →ₐ[R] L)), (∀ x : H, g x = σ • (f x)) → e g = σ • (e f) := by
  classical
  refine ⟨H₁ ⊗[R] H₂, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance, ?_⟩

  let fwd : WithConv ((H₁ ⊗[R] H₂) →ₐ[R] L) → M₁ × M₂ := fun F =>
    (e₁ (WithConv.toConv ((WithConv.ofConv F).comp Algebra.TensorProduct.includeLeft)),
      e₂ (WithConv.toConv ((WithConv.ofConv F).comp Algebra.TensorProduct.includeRight)))
  let bwd : M₁ × M₂ → WithConv ((H₁ ⊗[R] H₂) →ₐ[R] L) := fun m =>
    WithConv.toConv (Algebra.TensorProduct.lift (WithConv.ofConv (e₁.symm m.1)) (WithConv.ofConv (e₂.symm m.2))
      (fun _ _ => Commute.all _ _))
  have hfb : ∀ F, bwd (fwd F) = F := by
    intro F
    simp only [fwd, bwd, Equiv.symm_apply_apply, WithConv.ofConv_toConv]
    congr 1
    apply Algebra.TensorProduct.ext'
    intro a b
    rw [Algebra.TensorProduct.lift_tmul, AlgHom.comp_apply, AlgHom.comp_apply,
      Algebra.TensorProduct.includeLeft_apply, Algebra.TensorProduct.includeRight_apply, ← map_mul,
      Algebra.TensorProduct.tmul_mul_tmul, mul_one, one_mul]
  have hbf : ∀ m, fwd (bwd m) = m := by
    intro m
    simp only [fwd, bwd, WithConv.ofConv_toConv]
    have h1 : (Algebra.TensorProduct.lift (WithConv.ofConv (e₁.symm m.1)) (WithConv.ofConv (e₂.symm m.2))
        (fun _ _ => Commute.all _ _)).comp Algebra.TensorProduct.includeLeft = WithConv.ofConv (e₁.symm m.1) := by
      apply AlgHom.ext; intro a
      simp [Algebra.TensorProduct.lift_tmul]
    have h2 : (Algebra.TensorProduct.lift (WithConv.ofConv (e₁.symm m.1)) (WithConv.ofConv (e₂.symm m.2))
        (fun _ _ => Commute.all _ _)).comp Algebra.TensorProduct.includeRight = WithConv.ofConv (e₂.symm m.2) := by
      apply AlgHom.ext; intro b
      simp [Algebra.TensorProduct.lift_tmul]
    rw [h1, h2, WithConv.toConv_ofConv, WithConv.toConv_ofConv, Equiv.apply_symm_apply, Equiv.apply_symm_apply]
  let e : WithConv ((H₁ ⊗[R] H₂) →ₐ[R] L) ≃ M₁ × M₂ := ⟨fwd, bwd, hfb, hbf⟩
  refine ⟨e, ?_, ?_⟩
  ·
    intro F G
    show fwd (F * G) = fwd F + fwd G
    simp only [fwd, Prod.mk_add_mk, ← he₁_add, ← he₂_add]
    congr 1
    · congr 1

      apply congrArg WithConv.toConv ?_ |>.trans (WithConv.toConv_ofConv _)
      apply AlgHom.ext
      intro h
      let 𝓡 := Coalgebra.Repr.arbitrary R h

      let 𝓡' : Coalgebra.Repr R (h ⊗ₜ[R] (1 : H₂)) _ :=
        { index := 𝓡.index
          left := fun i => 𝓡.left i ⊗ₜ 1
          right := fun i => 𝓡.right i ⊗ₜ 1
          eq := by
            rw [TensorProduct.comul_tmul, Bialgebra.comul_one, Algebra.TensorProduct.one_def, ← 𝓡.eq,
              TensorProduct.sum_tmul, map_sum]
            exact Finset.sum_congr rfl fun i _ => by
              simp only [TensorProduct.AlgebraTensorModule.tensorTensorTensorComm_tmul] }
      have hL : (F * G).ofConv (h ⊗ₜ (1 : H₂)) =
          ∑ i ∈ 𝓡.index, F.ofConv (𝓡.left i ⊗ₜ 1) * G.ofConv (𝓡.right i ⊗ₜ 1) := by
        have key := AlgHom.toLinearMap_convMul F G
        have := congrArg (fun Lm => (WithConv.ofConv Lm) (h ⊗ₜ[R] (1 : H₂))) key
        simpa [Coalgebra.Repr.convMul_apply 𝓡'] using this
      have hR : (WithConv.toConv ((WithConv.ofConv F).comp Algebra.TensorProduct.includeLeft) *
          WithConv.toConv ((WithConv.ofConv G).comp Algebra.TensorProduct.includeLeft)).ofConv h =
          ∑ i ∈ 𝓡.index, F.ofConv (𝓡.left i ⊗ₜ 1) * G.ofConv (𝓡.right i ⊗ₜ 1) := by
        have key := AlgHom.toLinearMap_convMul
          (WithConv.toConv ((WithConv.ofConv F).comp Algebra.TensorProduct.includeLeft))
          (WithConv.toConv ((WithConv.ofConv G).comp Algebra.TensorProduct.includeLeft))
        have := congrArg (fun Lm => (WithConv.ofConv Lm) h) key
        simpa [Coalgebra.Repr.convMul_apply 𝓡] using this
      show (F * G).ofConv (h ⊗ₜ[R] (1 : H₂)) = _
      rw [hL, hR]
    · congr 1
      apply congrArg WithConv.toConv ?_ |>.trans (WithConv.toConv_ofConv _)
      apply AlgHom.ext
      intro h
      let 𝓡 := Coalgebra.Repr.arbitrary R h
      let 𝓡' : Coalgebra.Repr R ((1 : H₁) ⊗ₜ[R] h) _ :=
        { index := 𝓡.index
          left := fun i => 1 ⊗ₜ 𝓡.left i
          right := fun i => 1 ⊗ₜ 𝓡.right i
          eq := by
            rw [TensorProduct.comul_tmul, Bialgebra.comul_one, Algebra.TensorProduct.one_def, ← 𝓡.eq,
              TensorProduct.tmul_sum, map_sum]
            exact Finset.sum_congr rfl fun i _ => by
              simp only [TensorProduct.AlgebraTensorModule.tensorTensorTensorComm_tmul] }
      have hL : (F * G).ofConv ((1 : H₁) ⊗ₜ h) =
          ∑ i ∈ 𝓡.index, F.ofConv (1 ⊗ₜ 𝓡.left i) * G.ofConv (1 ⊗ₜ 𝓡.right i) := by
        have key := AlgHom.toLinearMap_convMul F G
        have := congrArg (fun Lm => (WithConv.ofConv Lm) ((1 : H₁) ⊗ₜ[R] h)) key
        simpa [Coalgebra.Repr.convMul_apply 𝓡'] using this
      have hR : (WithConv.toConv ((WithConv.ofConv F).comp Algebra.TensorProduct.includeRight) *
          WithConv.toConv ((WithConv.ofConv G).comp Algebra.TensorProduct.includeRight)).ofConv h =
          ∑ i ∈ 𝓡.index, F.ofConv (1 ⊗ₜ 𝓡.left i) * G.ofConv (1 ⊗ₜ 𝓡.right i) := by
        have key := AlgHom.toLinearMap_convMul
          (WithConv.toConv ((WithConv.ofConv F).comp Algebra.TensorProduct.includeRight))
          (WithConv.toConv ((WithConv.ofConv G).comp Algebra.TensorProduct.includeRight))
        have := congrArg (fun Lm => (WithConv.ofConv Lm) h) key
        simpa [Coalgebra.Repr.convMul_apply 𝓡] using this
      show (F * G).ofConv ((1 : H₁) ⊗ₜ[R] h) = _
      rw [hL, hR]
  ·
    intro σ F G hFG
    show fwd G = σ • fwd F
    simp only [fwd, Prod.smul_mk]
    congr 1
    · apply he₁_act
      intro x
      exact hFG _
    · apply he₂_act
      intro x
      exact hFG _

end S_HopfAlgebra_exists_finiteFlat_model_prod
end P2MW

-- merged from Theorems/Thm_HopfAlgebra_exists_finiteFlat_model_prod.lean
section
open scoped TensorProduct

theorem HopfAlgebra.exists_finiteFlat_model_prod
    {R : Type} [CommRing R] {L : Type} [CommRing L] [Algebra R L]
    {Γ : Type} [Group Γ] [MulSemiringAction Γ L] [SMulCommClass Γ R L]
    {M₁ M₂ : Type} [AddCommGroup M₁] [AddCommGroup M₂] [DistribMulAction Γ M₁] [DistribMulAction Γ M₂]
    (H₁ : Type) [CommRing H₁] [HopfAlgebra R H₁] [Module.Finite R H₁] [Module.Flat R H₁]
    [Coalgebra.IsCocomm R H₁]
    (e₁ : WithConv (H₁ →ₐ[R] L) ≃ M₁)
    (he₁_add : ∀ f g, e₁ (f * g) = e₁ f + e₁ g)
    (he₁_act : ∀ (σ : Γ) (f g : WithConv (H₁ →ₐ[R] L)), (∀ x : H₁, g x = σ • (f x)) → e₁ g = σ • (e₁ f))
    (H₂ : Type) [CommRing H₂] [HopfAlgebra R H₂] [Module.Finite R H₂] [Module.Flat R H₂]
    [Coalgebra.IsCocomm R H₂]
    (e₂ : WithConv (H₂ →ₐ[R] L) ≃ M₂)
    (he₂_add : ∀ f g, e₂ (f * g) = e₂ f + e₂ g)
    (he₂_act : ∀ (σ : Γ) (f g : WithConv (H₂ →ₐ[R] L)), (∀ x : H₂, g x = σ • (f x)) → e₂ g = σ • (e₂ f)) :
    ∃ (H : Type) (_ : CommRing H) (_ : HopfAlgebra R H),
      Module.Finite R H ∧ Module.Flat R H ∧ Coalgebra.IsCocomm R H ∧
      ∃ e : WithConv (H →ₐ[R] L) ≃ M₁ × M₂,
        (∀ f g, e (f * g) = e f + e g) ∧
        ∀ (σ : Γ) (f g : WithConv (H →ₐ[R] L)), (∀ x : H, g x = σ • (f x)) → e g = σ • (e f) := by p2m_exact_reverting @_root_.P2MW.S_HopfAlgebra_exists_finiteFlat_model_prod.solution

end
