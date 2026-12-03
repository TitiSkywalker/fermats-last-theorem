import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Unbundled.AlgebraNorm
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.NthRootLemmas
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.Finsupp.MonomialOrder
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.Lemmas
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.NumberTheory.SumTwoSquares
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PowerSeries.Expand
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
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Ring.Archimedean
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subring.Order
import Mathlib.AlgebraicGeometry.Spec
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
import Mathlib.Analysis.Normed.Unbundled.RingSeminorm
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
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
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Bitwise
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Nat.PSub
import Mathlib.Data.Nat.Size
import Mathlib.Data.Num.Bitwise
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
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
import Mathlib.NumberTheory.Zsqrtd.QuadraticReciprocity
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.Order.Quotient
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.MvPowerSeries.Expand
import Mathlib.RingTheory.PowerSeries.Substitution
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_ModularCurve_X0
import P2M.Util
namespace P2MW.S_ModularCurve_exists_gaussPresentation_qExpand_iff

set_option autoImplicit false

namespace GaussQExpand

open PowerSeries HahnSeries ModularCurve

variable {R : Type*} [CommRing R]

theorem ofPowerSeries_coeff_neg (u : PowerSeries R) {k : ℤ} (hk : k < 0) :
    (ofPowerSeries ℤ R u).coeff k = 0 := by
  rw [ofPowerSeries_apply]
  refine embDomain_notin_range ?_
  rintro ⟨m, hm⟩
  change (m : ℤ) = k at hm
  omega

theorem qExpand_ofPowerSeries (N : ℕ) [NeZero N] (u : PowerSeries R) :
    qExpand R N (ofPowerSeries ℤ R u) = ofPowerSeries ℤ R (expand N (NeZero.ne N) u) := by
  have hN0 : (0 : ℤ) < N := by exact_mod_cast Nat.pos_of_ne_zero (NeZero.ne N)
  ext k
  by_cases hNk : (N : ℤ) ∣ k
  · obtain ⟨m, rfl⟩ := hNk
    rw [qExpand_coeff_mul]
    rcases lt_or_ge m 0 with hm | hm
    · rw [ofPowerSeries_coeff_neg _ hm, ofPowerSeries_coeff_neg _ (mul_neg_of_pos_of_neg hN0 hm)]
    · lift m to ℕ using hm with m
      have hcast : ((N : ℤ) * (m : ℤ)) = ((N * m : ℕ) : ℤ) := by push_cast; ring
      rw [ofPowerSeries_apply_coeff, hcast, ofPowerSeries_apply_coeff, coeff_expand_mul]
  · rw [qExpand_coeff_of_not_dvd N _ hNk]
    rcases lt_or_ge k 0 with hk | hk
    · exact (ofPowerSeries_coeff_neg _ hk).symm
    · lift k to ℕ using hk with k
      rw [ofPowerSeries_apply_coeff, coeff_expand_of_not_dvd]
      intro h
      exact hNk (by exact_mod_cast h)

theorem expand_injective (N : ℕ) (hN : N ≠ 0) : Function.Injective (expand N hN (R := R)) := by
  intro a b h
  ext m
  rw [← coeff_expand_mul N hN a m, ← coeff_expand_mul N hN b m, h]

noncomputable def slice (N r : ℕ) (a : PowerSeries R) : PowerSeries R := PowerSeries.mk fun k => coeff (N * k + r) a

@[scoped simp] theorem coeff_slice (N r : ℕ) (a : PowerSeries R) (k : ℕ) : coeff k (slice N r a) = coeff (N * k + r) a := by
  rw [slice, coeff_mk]

theorem map_slice {S : Type*} [CommRing S] (f : R →+* S) (N r : ℕ) (a : PowerSeries R) :
    map f (slice N r a) = slice N r (map f a) := by
  ext k; simp [coeff_map]

theorem sum_X_pow_mul_expand_slice (N : ℕ) (hN : N ≠ 0) (a : PowerSeries R) :
    ∑ r ∈ Finset.range N, (X : PowerSeries R) ^ r * expand N hN (slice N r a) = a := by
  ext n
  rw [map_sum]
  have hNpos : 0 < N := Nat.pos_of_ne_zero hN
  rw [Finset.sum_eq_single_of_mem (n % N) (Finset.mem_range.mpr (Nat.mod_lt n hNpos))]
  · rw [coeff_X_pow_mul', if_pos (Nat.mod_le n N), coeff_expand]
    have hdvd : N ∣ n - n % N := Nat.dvd_sub_mod n
    rw [if_pos hdvd, coeff_slice]
    congr 1
    have h2 : N * ((n - n % N) / N) = n - n % N := Nat.mul_div_cancel' hdvd
    rw [h2, Nat.sub_add_cancel (Nat.mod_le n N)]
  · intro r hr hrne
    rw [coeff_X_pow_mul']
    split_ifs with hrn
    · rw [coeff_expand, if_neg]
      intro hdvd
      apply hrne
      have hr' : r < N := Finset.mem_range.mp hr
      obtain ⟨c, hc⟩ := hdvd
      have : n = N * c + r := by rw [← hc]; exact (Nat.sub_add_cancel hrn).symm
      rw [this, Nat.mul_add_mod, Nat.mod_eq_of_lt hr']
    · rfl

theorem eq_zero_of_sum_single_mul_qExpand (N : ℕ) [NeZero N] (h : ℕ → LaurentSeries R)
    (H : ∑ r ∈ Finset.range N, single (r : ℤ) (1 : R) * qExpand R N (h r) = 0) :
    ∀ r < N, h r = 0 := by
  intro r hr
  ext k
  have hk := congrArg (fun f : LaurentSeries R => f.coeff ((N : ℤ) * k + r)) H
  simp only [coeff_zero, coeff_sum] at hk
  rw [Finset.sum_eq_single_of_mem r (Finset.mem_range.mpr hr)] at hk
  · rw [coeff_single_mul, one_mul, add_sub_cancel_right, qExpand_coeff_mul] at hk
    rw [coeff_zero]; exact hk
  · intro r' hr' hne
    rw [coeff_single_mul, one_mul]
    apply qExpand_coeff_of_not_dvd
    intro hd
    apply hne
    have hr'N : r' < N := Finset.mem_range.mp hr'
    have hd' : (N : ℤ) ∣ (r : ℤ) - (r' : ℤ) := by
      have : (N : ℤ) * k + r - r' = (N : ℤ) * k + ((r : ℤ) - r') := by ring
      rw [this] at hd
      have h3 := dvd_sub hd (dvd_mul_right (N : ℤ) k)
      rwa [add_sub_cancel_left] at h3
    have hmod : (r' : ℤ) % N = (r : ℤ) % N := Int.modEq_iff_dvd.mpr hd'
    have h1 : (r' : ℤ) % N = r' := Int.emod_eq_of_lt (by positivity) (by exact_mod_cast hr'N)
    have h2 : (r : ℤ) % N = r := Int.emod_eq_of_lt (by positivity) (by exact_mod_cast hr)
    have : (r' : ℤ) = r := by rw [← h1, ← h2]; exact hmod
    exact_mod_cast this

theorem ofPowerSeries_eq_sum (N : ℕ) [NeZero N] (a : PowerSeries R) :
    ofPowerSeries ℤ R a = ∑ r ∈ Finset.range N, single (r : ℤ) (1 : R) * qExpand R N (ofPowerSeries ℤ R (slice N r a)) := by
  conv_lhs => rw [← sum_X_pow_mul_expand_slice N (NeZero.ne N) a]
  rw [map_sum]
  refine Finset.sum_congr rfl (fun r _ => ?_)
  rw [map_mul, map_pow, ofPowerSeries_X, single_pow, qExpand_ofPowerSeries]
  simp

end GaussQExpand
p2m_reactivate "P2MW.S_ModularCurve_exists_gaussPresentation_qExpand_iff.GaussQExpand"

open GaussQExpand PowerSeries HahnSeries ModularCurve in
theorem solution
    (A : Type) [CommRing A] [IsLocalRing A] (L : Type) [Field L] [Algebra A L]
    (N : ℕ) [NeZero N] (g : LaurentSeries L) :
    (∃ x y : PowerSeries A, y.map (IsLocalRing.residue A) ≠ 0 ∧
      ModularCurve.qExpand L N g * HahnSeries.ofPowerSeries ℤ L (y.map (algebraMap A L))
        = HahnSeries.ofPowerSeries ℤ L (x.map (algebraMap A L))) ↔
    (∃ x y : PowerSeries A, y.map (IsLocalRing.residue A) ≠ 0 ∧
      g * HahnSeries.ofPowerSeries ℤ L (y.map (algebraMap A L))
        = HahnSeries.ofPowerSeries ℤ L (x.map (algebraMap A L))) := by
  classical
  have hN : N ≠ 0 := NeZero.ne N
  constructor
  · rintro ⟨x, y, hy, hxy⟩

    have hex : ∃ r, r < N ∧ (slice N r y).map (IsLocalRing.residue A) ≠ 0 := by
      by_contra hall
      push Not at hall
      apply hy
      rw [← sum_X_pow_mul_expand_slice N hN (y.map (IsLocalRing.residue A))]
      refine Finset.sum_eq_zero (fun r hr => ?_)
      rw [← map_slice, hall r (Finset.mem_range.mp hr), map_zero, mul_zero]
    obtain ⟨r, hr, hyr⟩ := hex
    refine ⟨slice N r x, slice N r y, hyr, ?_⟩

    have key : ∑ r' ∈ Finset.range N, single (r' : ℤ) (1 : L) *
        qExpand L N (g * ofPowerSeries ℤ L ((slice N r' y).map (algebraMap A L)) - ofPowerSeries ℤ L ((slice N r' x).map (algebraMap A L))) = 0 := by
      have hy' := ofPowerSeries_eq_sum N (y.map (algebraMap A L))
      have hx' := ofPowerSeries_eq_sum N (x.map (algebraMap A L))
      simp only [← map_slice] at hy' hx'
      have : qExpand L N g * ofPowerSeries ℤ L (y.map (algebraMap A L)) - ofPowerSeries ℤ L (x.map (algebraMap A L)) = 0 :=
        sub_eq_zero.mpr hxy
      rw [hy', hx', Finset.mul_sum, ← Finset.sum_sub_distrib] at this
      rw [← this]
      refine Finset.sum_congr rfl (fun r' _ => ?_)
      rw [map_sub, map_mul, mul_sub]
      ring
    have := eq_zero_of_sum_single_mul_qExpand N _ key r hr
    exact sub_eq_zero.mp this
  · rintro ⟨x, y, hy, hxy⟩
    refine ⟨expand N hN x, expand N hN y, ?_, ?_⟩
    · rw [map_expand]
      intro h0
      exact hy (expand_injective N hN (by rw [h0, map_zero]))
    · rw [map_expand, map_expand, ← qExpand_ofPowerSeries, ← qExpand_ofPowerSeries, ← map_mul, hxy]
