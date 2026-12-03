import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Abelian
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Colimits
import Mathlib.Algebra.Category.ModuleCat.Sheaf.PullbackContinuous
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.AlgClosed.Basic
import Mathlib.AlgebraicGeometry.Modules.Presheaf
import Mathlib.AlgebraicGeometry.Morphisms.Proper
import Mathlib.AlgebraicGeometry.Morphisms.Smooth
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Bicategory.Adjunction.Cat
import Mathlib.CategoryTheory.Bicategory.Functor.LocallyDiscrete
import Mathlib.CategoryTheory.FiberedCategory.HomLift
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
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.GroupTheory.ClassEquation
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
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.Valuation.Discrete.IsDiscreteValuationRing
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.Sheaves.Module
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_AlgebraicCurve_CurveModel
import Definitions.Def_AlgebraicCurve_GluedPic0
import P2M.Util
namespace P2MW.S_AlgebraicCurve_CurveModel_sub_algebraMap_mem_of_hasValue_placeOfPoint

set_option autoImplicit false

p2m_open "CategoryTheory CategoryTheory.Limits AlgebraicGeometry AlgebraicCurve P2MW.S_AlgebraicCurve_CurveModel_sub_algebraMap_mem_of_hasValue_placeOfPoint.AlgebraicCurve"
open scoped TensorProduct

universe u v

noncomputable section

namespace AlgebraicCurve
p2m_export "AlgebraicCurve" "baseToFunctionField CurveModel Place Place.coe_algebraMap Place.residue_algebraMap"
namespace CurveModel
p2m_export "AlgebraicCurve.CurveModel" "placeOfPoint toBase C range_stalk_eq ffEquiv ffEquiv_algebraMap mk"
namespace PlaceRead
p2m_open "AlgebraicCurve.CurveModel AlgebraicCurve"

theorem germToFunctionField_appIso_inv_base {Y : Scheme.{u}} [IsIntegral Y] {B : CommRingCat.{u}} (G : Spec B ⟶ Y)
    [IsOpenImmersion G] {K : Type u} [Field K] (y : Y ⟶ Spec (CommRingCat.of K)) (c : CommRingCat.of K ⟶ B)
    (hc : G ≫ y = Spec.map c) [Nonempty ((G ''ᵁ ⊤ : Y.Opens) : Scheme.{u})] (k : K) :
    Y.germToFunctionField (G ''ᵁ ⊤) ((G.appIso ⊤).inv ((Scheme.ΓSpecIso B).inv (c k))) =
      baseToFunctionField y k := by
  have e6 := CategoryTheory.ConcreteCategory.congr_hom (Scheme.ΓSpecIso_inv_naturality c) k
  rw [CategoryTheory.comp_apply, CategoryTheory.comp_apply] at e6
  rw [e6, ← hc, Scheme.Hom.comp_appTop, CategoryTheory.comp_apply]
  have h2k := CategoryTheory.ConcreteCategory.congr_hom (G.app_appIso_inv ⊤) (y.appTop ((Scheme.ΓSpecIso (CommRingCat.of K)).inv k))
  rw [CategoryTheory.comp_apply] at h2k
  erw [h2k]
  erw [TopCat.Presheaf.germ_res_apply]
  rfl

variable {K : Type u} [Field K] {L : Type v} [Field L] [Algebra K L]

theorem sub_algebraMap_mem_of_hasValue_placeOfPoint (M : CurveModel K L)
    {B : Type u} [CommRing B] [Algebra K B] (G : Spec (CommRingCat.of B) ⟶ M.C) [IsOpenImmersion G]
    (hG : G ≫ M.toBase = Spec.map (CommRingCat.ofHom (algebraMap K B)))
    [Nonempty ((G ''ᵁ ⊤ : M.C.Opens) : Scheme.{u})]
    (z : ↥(Spec (CommRingCat.of B))) (hz : G.base z ∈ closedPoints M.C)
    (f : B) (a : K)
    (hv : (M.placeOfPoint ⟨G.base z, hz⟩).HasValue
      (M.ffEquiv.symm (M.C.germToFunctionField (G ''ᵁ ⊤)
        ((G.appIso ⊤).inv ((Scheme.ΓSpecIso (CommRingCat.of B)).inv f)))) a) :
    f - algebraMap K B a ∈ z.asIdeal := by
  classical
  by_contra hfa
  set v := M.placeOfPoint ⟨G.base z, hz⟩ with hvdef

  let φ : M.C.presheaf.stalk (G.base z) →+* L :=
    (M.ffEquiv.symm : M.C.functionField ≃+* L).toRingHom.comp (algebraMap (M.C.presheaf.stalk (G.base z)) M.C.functionField)
  have hφrange : φ.range = v.toValuationSubring.toSubring := M.range_stalk_eq ⟨G.base z, hz⟩
  have hzW : G.base z ∈ (G ''ᵁ ⊤ : M.C.Opens) := ⟨z, trivial, rfl⟩
  let sec : B → Γ(M.C, G ''ᵁ ⊤) := fun b => (G.appIso ⊤).inv ((Scheme.ΓSpecIso (CommRingCat.of B)).inv b)
  have hread : ∀ b, M.ffEquiv.symm (M.C.germToFunctionField (G ''ᵁ ⊤) (sec b)) =
      φ (M.C.presheaf.germ (G ''ᵁ ⊤) (G.base z) hzW (sec b)) := by
    intro b
    show M.ffEquiv.symm _ = M.ffEquiv.symm _
    congr 1
    rw [RingHom.algebraMap_toAlgebra]
    exact (TopCat.Presheaf.germ_stalkSpecializes_apply _ _ _ _).symm

  have hunit : IsUnit (M.C.presheaf.germ (G ''ᵁ ⊤) (G.base z) hzW (sec (f - algebraMap K B a))) := by
    rw [← Scheme.mem_basicOpen]
    show G.base z ∈ M.C.basicOpen ((G.appIso ⊤).inv ((Scheme.ΓSpecIso (CommRingCat.of B)).inv (f - algebraMap K B a)))
    rw [← Scheme.image_basicOpen, basicOpen_eq_of_affine]
    exact ⟨z, (PrimeSpectrum.mem_basicOpen _ z).mpr hfa, rfl⟩

  obtain ⟨u, hu⟩ := hunit
  have hmemφ : ∀ t, φ t ∈ v.toValuationSubring := fun t => by
    rw [← ValuationSubring.mem_toSubring, ← hφrange]; exact ⟨t, rfl⟩
  have hU : IsUnit (⟨φ u, hmemφ u⟩ : v.toValuationSubring) := by
    refine ⟨⟨⟨φ u, hmemφ u⟩, ⟨φ ↑u⁻¹, hmemφ _⟩, ?_, ?_⟩, rfl⟩
    · apply Subtype.ext; show φ u * φ ↑u⁻¹ = 1; rw [← map_mul, Units.mul_inv, map_one]
    · apply Subtype.ext; show φ ↑u⁻¹ * φ u = 1; rw [← map_mul, Units.inv_mul, map_one]

  have hconst : M.ffEquiv.symm (M.C.germToFunctionField (G ''ᵁ ⊤) (sec (algebraMap K B a))) = algebraMap K L a := by
    apply M.ffEquiv.injective
    rw [RingEquiv.apply_symm_apply, M.ffEquiv_algebraMap]
    exact germToFunctionField_appIso_inv_base G M.toBase (CommRingCat.ofHom (algebraMap K B)) hG a
  obtain ⟨hmem, hres⟩ := hv
  have hsecsub : sec (f - algebraMap K B a) = sec f - sec (algebraMap K B a) := by
    show (G.appIso ⊤).inv ((Scheme.ΓSpecIso (CommRingCat.of B)).inv (f - algebraMap K B a)) = _
    rw [map_sub, map_sub]
  have hval : (⟨φ u, hmemφ u⟩ : v.toValuationSubring) =
      ⟨_, hmem⟩ - algebraMap K v.toValuationSubring a := by
    apply Subtype.ext
    show φ u = (((⟨_, hmem⟩ : v.toValuationSubring) - algebraMap K v.toValuationSubring a : v.toValuationSubring) : L)
    rw [AddSubgroupClass.coe_sub, Place.coe_algebraMap, hu, hsecsub, map_sub, map_sub, ← hread, ← hread, hconst]
  have hres0 : IsLocalRing.residue v.toValuationSubring (⟨φ u, hmemφ u⟩ : v.toValuationSubring) = 0 := by
    rw [hval, map_sub, hres, ← Place.residue_algebraMap, sub_self]
  rw [IsLocalRing.residue_eq_zero_iff] at hres0
  exact hres0 hU

end AlgebraicCurve.CurveModel.PlaceRead

theorem solution
    {K : Type u} [Field K] {L : Type v} [Field L] [Algebra K L] (M : CurveModel K L)
    {B : Type u} [CommRing B] [Algebra K B] (G : Spec (CommRingCat.of B) ⟶ M.C) [IsOpenImmersion G]
    (hG : G ≫ M.toBase = Spec.map (CommRingCat.ofHom (algebraMap K B)))
    [Nonempty (Scheme.Opens.toScheme (G ''ᵁ ⊤))]
    (z : ↥(Spec (CommRingCat.of B))) (hz : G.base z ∈ closedPoints M.C)
    (f : B) (a : K)
    (hv : (M.placeOfPoint ⟨G.base z, hz⟩).HasValue
      (M.ffEquiv.symm (M.C.germToFunctionField (G ''ᵁ ⊤)
        ((G.appIso ⊤).inv ((Scheme.ΓSpecIso (CommRingCat.of B)).inv f)))) a) :
    f - algebraMap K B a ∈ z.asIdeal :=
  AlgebraicCurve.CurveModel.PlaceRead.sub_algebraMap_mem_of_hasValue_placeOfPoint M G hG z hz f a hv
