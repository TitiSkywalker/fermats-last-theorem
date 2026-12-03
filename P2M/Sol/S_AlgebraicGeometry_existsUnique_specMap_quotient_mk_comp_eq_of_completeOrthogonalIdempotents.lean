import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.PullbackCarrier
import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
import Mathlib.Analysis.AperiodicOrder.Delone.Basic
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
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Euclidean.Sphere.Basic
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.Ring.LinearAlgebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.ResidueField
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Convex.StrictConvexBetween
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Affine.Convex
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Basic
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
import Mathlib.Order.Category.PartOrd
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.Order.UpperLower.Relative
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.MetricSpace.Cover
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AlgebraicGeometry_existsUnique_specMap_quotient_mk_comp_eq_of_completeOrthogonalIdempotents

set_option autoImplicit false

p2m_open "CategoryTheory CategoryTheory.Limits AlgebraicGeometry P2MW.S_AlgebraicGeometry_existsUnique_specMap_quotient_mk_comp_eq_of_completeOrthogonalIdempotents.AlgebraicGeometry"

universe u

namespace AlgebraicGeometry
p2m_export "AlgebraicGeometry" "Spec.map_comp Scheme.isEmpty_pullback_iff IsOpenImmersion.of_isLocalization isInitialOfIsEmpty Spec Spec.map Scheme IsOpenImmersion Scheme.Cover.mkOfCovers Scheme.Cover.ι_glueMorphisms Scheme.Cover.hom_ext Scheme.Cover"
namespace GlueIdem
p2m_open "AlgebraicGeometry"

variable {S : Type u} [CommRing S] {ι : Type} (e : ι → S)

noncomputable abbrev chart (i : ι) : Spec (CommRingCat.of (S ⧸ Ideal.span {1 - e i})) ⟶ Spec (CommRingCat.of S) :=
  Spec.map (CommRingCat.ofHom (Ideal.Quotient.mk (Ideal.span {1 - e i})))

theorem isLocalization_away (he : OrthogonalIdempotents e) (i : ι) :
    IsLocalization.Away (e i) (S ⧸ Ideal.span {1 - e i}) :=
  IsLocalization.away_of_isIdempotentElem (he.idem i)
    (by rw [Ideal.Quotient.algebraMap_eq, Ideal.mk_ker]) Ideal.Quotient.mk_surjective

theorem range_chart (i : ι) :
    Set.range (chart e i).base = PrimeSpectrum.zeroLocus (Ideal.span {1 - e i} : Ideal S) := by
  change Set.range (PrimeSpectrum.comap (Ideal.Quotient.mk (Ideal.span {1 - e i}))) = _
  rw [range_comap_of_surjective _ _ Ideal.Quotient.mk_surjective, Ideal.mk_ker]

theorem mem_range_chart_iff (i : ι) (x : PrimeSpectrum S) :
    x ∈ Set.range (chart e i).base ↔ 1 - e i ∈ x.asIdeal := by
  rw [range_chart]
  change ((Ideal.span {1 - e i} : Ideal S) : Set S) ⊆ x.asIdeal ↔ _
  rw [SetLike.coe_subset_coe, Ideal.span_singleton_le_iff_mem]

variable [Fintype ι]

theorem isOpenImmersion_chart (he : CompleteOrthogonalIdempotents e) (i : ι) : IsOpenImmersion (chart e i) := by
  haveI := isLocalization_away e he.toOrthogonalIdempotents i
  exact IsOpenImmersion.of_isLocalization (e i)

theorem covers (he : CompleteOrthogonalIdempotents e) (x : PrimeSpectrum S) :
    ∃ (i : ι) (y : ↥(Spec (CommRingCat.of (S ⧸ Ideal.span {1 - e i})))), (chart e i).base y = x := by
  classical

  have hsum : ∑ i, e i ∉ x.asIdeal := by
    rw [he.complete]; exact fun h => x.2.ne_top ((Ideal.eq_top_iff_one _).mpr h)
  obtain ⟨i, -, hi⟩ : ∃ i ∈ Finset.univ, e i ∉ x.asIdeal := by
    by_contra h
    push Not at h
    exact hsum (Ideal.sum_mem _ fun i hi => h i hi)
  have hmem : 1 - e i ∈ x.asIdeal := by
    have h0 : e i * (1 - e i) ∈ x.asIdeal := by
      rw [mul_sub, mul_one, (he.idem i).eq, sub_self]; exact x.asIdeal.zero_mem
    exact (x.2.mem_or_mem h0).resolve_left hi
  obtain ⟨y, hy⟩ := (mem_range_chart_iff e i x).mpr hmem
  exact ⟨i, y, hy⟩

theorem disjoint_range_chart (he : CompleteOrthogonalIdempotents e) {i k : ι} (hik : i ≠ k) :
    Disjoint (Set.range (chart e i).base) (Set.range (chart e k).base) := by
  rw [Set.disjoint_iff_forall_ne]
  rintro x hx _ hx' rfl
  have hx := (mem_range_chart_iff e i x).mp hx
  have hx' := (mem_range_chart_iff e k x).mp hx'
  have h1 : (1 : S) = (1 - e i) + (1 - e k) - (1 - e i) * (1 - e k) := by
    have := he.ortho hik
    linear_combination this
  apply x.2.ne_top
  rw [Ideal.eq_top_iff_one, h1]
  exact x.asIdeal.sub_mem (x.asIdeal.add_mem hx hx') (x.asIdeal.mul_mem_left _ hx')

noncomputable abbrev cover (he : CompleteOrthogonalIdempotents e) : (Spec (CommRingCat.of S)).OpenCover :=
  Scheme.Cover.mkOfCovers ι (fun i => Spec (CommRingCat.of (S ⧸ Ideal.span {1 - e i}))) (chart e)
    (covers e he) (fun i => isOpenImmersion_chart e he i)

end AlgebraicGeometry.GlueIdem
p2m_reactivate "P2MW.S_AlgebraicGeometry_existsUnique_specMap_quotient_mk_comp_eq_of_completeOrthogonalIdempotents.AlgebraicGeometry P2MW.S_AlgebraicGeometry_existsUnique_specMap_quotient_mk_comp_eq_of_completeOrthogonalIdempotents.AlgebraicGeometry.GlueIdem"
p2m_reactivate "P2MW.S_AlgebraicGeometry_existsUnique_specMap_quotient_mk_comp_eq_of_completeOrthogonalIdempotents.AlgebraicGeometry"

open AlgebraicGeometry.GlueIdem in
theorem solution
    {R : Type u} [CommRing R] {S : Type u} [CommRing S] [Algebra R S]
    {ι : Type} [Fintype ι] (e : ι → S) (he : CompleteOrthogonalIdempotents e)
    {N : Scheme.{u}} (gN : N ⟶ Spec (CommRingCat.of R))
    (φ : ∀ i : ι, Spec (CommRingCat.of (S ⧸ Ideal.span {1 - e i})) ⟶ N)
    (hφ : ∀ i, φ i ≫ gN = Spec.map (CommRingCat.ofHom (algebraMap R (S ⧸ Ideal.span {1 - e i})))) :
    ∃! Φ : Spec (CommRingCat.of S) ⟶ N,
      Φ ≫ gN = Spec.map (CommRingCat.ofHom (algebraMap R S)) ∧
      ∀ i, Spec.map (CommRingCat.ofHom (Ideal.Quotient.mk (Ideal.span {1 - e i}))) ≫ Φ = φ i := by
  classical

  have hcompat : ∀ i k : ι, pullback.fst ((cover e he).f i) ((cover e he).f k) ≫ φ i =
      pullback.snd ((cover e he).f i) ((cover e he).f k) ≫ φ k := by
    intro i k
    by_cases hik : i = k
    · subst hik
      rw [fst_eq_snd_of_mono_eq]
    · haveI : IsEmpty ↥(pullback ((cover e he).f i) ((cover e he).f k)) :=
        Scheme.isEmpty_pullback_iff.mpr (disjoint_range_chart e he hik)
      exact Limits.IsInitial.hom_ext isInitialOfIsEmpty _ _
  have hglue : ∀ i : ι, chart e i ≫ (cover e he).glueMorphisms φ hcompat = φ i :=
    fun i => Scheme.Cover.ι_glueMorphisms (cover e he) φ hcompat i
  refine ⟨(cover e he).glueMorphisms φ hcompat, ⟨?_, fun i => hglue i⟩, ?_⟩
  · apply Scheme.Cover.hom_ext (cover e he)
    intro i
    change chart e i ≫ _ ≫ gN = chart e i ≫ _
    rw [← Category.assoc, hglue, hφ, ← Spec.map_comp]
    rfl
  · rintro Φ' ⟨-, hΦ'⟩
    apply Scheme.Cover.hom_ext (cover e he)
    intro i
    change chart e i ≫ Φ' = chart e i ≫ _
    rw [hglue]
    exact hΦ' i

end S_AlgebraicGeometry_existsUnique_specMap_quotient_mk_comp_eq_of_completeOrthogonalIdempotents
end P2MW

-- merged from Theorems/Thm_AlgebraicGeometry_existsUnique_specMap_quotient_mk_comp_eq_of_completeOrthogonalIdempotents.lean
section
set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

theorem AlgebraicGeometry.existsUnique_specMap_quotient_mk_comp_eq_of_completeOrthogonalIdempotents
    {R : Type u} [CommRing R] {S : Type u} [CommRing S] [Algebra R S]
    {ι : Type} [Fintype ι] (e : ι → S) (he : CompleteOrthogonalIdempotents e)
    {N : Scheme.{u}} (gN : N ⟶ Spec (CommRingCat.of R))
    (φ : ∀ i : ι, Spec (CommRingCat.of (S ⧸ Ideal.span {1 - e i})) ⟶ N)
    (hφ : ∀ i, φ i ≫ gN = Spec.map (CommRingCat.ofHom (algebraMap R (S ⧸ Ideal.span {1 - e i})))) :
    ∃! Φ : Spec (CommRingCat.of S) ⟶ N,
      Φ ≫ gN = Spec.map (CommRingCat.ofHom (algebraMap R S)) ∧
      ∀ i, Spec.map (CommRingCat.ofHom (Ideal.Quotient.mk (Ideal.span {1 - e i}))) ≫ Φ = φ i := by p2m_exact_reverting @_root_.P2MW.S_AlgebraicGeometry_existsUnique_specMap_quotient_mk_comp_eq_of_completeOrthogonalIdempotents.solution

end
