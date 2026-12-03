import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Geometrically.Connected
import Mathlib.AlgebraicGeometry.Geometrically.Integral
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Bicategory.Span.Basic
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.GradedObject
import Mathlib.CategoryTheory.Groupoid.Discrete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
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
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Category.TopCat.GrothendieckTopology
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Geometrically.Irreducible
import Mathlib.AlgebraicGeometry.Geometrically.Reduced
import Mathlib.AlgebraicGeometry.Morphisms.Proper
import Mathlib.AlgebraicGeometry.Morphisms.Smooth
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.LocallyCartesianClosed.ChosenPullbacksAlong
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Shift.Basic
import Mathlib.CategoryTheory.Sites.Canonical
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
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Category.TopCat.ULift
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_AlgebraicCurve_TwoChartIntegralModel
import P2M.Util
namespace P2MW.S_AlgebraicCurve_TwoChartIntegralModel_isIntegral_pullback_toBase_of_isDomain_tensorProduct_chartAlg

set_option autoImplicit false

noncomputable section

universe u

p2m_open "CategoryTheory CategoryTheory.Limits AlgebraicGeometry AlgebraicCurve P2MW.S_AlgebraicCurve_TwoChartIntegralModel_isIntegral_pullback_toBase_of_isDomain_tensorProduct_chartAlg.AlgebraicCurve"
open scoped TensorProduct

namespace AlgebraicCurve
p2m_export "AlgebraicCurve" "TwoChartIntegralModel.chartAlgFin TwoChartIntegralModel.chartAlgInf TwoChartIntegralModel.chartAlgMid TwoChartIntegralModel TwoChartIntegralModel.isOpenImmersion_ιFin TwoChartIntegralModel.isOpenImmersion_ιInf TwoChartIntegralModel.toBase"
namespace TwoChartIntegralModel
p2m_export "AlgebraicCurve.TwoChartIntegralModel" "chartAlgFin chartAlgInf chartAlgMid XFin XInf XMid fFin fInf ιFin ιInf glue_condition isOpenImmersion_ιFin isOpenImmersion_ιInf toBase ιFin_toBase ιInf_toBase mem_range_ιFin_or_mem_range_ιInf"
namespace FibreIntAux
p2m_open "AlgebraicCurve.TwoChartIntegralModel AlgebraicCurve"

theorem preirreducibleSpace_of_two_opens {X : Type*} [TopologicalSpace X] {U₁ U₂ : Set X}
    (h₁ : IsPreirreducible U₁) (h₂ : IsPreirreducible U₂) (ho₁ : IsOpen U₁)
    (hcov : U₁ ∪ U₂ = Set.univ) (hmeet : (U₁ ∩ U₂).Nonempty) : PreirreducibleSpace X := by

  have key : ∀ w : Set X, IsOpen w → w.Nonempty → (U₁ ∩ w).Nonempty := by
    intro w hw ⟨x, hx⟩
    have hx' : x ∈ U₁ ∪ U₂ := hcov ▸ Set.mem_univ x
    rcases hx' with h | h
    · exact ⟨x, h, hx⟩
    ·
      obtain ⟨y, hy⟩ := hmeet
      have := h₂ w U₁ hw ho₁ ⟨x, h, hx⟩ ⟨y, hy.2, hy.1⟩
      obtain ⟨z, _, hzw, hz1⟩ := this
      exact ⟨z, hz1, hzw⟩
  refine PreirreducibleSpace.of_forall_nonempty_inter fun u v hu hv hune hvne => ?_
  obtain ⟨z, _, hz⟩ := h₁ u v hu hv (key u hu hune) (key v hv hvne)
  exact ⟨z, hz⟩

variable (R : Type u) [CommRing R] (F : Type u) [Field F] [Algebra R F] (j : F) [Fact (j ≠ 0)]
variable (k : Type u) [CommRing k] [Algebra R k]

abbrev g : Spec (CommRingCat.of k) ⟶ Spec (CommRingCat.of R) := Spec.map (CommRingCat.ofHom (algebraMap R k))

abbrev Y : Scheme.{u} := pullback (toBase R F j) (g R k)

def openCover₂ : (AlgebraicCurve.TwoChartIntegralModel R F j).OpenCover :=
  Scheme.Cover.mkOfCovers Bool (fun b => bif b then XFin R F j else XInf R F j)
    (fun b => match b with
      | true => ιFin R F j
      | false => ιInf R F j)
    (by
      intro x
      rcases mem_range_ιFin_or_mem_range_ιInf R F j x with ⟨y, hy⟩ | ⟨y, hy⟩
      · exact ⟨true, y, hy⟩
      · exact ⟨false, y, hy⟩)
    (by
      rintro (_ | _)
      · exact TwoChartIntegralModel.isOpenImmersion_ιInf R F j
      · exact TwoChartIntegralModel.isOpenImmersion_ιFin R F j)

def coverY : (Y R F j k).OpenCover := (openCover₂ R F j).pullback₁ (pullback.fst (toBase R F j) (g R k))

def chartIso (A : Type u) [CommRing A] [Algebra R A]
    (ι : Spec (CommRingCat.of A) ⟶ AlgebraicCurve.TwoChartIntegralModel R F j)
    (hι : ι ≫ toBase R F j = Spec.map (CommRingCat.ofHom (algebraMap R A))) :
    pullback (pullback.fst (toBase R F j) (g R k)) ι ≅ Spec (CommRingCat.of (A ⊗[R] k)) :=
  (pullbackSymmetry _ _) ≪≫ (pullbackRightPullbackFstIso (toBase R F j) (g R k) ι) ≪≫
    (pullback.congrHom hι rfl) ≪≫ pullbackSpecIso R A k

theorem isIntegral_spec_tensor (A : Type u) [CommRing A] [Algebra R A] [IsDomain (k ⊗[R] A)] :
    IsIntegral (Spec (CommRingCat.of (A ⊗[R] k))) := by
  rw [affine_isIntegral_iff]
  exact (Algebra.TensorProduct.comm R A k).toMulEquiv.isDomain (k ⊗[R] A)

theorem isIntegral_pullback_chart (A : Type u) [CommRing A] [Algebra R A] [IsDomain (k ⊗[R] A)]
    (ι : Spec (CommRingCat.of A) ⟶ AlgebraicCurve.TwoChartIntegralModel R F j)
    (hι : ι ≫ toBase R F j = Spec.map (CommRingCat.ofHom (algebraMap R A))) :
    IsIntegral (pullback (pullback.fst (toBase R F j) (g R k)) ι) := by
  haveI := isIntegral_spec_tensor R k A
  let e := chartIso R F j k A ι hι
  haveI : Nonempty ↥(pullback (pullback.fst (toBase R F j) (g R k)) ι) := by
    haveI : Nonempty ↥(Spec (CommRingCat.of (A ⊗[R] k))) := inferInstance
    exact Nonempty.map e.inv.base inferInstance
  exact isIntegral_of_isOpenImmersion e.hom

end AlgebraicCurve.TwoChartIntegralModel.FibreIntAux

open _root_.AlgebraicCurve.TwoChartIntegralModel _root_.P2MW.S_AlgebraicCurve_TwoChartIntegralModel_isIntegral_pullback_toBase_of_isDomain_tensorProduct_chartAlg.AlgebraicCurve.TwoChartIntegralModel AlgebraicCurve.TwoChartIntegralModel.FibreIntAux in
theorem solution
    (R : Type u) [CommRing R] (F : Type u) [Field F] [Algebra R F] (j : F) [Fact (j ≠ 0)]
    (k : Type u) [CommRing k] [Algebra R k]
    [IsDomain (k ⊗[R] ↥(TwoChartIntegralModel.chartAlgFin R F j))]
    [IsDomain (k ⊗[R] ↥(TwoChartIntegralModel.chartAlgInf R F j))]
    [Nontrivial (k ⊗[R] ↥(TwoChartIntegralModel.chartAlgMid R F j))] :
    IsIntegral ↑(pullback (TwoChartIntegralModel.toBase R F j)
      (Spec.map (CommRingCat.ofHom (algebraMap R k)))) := by

  have hFin : IsIntegral (pullback (pullback.fst (toBase R F j) (g R k)) (ιFin R F j)) :=
    isIntegral_pullback_chart R F j k (chartAlgFin R F j) (ιFin R F j) (ιFin_toBase R F j)
  have hInf : IsIntegral (pullback (pullback.fst (toBase R F j) (g R k)) (ιInf R F j)) :=
    isIntegral_pullback_chart R F j k (chartAlgInf R F j) (ιInf R F j) (ιInf_toBase R F j)
  have hcomp : ∀ b, IsIntegral ((coverY R F j k).X b) := by
    rintro (_ | _)
    · exact hInf
    · exact hFin
  rw [isIntegral_iff_irreducibleSpace_and_isReduced]
  refine ⟨?_, ?_⟩
  ·
    let U : Bool → Set ↥(Y R F j k) := fun b => Set.range ⇑((coverY R F j k).f b)
    have hirr : ∀ b, IsIrreducible (U b) := by
      intro b
      haveI := hcomp b
      have := (IrreducibleSpace.isIrreducible_univ ↥((coverY R F j k).X b)).image
        ⇑((coverY R F j k).f b) ((coverY R F j k).f b).continuous.continuousOn
      simpa [U, Set.image_univ] using this
    have hopen : ∀ b, IsOpen (U b) := fun b => IsOpenImmersion.isOpen_range _
    have hcov : U true ∪ U false = Set.univ := by
      ext y
      simp only [Set.mem_union, Set.mem_univ, iff_true]
      obtain ⟨b, z, hz⟩ := (coverY R F j k).exists_eq y
      rcases b with (_ | _)
      · exact Or.inr ⟨z, hz⟩
      · exact Or.inl ⟨z, hz⟩

    have hmeet : (U true ∩ U false).Nonempty := by

      have hU : ∀ b, U b = ⇑(pullback.fst (toBase R F j) (g R k)) ⁻¹' Set.range ⇑((openCover₂ R F j).f b) := by
        intro b
        exact Scheme.Pullback.range_fst _ _

      have hmid : (fFin R F j ≫ ιFin R F j) ≫ toBase R F j =
          Spec.map (CommRingCat.ofHom (algebraMap R ↥(chartAlgMid R F j))) := by
        rw [Category.assoc, ιFin_toBase, ← Spec.map_comp, ← CommRingCat.ofHom_comp]
        congr 2
      haveI : Nontrivial (↥(chartAlgMid R F j) ⊗[R] k) :=
        (Algebra.TensorProduct.comm R (↥(chartAlgMid R F j)) k).toEquiv.nontrivial
      let e := chartIso R F j k (↥(chartAlgMid R F j)) (fFin R F j ≫ ιFin R F j) hmid
      obtain ⟨z⟩ : Nonempty ↥(pullback (pullback.fst (toBase R F j) (g R k)) (fFin R F j ≫ ιFin R F j)) :=
        Nonempty.map e.inv.base inferInstance
      set P := pullback (pullback.fst (toBase R F j) (g R k)) (fFin R F j ≫ ιFin R F j) with hP
      have hcond : ∀ w : ↥P, (pullback.fst (toBase R F j) (g R k)) ((pullback.fst _ _ : P ⟶ _) w) =
          (ιFin R F j) ((fFin R F j) ((pullback.snd _ _ : P ⟶ _) w)) := by
        intro w
        have := congrArg (fun φ : P ⟶ _ => φ w)
          (pullback.condition (f := pullback.fst (toBase R F j) (g R k)) (g := fFin R F j ≫ ιFin R F j))
        simpa only [Scheme.Hom.comp_apply] using this
      refine ⟨(pullback.fst _ _ : P ⟶ _) z, ?_, ?_⟩
      · rw [hU, Set.mem_preimage, hcond]
        exact ⟨fFin R F j ((pullback.snd _ _ : P ⟶ _) z), rfl⟩
      · rw [hU, Set.mem_preimage, hcond]
        set x : ↥(XMid R F j) := (pullback.snd _ _ : P ⟶ _) z with hx
        refine ⟨fInf R F j x, ?_⟩
        clear_value x
        have h1 : (ιFin R F j) ((fFin R F j) x) = (fFin R F j ≫ ιFin R F j) x :=
          (Scheme.Hom.comp_apply _ _ _).symm
        rw [glue_condition, Scheme.Hom.comp_apply] at h1
        exact h1.symm
    haveI : PreirreducibleSpace ↥(Y R F j k) :=
      preirreducibleSpace_of_two_opens (hirr true).isPreirreducible (hirr false).isPreirreducible
        (hopen true) hcov hmeet
    obtain ⟨y, _⟩ := hmeet
    exact ⟨⟨y⟩⟩
  · haveI : ∀ b, IsReduced ((coverY R F j k).X b) := fun b => by haveI := hcomp b; infer_instance
    exact IsReduced.of_openCover _ (coverY R F j k)

end
