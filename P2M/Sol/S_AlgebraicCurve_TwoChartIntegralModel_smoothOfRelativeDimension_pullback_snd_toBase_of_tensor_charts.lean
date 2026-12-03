import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.AlgebraicGeometry.Morphisms.WeaklyEtale
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.InnerProductSpace.TensorProduct
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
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
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Morphisms.Etale
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Nat.Factorial.DoubleFactorial
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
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
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Topology.Algebra.LinearMapCompletion
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_AlgebraicCurve_TwoChartIntegralModel
import P2M.Util
namespace P2MW.S_AlgebraicCurve_TwoChartIntegralModel_smoothOfRelativeDimension_pullback_snd_toBase_of_tensor_charts

set_option autoImplicit false

open scoped TensorProduct
p2m_open "CategoryTheory CategoryTheory.Limits AlgebraicGeometry AlgebraicCurve P2MW.S_AlgebraicCurve_TwoChartIntegralModel_smoothOfRelativeDimension_pullback_snd_toBase_of_tensor_charts.AlgebraicCurve"

universe u

namespace AlgebraicCurve
p2m_export "AlgebraicCurve" "TwoChartIntegralModel TwoChartIntegralModel.ιFin"
namespace TwoChartIntegralModel
p2m_export "AlgebraicCurve.TwoChartIntegralModel" "chartAlgFin chartAlgInf ιFin ιInf toBase ιFin_toBase ιInf_toBase mem_range_ιFin_or_mem_range_ιInf fibre"
namespace GlueSmooth
p2m_open "AlgebraicCurve.TwoChartIntegralModel AlgebraicCurve"

open Algebra.TensorProduct in

theorem smooth_pullback_snd_spec {R : Type u} [CommRing R] (S k : Type u) [CommRing S] [CommRing k]
    [Algebra R S] [Algebra R k] (n : ℕ)
    (h : SmoothOfRelativeDimension n (Spec.map (CommRingCat.ofHom (algebraMap k (k ⊗[R] S))))) :
    SmoothOfRelativeDimension n
      (pullback.snd (Spec.map (CommRingCat.ofHom (algebraMap R S))) (Spec.map (CommRingCat.ofHom (algebraMap R k)))) := by
  have e1 : (includeLeftRingHom : k →+* k ⊗[R] S) = algebraMap k (k ⊗[R] S) := by
    ext a; simp [Algebra.TensorProduct.algebraMap_apply]
  have h1 : SmoothOfRelativeDimension n (Spec.map (CommRingCat.ofHom (includeLeftRingHom : k →+* k ⊗[R] S))) := by
    rw [e1]; exact h
  rw [← pullbackSpecIso_inv_fst R k S,
    MorphismProperty.cancel_left_of_respectsIso (@SmoothOfRelativeDimension n)] at h1

  rw [← pullbackSymmetry_hom_comp_fst, MorphismProperty.cancel_left_of_respectsIso (@SmoothOfRelativeDimension n)]
  exact h1

theorem smooth_pullback_snd_congr {X Y Z : Scheme.{u}} {f₁ f₂ : X ⟶ Z} (h : f₁ = f₂) (g : Y ⟶ Z) (n : ℕ)
    [i₁ : HasPullback f₁ g] [i₂ : HasPullback f₂ g] :
    SmoothOfRelativeDimension n (@pullback.snd _ _ _ _ _ f₁ g i₁) ↔
      SmoothOfRelativeDimension n (@pullback.snd _ _ _ _ _ f₂ g i₂) := by
  subst h
  exact Iff.rfl

end AlgebraicCurve.TwoChartIntegralModel.GlueSmooth

open AlgebraicCurve.TwoChartIntegralModel.GlueSmooth in
open _root_.AlgebraicCurve.TwoChartIntegralModel _root_.P2MW.S_AlgebraicCurve_TwoChartIntegralModel_smoothOfRelativeDimension_pullback_snd_toBase_of_tensor_charts.AlgebraicCurve.TwoChartIntegralModel in

theorem solution
    (R : Type u) [CommRing R] (F : Type u) [Field F] [Algebra R F] (j : F) [Fact (j ≠ 0)]
    (k : Type u) [CommRing k] [Algebra R k] (n : ℕ)
    (hFin : SmoothOfRelativeDimension n
      (Spec.map (CommRingCat.ofHom (algebraMap k (k ⊗[R] ↥(chartAlgFin R F j))))))
    (hInf : SmoothOfRelativeDimension n
      (Spec.map (CommRingCat.ofHom (algebraMap k (k ⊗[R] ↥(chartAlgInf R F j)))))) :
    SmoothOfRelativeDimension n
      (pullback.snd (toBase R F j) (Spec.map (CommRingCat.ofHom (algebraMap R k)))) := by
  classical
  set g := Spec.map (CommRingCat.ofHom (algebraMap R k)) with hg

  let 𝒱 : (pullback (toBase R F j) g).OpenCover :=
    Scheme.Cover.mkOfCovers (P := @IsOpenImmersion) Bool
      (fun b => match b with
        | true => pullback (ιFin R F j) (pullback.fst (toBase R F j) g)
        | false => pullback (ιInf R F j) (pullback.fst (toBase R F j) g))
      (fun b => match b with
        | true => pullback.snd (ιFin R F j) (pullback.fst (toBase R F j) g)
        | false => pullback.snd (ιInf R F j) (pullback.fst (toBase R F j) g))
      (by
        intro y
        rcases mem_range_ιFin_or_mem_range_ιInf R F j ((pullback.fst (toBase R F j) g) y) with ⟨z, hz⟩ | ⟨z, hz⟩
        · obtain ⟨w, -, hw⟩ := Scheme.Pullback.exists_preimage_pullback (f := ιFin R F j)
            (g := pullback.fst (toBase R F j) g) z y hz
          exact ⟨true, w, hw⟩
        · obtain ⟨w, -, hw⟩ := Scheme.Pullback.exists_preimage_pullback (f := ιInf R F j)
            (g := pullback.fst (toBase R F j) g) z y hz
          exact ⟨false, w, hw⟩)
      (fun b => by cases b <;> dsimp only <;> infer_instance)
  apply IsZariskiLocalAtSource.of_openCover 𝒱
  intro b
  cases b
  ·
    change SmoothOfRelativeDimension n
      (pullback.snd (ιInf R F j) (pullback.fst (toBase R F j) g) ≫ pullback.snd (toBase R F j) g)
    rw [← pullbackRightPullbackFstIso_hom_snd (toBase R F j) g (ιInf R F j),
      MorphismProperty.cancel_left_of_respectsIso (@SmoothOfRelativeDimension n)]
    exact (smooth_pullback_snd_congr (ιInf_toBase R F j) g n).mpr (smooth_pullback_snd_spec ↥(chartAlgInf R F j) k n hInf)
  ·
    change SmoothOfRelativeDimension n
      (pullback.snd (ιFin R F j) (pullback.fst (toBase R F j) g) ≫ pullback.snd (toBase R F j) g)
    rw [← pullbackRightPullbackFstIso_hom_snd (toBase R F j) g (ιFin R F j),
      MorphismProperty.cancel_left_of_respectsIso (@SmoothOfRelativeDimension n)]
    exact (smooth_pullback_snd_congr (ιFin_toBase R F j) g n).mpr (smooth_pullback_snd_spec ↥(chartAlgFin R F j) k n hFin)
