import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.Cyclotomic.Ideal
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.Tactic.ENatToNat
import Mathlib.Tactic.Linarith.NNRealPreprocessor
import Mathlib.Tactic.Monotonicity.Lemmas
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
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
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
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.Cyclotomic.Basic
import Mathlib.NumberTheory.NumberField.Ideal.KummerDedekind
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Polynomial.Cyclotomic.Factorization
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.RootsOfUnity.CyclotomicUnits
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_IsLocalRing_exists_isPrime_not_mem_ringKrullDim_quotient_eq_one

set_option autoImplicit false

universe u

open IsLocalRing

namespace CoheightOneGC5

theorem eq_bot_of_height_eq_zero {R : Type u} [CommRing R] [IsDomain R] {q : Ideal R} [q.IsPrime]
    (h : q.height = 0) : q = ⊥ := by
  rw [Ideal.height_eq_zero_iff] at h
  exact le_bot_iff.mp (h.2 ⟨Ideal.isPrime_bot, bot_le⟩ bot_le)

theorem exists_isPrime_ne_bot_ne_maximalIdeal_not_mem
    {R : Type u} [CommRing R] [IsDomain R] [IsNoetherianRing R] [IsLocalRing R]
    (h2 : ¬ (maximalIdeal R).height ≤ 1) (s : R) (hs : s ≠ 0) :
    ∃ p : Ideal R, p.IsPrime ∧ p ≠ ⊥ ∧ p ≠ maximalIdeal R ∧ s ∉ p := by
  classical
  by_contra H
  apply h2
  have H' : ∀ p : Ideal R, p.IsPrime → p ≠ ⊥ → p ≠ maximalIdeal R → s ∈ p := by
    intro p hp hb hm
    by_contra hsp
    exact H ⟨p, hp, hb, hm, hsp⟩
  by_cases hsu : IsUnit s
  ·
    refine (Ideal.height_le_iff (n := 1)).mpr fun q hq hqm => ?_
    have hqb : q = ⊥ := by
      by_contra hqb
      exact hq.ne_top ((Ideal.eq_top_iff_one q).mpr (by
        obtain ⟨u, rfl⟩ := hsu
        have := H' q hq hqb hqm.ne
        simpa using q.mul_mem_right (↑u⁻¹ : R) this))
    subst hqb
    rw [Ideal.height_bot]
    exact zero_lt_one
  · have hsm : s ∈ maximalIdeal R := (mem_maximalIdeal s).mpr hsu
    have hstop : Ideal.span {s} ≠ ⊤ := by
      rw [Ne, Ideal.span_singleton_eq_top]; exact hsu

    have key : ∀ x ∈ maximalIdeal R, x ∈ ⋃ p ∈ (Ideal.span {s}).minimalPrimes, (p : Set R) := by
      intro x hx
      by_cases hx0 : x = 0
      · obtain ⟨p, hp⟩ := Ideal.nonempty_minimalPrimes hstop
        exact Set.mem_biUnion hp (by rw [hx0]; exact p.zero_mem)
      obtain ⟨p, hp⟩ := Ideal.nonempty_minimalPrimes (I := Ideal.span {x})
        (by rw [Ne, Ideal.span_singleton_eq_top]; exact (mem_maximalIdeal x).mp hx)
      have hpP : p.IsPrime := hp.1.1
      have hxp : x ∈ p := hp.1.2 (Ideal.subset_span rfl)
      have hp1 : p.height ≤ 1 := Ideal.height_le_one_of_isPrincipal_of_mem_minimalPrimes _ p hp
      have hpb : p ≠ ⊥ := fun h => hx0 (by rw [h] at hxp; exact hxp)
      have hpm : p ≠ maximalIdeal R := fun h => h2 (h ▸ hp1)
      have hsp : s ∈ p := H' p hpP hpb hpm
      have hpmin : p ∈ (Ideal.span {s}).minimalPrimes := by
        refine ⟨⟨hpP, (Ideal.span_singleton_le_iff_mem _).mpr hsp⟩, fun q ⟨hq, hsq⟩ hqp => ?_⟩
        by_contra hne
        have hlt : q < p := lt_of_le_of_ne hqp (fun h => hne (h ▸ le_rfl))
        have hqb : q ≠ ⊥ := fun h => hs (by
          have := hsq (Ideal.subset_span rfl); rw [h] at this; exact this)
        haveI := hq
        have h1 : (1 : ℕ∞) ≤ q.height := by
          rw [ENat.one_le_iff_ne_zero]
          exact fun h0 => hqb (eq_bot_of_height_eq_zero h0)
        have h3 := Ideal.height_add_one_le_of_lt_of_isPrime hlt
        have h4 : (2 : ℕ∞) ≤ p.height :=
          calc (2 : ℕ∞) = 1 + 1 := by norm_num
            _ ≤ q.height + 1 := by gcongr
            _ ≤ p.height := h3
        exact absurd (h4.trans hp1) (by norm_num)
      exact Set.mem_biUnion hpmin hxp

    have hfin := Ideal.finite_minimalPrimes_of_isNoetherianRing (I := Ideal.span {s})
    obtain ⟨p₀, hp₀⟩ := Ideal.nonempty_minimalPrimes hstop
    have hsub : ((maximalIdeal R : Set R)) ⊆
        ⋃ (i : Ideal R) (_ : i ∈ (↑hfin.toFinset : Set (Ideal R))), ((id i : Ideal R) : Set R) := by
      intro x hx
      obtain ⟨p, hp, hxp⟩ := Set.mem_iUnion₂.mp (key x hx)
      exact Set.mem_iUnion₂.mpr ⟨p, hfin.mem_toFinset.mpr hp, hxp⟩
    obtain ⟨p, hpF, hmp⟩ :=
      (Ideal.subset_union_prime p₀ p₀ (fun p hp _ _ => (hfin.mem_toFinset.mp hp).1.1)).mp hsub
    have hp := hfin.mem_toFinset.mp hpF
    have hpm : p = maximalIdeal R := ((maximalIdeal.isMaximal R).eq_of_le hp.1.1.ne_top hmp).symm
    subst hpm
    exact Ideal.height_le_one_of_isPrincipal_of_mem_minimalPrimes _ _ hp

end CoheightOneGC5

theorem solution
    {R : Type u} [CommRing R] [IsDomain R] [IsNoetherianRing R] [IsLocalRing R] (hR : ¬ IsField R)
    (s : R) (hs : s ≠ 0) :
    ∃ q : Ideal R, q.IsPrime ∧ s ∉ q ∧ ringKrullDim (R ⧸ q) = 1 := by
  classical
  have hm0 : maximalIdeal R ≠ ⊥ := fun h => hR (isField_iff_maximalIdeal_eq.mpr h)
  let S : Set (Ideal R) := {q | q.IsPrime ∧ s ∉ q ∧ q ≠ maximalIdeal R}
  have h0S : (⊥ : Ideal R) ∈ S := ⟨Ideal.isPrime_bot, by simpa [Ideal.mem_bot] using hs, hm0.symm⟩
  obtain ⟨q, ⟨hqP, hsq, hqm⟩, hqmax⟩ := set_has_maximal_iff_noetherian.mpr inferInstance S ⟨⊥, h0S⟩
  refine ⟨q, hqP, hsq, ?_⟩
  haveI := hqP
  haveI : Nontrivial (R ⧸ q) := Ideal.Quotient.nontrivial_iff.mpr hqP.ne_top
  haveI : IsLocalRing (R ⧸ q) := IsLocalRing.of_surjective' (Ideal.Quotient.mk q) Ideal.Quotient.mk_surjective

  have hs' : Ideal.Quotient.mk q s ≠ 0 := fun h => hsq (Ideal.Quotient.eq_zero_iff_mem.mp h)
  have hle : (maximalIdeal (R ⧸ q)).height ≤ 1 := by
    by_contra h2
    obtain ⟨pbar, hpbar, hpb, hpm, hsp⟩ :=
      CoheightOneGC5.exists_isPrime_ne_bot_ne_maximalIdeal_not_mem h2 _ hs'
    let p : Ideal R := pbar.comap (Ideal.Quotient.mk q)
    have hpP : p.IsPrime := Ideal.IsPrime.comap _
    have hqp : q ≤ p := fun x hx => by
      show Ideal.Quotient.mk q x ∈ pbar
      rw [Ideal.Quotient.eq_zero_iff_mem.mpr hx]; exact pbar.zero_mem
    have hmap : pbar = p.map (Ideal.Quotient.mk q) := (Ideal.map_comap_of_surjective _ Ideal.Quotient.mk_surjective _).symm
    have hqp' : q ≠ p := fun h => hpb (by rw [hmap, ← h, Ideal.map_quotient_self])
    have hsp' : s ∉ p := hsp
    have hpm' : p ≠ maximalIdeal R := by
      intro h
      apply hpm
      have hmax : p.IsMaximal := h ▸ maximalIdeal.isMaximal R
      rcases Ideal.map_eq_top_or_isMaximal_of_surjective (Ideal.Quotient.mk q) Ideal.Quotient.mk_surjective
        (I := p) hmax with htop | hmax'
      · exact absurd (hmap.trans htop) hpbar.ne_top
      · exact IsLocalRing.eq_maximalIdeal (hmap ▸ hmax')
    exact hqmax p ⟨hpP, hsp', hpm'⟩ (lt_of_le_of_ne hqp hqp')
  have hne : (maximalIdeal (R ⧸ q)).height ≠ 0 := by
    intro h0
    have hmb : maximalIdeal (R ⧸ q) = ⊥ := CoheightOneGC5.eq_bot_of_height_eq_zero h0
    have hF : IsField (R ⧸ q) := isField_iff_maximalIdeal_eq.mpr hmb
    exact hqm (IsLocalRing.eq_maximalIdeal (Ideal.Quotient.maximal_of_isField q hF))
  have h1 : (maximalIdeal (R ⧸ q)).height = 1 := le_antisymm hle (ENat.one_le_iff_ne_zero.mpr hne)
  rw [← IsLocalRing.maximalIdeal_height_eq_ringKrullDim, h1]
  rfl

end S_IsLocalRing_exists_isPrime_not_mem_ringKrullDim_quotient_eq_one
end P2MW

-- merged from Theorems/Thm_IsLocalRing_exists_isPrime_not_mem_ringKrullDim_quotient_eq_one.lean
section
set_option autoImplicit false

universe u

open IsLocalRing

theorem IsLocalRing.exists_isPrime_not_mem_ringKrullDim_quotient_eq_one
    {R : Type u} [CommRing R] [IsDomain R] [IsNoetherianRing R] [IsLocalRing R] (hR : ¬ IsField R)
    (s : R) (hs : s ≠ 0) :
    ∃ q : Ideal R, q.IsPrime ∧ s ∉ q ∧ ringKrullDim (R ⧸ q) = 1 := by p2m_exact_reverting @_root_.P2MW.S_IsLocalRing_exists_isPrime_not_mem_ringKrullDim_quotient_eq_one.solution

end
