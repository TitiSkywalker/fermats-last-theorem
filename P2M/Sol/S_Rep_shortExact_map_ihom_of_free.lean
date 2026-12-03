import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Module.StablyFree.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.IsoCat
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Pi.Monoidal
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Triangulated.HomologicalFunctor
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RepresentationTheory.Coinduced
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.ConcreteCategory
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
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
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Preadditive.Projective.Preserves
import Mathlib.CategoryTheory.Shift.ShiftSequence
import Mathlib.CategoryTheory.Triangulated.Subcategory
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Commutator.Finite
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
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
import Mathlib.RepresentationTheory.Rep.Res
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Rep_shortExact_map_ihom_of_free

set_option autoImplicit false
set_option maxHeartbeats 800000
set_option synthInstance.maxHeartbeats 80000

open CategoryTheory

namespace Rep p2m_export "Rep" "V of epi_iff_surjective mono_iff_injective ρ Hom id_apply" end Rep
p2m_open_scoped "Rep" in

theorem Rep.shortExact_of_hom₄ {k G : Type} [CommRing k] [Group G] {S : ShortComplex (Rep k G)}
    (hf : Function.Injective S.f.hom) (hg : Function.Surjective S.g.hom)
    (hfg : ∀ y : S.X₂, S.g.hom y = 0 ↔ y ∈ Set.range S.f.hom) : S.ShortExact := by
  refine ShortComplex.ShortExact.mk' ?_ ((Rep.mono_iff_injective _).2 hf) ((Rep.epi_iff_surjective _).2 hg)
  refine Functor.reflects_exact_of_faithful (forget₂ (Rep k G) (ModuleCat k)) _ ?_
  rw [ShortComplex.ShortExact.moduleCat_exact_iff_function_exact]
  intro y
  exact hfg y

p2m_open_scoped "Rep" in

theorem Rep.ihom_map_hom_apply_apply {k G : Type} [CommRing k] [Group G] (R : Rep k G) {X Y : Rep k G} (φ : X ⟶ Y)
    (x : (ihom R).obj X) (r : R) :
    (show R →ₗ[k] Y from ((ihom R).map φ).hom x) r = φ.hom ((show R →ₗ[k] X from x) r) := rfl

p2m_open_scoped "Rep" in

theorem Rep.apply_eq_zero_iff_of_shortExact {k G : Type} [CommRing k] [Group G] {X : ShortComplex (Rep k G)}
    (hX : X.ShortExact) (y : X.X₂) : X.g.hom y = 0 ↔ y ∈ Set.range X.f.hom :=
  ((ShortComplex.ShortExact.moduleCat_exact_iff_function_exact _).1 (hX.exact.map (forget₂ (Rep k G) (ModuleCat k)))) y

p2m_open_scoped "Rep" in

theorem Rep.ihom_map_hom_injective {k G : Type} [CommRing k] [Group G] (R : Rep k G) {X Y : Rep k G} (φ : X ⟶ Y)
    (hφ : Function.Injective φ.hom) : Function.Injective ((ihom R).map φ).hom := by
  intro x x' h
  have h' : ∀ r : R, (show R →ₗ[k] Y from ((ihom R).map φ).hom x) r = (show R →ₗ[k] Y from ((ihom R).map φ).hom x') r :=
    fun r => by rw [h]
  apply LinearMap.ext
  intro r
  exact hφ (by simpa only [Rep.ihom_map_hom_apply_apply] using h' r)

p2m_open_scoped "Rep" in

theorem Rep.ihom_map_hom_surjective {k G : Type} [CommRing k] [Group G] (V : Type) [AddCommGroup V] [Module k V]
    [Module.Projective k V] (ρ : Representation k G V) {X Y : Rep k G} (φ : X ⟶ Y) (hφ : Function.Surjective φ.hom) :
    Function.Surjective ((ihom (Rep.of ρ)).map φ).hom := by
  intro y
  obtain ⟨h, hh⟩ := Module.projective_lifting_property (φ.hom.toLinearMap) (show V →ₗ[k] Y from y) hφ
  refine ⟨(show (ihom (Rep.of ρ)).obj X from h), ?_⟩
  apply LinearMap.ext
  intro r
  rw [Rep.ihom_map_hom_apply_apply]
  exact LinearMap.congr_fun hh r

p2m_open_scoped "Rep" in

theorem Rep.ihom_map_hom_apply_eq_zero_iff {k G : Type} [CommRing k] [Group G] (R : Rep k G) {X : ShortComplex (Rep k G)}
    (hf : Function.Injective X.f.hom) (hfg : ∀ y : X.X₂, X.g.hom y = 0 ↔ y ∈ Set.range X.f.hom)
    (h : (ihom R).obj X.X₂) : ((ihom R).map X.g).hom h = 0 ↔ h ∈ Set.range ((ihom R).map X.f).hom := by
  constructor
  · intro h0
    have hr : ∀ r : R, (show R →ₗ[k] X.X₂ from h) r ∈ Set.range X.f.hom := fun r => by
      rw [← hfg, ← Rep.ihom_map_hom_apply_apply R X.g h r, h0]
      rfl
    choose s hs using hr

    let h' : R →ₗ[k] X.X₁ :=
      { toFun := s
        map_add' := fun r r' => hf (by rw [map_add, hs, hs, hs, map_add])
        map_smul' := fun c r => hf (by rw [RingHom.id_apply, map_smul, hs, hs, map_smul]) }
    refine ⟨(show (ihom R).obj X.X₁ from h'), ?_⟩
    apply LinearMap.ext
    intro r
    rw [Rep.ihom_map_hom_apply_apply]
    exact hs r
  · rintro ⟨h', rfl⟩
    apply LinearMap.ext
    intro r
    rw [Rep.ihom_map_hom_apply_apply, Rep.ihom_map_hom_apply_apply]
    exact (hfg _).2 ⟨_, rfl⟩

theorem solution {G : Type} [Group G] (V : Type) [AddCommGroup V] [Module.Free ℤ V]
    (ρ : Representation ℤ G V) {X : ShortComplex (Rep ℤ G)} (hX : X.ShortExact) :
    (X.map (ihom (Rep.of ρ))).ShortExact := by
  have hf : Function.Injective X.f.hom := (Rep.mono_iff_injective _).1 hX.mono_f
  have hg : Function.Surjective X.g.hom := (Rep.epi_iff_surjective _).1 hX.epi_g
  have hfg := Rep.apply_eq_zero_iff_of_shortExact hX
  exact Rep.shortExact_of_hom₄ (Rep.ihom_map_hom_injective (Rep.of ρ) X.f hf)
    (Rep.ihom_map_hom_surjective V ρ X.g hg) (Rep.ihom_map_hom_apply_eq_zero_iff (Rep.of ρ) hf hfg)

end S_Rep_shortExact_map_ihom_of_free
end P2MW

-- merged from Theorems/Thm_Rep_shortExact_map_ihom_of_free.lean
section
set_option autoImplicit false

open CategoryTheory
theorem Rep.shortExact_map_ihom_of_free {G : Type} [Group G] (V : Type) [AddCommGroup V] [Module.Free ℤ V]
    (ρ : Representation ℤ G V) {X : ShortComplex (Rep ℤ G)} (hX : X.ShortExact) :
    (X.map (ihom (Rep.of ρ))).ShortExact := by p2m_exact_reverting @_root_.P2MW.S_Rep_shortExact_map_ihom_of_free.solution

end
