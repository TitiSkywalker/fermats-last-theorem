import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Morphisms.WeaklyEtale
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.TotallySplit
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
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Morphisms.Etale
import Mathlib.AlgebraicGeometry.Morphisms.FlatRank
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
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
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_AlgebraicGeometry_RelEffCartierDiv
import Definitions.Def_AlgebraicGeometry_RelEffCartierDivSupportedIn
import Lean
import P2M.Util
namespace P2MW.S_AlgebraicGeometry_RelEffCartierDiv_exists_I_eq_ker_lift_and_supportedIn_of_finite_etale

set_option autoImplicit false

universe u

p2m_open "CategoryTheory CategoryTheory.Limits AlgebraicGeometry AlgebraicGeometry.RelPicard NeronModelInfra CategoryTheory.MonoidalCategory AlgebraicGeometry.SmoothProperCurve TensorProduct"

theorem solution
    (R : Type u) [CommRing R] {C : Scheme.{u}} (c : C ⟶ Spec (CommRingCat.of R)) [IsSeparated c]
    (U : C.Opens) [SmoothOfRelativeDimension 1 (U.ι ≫ c)]
    (A : Type u) [CommRing A] [Algebra R A] [Module.Finite R A] [Module.FaithfullyFlat R A]
    (B : Type u) [CommRing B] [Algebra R B] [Module.Finite R B] [Algebra.Etale R B]
    (d : ℕ) (φ : TensorProduct R A B ≃ₐ[A] (Fin d → A))
    (z : Spec (CommRingCat.of B) ⟶ C) [IsClosedImmersion z]
    (hz : z ≫ c = Spec.map (CommRingCat.ofHom (algebraMap R B)))
    (hzU : Set.range z.base ⊆ (U : Set C)) :
    ∃ Z : RelEffCartierDiv c d (𝟙 (Spec (CommRingCat.of R))),
      Z.I = (pullback.lift z (Spec.map (CommRingCat.ofHom (algebraMap R B)))
        (by rw [Category.comp_id]; exact hz)).ker ∧ Z.SupportedIn U := by
  classical

  set zl : Spec (CommRingCat.of B) ⟶ pullback c (𝟙 (Spec (CommRingCat.of R))) :=
    pullback.lift z (Spec.map (CommRingCat.ofHom (algebraMap R B))) (by rw [Category.comp_id]; exact hz) with hzl
  have hzl_fst : zl ≫ pullback.fst c (𝟙 _) = z := pullback.lift_fst _ _ _
  have hzl_snd : zl ≫ pullback.snd c (𝟙 _) = Spec.map (CommRingCat.ofHom (algebraMap R B)) := pullback.lift_snd _ _ _
  haveI : IsClosedImmersion (zl ≫ pullback.fst c (𝟙 _)) := by rw [hzl_fst]; infer_instance
  haveI hzlc : IsClosedImmersion zl := IsClosedImmersion.of_comp zl (pullback.fst c (𝟙 _))

  have hstr : zl.ker.subschemeι ≫ pullback.snd c (𝟙 _) =
      inv zl.toImage ≫ Spec.map (CommRingCat.ofHom (algebraMap R B)) := by
    rw [← hzl_snd, ← Category.assoc]
    congr 1
    rw [IsIso.eq_inv_comp, Scheme.Hom.toImage_imageι]

  haveI : IsFinite (Spec.map (CommRingCat.ofHom (algebraMap R B))) :=
    (IsFinite.SpecMap_iff _).mpr (RingHom.finite_algebraMap.mpr inferInstance)
  haveI : Flat (Spec.map (CommRingCat.ofHom (algebraMap R B))) :=
    Flat.SpecMap_iff.mpr (RingHom.flat_algebraMap_iff.mpr inferInstance)
  haveI : LocallyOfFinitePresentation (Spec.map (CommRingCat.ofHom (algebraMap R B))) :=
    (LocallyOfFinitePresentation.SpecMap_iff _).mpr (RingHom.finitePresentation_algebraMap.mpr inferInstance)
  refine ⟨⟨zl.ker, ?_, ?_, ?_, ?_⟩, rfl, ?_⟩
  · rw [hstr]; infer_instance
  · rw [hstr]; infer_instance
  · rw [hstr]; infer_instance
  · intro t
    rw [hstr, Scheme.Hom.finrank_comp_left_of_isIso, Scheme.Hom.finrank_SpecMap_algebraMap]

    obtain ⟨q, hq⟩ := PrimeSpectrum.comap_surjective_of_faithfullyFlat (A := R) (B := A) t
    haveI : Nontrivial A := q.nontrivial
    rw [← hq, ← Module.rankAtStalk_baseChange, Module.rankAtStalk_eq_of_equiv φ.toLinearEquiv,
      Module.rankAtStalk_eq_finrank_of_free, Module.finrank_fin_fun]
    simp
  ·
    show (zl.ker.support : Set ↥(pullback c (𝟙 (Spec (CommRingCat.of R))))) ⊆ _
    rw [Scheme.Hom.support_ker, zl.isClosedEmbedding.isClosed_range.closure_eq]
    rintro _ ⟨b, rfl⟩
    show (pullback.fst c (𝟙 _)).base (zl.base b) ∈ (U : Set C)
    rw [← Scheme.Hom.comp_apply, hzl_fst]
    exact hzU ⟨b, rfl⟩
