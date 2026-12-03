import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Morphisms.Proper
import Mathlib.AlgebraicGeometry.Morphisms.SchemeTheoreticallyDominant
import Mathlib.AlgebraicTopology.ModelCategory.Basic
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Bernstein
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.GrothendieckCategory.Basic
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Groupoid.Discrete
import Mathlib.CategoryTheory.Groupoid.Grpd.Basic
import Mathlib.CategoryTheory.Groupoid.VertexGroup
import Mathlib.CategoryTheory.IsoCat
import Mathlib.CategoryTheory.Limits.SmallComplete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Presentable.LocallyPresentable
import Mathlib.CategoryTheory.Subobject.Classifier.Defs
import Mathlib.CategoryTheory.Triangulated.Pretriangulated
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Lean.Meta.Inductive
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.IdealSheaf.Functorial
import Mathlib.AlgebraicGeometry.Morphisms.Finite
import Mathlib.AlgebraicGeometry.Morphisms.Flat
import Mathlib.AlgebraicTopology.ModelCategory.Instances
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.GrothendieckAxioms.Basic
import Mathlib.CategoryTheory.Abelian.Subobject
import Mathlib.CategoryTheory.Adjunction.AdjointFunctorTheorems
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Presentable.CardinalFilteredPresentation
import Mathlib.CategoryTheory.Subobject.Presheaf
import Mathlib.CategoryTheory.Triangulated.TriangleShift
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
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Measure.FiniteMeasure
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.Topology.ContinuousMap.Polynomial
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_epi_specMap_of_injective_of_finite

set_option autoImplicit false

open CategoryTheory Opposite TopologicalSpace

universe u

namespace AlgebraicGeometry
p2m_export "AlgebraicGeometry" "Scheme.IdealSheafData.ideal_bot LocallyRingedSpace Surjective Scheme.ker_of_isAffine Scheme.Hom Scheme.forgetToLocallyRingedSpace Spec Spec.map Scheme.ΓSpecIso_inv_naturality Scheme SheafedSpace.epi_of_base_surjective_of_stalk_mono PresheafedSpace Scheme.Hom.app_injective IsSchemeTheoreticallyDominant LocallyRingedSpace.forgetToSheafedSpace PresheafedSpace.congr_app SheafedSpace.forgetToPresheafedSpace SheafedSpace isSchemeTheoreticallyDominant_iff Scheme.IdealSheafData.ofIdealTop_ideal Scheme.IdealSheafData Scheme.ΓSpecIso"
p2m_open "AlgebraicGeometry"

namespace PresheafedSpace p2m_export "AlgebraicGeometry.PresheafedSpace" "Hom ext Γ congr_app" end PresheafedSpace
p2m_open_scoped "AlgebraicGeometry.PresheafedSpace" in

theorem PresheafedSpace.epi_of_base_surjective_of_mono_c_app {C : Type*} [Category C]
    {X Y : PresheafedSpace C} (f : X ⟶ Y)
    (h₁ : Function.Surjective f.base) (h₂ : ∀ U, Mono (f.c.app U)) : Epi f := by
  constructor
  intro Z ⟨g, gc⟩ ⟨h, hc⟩ e
  obtain rfl : g = h := ConcreteCategory.hom_ext _ _ fun y => by
    rw [← (h₁ y).choose_spec]
    simpa using congr(($e).base.hom (h₁ y).choose)
  suffices hgh : gc = hc by subst hgh; rfl
  refine NatTrans.ext (funext fun U => ?_)
  have key := PresheafedSpace.congr_app e U
  dsimp at key
  simp only [CategoryTheory.Functor.map_id, Category.comp_id] at key
  exact (cancel_mono (f.c.app _)).mp key

namespace Scheme p2m_export "AlgebraicGeometry.Scheme" "IdealSheafData.ideal_bot ker_of_isAffine Hom Γ forgetToLocallyRingedSpace ΓSpecIso_inv_naturality Hom.app_injective Opens IdealSheafData.ofIdealTop_ideal IdealSheafData ΓSpecIso" end Scheme
p2m_open_scoped "AlgebraicGeometry.Scheme" in

theorem Scheme.epi_of_surjective_of_app_injective {X Y : Scheme.{u}} (f : X ⟶ Y) [Surjective f]
    (h : ∀ U : Y.Opens, Function.Injective (f.app U)) : Epi f := by
  apply CategoryTheory.Functor.epi_of_epi_map Scheme.forgetToLocallyRingedSpace
  apply CategoryTheory.Functor.epi_of_epi_map LocallyRingedSpace.forgetToSheafedSpace
  apply CategoryTheory.Functor.epi_of_epi_map SheafedSpace.forgetToPresheafedSpace
  apply PresheafedSpace.epi_of_base_surjective_of_mono_c_app _ ‹Surjective f›.surj
  intro U
  exact ConcreteCategory.mono_of_injective (f.app (unop U)) (h (unop U))

theorem isSchemeTheoreticallyDominant_specMap_of_injective {A B : CommRingCat.{u}} (φ : A ⟶ B)
    (hφ : Function.Injective φ) : IsSchemeTheoreticallyDominant (Spec.map φ) := by
  rw [isSchemeTheoreticallyDominant_iff, Scheme.ker_of_isAffine]
  have happ : Function.Injective (Spec.map φ).appTop := by
    have h1 : (Spec.map φ).appTop = (Scheme.ΓSpecIso A).hom ≫ φ ≫ (Scheme.ΓSpecIso B).inv := by
      rw [Scheme.ΓSpecIso_inv_naturality, Iso.hom_inv_id_assoc]
    rw [h1]
    intro x y hxy
    simp only [CategoryTheory.comp_apply] at hxy
    exact (ConcreteCategory.bijective_of_isIso (Scheme.ΓSpecIso A).hom).1
      (hφ ((ConcreteCategory.bijective_of_isIso (Scheme.ΓSpecIso B).inv).1 hxy))
  rw [(RingHom.injective_iff_ker_eq_bot _).mp happ]
  ext U : 2
  simp [Scheme.IdealSheafData.ofIdealTop_ideal, Scheme.IdealSheafData.ideal_bot]

end AlgebraicGeometry

open _root_.AlgebraicGeometry _root_.P2MW.S_AlgebraicGeometry_epi_specMap_of_injective_of_finite.AlgebraicGeometry in
theorem solution
    {A B : Type u} [CommRing A] [CommRing B] (φ : A →+* B)
    (hφ : Function.Injective φ) (hfin : φ.Finite) :
    CategoryTheory.Epi (AlgebraicGeometry.Spec.map (CommRingCat.ofHom φ)) := by
  haveI : Surjective (Spec.map (CommRingCat.ofHom φ)) :=
    ⟨hfin.to_isIntegral.comap_surjective hφ⟩
  haveI := isSchemeTheoreticallyDominant_specMap_of_injective (CommRingCat.ofHom φ) hφ
  exact Scheme.epi_of_surjective_of_app_injective _ ((Spec.map (CommRingCat.ofHom φ)).app_injective)

end S_AlgebraicGeometry_epi_specMap_of_injective_of_finite
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_epi_specMap_of_injective_of_finite.lean
section
set_option autoImplicit false

universe u

theorem AlgebraicGeometry.epi_specMap_of_injective_of_finite
    {A B : Type u} [CommRing A] [CommRing B] (φ : A →+* B)
    (hφ : Function.Injective φ) (hfin : φ.Finite) :
    CategoryTheory.Epi (AlgebraicGeometry.Spec.map (CommRingCat.ofHom φ)) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_epi_specMap_of_injective_of_finite.solution

end
