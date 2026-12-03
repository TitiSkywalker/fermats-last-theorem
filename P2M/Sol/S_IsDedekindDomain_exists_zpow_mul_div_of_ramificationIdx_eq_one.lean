import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Module.StablyFree.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.WithZero
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.SuccPred.Tree
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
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
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Limits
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
import Mathlib.CategoryTheory.Category.Bipointed
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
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
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.LinearDisjoint
import Mathlib.LinearAlgebra.PerfectPairing.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.LinearAlgebra.Reflection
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
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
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

namespace P2MW.S_IsDedekindDomain_exists_zpow_mul_div_of_ramificationIdx_eq_one

set_option autoImplicit false

universe u

open scoped Pointwise

open IsDedekindDomain WithZero

theorem solution
    {A : Type u} {B : Type u} [CommRing A] [IsDedekindDomain A] [CommRing B] [IsDedekindDomain B]
    [Algebra A B] (π : A) (p : Ideal A) [p.IsMaximal] (hp : p = Ideal.span {π})
    (q : Ideal B) [q.IsMaximal] (hq : q ≠ ⊥) (hpq : Ideal.map (algebraMap A B) p ≤ q)
    (he : Ideal.ramificationIdx' p q = 1)
    (L : Type u) [Field L] [Algebra B L] [IsFractionRing B L] [Algebra A L] [IsScalarTower A B L]
    (z : L) (hz : z ≠ 0) :
    ∃ (n : ℤ) (b s : B), b ∉ q ∧ s ∉ q ∧
      z * (algebraMap B L s) = (algebraMap A L π) ^ n * algebraMap B L b := by
  classical

  let v : HeightOneSpectrum B := ⟨q, inferInstance, hq⟩
  have hv : v.asIdeal = q := rfl
  set πB : B := algebraMap A B π with hπB
  have hmap : Ideal.map (algebraMap A B) p = Ideal.span {πB} := by
    rw [hp, Ideal.map_span, Set.image_singleton]

  have hπB0 : πB ≠ 0 := by
    intro h0
    have hbot : Ideal.map (algebraMap A B) p = ⊥ := by rw [hmap, h0, Ideal.span_singleton_eq_bot]
    have : Ideal.ramificationIdx' p q = 0 :=
      Ideal.ramificationIdx_eq_zero (fun n => ⟨n + 1, by rw [hbot]; exact bot_le, Nat.lt_succ_self n⟩)
    omega
  have hmap0 : Ideal.map (algebraMap A B) p ≠ ⊥ := by
    rw [hmap, Ne, Ideal.span_singleton_eq_bot]; exact hπB0
  have hvπ : v.intValuation πB = exp (-1 : ℤ) := by
    rw [v.intValuation_eq_exp_neg_multiplicity hπB0, hv, ← hmap,
      ← Ideal.IsDedekindDomain.ramificationIdx'_eq_multiplicity hmap0 (inferInstance : q.IsPrime), he]
    rfl
  have hπL : algebraMap A L π = algebraMap B L πB := by
    rw [hπB, ← IsScalarTower.algebraMap_apply]
  have hwπ : v.valuation L (algebraMap A L π) = exp (-1 : ℤ) := by
    rw [hπL, HeightOneSpectrum.valuation_of_algebraMap, hvπ]
  have hπL0 : algebraMap A L π ≠ 0 := by
    rw [hπL]; exact (map_ne_zero_iff _ (IsFractionRing.injective B L)).mpr hπB0

  have hwz0 : v.valuation L z ≠ 0 := (Valuation.ne_zero_iff _).mpr hz
  set k : ℤ := log (v.valuation L z) with hk
  have hwz : v.valuation L z = exp k := by rw [hk, exp_log hwz0]

  set y : L := z * (algebraMap A L π) ^ k with hy
  have hwy : v.valuation L y = 1 := by
    rw [hy, map_mul, map_zpow₀, hwz, hwπ, ← exp_zsmul, ← exp_add]
    simp

  obtain ⟨b, ⟨s, hs⟩, hbs⟩ := HeightOneSpectrum.exists_primeCompl_mul_eq_of_integer v y hwy.le
  have hs' : s ∉ q := hs
  have hws : v.valuation L (algebraMap B L s) = 1 := by
    rw [HeightOneSpectrum.valuation_of_algebraMap]
    exact (v.intValuation_eq_one_iff_mem_primeCompl s).mpr hs
  have hb' : b ∉ q := by
    have hwb : v.valuation L (algebraMap B L b) = 1 := by rw [← hbs, map_mul, hwy, hws, one_mul]
    rw [HeightOneSpectrum.valuation_of_algebraMap] at hwb
    exact (v.intValuation_eq_one_iff_mem_primeCompl b).mp hwb
  refine ⟨-k, b, s, hb', hs', ?_⟩

  rw [← hbs, hy, zpow_neg]
  field_simp

end S_IsDedekindDomain_exists_zpow_mul_div_of_ramificationIdx_eq_one
end P2MW

-- merged from Theorems/Thm_IsDedekindDomain_exists_zpow_mul_div_of_ramificationIdx_eq_one.lean
section
set_option autoImplicit false

universe u

open scoped Pointwise

theorem IsDedekindDomain.exists_zpow_mul_div_of_ramificationIdx_eq_one
    {A : Type u} {B : Type u} [CommRing A] [IsDedekindDomain A] [CommRing B] [IsDedekindDomain B]
    [Algebra A B] (π : A) (p : Ideal A) [p.IsMaximal] (hp : p = Ideal.span {π})
    (q : Ideal B) [q.IsMaximal] (hq : q ≠ ⊥) (hpq : Ideal.map (algebraMap A B) p ≤ q)
    (he : Ideal.ramificationIdx' p q = 1)
    (L : Type u) [Field L] [Algebra B L] [IsFractionRing B L] [Algebra A L] [IsScalarTower A B L]
    (z : L) (hz : z ≠ 0) :
    ∃ (n : ℤ) (b s : B), b ∉ q ∧ s ∉ q ∧
      z * (algebraMap B L s) = (algebraMap A L π) ^ n * algebraMap B L b := by p2m_exact_reverting @_root_.P2MW.S_IsDedekindDomain_exists_zpow_mul_div_of_ramificationIdx_eq_one.solution

end
