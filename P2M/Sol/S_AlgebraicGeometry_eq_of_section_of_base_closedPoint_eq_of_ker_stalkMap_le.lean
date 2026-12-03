import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicGeometry.Stalk
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ENatToNat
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
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Modules.Presheaf
import Mathlib.AlgebraicGeometry.Morphisms.Preimmersion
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
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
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
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.Sheaves.Module
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_eq_of_section_of_base_closedPoint_eq_of_ker_stalkMap_le

set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry TopologicalSpace Topology

namespace B12C5

theorem presheaf_map_eqToHom_op_apply {X : Scheme.{u}} {U V : X.Opens} (h : U = V)
    (t : Γ(X, V)) : (X.presheaf.map (eqToHom h).op).hom t = cast (by rw [h]) t := by
  subst h; simp

variable {A : Type u} [CommRing A] [IsLocalRing A] {X : Scheme.{u}} (c : X ⟶ Spec (CommRingCat.of A))

noncomputable def const (a : A) : Γ(X, ⊤) := (c.appTop).hom ((Scheme.ΓSpecIso (CommRingCat.of A)).inv.hom a)

theorem app_top_const (σ : Spec (CommRingCat.of A) ⟶ X) (hσ : σ ≫ c = 𝟙 _) (a : A) :
    (σ.app ⊤).hom (const c a) = (Scheme.ΓSpecIso (CommRingCat.of A)).inv.hom a := by
  have h1 := Scheme.Hom.congr_app hσ ⊤
  rw [Scheme.Hom.comp_app, Scheme.Hom.id_app] at h1
  change ((c.app ⊤ ≫ σ.app (c ⁻¹ᵁ ⊤))).hom ((Scheme.ΓSpecIso (CommRingCat.of A)).inv.hom a) = _
  rw [h1]
  erw [Category.id_comp]
  erw [presheaf_map_eqToHom_op_apply]

theorem stalkClosedPointTo_germ_const (σ : Spec (CommRingCat.of A) ⟶ X) (hσ : σ ≫ c = 𝟙 _) (a : A)
    (U : X.Opens) (hU : σ.base (IsLocalRing.closedPoint A) ∈ U) :
    (Scheme.stalkClosedPointTo σ).hom
      ((X.presheaf.germ U (σ.base (IsLocalRing.closedPoint A)) hU).hom
        ((X.presheaf.map (homOfLE (le_top (a := U))).op).hom (const c a))) = a := by
  rw [← CommRingCat.comp_apply (X.presheaf.map _), TopCat.Presheaf.germ_res]
  have h := Scheme.germ_stalkClosedPointTo σ ⊤ trivial
  have h' := congrArg (fun φ => φ.hom (const c a)) h
  simp only [CommRingCat.hom_comp, RingHom.comp_apply] at h'
  change (Scheme.stalkClosedPointTo σ).hom ((X.presheaf.germ ⊤ (σ.base (IsLocalRing.closedPoint A)) trivial).hom (const c a)) = a
  rw [h', app_top_const c σ hσ a]
  simp only [Iso.trans_hom, Functor.mapIso_hom, Iso.op_hom, eqToIso.hom, CommRingCat.hom_comp, RingHom.comp_apply]
  rw [presheaf_map_eqToHom_op_apply]
  refine (congrArg _ (cast_eq _ _)).trans ?_
  exact congrArg (fun φ => φ.hom a) (Scheme.ΓSpecIso (CommRingCat.of A)).inv_hom_id

omit [IsLocalRing A] in
theorem stalkClosedPointTo_apply [IsLocalRing A] (σ : Spec (CommRingCat.of A) ⟶ X) (z : X.presheaf.stalk (σ.base (IsLocalRing.closedPoint A))) :
    (Scheme.stalkClosedPointTo σ).hom z = (stalkClosedPointIso (CommRingCat.of A)).hom.hom ((σ.stalkMap (IsLocalRing.closedPoint A)).hom z) := rfl

theorem stalkMap_eq_zero_iff (σ : Spec (CommRingCat.of A) ⟶ X) (z : X.presheaf.stalk (σ.base (IsLocalRing.closedPoint A))) :
    (σ.stalkMap (IsLocalRing.closedPoint A)).hom z = 0 ↔ (Scheme.stalkClosedPointTo σ).hom z = 0 := by
  rw [stalkClosedPointTo_apply]
  constructor
  · intro h; rw [h, map_zero]
  · intro h
    apply (ConcreteCategory.bijective_of_isIso (stalkClosedPointIso (CommRingCat.of A)).hom).1
    rw [h]; exact (map_zero _).symm

end B12C5

open B12C5 in
theorem solution
    {A : Type u} [CommRing A] [IsLocalRing A] {X : Scheme.{u}} (c : X ⟶ Spec (CommRingCat.of A))
    (σ σ' : Spec (CommRingCat.of A) ⟶ X) (hσ : σ ≫ c = 𝟙 _) (hσ' : σ' ≫ c = 𝟙 _)
    (hx : σ'.base (IsLocalRing.closedPoint A) = σ.base (IsLocalRing.closedPoint A))

    (hker : ∀ (U : X.Opens) (hU : σ.base (IsLocalRing.closedPoint A) ∈ U) (s : X.presheaf.obj (Opposite.op U)),
      (σ.stalkMap (IsLocalRing.closedPoint A)).hom (X.presheaf.germ U (σ.base (IsLocalRing.closedPoint A)) hU s) = 0 →
      (σ'.stalkMap (IsLocalRing.closedPoint A)).hom
        (X.presheaf.germ U (σ'.base (IsLocalRing.closedPoint A)) (by rw [hx]; exact hU) s) = 0) :
    σ = σ' := by
  let e := SpecToEquivOfLocalRing X (CommRingCat.of A)
  apply e.injective
  rw [SpecToEquivOfLocalRing_eq_iff]
  refine ⟨hx.symm, ?_⟩
  change Scheme.stalkClosedPointTo σ = (X.presheaf.stalkCongr _).hom ≫ Scheme.stalkClosedPointTo σ'
  apply TopCat.Presheaf.stalk_hom_ext
  intro U hxU
  rw [TopCat.Presheaf.stalkCongr_hom, TopCat.Presheaf.germ_stalkSpecializes_assoc]
  ext s
  simp only [CommRingCat.hom_comp, RingHom.comp_apply]

  set a : A := (Scheme.stalkClosedPointTo σ).hom ((X.presheaf.germ U (σ.base (IsLocalRing.closedPoint A)) hxU).hom s) with ha
  have hxU' : σ'.base (IsLocalRing.closedPoint A) ∈ U := by rw [hx]; exact hxU
  let s₁ : X.presheaf.obj (Opposite.op U) := s - (X.presheaf.map (homOfLE (le_top (a := U))).op).hom (const c a)
  have h1 : (Scheme.stalkClosedPointTo σ).hom ((X.presheaf.germ U (σ.base (IsLocalRing.closedPoint A)) hxU).hom s₁) = 0 := by
    simp only [s₁, map_sub, stalkClosedPointTo_germ_const c σ hσ a U hxU]
    exact sub_self a
  have h2 := hker U hxU s₁ ((stalkMap_eq_zero_iff σ _).2 h1)
  have h3 : (Scheme.stalkClosedPointTo σ').hom ((X.presheaf.germ U (σ'.base (IsLocalRing.closedPoint A)) hxU').hom s₁) = 0 :=
    (stalkMap_eq_zero_iff σ' _).1 h2
  simp only [s₁, map_sub, stalkClosedPointTo_germ_const c σ' hσ' a U hxU'] at h3
  exact (sub_eq_zero.1 h3).symm

end S_AlgebraicGeometry_eq_of_section_of_base_closedPoint_eq_of_ker_stalkMap_le
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_eq_of_section_of_base_closedPoint_eq_of_ker_stalkMap_le.lean
section
set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry TopologicalSpace Topology

theorem AlgebraicGeometry.eq_of_section_of_base_closedPoint_eq_of_ker_stalkMap_le
    {A : Type u} [CommRing A] [IsLocalRing A] {X : Scheme.{u}} (c : X ⟶ Spec (CommRingCat.of A))
    (σ σ' : Spec (CommRingCat.of A) ⟶ X) (hσ : σ ≫ c = 𝟙 _) (hσ' : σ' ≫ c = 𝟙 _)
    (hx : σ'.base (IsLocalRing.closedPoint A) = σ.base (IsLocalRing.closedPoint A))

    (hker : ∀ (U : X.Opens) (hU : σ.base (IsLocalRing.closedPoint A) ∈ U) (s : X.presheaf.obj (Opposite.op U)),
      (σ.stalkMap (IsLocalRing.closedPoint A)).hom (X.presheaf.germ U (σ.base (IsLocalRing.closedPoint A)) hU s) = 0 →
      (σ'.stalkMap (IsLocalRing.closedPoint A)).hom
        (X.presheaf.germ U (σ'.base (IsLocalRing.closedPoint A)) (by rw [hx]; exact hU) s) = 0) :
    σ = σ' := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_eq_of_section_of_base_closedPoint_eq_of_ker_stalkMap_le.solution

end
