import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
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
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.Bialgebra.Equiv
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
import Mathlib.Topology.Category.Compactum
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Abelian
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Colimits
import Mathlib.Algebra.Category.ModuleCat.Sheaf.PullbackContinuous
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.PEmptyInstances
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicGeometry.Modules.Presheaf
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
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Sheaves.Module
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_Scheme_Hom_isIso_app_of_isIso_morphismRestrict_of_bijective_presheaf_map

set_option autoImplicit false

universe u

p2m_open "CategoryTheory CategoryTheory.Limits AlgebraicGeometry P2MW.S_AlgebraicGeometry_Scheme_Hom_isIso_app_of_isIso_morphismRestrict_of_bijective_presheaf_map.AlgebraicGeometry TopologicalSpace"

namespace AlgebraicGeometry
p2m_export "AlgebraicGeometry" "map_injective_of_isIntegral Scheme.Hom morphismRestrict_app Scheme.Hom.image_preimage_eq_opensRange_inf IsIntegral Scheme image_morphismRestrict_preimage Scheme.Opens Scheme.Opens.opensRange_ι"
namespace Scheme
p2m_export "AlgebraicGeometry.Scheme" "Hom Γ Hom.image_preimage_eq_opensRange_inf Opens Opens.opensRange_ι"
namespace Hom
p2m_export "AlgebraicGeometry.Scheme.Hom" "app image_preimage_eq_opensRange_inf naturality comp_apply"
namespace OConnected
p2m_open "AlgebraicGeometry.Scheme.Hom AlgebraicGeometry.Scheme AlgebraicGeometry"

variable {X Y : Scheme.{u}} (f : Y ⟶ X) (U : X.Opens) [IsIso (f ∣_ U)]

theorem isIso_app_of_le (V : X.Opens) (hV : V ≤ U) : IsIso (f.app V) := by
  obtain ⟨V₁, rfl⟩ : ∃ V₁ : U.toScheme.Opens, U.ι ''ᵁ V₁ = V :=
    ⟨U.ι ⁻¹ᵁ V, by rw [Scheme.Hom.image_preimage_eq_opensRange_inf, Scheme.Opens.opensRange_ι,
      inf_eq_right.mpr hV]⟩
  have h := morphismRestrict_app f U V₁
  have i1 : IsIso ((f ∣_ U).app V₁) := inferInstance
  have i2 : IsIso (Y.presheaf.map (eqToHom (image_morphismRestrict_preimage f U V₁)).op) := by
    rw [eqToHom_op]; infer_instance
  exact @IsIso.of_isIso_fac_right _ _ _ _ _ _ _ _ i2 i1 h.symm

end AlgebraicGeometry.Scheme.Hom.OConnected

theorem solution
    {X Y : Scheme.{u}} (f : Y ⟶ X) [IsIntegral Y] (U : X.Opens) (hU : IsIso (f ∣_ U))
    (V : X.Opens) (hV : Function.Bijective (X.presheaf.map (homOfLE (inf_le_left : V ⊓ U ≤ V)).op)) :
    IsIso (f.app V) := by
  haveI := hU
  let i : V ⊓ U ⟶ V := homOfLE inf_le_left
  let rX : Γ(X, V) ⟶ Γ(X, V ⊓ U) := X.presheaf.map i.op
  let rY : Γ(Y, f ⁻¹ᵁ V) ⟶ Γ(Y, f ⁻¹ᵁ (V ⊓ U)) := Y.presheaf.map ((Opens.map f.base).map i).op
  have hnat : rX ≫ f.app (V ⊓ U) = f.app V ≫ rY := f.naturality i.op
  haveI hiso : IsIso (f.app (V ⊓ U)) := Scheme.Hom.OConnected.isIso_app_of_le f U (V ⊓ U) inf_le_right
  have hbU : Function.Bijective (f.app (V ⊓ U)).hom := ConcreteCategory.bijective_of_isIso (f.app (V ⊓ U))
  have hc : Function.Bijective ((f.app (V ⊓ U)).hom ∘ rX.hom) := hbU.comp hV
  have hpt : ∀ s, (f.app (V ⊓ U)).hom (rX.hom s) = rY.hom ((f.app V).hom s) := fun s => by
    have := congrArg (fun φ => φ.hom s) hnat
    simpa only [CommRingCat.hom_comp, RingHom.comp_apply] using this
  have hc' : Function.Bijective (rY.hom ∘ (f.app V).hom) := by
    have heq : (f.app (V ⊓ U)).hom ∘ rX.hom = rY.hom ∘ (f.app V).hom := funext hpt
    rw [← heq]; exact hc
  rw [ConcreteCategory.isIso_iff_bijective]
  change Function.Bijective (f.app V).hom
  refine ⟨hc'.1.of_comp, fun t => ?_⟩
  by_cases hne : Nonempty ↥(f ⁻¹ᵁ (V ⊓ U))
  · have hinj : Function.Injective rY.hom :=
      map_injective_of_isIntegral Y ((Opens.map f.base).map i) (H := hne)
    obtain ⟨s, hs⟩ := hc'.2 (rY.hom t)
    exact ⟨s, hinj hs⟩
  · have hempty : ((f ⁻¹ᵁ (V ⊓ U) : Y.Opens) : Set Y) = ∅ :=
      Set.not_nonempty_iff_eq_empty.mp (fun h => hne h.to_subtype)
    have hbot : f ⁻¹ᵁ (V ⊓ U) = ⊥ := Opens.ext (hempty.trans Opens.coe_bot.symm)
    haveI hsub : Subsingleton Γ(Y, f ⁻¹ᵁ (V ⊓ U)) :=
      CommRingCat.subsingleton_of_isTerminal (Y.sheaf.isTerminalOfEqEmpty hbot)
    haveI hsubX : Subsingleton Γ(X, V) := hc.1.subsingleton
    have h1 : (1 : Γ(Y, f ⁻¹ᵁ V)) = 0 := by
      rw [← map_one (f.app V).hom, Subsingleton.elim (1 : Γ(X, V)) 0, map_zero]
    refine ⟨0, ?_⟩
    rw [map_zero, ← mul_one t, h1, mul_zero]

end S_AlgebraicGeometry_Scheme_Hom_isIso_app_of_isIso_morphismRestrict_of_bijective_presheaf_map
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_Scheme_Hom_isIso_app_of_isIso_morphismRestrict_of_bijective_presheaf_map.lean
section
set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

theorem AlgebraicGeometry.Scheme.Hom.isIso_app_of_isIso_morphismRestrict_of_bijective_presheaf_map
    {X Y : Scheme.{u}} (f : Y ⟶ X) [IsIntegral Y] (U : X.Opens) (hU : IsIso (f ∣_ U))
    (V : X.Opens) (hV : Function.Bijective (X.presheaf.map (homOfLE (inf_le_left : V ⊓ U ≤ V)).op)) :
    IsIso (f.app V) := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_Scheme_Hom_isIso_app_of_isIso_morphismRestrict_of_bijective_presheaf_map.solution

end
