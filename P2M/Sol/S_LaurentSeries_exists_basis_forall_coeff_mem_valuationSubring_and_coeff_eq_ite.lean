import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.Finsupp.MonomialOrder
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ENatToNat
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
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.PEmptyInstances
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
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
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Binomial
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.HahnSeries.PowerSeries
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.RingTheory.PowerSeries.Trunc
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_LaurentSeries_exists_basis_forall_coeff_mem_valuationSubring_and_coeff_eq_ite

set_option autoImplicit false

open Module

namespace LaurentSeries
namespace Cart
p2m_open "LaurentSeries"

variable {F : Type*} [Field F] (O : ValuationSubring F) [IsDiscreteValuationRing O]

theorem exists_coeff_dvd (g : LaurentSeries F) (hg : g ≠ 0) (hint : ∀ n : ℤ, g.coeff n ∈ O) :
    ∃ n₀ : ℤ, g.coeff n₀ ≠ 0 ∧ ∀ n : ℤ, ∃ t : F, t ∈ O ∧ g.coeff n = g.coeff n₀ * t := by
  classical
  let S : Set ℕ∞ := {v | ∃ n, g.coeff n ≠ 0 ∧ IsDiscreteValuationRing.addVal O ⟨g.coeff n, hint n⟩ = v}
  have hne : S.Nonempty := by
    obtain ⟨n, hn⟩ : ∃ n, g.coeff n ≠ 0 := by
      by_contra h
      push Not at h
      exact hg (HahnSeries.ext (funext h))
    exact ⟨_, n, hn, rfl⟩
  obtain ⟨v₀, ⟨n₀, hn₀, hv₀⟩, hmin⟩ := WellFounded.has_min wellFounded_lt S hne
  refine ⟨n₀, hn₀, fun n => ?_⟩
  by_cases hn : g.coeff n = 0
  · exact ⟨0, O.zero_mem, by rw [hn, mul_zero]⟩
  have hle : IsDiscreteValuationRing.addVal O ⟨g.coeff n₀, hint n₀⟩
      ≤ IsDiscreteValuationRing.addVal O ⟨g.coeff n, hint n⟩ := by
    rw [hv₀]
    exact not_lt.mp (hmin _ ⟨n, hn, rfl⟩)
  obtain ⟨t, ht⟩ := IsDiscreteValuationRing.addVal_le_iff_dvd.mp hle
  refine ⟨t, t.2, ?_⟩
  have := congrArg Subtype.val ht
  simpa using this

theorem coeff_linearMap_apply (n : ℤ) (x : LaurentSeries F) :
    (HahnSeries.coeff.linearMap (R := F) n) x = x.coeff n := rfl

theorem coeff_sum_smul {ι : Type*} (s : Finset ι) (c : ι → F) (x : ι → LaurentSeries F) (n : ℤ) :
    (∑ i ∈ s, c i • x i).coeff n = ∑ i ∈ s, c i * (x i).coeff n := by
  rw [← coeff_linearMap_apply (F := F) n, map_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [map_smul, smul_eq_mul, coeff_linearMap_apply]

theorem exists_family (d : ℕ) : ∀ (V : Submodule F (LaurentSeries F)), FiniteDimensional F V →
    finrank F V = d →
    (∀ f ∈ V, ∃ c : F, c ≠ 0 ∧ ∀ n : ℤ, c * (f : LaurentSeries F).coeff n ∈ O) →
    ∃ (b : Fin d → LaurentSeries F) (p : Fin d → ℤ), (∀ i, b i ∈ V) ∧ (∀ i n, (b i).coeff n ∈ O) ∧
      ∀ i j, (b j).coeff (p i) = if i = j then 1 else 0 := by
  classical
  induction d with
  | zero =>
    intro V _ _ _
    exact ⟨Fin.elim0, Fin.elim0, fun i => i.elim0, fun i => i.elim0, fun i => i.elim0⟩
  | succ d ih =>
    intro V hfd hdim hbdd
    haveI := hfd

    obtain ⟨f, hfV, hf0⟩ : ∃ f ∈ V, f ≠ 0 := by
      have hpos : 0 < finrank F V := by omega
      obtain ⟨⟨f, hfV⟩, hf⟩ := finrank_pos_iff_exists_ne_zero.mp hpos
      exact ⟨f, hfV, fun h => hf (Subtype.ext h)⟩
    obtain ⟨c, hc0, hc⟩ := hbdd f hfV
    set g : LaurentSeries F := c • f with hgdef
    have hgV : g ∈ V := V.smul_mem c hfV
    have hg0 : g ≠ 0 := smul_ne_zero hc0 hf0
    have hgint : ∀ n, g.coeff n ∈ O := fun n => by
      rw [hgdef, HahnSeries.coeff_smul, smul_eq_mul]; exact hc n
    obtain ⟨n₀, hn₀, hdiv⟩ := exists_coeff_dvd O g hg0 hgint
    choose t htO ht using hdiv

    set b₀ : LaurentSeries F := (g.coeff n₀)⁻¹ • g with hb₀def
    have hb₀V : b₀ ∈ V := V.smul_mem _ hgV
    have hb₀coeff : ∀ n, b₀.coeff n = t n := fun n => by
      rw [hb₀def, HahnSeries.coeff_smul, smul_eq_mul, ht n, ← mul_assoc, inv_mul_cancel₀ hn₀, one_mul]
    have hb₀int : ∀ n, b₀.coeff n ∈ O := fun n => (hb₀coeff n) ▸ htO n
    have hb₀n₀ : b₀.coeff n₀ = 1 := by
      rw [hb₀def, HahnSeries.coeff_smul, smul_eq_mul, inv_mul_cancel₀ hn₀]

    let φ : LaurentSeries F →ₗ[F] F := HahnSeries.coeff.linearMap (R := F) n₀
    have hφ : ∀ x : LaurentSeries F, φ x = x.coeff n₀ := fun x => rfl
    let ψ : V →ₗ[F] F := φ.comp V.subtype
    have hψ : ∀ x : V, ψ x = (x : LaurentSeries F).coeff n₀ := fun x => rfl
    let W : Submodule F (LaurentSeries F) := (LinearMap.ker ψ).map V.subtype
    have hWV : W ≤ V := Submodule.map_subtype_le V _
    have hmemW : ∀ x, x ∈ W ↔ x ∈ V ∧ x.coeff n₀ = 0 := by
      intro x
      constructor
      · rintro ⟨y, hy, rfl⟩
        rw [SetLike.mem_coe, LinearMap.mem_ker, hψ] at hy
        exact ⟨y.2, hy⟩
      · rintro ⟨hxV, hx0⟩
        refine ⟨⟨x, hxV⟩, ?_, rfl⟩
        rw [SetLike.mem_coe, LinearMap.mem_ker, hψ]
        exact hx0
    haveI : FiniteDimensional F W := Submodule.finiteDimensional_of_le hWV
    have hdimW : finrank F W = d := by
      have h1 : finrank F W = finrank F (LinearMap.ker ψ) := Submodule.finrank_map_subtype_eq V _
      have h2 := LinearMap.finrank_range_add_finrank_ker ψ
      have h3 : finrank F (LinearMap.range ψ) = 1 := by
        have hsurj : LinearMap.range ψ = ⊤ := by
          rw [LinearMap.range_eq_top]
          intro r
          refine ⟨r • ⟨b₀, hb₀V⟩, ?_⟩
          rw [map_smul, hψ, smul_eq_mul]
          change r * b₀.coeff n₀ = r
          rw [hb₀n₀, mul_one]
        rw [hsurj, finrank_top, Module.finrank_self]
      omega

    obtain ⟨b', p', hb'W, hb'int, hb'δ⟩ := ih W inferInstance hdimW (fun f hf => hbdd f (hWV hf))
    have hb'n₀ : ∀ i, (b' i).coeff n₀ = 0 := fun i => ((hmemW _).mp (hb'W i)).2
    have hb'V : ∀ i, b' i ∈ V := fun i => ((hmemW _).mp (hb'W i)).1

    set b₀' : LaurentSeries F := b₀ - ∑ i, (b₀.coeff (p' i)) • b' i with hb₀'def
    have hcomb : ∀ n, b₀'.coeff n = b₀.coeff n - ∑ i, b₀.coeff (p' i) * (b' i).coeff n := by
      intro n
      rw [hb₀'def, HahnSeries.coeff_sub, coeff_sum_smul]
    refine ⟨Fin.cons b₀' b', Fin.cons n₀ p', ?_, ?_, ?_⟩
    · refine Fin.cases ?_ (fun i => ?_)
      · rw [Fin.cons_zero]
        exact V.sub_mem hb₀V (V.sum_mem fun i _ => V.smul_mem _ (hb'V i))
      · rw [Fin.cons_succ]; exact hb'V i
    · refine Fin.cases (fun n => ?_) (fun i n => ?_)
      · rw [Fin.cons_zero, hcomb]
        exact sub_mem (hb₀int n) (sum_mem fun i _ => mul_mem (hb₀int _) (hb'int i n))
      · rw [Fin.cons_succ]; exact hb'int i n
    · refine Fin.cases ?_ (fun i => ?_)
      ·
        refine Fin.cases ?_ (fun j => ?_)
        · rw [Fin.cons_zero, Fin.cons_zero, if_pos rfl, hcomb, hb₀n₀]
          simp only [hb'n₀, mul_zero, Finset.sum_const_zero, sub_zero]
        · rw [Fin.cons_zero, Fin.cons_succ, if_neg (Fin.succ_ne_zero j).symm]
          exact hb'n₀ j
      ·
        refine Fin.cases ?_ (fun j => ?_)
        · rw [Fin.cons_succ, Fin.cons_zero, if_neg (Fin.succ_ne_zero i), hcomb]
          have : ∑ k, b₀.coeff (p' k) * (b' k).coeff (p' i) = b₀.coeff (p' i) := by
            rw [Finset.sum_eq_single i]
            · rw [hb'δ i i, if_pos rfl, mul_one]
            · intro k _ hk
              rw [hb'δ i k, if_neg (Ne.symm hk), mul_zero]
            · intro h; exact absurd (Finset.mem_univ i) h
          rw [this, sub_self]
        · rw [Fin.cons_succ, Fin.cons_succ, hb'δ i j]
          by_cases hij : i = j
          · subst hij; simp
          · rw [if_neg hij, if_neg (fun h => hij (Fin.succ_inj.mp h))]

end LaurentSeries.Cart

open LaurentSeries.Cart in
theorem solution
    {F : Type*} [Field F] (O : ValuationSubring F) [IsDiscreteValuationRing O]
    (V : Submodule F (LaurentSeries F)) [FiniteDimensional F V]
    (hbdd : ∀ f ∈ V, ∃ c : F, c ≠ 0 ∧ ∀ n : ℤ, c * (f : LaurentSeries F).coeff n ∈ O) :
    ∃ (b : Module.Basis (Fin (Module.finrank F V)) F V) (p : Fin (Module.finrank F V) → ℤ),
      (∀ (i : Fin (Module.finrank F V)) (n : ℤ), ((b i : V) : LaurentSeries F).coeff n ∈ O) ∧
      ∀ i j : Fin (Module.finrank F V),
        ((b j : V) : LaurentSeries F).coeff (p i) = if i = j then 1 else 0 := by
  classical
  obtain ⟨b, p, hbV, hbint, hbδ⟩ := exists_family O (finrank F V) V inferInstance rfl hbdd
  let bV : Fin (finrank F V) → V := fun i => ⟨b i, hbV i⟩
  have hli : LinearIndependent F bV := by
    rw [linearIndependent_iff']
    intro s g hs i hi
    have h0 := congrArg (fun x : V => (x : LaurentSeries F).coeff (p i)) hs
    simp only [Submodule.coe_sum, Submodule.coe_smul, ZeroMemClass.coe_zero, HahnSeries.coeff_zero] at h0
    rw [coeff_sum_smul] at h0
    rw [Finset.sum_eq_single i] at h0
    · change g i * (b i).coeff (p i) = 0 at h0
      rwa [hbδ i i, if_pos rfl, mul_one] at h0
    · intro k _ hk
      change g k * (b k).coeff (p i) = 0
      rw [hbδ i k, if_neg (Ne.symm hk), mul_zero]
    · intro h; exact absurd hi h
  have hsp : ⊤ ≤ Submodule.span F (Set.range bV) := by
    rw [top_le_iff]
    exact hli.span_eq_top_of_card_eq_finrank' (by rw [Fintype.card_fin])
  refine ⟨Module.Basis.mk hli hsp, p, fun i n => ?_, fun i j => ?_⟩
  · rw [Module.Basis.mk_apply]; exact hbint i n
  · rw [Module.Basis.mk_apply]; exact hbδ i j

end S_LaurentSeries_exists_basis_forall_coeff_mem_valuationSubring_and_coeff_eq_ite
end P2MW

-- merged from Theorems/Thm_LaurentSeries_exists_basis_forall_coeff_mem_valuationSubring_and_coeff_eq_ite.lean
section
set_option autoImplicit false

theorem LaurentSeries.exists_basis_forall_coeff_mem_valuationSubring_and_coeff_eq_ite
    {F : Type*} [Field F] (O : ValuationSubring F) [IsDiscreteValuationRing O]
    (V : Submodule F (LaurentSeries F)) [FiniteDimensional F V]
    (hbdd : ∀ f ∈ V, ∃ c : F, c ≠ 0 ∧ ∀ n : ℤ, c * (f : LaurentSeries F).coeff n ∈ O) :
    ∃ (b : Module.Basis (Fin (Module.finrank F V)) F V) (p : Fin (Module.finrank F V) → ℤ),
      (∀ (i : Fin (Module.finrank F V)) (n : ℤ), ((b i : V) : LaurentSeries F).coeff n ∈ O) ∧
      ∀ i j : Fin (Module.finrank F V),
        ((b j : V) : LaurentSeries F).coeff (p i) = if i = j then 1 else 0 := by p2m_exact_reverting @_root_.P2MW.S_LaurentSeries_exists_basis_forall_coeff_mem_valuationSubring_and_coeff_eq_ite.solution

end
