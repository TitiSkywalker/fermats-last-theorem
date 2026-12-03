import Mathlib.Algebra.Category.CoalgCat.ComonEquivalence
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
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
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Bialgebra.Convolution
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CoalgCat.Basic
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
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
import Mathlib.RingTheory.Bialgebra.TensorProduct
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Topology.Algebra.LinearMapCompletion
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_HopfAlgebra_bijective_withConv_algHomComp_of_finite_of_isAlgClosed

private theorem convMul_apply_repr' {K L : Type} [CommRing K] [CommRing L] [Algebra K L]
    {A : Type} [CommRing A] [HopfAlgebra K A]
    (f g : WithConv (A →ₐ[K] L)) (a : A) {ι𝓡 : Type*} (𝓡 : Coalgebra.Repr K a ι𝓡) :
    (WithConv.ofConv (f * g)) a
      = ∑ i ∈ 𝓡.index, (WithConv.ofConv f) (𝓡.left i) * (WithConv.ofConv g) (𝓡.right i) := by
  have h := Coalgebra.Repr.convMul_apply 𝓡 (WithConv.toConv (WithConv.ofConv f).toLinearMap)
    (WithConv.toConv (WithConv.ofConv g).toLinearMap)
  rw [LinearMap.convMul_apply] at h
  exact h

theorem solution
    (K : Type) [Field K]
    (L₁ : Type) [Field L₁] [Algebra K L₁] [IsAlgClosed L₁]
    (L₂ : Type) [Field L₂] [Algebra K L₂] [IsAlgClosed L₂]
    (ι : L₁ →ₐ[K] L₂)
    (A : Type) [CommRing A] [HopfAlgebra K A] (hfin : Module.Finite K A) :
    Function.Bijective
      (fun f : WithConv (A →ₐ[K] L₁) => (WithConv.toConv (ι.comp f.ofConv) :
        WithConv (A →ₐ[K] L₂))) ∧
    ∀ f g : WithConv (A →ₐ[K] L₁),
      WithConv.toConv (ι.comp (f * g).ofConv)
        = WithConv.toConv (ι.comp f.ofConv) * WithConv.toConv (ι.comp g.ofConv) := by
  refine ⟨⟨?_, ?_⟩, ?_⟩
  · intro f g hfg
    have hfg' : ι.comp (WithConv.ofConv f) = ι.comp (WithConv.ofConv g) :=
      congrArg WithConv.ofConv hfg
    exact congrArg WithConv.toConv
      (AlgHom.ext fun a => ι.injective (DFunLike.congr_fun hfg' a))
  · intro g
    have hint : ∀ a, IsIntegral K ((WithConv.ofConv g) a) := fun a =>
      ((Algebra.IsIntegral.of_finite K A).isIntegral a).map (WithConv.ofConv g)
    have hmem : ∀ a, (WithConv.ofConv g) a ∈ ι.fieldRange := fun a => by
      obtain ⟨b, hb⟩ := (hint a).mem_range_algHom_of_minpoly_splits (IsAlgClosed.splits _) ι
      exact ⟨b, hb⟩
    let ιR : L₁ ≃ₐ[K] ι.fieldRange := AlgEquiv.ofInjectiveField ι
    let gR : A →ₐ[K] ι.fieldRange :=
      { toFun := fun a => ⟨(WithConv.ofConv g) a, hmem a⟩
        map_one' := Subtype.ext (WithConv.ofConv g).map_one
        map_mul' := fun a b => Subtype.ext ((WithConv.ofConv g).map_mul a b)
        map_zero' := Subtype.ext (WithConv.ofConv g).map_zero
        map_add' := fun a b => Subtype.ext ((WithConv.ofConv g).map_add a b)
        commutes' := fun r => Subtype.ext ((WithConv.ofConv g).commutes r) }
    refine ⟨WithConv.toConv (ιR.symm.toAlgHom.comp gR), ?_⟩
    apply congrArg WithConv.toConv
    ext a
    show ι (ιR.symm (gR a)) = (WithConv.ofConv g) a
    have h2 : ∀ y, (ιR y : L₂) = ι y := fun y => rfl
    rw [← h2, ιR.apply_symm_apply]; rfl
  · intro f g
    apply congrArg WithConv.toConv
    ext a
    show ι ((f * g).ofConv a)
       = (WithConv.toConv (ι.comp f.ofConv) * WithConv.toConv (ι.comp g.ofConv)).ofConv a
    let 𝓡 := Coalgebra.Repr.arbitrary K a
    rw [convMul_apply_repr' f g a 𝓡,
        convMul_apply_repr' (WithConv.toConv (ι.comp f.ofConv))
                            (WithConv.toConv (ι.comp g.ofConv)) a 𝓡,
        map_sum]
    exact Finset.sum_congr rfl fun i _ => by
      simp only [WithConv.ofConv_toConv, AlgHom.comp_apply]
      exact ι.map_mul _ _

end S_HopfAlgebra_bijective_withConv_algHomComp_of_finite_of_isAlgClosed
end P2MW

-- merged from Theorems/Thm_HopfAlgebra_bijective_withConv_algHomComp_of_finite_of_isAlgClosed.lean
section
theorem HopfAlgebra.bijective_withConv_algHomComp_of_finite_of_isAlgClosed
    (K : Type) [Field K]
    (L₁ : Type) [Field L₁] [Algebra K L₁] [IsAlgClosed L₁]
    (L₂ : Type) [Field L₂] [Algebra K L₂] [IsAlgClosed L₂]
    (ι : L₁ →ₐ[K] L₂)
    (A : Type) [CommRing A] [HopfAlgebra K A] (hfin : Module.Finite K A) :
    Function.Bijective
      (fun f : WithConv (A →ₐ[K] L₁) => (WithConv.toConv (ι.comp f.ofConv) :
        WithConv (A →ₐ[K] L₂))) ∧
    ∀ f g : WithConv (A →ₐ[K] L₁),
      WithConv.toConv (ι.comp (f * g).ofConv)
        = WithConv.toConv (ι.comp f.ofConv) * WithConv.toConv (ι.comp g.ofConv) := by p2m_exact_reverting @_root_.P2MW.S_HopfAlgebra_bijective_withConv_algHomComp_of_finite_of_isAlgClosed.solution

end
