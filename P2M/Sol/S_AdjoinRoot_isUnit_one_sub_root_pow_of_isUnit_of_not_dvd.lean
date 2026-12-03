import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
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
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.Order.Extension.Well
import Mathlib.Order.Grade
import Mathlib.RingTheory.Artinian.Instances
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Algebra.Divisibility.Prod
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.CopyDiscardCategory.Deterministic
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.MarkovCategory.Basic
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
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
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
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.SetTheory.Ordinal.Rank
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

namespace P2MW.S_AdjoinRoot_isUnit_one_sub_root_pow_of_isUnit_of_not_dvd

set_option autoImplicit false

open Polynomial

universe u

namespace CycStrong29

abbrev S0 (m : ℕ) : Type := AdjoinRoot (cyclotomic m ℤ)

theorem isDomain_S0 (m : ℕ) (hm : 0 < m) : IsDomain (S0 m) :=
  AdjoinRoot.isDomain_of_prime (cyclotomic.irreducible hm).prime

theorem natCast_ne_zero_S0 (m : ℕ) (hm : 0 < m) (n : ℕ) (hn : n ≠ 0) : ((n : ℕ) : S0 m) ≠ 0 := by
  intro h
  have h' : AdjoinRoot.mk (cyclotomic m ℤ) (C (n : ℤ)) = 0 := by
    rw [← map_natCast (AdjoinRoot.of (cyclotomic m ℤ)) n] at h
    rw [← h, AdjoinRoot.mk_C]
  rw [AdjoinRoot.mk_eq_zero] at h'
  have hdeg := Polynomial.natDegree_le_of_dvd h' (by simp [hn])
  rw [natDegree_C, natDegree_cyclotomic] at hdeg
  exact absurd hdeg (not_le.mpr (Nat.totient_pos.mpr hm))

theorem one_sub_dvd_of_isPrimitiveRoot {R : Type} [CommRing R] [IsDomain R] {ω : R} {d : ℕ} (hd : 0 < d)
    (hω : IsPrimitiveRoot ω d) (hω1 : ω ≠ 1) : (1 - ω) ∣ (d : R) := by
  classical
  have hprod := X_pow_sub_one_eq_prod hd hω
  have h1mem : (1 : R) ∈ nthRootsFinset d (1 : R) := (mem_nthRootsFinset hd (1 : R)).mpr (one_pow d)
  have hωmem : ω ∈ (nthRootsFinset d (1 : R)).erase 1 :=
    Finset.mem_erase.mpr ⟨hω1, (mem_nthRootsFinset hd (1 : R)).mpr hω.pow_eq_one⟩

  have hsplit : (X - C (1 : R)) * ∏ μ ∈ (nthRootsFinset d (1 : R)).erase 1, (X - C μ) =
      (X - C 1) * ∑ i ∈ Finset.range d, X ^ i := by
    rw [Finset.mul_prod_erase _ (fun μ => X - C μ) h1mem, ← hprod, C_1, mul_comm, geom_sum_mul]
  have hX1 : (X - C (1 : R)) ≠ 0 := X_sub_C_ne_zero 1
  have hq := mul_left_cancel₀ hX1 hsplit

  have hev := congrArg (eval (1 : R)) hq
  rw [eval_prod, eval_geom_sum] at hev
  simp only [eval_sub, eval_X, eval_C, one_pow, Finset.sum_const, Finset.card_range] at hev
  have hev' : ∏ μ ∈ (nthRootsFinset d (1 : R)).erase 1, ((1 : R) - μ) = (d : R) := by
    rw [hev, nsmul_eq_mul, mul_one]
  rw [← hev']
  exact Finset.dvd_prod_of_mem (fun μ => (1 : R) - μ) hωmem

theorem one_sub_pow_dvd_S0 (m : ℕ) (hm : 0 < m) (j : ℕ) (hj : ¬ m ∣ j) :
    (1 - AdjoinRoot.root (cyclotomic m ℤ) ^ j) ∣ ((m : ℕ) : S0 m) := by
  haveI := isDomain_S0 m hm
  haveI : NeZero ((m : ℕ) : S0 m) := ⟨natCast_ne_zero_S0 m hm m hm.ne'⟩
  have hζ : IsPrimitiveRoot (AdjoinRoot.root (cyclotomic m ℤ)) m := by
    refine (isRoot_cyclotomic_iff (R := S0 m)).mp ?_
    have := AdjoinRoot.isRoot_root (cyclotomic m ℤ)
    rwa [map_cyclotomic] at this
  set ω := AdjoinRoot.root (cyclotomic m ℤ) ^ j with hω
  have hω1 : ω ≠ 1 := fun h => hj ((hζ.pow_eq_one_iff_dvd j).mp h)
  have hωd : IsPrimitiveRoot ω (orderOf ω) := IsPrimitiveRoot.orderOf ω
  have hωm : ω ^ m = 1 := by rw [hω, ← pow_mul, mul_comm, pow_mul, hζ.pow_eq_one, one_pow]
  have hdpos : 0 < orderOf ω := (isOfFinOrder_iff_pow_eq_one.mpr ⟨m, hm, hωm⟩).orderOf_pos
  have hdvd : orderOf ω ∣ m := orderOf_dvd_of_pow_eq_one hωm
  exact (one_sub_dvd_of_isPrimitiveRoot hdpos hωd hω1).trans (Nat.cast_dvd_cast hdvd)

end CycStrong29

open CycStrong29 in
theorem solution
    (𝒪 : Type u) [CommRing 𝒪] (m : ℕ) (hm : IsUnit ((m : ℕ) : 𝒪)) (j : ℕ) (hj : ¬ m ∣ j) :
    IsUnit (1 - AdjoinRoot.root (cyclotomic m 𝒪) ^ j) := by
  rcases subsingleton_or_nontrivial 𝒪 with h𝒪 | h𝒪
  · haveI : Subsingleton (AdjoinRoot (cyclotomic m 𝒪)) := (algebraMap 𝒪 (AdjoinRoot (cyclotomic m 𝒪))).codomain_trivial
    exact isUnit_of_subsingleton _
  have hm0 : 0 < m := by
    rcases Nat.eq_zero_or_pos m with h | h
    · subst h; simp at hm
    · exact h

  set 𝒪' := AdjoinRoot (cyclotomic m 𝒪) with h𝒪'
  have hroot : eval₂ (Int.castRingHom 𝒪') (AdjoinRoot.root (cyclotomic m 𝒪)) (cyclotomic m ℤ) = 0 := by
    rw [eval₂_eq_eval_map, map_cyclotomic, ← map_cyclotomic m (algebraMap 𝒪 𝒪'), eval_map,
      ← aeval_def, AdjoinRoot.aeval_eq, AdjoinRoot.mk_self]
  let φ : S0 m →+* 𝒪' := AdjoinRoot.lift (Int.castRingHom 𝒪') (AdjoinRoot.root (cyclotomic m 𝒪)) hroot
  obtain ⟨α, hα⟩ := one_sub_pow_dvd_S0 m hm0 j hj
  have h := congrArg φ hα
  rw [map_natCast, map_mul, map_sub, map_one, map_pow, AdjoinRoot.lift_root] at h
  have hm' : IsUnit ((m : ℕ) : 𝒪') := by simpa using hm.map (algebraMap 𝒪 𝒪')
  rw [h] at hm'
  exact isUnit_of_mul_isUnit_left hm'

end S_AdjoinRoot_isUnit_one_sub_root_pow_of_isUnit_of_not_dvd
end P2MW

-- merged from Theorems/Thm_AdjoinRoot_isUnit_one_sub_root_pow_of_isUnit_of_not_dvd.lean
section
set_option autoImplicit false

open Polynomial

universe u

theorem AdjoinRoot.isUnit_one_sub_root_pow_of_isUnit_of_not_dvd
    (𝒪 : Type u) [CommRing 𝒪] (m : ℕ) (hm : IsUnit ((m : ℕ) : 𝒪)) (j : ℕ) (hj : ¬ m ∣ j) :
    IsUnit (1 - AdjoinRoot.root (cyclotomic m 𝒪) ^ j) := by p2m_exact_reverting @_root_.P2MW.S_AdjoinRoot_isUnit_one_sub_root_pow_of_isUnit_of_not_dvd.solution

end
