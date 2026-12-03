import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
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
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RepresentationTheory.Coinduced
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Functoriality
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
import Mathlib.CategoryTheory.PathCategory.MorphismProperty
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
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
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_groupCohomology_exists_map_eq_of_directed_of_injective

set_option autoImplicit false

universe u v

open CategoryTheory

namespace DirectedLift

variable {k G : Type u} [CommRing k] [Group G]

theorem exists_cocycle_lift {A B : Rep.{u} k G} (ι : A ⟶ B) (hι : Function.Injective ι.hom) (n : ℕ)
    (u : (Fin n → G) → B) (hu : ∀ g, u g ∈ Set.range ι.hom)
    (hdu : (groupCohomology.inhomogeneousCochains B).d n (n + 1) u = 0) :
    ∃ u' : (Fin n → G) → A, (groupCohomology.cochainsMap (MonoidHom.id G) ι).f n u' = u ∧
      (groupCohomology.inhomogeneousCochains A).d n (n + 1) u' = 0 := by
  choose u' hu' using hu
  have hmap : (groupCohomology.cochainsMap (MonoidHom.id G) ι).f n u' = u := by
    funext g
    rw [groupCohomology.cochainsMap_f]
    exact hu' g
  refine ⟨u', hmap, ?_⟩

  haveI : Mono ι := (Rep.mono_iff_injective ι).mpr hι
  have hinj : Function.Injective ((groupCohomology.cochainsMap (MonoidHom.id G) ι).f (n + 1)) :=
    (ModuleCat.mono_iff_injective _).mp inferInstance
  apply hinj
  have hcomm := (groupCohomology.cochainsMap (MonoidHom.id G) ι).comm n (n + 1)
  have h1 : ((groupCohomology.cochainsMap (MonoidHom.id G) ι).f (n + 1))
      ((groupCohomology.inhomogeneousCochains A).d n (n + 1) u') =
      (groupCohomology.inhomogeneousCochains B).d n (n + 1) ((groupCohomology.cochainsMap (MonoidHom.id G) ι).f n u') := by
    have h := congrArg (fun φ => (ModuleCat.Hom.hom φ) u') hcomm
    simpa only [ModuleCat.hom_comp, LinearMap.coe_comp, Function.comp_apply] using h.symm
  rw [map_zero, h1, hmap, hdu]

theorem exists_map_eq [Finite G] {I : Type v} [Preorder I] [IsDirected I (· ≤ ·)]
    {B : Rep.{u} k G} (A : I → Rep.{u} k G) (ι : ∀ i, A i ⟶ B) (hι : ∀ i, Function.Injective (ι i).hom)
    (hmono : ∀ i j, i ≤ j → Set.range (ι i).hom ⊆ Set.range (ι j).hom)
    (hcov : ∀ b : B, ∃ i, b ∈ Set.range (ι i).hom) (n : ℕ) (x : groupCohomology B n) (i₀ : I) :
    ∃ i, i₀ ≤ i ∧ ∃ y : groupCohomology (A i) n,
      (groupCohomology.map (MonoidHom.id G) (ι i) n).hom y = x := by
  classical
  haveI : Nonempty I := ⟨i₀⟩

  induction x using groupCohomology_induction_on with | h z => ?_
  set u : (Fin n → G) → B := (groupCohomology.iCocycles B n).hom z with hu

  haveI : Fintype G := Fintype.ofFinite G
  choose iof hiof using hcov
  obtain ⟨i, hi⟩ := Finset.exists_le (insert i₀ (Finset.univ.image (fun g : Fin n → G => iof (u g))))
  have hi₀ : i₀ ≤ i := hi _ (Finset.mem_insert_self _ _)
  have hvals : ∀ g, u g ∈ Set.range (ι i).hom := fun g =>
    hmono _ _ (hi _ (Finset.mem_insert_of_mem (Finset.mem_image_of_mem _ (Finset.mem_univ g)))) (hiof (u g))

  have hdu : (groupCohomology.inhomogeneousCochains B).d n (n + 1) u = 0 := by
    rw [hu]
    change ((groupCohomology.iCocycles B n) ≫ (groupCohomology.inhomogeneousCochains B).d n (n + 1)).hom z = 0
    rw [HomologicalComplex.iCycles_d, ModuleCat.hom_zero, LinearMap.zero_apply]
  obtain ⟨u', hu', hdu'⟩ := exists_cocycle_lift (ι i) (hι i) n u hvals hdu
  refine ⟨i, hi₀, groupCohomology.π (A i) n (groupCohomology.cocyclesMk u' ?_), ?_⟩
  · simpa [groupCohomology.inhomogeneousCochains.d_def] using hdu'

  have hπ := HomologicalComplex.homologyπ_naturality (groupCohomology.cochainsMap (MonoidHom.id G) (ι i)) n

  change ((groupCohomology.π (A i) n) ≫ groupCohomology.map (MonoidHom.id G) (ι i) n).hom _ = _
  erw [hπ]
  change (groupCohomology.π B n).hom ((groupCohomology.cocyclesMap (MonoidHom.id G) (ι i) n).hom
    (groupCohomology.cocyclesMk u' _)) = (groupCohomology.π B n).hom z
  congr 1
  apply (ModuleCat.mono_iff_injective (groupCohomology.iCocycles B n)).mp inferInstance
  change ((groupCohomology.cocyclesMap (MonoidHom.id G) (ι i) n) ≫ groupCohomology.iCocycles B n).hom _ = _
  rw [HomologicalComplex.cyclesMap_i, ModuleCat.hom_comp, LinearMap.comp_apply]
  erw [groupCohomology.iCocycles_mk]
  rw [hu']

end DirectedLift

theorem solution
    {k G : Type u} [CommRing k] [Group G] [Finite G]
    {I : Type v} [Preorder I] [IsDirected I (· ≤ ·)]
    {B : Rep k G} (A : I → Rep k G) (ι : ∀ i, A i ⟶ B) (hι : ∀ i, Function.Injective (ι i).hom)
    (hmono : ∀ i j, i ≤ j → Set.range (ι i).hom ⊆ Set.range (ι j).hom)
    (hcov : ∀ b : B, ∃ i, b ∈ Set.range (ι i).hom)
    (n : ℕ) (x : groupCohomology B n) (i₀ : I) :
    ∃ i, i₀ ≤ i ∧ ∃ y : groupCohomology (A i) n, (groupCohomology.map (MonoidHom.id G) (ι i) n).hom y = x :=
  DirectedLift.exists_map_eq A ι hι hmono hcov n x i₀

end S_groupCohomology_exists_map_eq_of_directed_of_injective
end P2MW

-- merged from Theorems/Thm_groupCohomology_exists_map_eq_of_directed_of_injective.lean
section
set_option autoImplicit false

universe u v

open CategoryTheory

theorem groupCohomology.exists_map_eq_of_directed_of_injective
    {k G : Type u} [CommRing k] [Group G] [Finite G]
    {I : Type v} [Preorder I] [IsDirected I (· ≤ ·)]
    {B : Rep k G} (A : I → Rep k G) (ι : ∀ i, A i ⟶ B) (hι : ∀ i, Function.Injective (ι i).hom)
    (hmono : ∀ i j, i ≤ j → Set.range (ι i).hom ⊆ Set.range (ι j).hom)
    (hcov : ∀ b : B, ∃ i, b ∈ Set.range (ι i).hom)
    (n : ℕ) (x : groupCohomology B n) (i₀ : I) :
    ∃ i, i₀ ≤ i ∧ ∃ y : groupCohomology (A i) n, (groupCohomology.map (MonoidHom.id G) (ι i) n).hom y = x := by p2m_exact_reverting @_root_.P2MW.S_groupCohomology_exists_map_eq_of_directed_of_injective.solution

end
