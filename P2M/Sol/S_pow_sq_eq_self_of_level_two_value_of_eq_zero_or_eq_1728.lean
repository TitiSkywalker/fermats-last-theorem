import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Basic
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Tactic.ReduceModChar
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Types.Basic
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
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_pow_sq_eq_self_of_level_two_value_of_eq_zero_or_eq_1728
set_option autoImplicit false

theorem solution
    {k : Type*} [Field k] {q : ℕ} [Fact q.Prime] [CharP k q] (hq : 5 ≤ q)
    (a : k) (h01728 : a = 0 ∨ a = 1728) (l : k)
    (hl : a * ((16 * l) ^ 2 * (16 * l - 1) ^ 2) = 256 * ((16 * l) ^ 2 - 16 * l + 1) ^ 3) :
    l ^ (q ^ 2) = l := by
  have hp : q.Prime := Fact.out
  have hqodd : Odd q := hp.odd_of_ne_two (by omega)

  have h2 : (2 : k) ≠ 0 := by
    intro h
    have : ((2 : ℕ) : k) = 0 := by exact_mod_cast h
    rw [CharP.cast_eq_zero_iff k q] at this
    have := Nat.le_of_dvd (by norm_num) this
    omega
  have h3 : (3 : k) ≠ 0 := by
    intro h
    have : ((3 : ℕ) : k) = 0 := by exact_mod_cast h
    rw [CharP.cast_eq_zero_iff k q] at this
    have := Nat.le_of_dvd (by norm_num) this
    omega
  have h16 : (16 : k) ≠ 0 := by
    have : (16 : k) = 2 ^ 4 := by norm_num
    rw [this]; exact pow_ne_zero _ h2

  have hfrobC : ∀ n : ℕ, ((OfNat.ofNat n.succ.succ : k)) ^ q = OfNat.ofNat n.succ.succ := by
    intro n
    have := map_ofNat (frobenius k q) n.succ.succ
    rwa [frobenius_def] at this
  have h16q : (16 : k) ^ q = 16 := hfrobC 14
  have h16qq : (16 : k) ^ (q ^ 2) = 16 := by rw [pow_two, pow_mul, h16q, h16q]
  set lam : k := 16 * l with hlam

  have hlamqq : lam ^ (q ^ 2) = lam := by
    rcases h01728 with rfl | rfl
    ·
      have h256 : (256 : k) ≠ 0 := by
        have : (256 : k) = 2 ^ 8 := by norm_num
        rw [this]; exact pow_ne_zero _ h2
      have hP : lam ^ 2 - lam + 1 = 0 := by
        rw [zero_mul] at hl
        have := (mul_eq_zero.mp hl.symm).resolve_left h256
        exact pow_eq_zero_iff (by norm_num) |>.mp this
      have h3' : lam ^ 3 = -1 := by linear_combination (lam + 1) * hP
      have h6 : lam ^ 6 = 1 := by
        have : lam ^ 6 = (lam ^ 3) ^ 2 := by ring
        rw [this, h3']; ring
      have hmod : q ^ 2 % 6 = 1 := by
        have h2n : ¬ 2 ∣ q := fun h => by
          rcases hp.eq_one_or_self_of_dvd 2 h with h | h <;> omega
        have h3n : ¬ 3 ∣ q := fun h => by
          rcases hp.eq_one_or_self_of_dvd 3 h with h | h <;> omega
        have : q % 6 = 1 ∨ q % 6 = 5 := by omega
        rw [Nat.pow_mod]
        rcases this with h | h <;> simp [h]
      have hdecomp : q ^ 2 = 6 * (q ^ 2 / 6) + 1 := by
        have := Nat.div_add_mod (q ^ 2) 6
        omega
      rw [hdecomp, pow_add, pow_mul, h6, one_pow, one_mul, pow_one]
    ·
      have hfac : (64 : k) * ((lam + 1) ^ 2 * (lam - 2) ^ 2 * (2 * lam - 1) ^ 2) = 0 := by
        linear_combination (-1 : k) * hl
      have h64 : (64 : k) ≠ 0 := by
        have : (64 : k) = 2 ^ 6 := by norm_num
        rw [this]; exact pow_ne_zero _ h2
      have hprod := (mul_eq_zero.mp hfac).resolve_left h64
      have hlamq : lam ^ q = lam := by
        rcases mul_eq_zero.mp hprod with h | h
        · rcases mul_eq_zero.mp h with h | h
          · have : lam = -1 := by
              have := pow_eq_zero_iff (n := 2) (by norm_num) |>.mp h
              linear_combination this
            rw [this, hqodd.neg_one_pow]
          · have : lam = 2 := by
              have := pow_eq_zero_iff (n := 2) (by norm_num) |>.mp h
              linear_combination this
            rw [this]; exact hfrobC 0
        · have : lam = 2⁻¹ := by
            have h' := pow_eq_zero_iff (n := 2) (by norm_num) |>.mp h
            field_simp
            linear_combination h'
          rw [this, inv_pow, hfrobC 0]
      rw [pow_two, pow_mul, hlamq, hlamq]

  have hl16 : l = lam / 16 := by rw [hlam]; field_simp
  rw [hl16, div_pow, hlamqq, h16qq]

end S_pow_sq_eq_self_of_level_two_value_of_eq_zero_or_eq_1728
end P2MW

-- merged from Theorems/Thm_pow_sq_eq_self_of_level_two_value_of_eq_zero_or_eq_1728.lean
section
set_option autoImplicit false

theorem pow_sq_eq_self_of_level_two_value_of_eq_zero_or_eq_1728
    {k : Type*} [Field k] {q : ℕ} [Fact q.Prime] [CharP k q] (hq : 5 ≤ q)
    (a : k) (h01728 : a = 0 ∨ a = 1728) (l : k)
    (hl : a * ((16 * l) ^ 2 * (16 * l - 1) ^ 2) = 256 * ((16 * l) ^ 2 - 16 * l + 1) ^ 3) :
    l ^ (q ^ 2) = l := by p2m_exact_reverting @_root_.P2MW.S_pow_sq_eq_self_of_level_two_value_of_eq_zero_or_eq_1728.solution

end
