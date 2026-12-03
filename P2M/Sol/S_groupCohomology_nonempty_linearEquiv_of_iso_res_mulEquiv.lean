import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Category.Quiv
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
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
import Mathlib.RepresentationTheory.Coinduced
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Functoriality
import Mathlib.RingTheory.Coalgebra.CoassocSimps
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.PathCategory.MorphismProperty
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
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Coalgebra.Basic
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_groupCohomology_nonempty_linearEquiv_of_iso_res_mulEquiv

set_option autoImplicit false
open CategoryTheory groupCohomology Rep

theorem solution
    {k G H : Type} [CommRing k] [Group G] [Group H]
    (e : G ≃* H) (A : Rep k G) (B : Rep k H) (φ : A ≅ Rep.res e.toMonoidHom B) (n : ℕ) :
    ∃ ψ : groupCohomology A n ≃ₗ[k] groupCohomology B n,
      ∀ x : groupCohomology B n,
        ψ.symm x = (groupCohomology.map e.toMonoidHom (φ.inv : Rep.res e.toMonoidHom B ⟶ A) n).hom x := by
  classical

  have hA : ∀ x : A, Rep.Hom.hom φ.inv (Rep.Hom.hom φ.hom x) = x := by
    intro x
    have h := congrFun (congrArg (fun f : A ⟶ A => ⇑(Rep.Hom.hom f)) φ.hom_inv_id) x
    exact h
  have hB : ∀ x : Rep.res e.toMonoidHom B, Rep.Hom.hom φ.hom (Rep.Hom.hom φ.inv x) = x := by
    intro x
    have h := congrFun (congrArg (fun f : Rep.res e.toMonoidHom B ⟶ Rep.res e.toMonoidHom B => ⇑(Rep.Hom.hom f))
      φ.inv_hom_id) x
    exact h

  haveI hcomp : ∀ i : ℕ, IsIso ((cochainsMap e.toMonoidHom (φ.inv : Rep.res e.toMonoidHom B ⟶ A)).f i) := by
    intro i
    rw [cochainsMap_f]
    haveI h1 : IsIso (ModuleCat.ofHom (LinearMap.funLeft k ↑B fun x : Fin i → G => ⇑e.toMonoidHom ∘ x)) := by
      refine (ConcreteCategory.isIso_iff_bijective _).mpr ?_
      have hinj : Function.Injective (fun x : Fin i → G => ⇑e.toMonoidHom ∘ x) :=
        fun a b h => funext fun j => e.injective (congrFun h j)
      have hsurj : Function.Surjective (fun x : Fin i → G => ⇑e.toMonoidHom ∘ x) :=
        fun y => ⟨fun j => e.symm (y j), funext fun j => e.apply_symm_apply (y j)⟩
      exact ⟨LinearMap.funLeft_injective_of_surjective k _ _ hsurj,
        LinearMap.funLeft_surjective_of_injective k _ _ hinj⟩
    haveI h2 : IsIso (ModuleCat.ofHom ((Rep.Hom.hom (φ.inv : Rep.res e.toMonoidHom B ⟶ A)).compLeft (Fin i → G))) := by
      refine (ConcreteCategory.isIso_iff_bijective _).mpr ?_
      refine Function.bijective_iff_has_inverse.mpr ⟨(Rep.Hom.hom φ.hom).compLeft (Fin i → G), ?_, ?_⟩
      · intro g
        funext j
        exact hB (g j)
      · intro g
        funext j
        exact hA (g j)
    infer_instance
  haveI : IsIso (cochainsMap e.toMonoidHom (φ.inv : Rep.res e.toMonoidHom B ⟶ A)) :=
    HomologicalComplex.Hom.isIso_of_components _
  haveI : IsIso (groupCohomology.map e.toMonoidHom (φ.inv : Rep.res e.toMonoidHom B ⟶ A) n) := by
    show IsIso (HomologicalComplex.homologyMap _ n)
    infer_instance
  refine ⟨(asIso (groupCohomology.map e.toMonoidHom (φ.inv : Rep.res e.toMonoidHom B ⟶ A) n)).toLinearEquiv.symm, ?_⟩
  intro x
  rw [LinearEquiv.symm_symm]
  rfl

end S_groupCohomology_nonempty_linearEquiv_of_iso_res_mulEquiv
end P2MW

-- merged from Theorems/Thm_groupCohomology_nonempty_linearEquiv_of_iso_res_mulEquiv.lean
section
set_option autoImplicit false
open CategoryTheory groupCohomology Rep

theorem groupCohomology.nonempty_linearEquiv_of_iso_res_mulEquiv
    {k G H : Type} [CommRing k] [Group G] [Group H]
    (e : G ≃* H) (A : Rep k G) (B : Rep k H) (φ : A ≅ Rep.res e.toMonoidHom B) (n : ℕ) :
    ∃ ψ : groupCohomology A n ≃ₗ[k] groupCohomology B n,
      ∀ x : groupCohomology B n,
        ψ.symm x = (groupCohomology.map e.toMonoidHom (φ.inv : Rep.res e.toMonoidHom B ⟶ A) n).hom x := by p2m_exact_reverting @_root_.P2MW.S_groupCohomology_nonempty_linearEquiv_of_iso_res_mulEquiv.solution

end
