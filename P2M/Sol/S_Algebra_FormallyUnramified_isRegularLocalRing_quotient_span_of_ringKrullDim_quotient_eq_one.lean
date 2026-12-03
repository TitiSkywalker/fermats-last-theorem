import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.Category.Semilat
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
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
import Mathlib.Algebra.Module.SpanRankOperations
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
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Filtered
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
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
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Algebra_FormallyUnramified_isRegularLocalRing_quotient_span_of_ringKrullDim_quotient_eq_one

set_option autoImplicit false

universe u

open IsLocalRing

namespace OrdRegL67

theorem map_mk_maximalIdeal {R : Type u} [CommRing R] [IsLocalRing R] (I : Ideal R) (hI : I ≠ ⊤) :
    haveI : Nontrivial (R ⧸ I) := Ideal.Quotient.nontrivial_iff.mpr hI
    haveI := IsLocalRing.of_surjective' (Ideal.Quotient.mk I) Ideal.Quotient.mk_surjective
    (maximalIdeal R).map (Ideal.Quotient.mk I) = maximalIdeal (R ⧸ I) := by
  haveI : Nontrivial (R ⧸ I) := Ideal.Quotient.nontrivial_iff.mpr hI
  haveI := IsLocalRing.of_surjective' (Ideal.Quotient.mk I) Ideal.Quotient.mk_surjective
  haveI := IsLocalHom.of_surjective (Ideal.Quotient.mk I) Ideal.Quotient.mk_surjective
  ext x
  obtain ⟨x, rfl⟩ := Ideal.Quotient.mk_surjective x
  simp [sup_eq_left.mpr (le_maximalIdeal hI)]

end OrdRegL67

open OrdRegL67 IsLocalRing in
theorem solution
    {R S : Type u} [CommRing R] [CommRing S] [IsLocalRing R] [IsLocalRing S] [IsNoetherianRing R] [IsNoetherianRing S]
    [Algebra R S] [IsLocalHom (algebraMap R S)] [Algebra.EssFiniteType R S] [Algebra.FormallyUnramified R S]
    (ϖ : R) (hR : IsRegularLocalRing (R ⧸ Ideal.span {ϖ})) (hR1 : ringKrullDim (R ⧸ Ideal.span {ϖ}) = 1)
    (hS1 : ringKrullDim (S ⧸ Ideal.span {algebraMap R S ϖ}) = 1) :
    IsRegularLocalRing (S ⧸ Ideal.span {algebraMap R S ϖ}) := by
  classical

  have hIR : Ideal.span {ϖ} ≠ ⊤ := by
    intro h
    haveI : Subsingleton (R ⧸ Ideal.span {ϖ}) := Ideal.Quotient.subsingleton_iff.mpr h
    rw [ringKrullDim_eq_bot_of_subsingleton] at hR1
    exact absurd hR1 (by decide)
  have hIS : Ideal.span {algebraMap R S ϖ} ≠ ⊤ := by
    intro h
    haveI : Subsingleton (S ⧸ Ideal.span {algebraMap R S ϖ}) := Ideal.Quotient.subsingleton_iff.mpr h
    rw [ringKrullDim_eq_bot_of_subsingleton] at hS1
    exact absurd hS1 (by decide)
  haveI : Nontrivial (R ⧸ Ideal.span {ϖ}) := Ideal.Quotient.nontrivial_iff.mpr hIR
  haveI : Nontrivial (S ⧸ Ideal.span {algebraMap R S ϖ}) := Ideal.Quotient.nontrivial_iff.mpr hIS
  haveI := IsLocalRing.of_surjective' (Ideal.Quotient.mk (Ideal.span {algebraMap R S ϖ})) Ideal.Quotient.mk_surjective

  haveI := hR
  have hsr : (maximalIdeal (R ⧸ Ideal.span {ϖ})).spanFinrank = 1 := by
    have h := hR.spanFinrank_maximalIdeal
    rw [hR1] at h
    have h' : ((maximalIdeal (R ⧸ Ideal.span {ϖ})).spanFinrank : WithBot ℕ∞) = ((1 : ℕ) : WithBot ℕ∞) := by
      rw [h]; rfl
    exact_mod_cast h'
  obtain ⟨s, hscard, hsspan⟩ := Submodule.FG.exists_span_finset_card_eq_spanFinrank
    (IsNoetherian.noetherian (maximalIdeal (R ⧸ Ideal.span {ϖ})))
  rw [hsr, Finset.card_eq_one] at hscard
  obtain ⟨tbar, rfl⟩ := hscard
  obtain ⟨t, rfl⟩ := Ideal.Quotient.mk_surjective tbar
  rw [Finset.coe_singleton] at hsspan

  have hmR : maximalIdeal R = Ideal.span {ϖ, t} := by
    have hmap := map_mk_maximalIdeal (Ideal.span {ϖ}) hIR
    have hcomap := congrArg (Ideal.comap (Ideal.Quotient.mk (Ideal.span {ϖ}))) hmap
    rw [Ideal.comap_map_of_surjective _ Ideal.Quotient.mk_surjective, ← RingHom.ker_eq_comap_bot, Ideal.mk_ker,
      sup_eq_left.mpr (le_maximalIdeal hIR)] at hcomap
    rw [hcomap, ← hsspan]
    have hspan : (Submodule.span (R ⧸ Ideal.span {ϖ}) {Ideal.Quotient.mk (Ideal.span {ϖ}) t} : Ideal (R ⧸ Ideal.span {ϖ})) =
        (Ideal.span {t}).map (Ideal.Quotient.mk (Ideal.span {ϖ})) := by
      rw [Ideal.map_span, Set.image_singleton]
    rw [hspan, Ideal.comap_map_of_surjective _ Ideal.Quotient.mk_surjective, ← RingHom.ker_eq_comap_bot, Ideal.mk_ker,
      Set.insert_eq, Ideal.span_union, sup_comm]

  have hmS : maximalIdeal S = Ideal.span {algebraMap R S ϖ, algebraMap R S t} := by
    rw [← Algebra.FormallyUnramified.map_maximalIdeal (R := R) (S := S), hmR, Ideal.map_span, Set.image_pair]

  have hmQ : maximalIdeal (S ⧸ Ideal.span {algebraMap R S ϖ}) =
      Ideal.span {Ideal.Quotient.mk (Ideal.span {algebraMap R S ϖ}) (algebraMap R S t)} := by
    have h0 : Ideal.Quotient.mk (Ideal.span {algebraMap R S ϖ}) (algebraMap R S ϖ) = 0 :=
      Ideal.Quotient.eq_zero_iff_mem.mpr (Ideal.subset_span (Set.mem_singleton _))
    rw [← map_mk_maximalIdeal (Ideal.span {algebraMap R S ϖ}) hIS, hmS, Ideal.map_span, Set.image_pair, h0,
      Ideal.span_insert_zero]
  refine IsRegularLocalRing.of_spanFinrank_maximalIdeal_le _ ?_
  rw [hS1, hmQ]
  have := Submodule.spanFinrank_span_le_ncard_of_finite (R := S ⧸ Ideal.span {algebraMap R S ϖ})
    (M := S ⧸ Ideal.span {algebraMap R S ϖ}) (Set.finite_singleton (Ideal.Quotient.mk (Ideal.span {algebraMap R S ϖ}) (algebraMap R S t)))
  rw [Set.ncard_singleton] at this
  exact_mod_cast this

end S_Algebra_FormallyUnramified_isRegularLocalRing_quotient_span_of_ringKrullDim_quotient_eq_one
end P2MW

-- merged from Theorems/Thm_Algebra_FormallyUnramified_isRegularLocalRing_quotient_span_of_ringKrullDim_quotient_eq_one.lean
section
set_option autoImplicit false

universe u

theorem Algebra.FormallyUnramified.isRegularLocalRing_quotient_span_of_ringKrullDim_quotient_eq_one
    {R S : Type u} [CommRing R] [CommRing S] [IsLocalRing R] [IsLocalRing S] [IsNoetherianRing R] [IsNoetherianRing S]
    [Algebra R S] [IsLocalHom (algebraMap R S)] [Algebra.EssFiniteType R S] [Algebra.FormallyUnramified R S]
    (ϖ : R) (hR : IsRegularLocalRing (R ⧸ Ideal.span {ϖ})) (hR1 : ringKrullDim (R ⧸ Ideal.span {ϖ}) = 1)
    (hS1 : ringKrullDim (S ⧸ Ideal.span {algebraMap R S ϖ}) = 1) :
    IsRegularLocalRing (S ⧸ Ideal.span {algebraMap R S ϖ}) := by p2m_exact_reverting @_root_.P2MW.S_Algebra_FormallyUnramified_isRegularLocalRing_quotient_span_of_ringKrullDim_quotient_eq_one.solution

end
