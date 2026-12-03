import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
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
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Abelian
import Mathlib.Algebra.Category.ModuleCat.Sheaf.Colimits
import Mathlib.Algebra.Category.ModuleCat.Sheaf.PullbackContinuous
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.AffineScheme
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
import Mathlib.Topology.Sheaves.Module
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_Scheme_germ_app_appIso_inv_mem_maximalIdeal_iff

set_option autoImplicit false

p2m_open "CategoryTheory CategoryTheory.Limits AlgebraicGeometry P2MW.S_AlgebraicGeometry_Scheme_germ_app_appIso_inv_mem_maximalIdeal_iff.AlgebraicGeometry IsLocalRing TopologicalSpace"

universe u

namespace AlgebraicGeometry
p2m_export "AlgebraicGeometry" "Scheme.Hom StructureSheaf.stalkAlgebra_map Scheme.Hom.germ_stalkMap_apply Spec StructureSheaf.toStalk Scheme IsOpenImmersion Scheme.Hom.appIso_inv_app_assoc Scheme.ΓSpecIso"
namespace Scheme
p2m_export "AlgebraicGeometry.Scheme" "Hom Γ Hom.germ_stalkMap_apply Opens Hom.appIso_inv_app_assoc ΓSpecIso"
namespace StalkRead
p2m_open "AlgebraicGeometry.Scheme AlgebraicGeometry"

theorem germ_app_mem_iff {X Y : Scheme.{u}} (f : X ⟶ Y) (V : Y.Opens) (x : X) (hx : f.base x ∈ V) (s : Γ(Y, V)) :
    (X.presheaf.germ (f ⁻¹ᵁ V) x hx).hom ((f.app V).hom s) ∈ maximalIdeal (X.presheaf.stalk x) ↔
      (Y.presheaf.germ V (f.base x) hx).hom s ∈ maximalIdeal (Y.presheaf.stalk (f.base x)) := by
  rw [← Scheme.Hom.germ_stalkMap_apply f V x hx s, IsLocalRing.mem_maximalIdeal, IsLocalRing.mem_maximalIdeal,
    mem_nonunits_iff, mem_nonunits_iff, isUnit_map_iff]

theorem germ_ΓSpecIso_inv_mem_iff (R : CommRingCat.{u}) (q : PrimeSpectrum R) (t : R) :
    ((Spec R).presheaf.germ ⊤ q trivial).hom ((Scheme.ΓSpecIso R).inv t) ∈ maximalIdeal ((Spec R).presheaf.stalk q) ↔
      t ∈ q.asIdeal := by
  have h1 : ((Spec R).presheaf.germ ⊤ q trivial).hom ((Scheme.ΓSpecIso R).inv t) =
      (StructureSheaf.toStalk R q).hom t := rfl
  have h2 : IsUnit ((StructureSheaf.toStalk R q).hom t) ↔ t ∈ q.asIdeal.primeCompl := by
    rw [← StructureSheaf.stalkAlgebra_map]
    exact IsLocalization.AtPrime.isUnit_to_map_iff _ q.asIdeal t
  have h3 : t ∈ q.asIdeal.primeCompl ↔ t ∉ q.asIdeal := Iff.rfl
  rw [h1, IsLocalRing.mem_maximalIdeal, mem_nonunits_iff]
  exact (not_congr h2).trans ((not_congr h3).trans not_not)

theorem germ_appIso_inv_mem_iff {Y : Scheme.{u}} (R : CommRingCat.{u}) (ι : Spec R ⟶ Y) [IsOpenImmersion ι]
    (q : PrimeSpectrum R) (hq : ι.base q ∈ ι ''ᵁ ⊤) (t : R) :
    (Y.presheaf.germ (ι ''ᵁ ⊤) (ι.base q) hq).hom ((ι.appIso ⊤).inv ((Scheme.ΓSpecIso R).inv t)) ∈
        maximalIdeal (Y.presheaf.stalk (ι.base q)) ↔ t ∈ q.asIdeal := by
  rw [← germ_app_mem_iff ι (ι ''ᵁ ⊤) q hq]
  have hmor : (ι.appIso ⊤).inv ≫ ι.app (ι ''ᵁ ⊤) ≫ (Spec R).presheaf.germ (ι ⁻¹ᵁ ι ''ᵁ ⊤) q hq =
      (Spec R).presheaf.germ ⊤ q trivial := by
    rw [Scheme.Hom.appIso_inv_app_assoc]
    exact TopCat.Presheaf.germ_res _ _ _ _
  have : ((Spec R).presheaf.germ (ι ⁻¹ᵁ ι ''ᵁ ⊤) q hq).hom
        ((ι.app (ι ''ᵁ ⊤)).hom ((ι.appIso ⊤).inv ((Scheme.ΓSpecIso R).inv t))) =
      ((Spec R).presheaf.germ ⊤ q trivial).hom ((Scheme.ΓSpecIso R).inv t) :=
    congrArg (fun φ => φ.hom ((Scheme.ΓSpecIso R).inv t)) hmor
  rw [this, germ_ΓSpecIso_inv_mem_iff]

end AlgebraicGeometry.Scheme.StalkRead

theorem solution
    {X Y : Scheme.{u}} (f : Y ⟶ X) (R : CommRingCat.{u}) (ι : Spec R ⟶ X) [IsOpenImmersion ι]
    (y : ↥Y) (q : PrimeSpectrum ↑R) (hy : f.base y ∈ ι ''ᵁ ⊤) (hq : ι.base q = f.base y) (t : ↑R) :
    (Y.presheaf.germ (f ⁻¹ᵁ (ι ''ᵁ ⊤)) y hy).hom
        ((f.app (ι ''ᵁ ⊤)).hom ((ι.appIso ⊤).inv ((Scheme.ΓSpecIso R).inv t))) ∈
      IsLocalRing.maximalIdeal ↑(Y.presheaf.stalk y) ↔ t ∈ q.asIdeal := by
  rw [AlgebraicGeometry.Scheme.StalkRead.germ_app_mem_iff]
  have key : ∀ (z : ↥X) (hz : z ∈ ι ''ᵁ ⊤), ι.base q = z →
      ((X.presheaf.germ (ι ''ᵁ ⊤) z hz).hom ((ι.appIso ⊤).inv ((Scheme.ΓSpecIso R).inv t)) ∈
        IsLocalRing.maximalIdeal ↑(X.presheaf.stalk z) ↔ t ∈ q.asIdeal) := by
    rintro z hz rfl
    exact AlgebraicGeometry.Scheme.StalkRead.germ_appIso_inv_mem_iff R ι q hz t
  exact key _ hy hq

end S_AlgebraicGeometry_Scheme_germ_app_appIso_inv_mem_maximalIdeal_iff
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_Scheme_germ_app_appIso_inv_mem_maximalIdeal_iff.lean
section
set_option autoImplicit false
open CategoryTheory CategoryTheory.Limits AlgebraicGeometry IsLocalRing TopologicalSpace
universe u

theorem AlgebraicGeometry.Scheme.germ_app_appIso_inv_mem_maximalIdeal_iff
    {X Y : Scheme.{u}} (f : Y ⟶ X) (R : CommRingCat.{u}) (ι : Spec R ⟶ X) [IsOpenImmersion ι]
    (y : ↥Y) (q : PrimeSpectrum ↑R) (hy : f.base y ∈ ι ''ᵁ ⊤) (hq : ι.base q = f.base y) (t : ↑R) :
    (Y.presheaf.germ (f ⁻¹ᵁ (ι ''ᵁ ⊤)) y hy).hom
        ((f.app (ι ''ᵁ ⊤)).hom ((ι.appIso ⊤).inv ((Scheme.ΓSpecIso R).inv t))) ∈
      IsLocalRing.maximalIdeal ↑(Y.presheaf.stalk y) ↔ t ∈ q.asIdeal := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_Scheme_germ_app_appIso_inv_mem_maximalIdeal_iff.solution

end
