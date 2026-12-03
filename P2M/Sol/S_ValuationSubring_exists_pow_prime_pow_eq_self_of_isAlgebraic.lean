import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.GCDMonoid.PUnit
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.NthRootLemmas
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Num.Lemmas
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
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.Algebra.Ring.SumsOfSquares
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
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Bitwise
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Data.Nat.PSub
import Mathlib.Data.Nat.Size
import Mathlib.Data.Num.Bitwise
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
import Mathlib.NumberTheory.Zsqrtd.QuadraticReciprocity
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_ValuationSubring_exists_pow_prime_pow_eq_self_of_isAlgebraic

open IsLocalRing Polynomial

namespace ValuationSubring
p2m_export "ValuationSubring" "valuation"
namespace ResidueFieldFrobenius
p2m_open "ValuationSubring"

variable {K : Type*} [Field K] [CharZero K] (A : ValuationSubring K)
  (p : ℕ) [Fact p.Prime] [CharP (ResidueField A) p]

omit [CharP (ResidueField A) p] in

theorem exists_primitive_annihilator [Algebra.IsAlgebraic ℤ K] (a : A) :
    ∃ F : ℤ[X], (∃ i, ¬ (p : ℤ) ∣ F.coeff i) ∧ aeval a F = 0 := by
  obtain ⟨F, hF0, hFa⟩ := Algebra.IsAlgebraic.isAlgebraic (R := ℤ) (a : K)
  refine ⟨F.primPart, ?_, ?_⟩
  · by_contra h
    push Not at h
    have hdvd : C (p : ℤ) ∣ F.primPart := by
      rw [C_dvd_iff_dvd_coeff]
      exact h
    have hu : IsUnit (p : ℤ) :=
      (isPrimitive_iff_isUnit_of_C_dvd.mp F.isPrimitive_primPart) _ hdvd
    have hp : (p : ℤ).natAbs = 1 := Int.isUnit_iff_natAbs_eq.mp hu
    simp only [Int.natAbs_natCast] at hp
    exact (Fact.out : p.Prime).one_lt.ne' hp
  · have hK : aeval (a : K) F.primPart = 0 := by
      have h := hFa
      rw [F.eq_C_content_mul_primPart, map_mul, aeval_C, mul_eq_zero] at h
      rcases h with h | h
      · exfalso
        have hc : F.content ≠ 0 := fun hc => hF0 (content_eq_zero_iff.mp hc)
        rw [eq_intCast, Int.cast_eq_zero] at h
        exact hc h
      · exact h
    have h2 : (aeval (a : K) F.primPart) = ((aeval a F.primPart : A) : K) :=
      aeval_algHom_apply (IsScalarTower.toAlgHom ℤ A K) a F.primPart
    rw [h2] at hK
    exact_mod_cast hK

theorem exists_pow_prime_pow_eq [Algebra.IsAlgebraic ℤ K] (x : ResidueField A) :
    ∃ n : ℕ, 0 < n ∧ x ^ p ^ n = x := by
  classical
  obtain ⟨a, rfl⟩ := residue_surjective x
  obtain ⟨F, ⟨i, hi⟩, hFa⟩ := exists_primitive_annihilator A p a

  set G : (ResidueField A)[X] := F.map (Int.castRingHom (ResidueField A)) with hG
  have hG0 : G ≠ 0 := by
    intro h
    have hc : G.coeff i = 0 := by rw [h, coeff_zero]
    rw [hG, coeff_map, eq_intCast, CharP.intCast_eq_zero_iff (ResidueField A) p] at hc
    exact hi hc

  have hroot : ∀ m : ℕ, G.IsRoot (residue A a ^ p ^ m) := by
    intro m
    have h0 : G.eval (residue A a) = 0 := by
      have h1 : aeval (residue A a) F = residue A (aeval a F) :=
        aeval_algHom_apply ((residue A).toIntAlgHom) a F
      have hint : (algebraMap ℤ (ResidueField A)) = Int.castRingHom _ := RingHom.ext_int _ _
      rw [hFa, map_zero, aeval_def, hint, ← eval_map] at h1
      exact h1
    have hfix : G.map ((frobenius (ResidueField A) p) ^ m) = G := by
      rw [hG, Polynomial.map_map]
      congr 1
      exact RingHom.ext_int _ _
    rw [IsRoot, ← iterate_frobenius, ← RingHom.coe_pow, ← hfix, eval_map, eval₂_hom, h0,
      map_zero]

  have hfin : Finite (G.roots.toFinset : Set (ResidueField A)) := Finite.of_fintype _
  let f : ℕ → (G.roots.toFinset : Set (ResidueField A)) := fun m =>
    ⟨residue A a ^ p ^ m, by
      simp only [Finset.mem_coe, Multiset.mem_toFinset, mem_roots hG0]
      exact hroot m⟩
  obtain ⟨m₁, m₂, hne, heq⟩ := Finite.exists_ne_map_eq_of_infinite f
  have heq' : residue A a ^ p ^ m₁ = residue A a ^ p ^ m₂ := congrArg Subtype.val heq

  wlog hlt : m₁ < m₂ generalizing m₁ m₂
  · exact this m₂ m₁ hne.symm heq.symm heq'.symm (lt_of_le_of_ne (not_lt.mp hlt) hne.symm)
  refine ⟨m₂ - m₁, Nat.sub_pos_of_lt hlt, ?_⟩
  have hinj : Function.Injective ((frobenius (ResidueField A) p)^[m₁]) :=
    (frobenius_inj (ResidueField A) p).iterate m₁
  apply hinj
  rw [iterate_frobenius, iterate_frobenius, ← pow_mul, ← pow_add, Nat.sub_add_cancel hlt.le]
  exact heq'.symm

end ValuationSubring.ResidueFieldFrobenius

theorem solution {K : Type*} [Field K] [CharZero K] [Algebra.IsAlgebraic ℤ K] (A : ValuationSubring K) (p : ℕ) [Fact p.Prime] [CharP (IsLocalRing.ResidueField A) p] (x : IsLocalRing.ResidueField A) : ∃ n : ℕ, 0 < n ∧ x ^ p ^ n = x :=
  ValuationSubring.ResidueFieldFrobenius.exists_pow_prime_pow_eq A p x

end S_ValuationSubring_exists_pow_prime_pow_eq_self_of_isAlgebraic
end P2MW

-- merged from Theorems/Thm_ValuationSubring_exists_pow_prime_pow_eq_self_of_isAlgebraic.lean
section
theorem ValuationSubring.exists_pow_prime_pow_eq_self_of_isAlgebraic {K : Type*} [Field K] [CharZero K] [Algebra.IsAlgebraic ℤ K] (A : ValuationSubring K) (p : ℕ) [Fact p.Prime] [CharP (IsLocalRing.ResidueField A) p] (x : IsLocalRing.ResidueField A) : ∃ n : ℕ, 0 < n ∧ x ^ p ^ n = x := by p2m_exact_reverting @_root_.P2MW.S_ValuationSubring_exists_pow_prime_pow_eq_self_of_isAlgebraic.solution

end
