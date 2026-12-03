import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicGeometry.Morphisms.Smooth
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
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
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Abelian
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Colimits
import Mathlib.Algebra.Category.ModuleCat.Sheaf.PullbackContinuous
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.FunctionField
import Mathlib.AlgebraicGeometry.Modules.Presheaf
import Mathlib.AlgebraicGeometry.Morphisms.Flat
import Mathlib.AlgebraicGeometry.Noetherian
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Bicategory.Adjunction.Cat
import Mathlib.CategoryTheory.Bicategory.Functor.LocallyDiscrete
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.FintypeCat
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
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RingHom.LocallyStandardSmooth
import Mathlib.RingTheory.Smooth.Field
import Mathlib.Topology.Sheaves.Module
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_eq_of_isStandardSmoothOfRelativeDimension_appLE_of_smoothOfRelativeDimension

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry TopologicalSpace

namespace BenchOIIIb

theorem rank_kaehlerDifferential_of_isLocalization
    (A S O : Type u) [CommRing A] [CommRing S] [CommRing O] [Algebra A S] [Algebra S O] [Algebra A O]
    [IsScalarTower A S O] (M : Submonoid S) [IsLocalization M O] [Nontrivial O]
    (r : ℕ) [Algebra.IsStandardSmoothOfRelativeDimension r A S] :
    Module.rank O (Ω[O⁄A]) = r := by
  haveI : Nontrivial S := (algebraMap S O).domain_nontrivial
  haveI : Algebra.IsStandardSmooth A S := Algebra.IsStandardSmoothOfRelativeDimension.isStandardSmooth r
  haveI : IsLocalizedModule M (KaehlerDifferential.map A A S O) := KaehlerDifferential.isLocalizedModule_map A S O M
  let b := Module.Free.chooseBasis S (Ω[S⁄A])
  let b' := b.ofIsLocalizedModule O M (KaehlerDifferential.map A A S O)
  rw [← b'.mk_eq_rank'', ← Module.Free.rank_eq_card_chooseBasisIndex,
    Algebra.IsStandardSmoothOfRelativeDimension.rank_kaehlerDifferential r]

end BenchOIIIb

theorem solution
    {k : Type u} [Field k] {F : Scheme.{u}} (g : F ⟶ Spec (CommRingCat.of k)) (n : ℕ)
    (hg : SmoothOfRelativeDimension n g)
    (m : ℕ) (U : (Spec (CommRingCat.of k)).Opens) (W : F.Opens) (hW : IsAffineOpen W)
    (w : F) (hw : w ∈ W) (e : W ≤ g ⁻¹ᵁ U)
    (hm : (g.appLE U W e).hom.IsStandardSmoothOfRelativeDimension m) : m = n := by
  classical
  obtain ⟨U', hU', V', hV', hwV', e', hn⟩ := hg.exists_isStandardSmoothOfRelativeDimension w

  have hUtop : U = ⊤ := by
    ext x
    refine ⟨fun _ => trivial, fun _ => ?_⟩
    rw [Subsingleton.elim x (g.base w)]
    exact e hw
  have hU'top : U' = ⊤ := by
    ext x
    refine ⟨fun _ => trivial, fun _ => ?_⟩
    rw [Subsingleton.elim x (g.base w)]
    exact e' hwV'
  subst hUtop hU'top

  letI algAO : Algebra (Γ(Spec (CommRingCat.of k), ⊤)) (F.presheaf.stalk w) :=
    (g.app ⊤ ≫ F.presheaf.germ (g ⁻¹ᵁ ⊤) w (e hw)).hom.toAlgebra

  letI a₁ : Algebra (Γ(Spec (CommRingCat.of k), ⊤)) Γ(F, W) := (g.appLE ⊤ W e).hom.toAlgebra
  haveI : Algebra.IsStandardSmoothOfRelativeDimension m (Γ(Spec (CommRingCat.of k), ⊤)) Γ(F, W) := hm
  letI s₁ : Algebra Γ(F, W) (F.presheaf.stalk w) := F.presheaf.algebra_section_stalk (⟨w, hw⟩ : W)
  haveI t₁ : IsScalarTower (Γ(Spec (CommRingCat.of k), ⊤)) Γ(F, W) (F.presheaf.stalk w) :=
    IsScalarTower.of_algebraMap_eq' (by
      change (g.app ⊤ ≫ F.presheaf.germ (g ⁻¹ᵁ ⊤) w (e hw)).hom =
        (F.presheaf.germ W w hw).hom.comp (g.appLE ⊤ W e).hom
      rw [← CommRingCat.hom_comp, Scheme.Hom.appLE, Category.assoc, TopCat.Presheaf.germ_res])
  haveI l₁ := hW.isLocalization_stalk ⟨w, hw⟩
  have r₁ := BenchOIIIb.rank_kaehlerDifferential_of_isLocalization (Γ(Spec (CommRingCat.of k), ⊤)) Γ(F, W)
    (F.presheaf.stalk w) (hW.primeIdealOf ⟨w, hw⟩).asIdeal.primeCompl m

  letI a₂ : Algebra (Γ(Spec (CommRingCat.of k), ⊤)) Γ(F, V') := (g.appLE ⊤ V' e').hom.toAlgebra
  haveI : Algebra.IsStandardSmoothOfRelativeDimension n (Γ(Spec (CommRingCat.of k), ⊤)) Γ(F, V') := hn
  letI s₂ : Algebra Γ(F, V') (F.presheaf.stalk w) := F.presheaf.algebra_section_stalk (⟨w, hwV'⟩ : V')
  haveI t₂ : IsScalarTower (Γ(Spec (CommRingCat.of k), ⊤)) Γ(F, V') (F.presheaf.stalk w) :=
    IsScalarTower.of_algebraMap_eq' (by
      change (g.app ⊤ ≫ F.presheaf.germ (g ⁻¹ᵁ ⊤) w (e hw)).hom =
        (F.presheaf.germ V' w hwV').hom.comp (g.appLE ⊤ V' e').hom
      rw [← CommRingCat.hom_comp, Scheme.Hom.appLE, Category.assoc, TopCat.Presheaf.germ_res])
  haveI l₂ := hV'.isLocalization_stalk ⟨w, hwV'⟩
  have r₂ := BenchOIIIb.rank_kaehlerDifferential_of_isLocalization (Γ(Spec (CommRingCat.of k), ⊤)) Γ(F, V')
    (F.presheaf.stalk w) (hV'.primeIdealOf ⟨w, hwV'⟩).asIdeal.primeCompl n
  exact_mod_cast r₁.symm.trans r₂

end S_AlgebraicGeometry_eq_of_isStandardSmoothOfRelativeDimension_appLE_of_smoothOfRelativeDimension
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_eq_of_isStandardSmoothOfRelativeDimension_appLE_of_smoothOfRelativeDimension.lean
section
set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

theorem AlgebraicGeometry.eq_of_isStandardSmoothOfRelativeDimension_appLE_of_smoothOfRelativeDimension
    {k : Type u} [Field k] {F : Scheme.{u}} (g : F ⟶ Spec (CommRingCat.of k)) (n : ℕ)
    (hg : SmoothOfRelativeDimension n g)
    (m : ℕ) (U : (Spec (CommRingCat.of k)).Opens) (W : F.Opens) (hW : IsAffineOpen W)
    (w : F) (hw : w ∈ W) (e : W ≤ g ⁻¹ᵁ U)
    (hm : (g.appLE U W e).hom.IsStandardSmoothOfRelativeDimension m) : m = n := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_eq_of_isStandardSmoothOfRelativeDimension_appLE_of_smoothOfRelativeDimension.solution

end
