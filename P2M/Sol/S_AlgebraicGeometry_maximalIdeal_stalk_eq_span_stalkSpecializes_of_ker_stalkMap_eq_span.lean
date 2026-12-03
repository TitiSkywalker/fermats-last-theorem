import Mathlib.Algebra.GradedMonoid
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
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
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace.ResidueField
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
import Mathlib.Topology.Category.Compactum
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Abelian
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Colimits
import Mathlib.Algebra.Category.ModuleCat.Sheaf.PullbackContinuous
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Modules.Presheaf
import Mathlib.AlgebraicGeometry.Properties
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
import Mathlib.CategoryTheory.Monad.Types
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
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
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Sheaves.Module
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_maximalIdeal_stalk_eq_span_stalkSpecializes_of_ker_stalkMap_eq_span

set_option autoImplicit false

universe u

p2m_open "CategoryTheory AlgebraicGeometry P2MW.S_AlgebraicGeometry_maximalIdeal_stalk_eq_span_stalkSpecializes_of_ker_stalkMap_eq_span.AlgebraicGeometry TopologicalSpace Topology"

namespace AlgebraicGeometry
p2m_export "AlgebraicGeometry" "Scheme.Hom Scheme.Hom.stalkSpecializes_stalkMap_apply Spec Scheme"
p2m_open "AlgebraicGeometry"

namespace Scheme p2m_export "AlgebraicGeometry.Scheme" "Hom Γ Hom.stalkSpecializes_stalkMap_apply functionField isoSpec isBasis_affineOpens le_iff_specializes" end Scheme
p2m_open_scoped "AlgebraicGeometry.Scheme" in

private theorem Scheme.map_comap_stalkSpecializes {X : Scheme.{u}} {x y : X} (h : y ⤳ x)
    (J : Ideal (X.presheaf.stalk y)) :
    (J.comap (X.presheaf.stalkSpecializes h).hom).map (X.presheaf.stalkSpecializes h).hom = J := by
  obtain ⟨_, ⟨U, hU, rfl⟩, hxU, -⟩ := X.isBasis_affineOpens.exists_subset_of_mem_open
    (Set.mem_univ x) isOpen_univ
  have hyU : y ∈ U := h.mem_open U.2 hxU
  letI iAx : Algebra Γ(X, U) (X.presheaf.stalk x) := X.presheaf.algebra_section_stalk (⟨x, hxU⟩ : U)
  letI iAy : Algebra Γ(X, U) (X.presheaf.stalk y) := X.presheaf.algebra_section_stalk (⟨y, hyU⟩ : U)
  haveI hlx := hU.isLocalization_stalk ⟨x, hxU⟩
  haveI hly := hU.isLocalization_stalk ⟨y, hyU⟩
  letI iA : Algebra (X.presheaf.stalk x) (X.presheaf.stalk y) :=
    (X.presheaf.stalkSpecializes h).hom.toAlgebra
  haveI : IsScalarTower Γ(X, U) (X.presheaf.stalk x) (X.presheaf.stalk y) := by
    apply IsScalarTower.of_algebraMap_eq'
    simp_rw [RingHom.algebraMap_toAlgebra]
    change (X.presheaf.germ U y hyU).hom = (X.presheaf.germ U x hxU ≫ X.presheaf.stalkSpecializes h).hom
    rw [X.presheaf.germ_stalkSpecializes]
  have hsp : (⟨y, hyU⟩ : U) ⤳ (⟨x, hxU⟩ : U) :=
    (Topology.IsInducing.subtypeVal.specializes_iff).mp h
  have hle : hU.primeIdealOf ⟨y, hyU⟩ ≤ hU.primeIdealOf ⟨x, hxU⟩ :=
    (PrimeSpectrum.le_iff_specializes _ _).mpr (hsp.map hU.isoSpec.hom.continuous)
  have hle' : (hU.primeIdealOf ⟨x, hxU⟩).asIdeal.primeCompl ≤
      (hU.primeIdealOf ⟨y, hyU⟩).asIdeal.primeCompl := by
    intro a ha hay
    exact ha ((PrimeSpectrum.asIdeal_le_asIdeal _ _).mpr hle hay)
  haveI := IsLocalization.isLocalization_of_submonoid_le (X.presheaf.stalk x) (X.presheaf.stalk y)
    _ _ hle'
  exact IsLocalization.map_under (M := ((hU.primeIdealOf ⟨y, hyU⟩).asIdeal.primeCompl.map
    (algebraMap Γ(X, U) (X.presheaf.stalk x)))) (S := X.presheaf.stalk y) J

p2m_open_scoped "AlgebraicGeometry.Scheme" in

private theorem Scheme.stalkSpecializes_genericPoint_closedPoint_injective
    (A : Type u) [CommRing A] [IsDomain A] [IsLocalRing A] :
    Function.Injective ((Spec (CommRingCat.of A)).presheaf.stalkSpecializes
      (genericPoint_specializes (IsLocalRing.closedPoint A))).hom :=
  IsFractionRing.injective
    ((Spec (CommRingCat.of A)).presheaf.stalk (IsLocalRing.closedPoint A))
    (Spec (CommRingCat.of A)).functionField

end AlgebraicGeometry

theorem solution
    {A : Type u} [CommRing A] [IsDomain A] [IsLocalRing A] {X : Scheme.{u}} (c : X ⟶ Spec (CommRingCat.of A))
    (σ : Spec (CommRingCat.of A) ⟶ X) (hσ : σ ≫ c = 𝟙 _)
    (t : X.presheaf.stalk (σ.base (IsLocalRing.closedPoint A)))
    (ht : RingHom.ker (σ.stalkMap (IsLocalRing.closedPoint A)).hom = Ideal.span {t}) :
    IsLocalRing.maximalIdeal (X.presheaf.stalk (σ.base (genericPoint ↥(Spec (CommRingCat.of A))))) =
      Ideal.span {(X.presheaf.stalkSpecializes
        (((genericPoint_specializes (IsLocalRing.closedPoint A)).map σ.continuous) :
          σ.base (genericPoint ↥(Spec (CommRingCat.of A))) ⤳ σ.base (IsLocalRing.closedPoint A))).hom t} := by

  clear hσ
  set hs := genericPoint_specializes (α := ↥(Spec (CommRingCat.of A))) (IsLocalRing.closedPoint A)
    with hs_def
  set h : σ.base (genericPoint ↥(Spec (CommRingCat.of A))) ⤳ σ.base (IsLocalRing.closedPoint A) :=
    hs.map σ.continuous with h_def

  rw [← Scheme.map_comap_stalkSpecializes h (IsLocalRing.maximalIdeal _)]
  suffices hc : (IsLocalRing.maximalIdeal _).comap (X.presheaf.stalkSpecializes h).hom =
      Ideal.span {t} by
    rw [hc, Ideal.map_span, Set.image_singleton]
    rfl

  rw [← ht]
  ext a
  simp only [Ideal.mem_comap, RingHom.mem_ker]
  rw [← IsLocalRing.maximalIdeal_comap
    (σ.stalkMap (genericPoint ↥(Spec (CommRingCat.of A)))).hom, Ideal.mem_comap]
  have hnat := Scheme.Hom.stalkSpecializes_stalkMap_apply σ
    (genericPoint ↥(Spec (CommRingCat.of A))) (IsLocalRing.closedPoint A) hs a
  erw [hnat]
  have hF : IsLocalRing.maximalIdeal
      ((Spec (CommRingCat.of A)).presheaf.stalk (genericPoint ↥(Spec (CommRingCat.of A)))) = ⊥ :=
    IsLocalRing.isField_iff_maximalIdeal_eq.mp (Field.toIsField _)
  rw [hF, Ideal.mem_bot]
  exact map_eq_zero_iff _ (Scheme.stalkSpecializes_genericPoint_closedPoint_injective A)

end S_AlgebraicGeometry_maximalIdeal_stalk_eq_span_stalkSpecializes_of_ker_stalkMap_eq_span
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_maximalIdeal_stalk_eq_span_stalkSpecializes_of_ker_stalkMap_eq_span.lean
section
set_option autoImplicit false

universe u

open CategoryTheory AlgebraicGeometry TopologicalSpace Topology

theorem AlgebraicGeometry.maximalIdeal_stalk_eq_span_stalkSpecializes_of_ker_stalkMap_eq_span
    {A : Type u} [CommRing A] [IsDomain A] [IsLocalRing A] {X : Scheme.{u}} (c : X ⟶ Spec (CommRingCat.of A))
    (σ : Spec (CommRingCat.of A) ⟶ X) (hσ : σ ≫ c = 𝟙 _)
    (t : X.presheaf.stalk (σ.base (IsLocalRing.closedPoint A)))
    (ht : RingHom.ker (σ.stalkMap (IsLocalRing.closedPoint A)).hom = Ideal.span {t}) :
    IsLocalRing.maximalIdeal (X.presheaf.stalk (σ.base (genericPoint ↥(Spec (CommRingCat.of A))))) =
      Ideal.span {(X.presheaf.stalkSpecializes
        (((genericPoint_specializes (IsLocalRing.closedPoint A)).map σ.continuous) :
          σ.base (genericPoint ↥(Spec (CommRingCat.of A))) ⤳ σ.base (IsLocalRing.closedPoint A))).hom t} := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_maximalIdeal_stalk_eq_span_stalkSpecializes_of_ker_stalkMap_eq_span.solution

end
