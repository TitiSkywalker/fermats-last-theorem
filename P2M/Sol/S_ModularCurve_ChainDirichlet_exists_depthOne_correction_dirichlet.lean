import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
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
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Filtered
import Mathlib.CategoryTheory.Limits.Preserves.Filtered
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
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
import Mathlib.Lean.Elab.Tactic.Basic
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
import Mathlib.Order.Category.PartOrd
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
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

namespace P2MW.S_ModularCurve_ChainDirichlet_exists_depthOne_correction_dirichlet
set_option autoImplicit false

namespace ModularCurve
namespace ChainDirichlet

def chainRec (r : ℕ → ℤ) (t : ℤ) : ℕ → ℤ
  | 0 => 0
  | 1 => t
  | (d + 2) => 2 * chainRec r t (d + 1) - chainRec r t d - r (d + 1)

theorem chainRec_zero (r : ℕ → ℤ) (t : ℤ) : chainRec r t 0 = 0 := rfl
theorem chainRec_one (r : ℕ → ℤ) (t : ℤ) : chainRec r t 1 = t := rfl
theorem chainRec_succ_succ (r : ℕ → ℤ) (t : ℤ) (d : ℕ) :
    chainRec r t (d + 2) = 2 * chainRec r t (d + 1) - chainRec r t d - r (d + 1) := rfl

theorem chainRec_laplace (r : ℕ → ℤ) (t : ℤ) (d : ℕ) (hd : 1 ≤ d) :
    chainRec r t (d - 1) - 2 * chainRec r t d + chainRec r t (d + 1) = - r d := by
  obtain ⟨e, rfl⟩ : ∃ e, d = e + 1 := ⟨d - 1, by omega⟩
  rw [Nat.add_sub_cancel, show e + 1 + 1 = e + 2 from rfl, chainRec_succ_succ]
  ring

theorem chainRec_eq (r : ℕ → ℤ) (t : ℤ) (d : ℕ) : chainRec r t d = d * t + chainRec r 0 d := by
  induction d using Nat.twoStepInduction with
  | zero => simp [chainRec_zero]
  | one => simp [chainRec_one]
  | more d ih0 ih1 =>
    rw [chainRec_succ_succ, chainRec_succ_succ, ih0, ih1]
    push_cast
    ring

def corr (r : ℕ → ℤ) (ν : ℤ) : ℕ → ℤ := fun d => if d = 1 then r d - ν else r d

theorem chainRec_corr (r : ℕ → ℤ) (ν : ℤ) (d : ℕ) :
    chainRec (corr r ν) 0 d = chainRec r 0 d + ((d - 1 : ℕ) : ℤ) * ν := by
  induction d using Nat.twoStepInduction with
  | zero => simp [chainRec_zero]
  | one => simp [chainRec_one]
  | more d ih0 ih1 =>
    rw [chainRec_succ_succ, chainRec_succ_succ, ih0, ih1]
    rcases Nat.eq_zero_or_pos d with rfl | hdp
    · simp [chainRec_zero, chainRec_one, corr]; ring
    · have hc : corr r ν (d + 1) = r (d + 1) := by
        unfold corr; rw [if_neg (by omega)]
      rw [hc]
      have h1 : ((d + 1 - 1 : ℕ) : ℤ) = d := by omega
      have h2 : ((d - 1 : ℕ) : ℤ) = d - 1 := by omega
      have h3 : ((d + 2 - 1 : ℕ) : ℤ) = d + 1 := by omega
      rw [h1, h2, h3]
      ring

theorem chainRec_corr_self_eq_zero (r : ℕ → ℤ) (n : ℕ) (hn : 1 ≤ n) :
    chainRec (corr r (chainRec r 0 n)) (-(chainRec r 0 n)) n = 0 := by
  rw [chainRec_eq, chainRec_corr]
  have : ((n - 1 : ℕ) : ℤ) = n - 1 := by omega
  rw [this]; ring

end ModularCurve.ChainDirichlet

open ModularCurve.ChainDirichlet in

theorem solution {ι : Type*} [Finite ι] (n : ι → ℕ) (hn : ∀ i, 1 ≤ n i)
    (r : ι → ℕ → ℤ) :
    ∃ (ν : ι → ℤ) (c : ι → ℕ → ℤ),
      (∀ i, n i = 1 → ν i = 0) ∧ (∀ i, c i 0 = 0) ∧ (∀ i d, n i ≤ d → c i d = 0) ∧
      ∀ i d, 1 ≤ d → d + 1 ≤ n i →
        c i (d - 1) - 2 * c i d + c i (d + 1) = -(if d = 1 then r i d - ν i else r i d) := by
  classical
  let ν : ι → ℤ := fun i => if n i = 1 then 0 else chainRec (r i) 0 (n i)
  let c : ι → ℕ → ℤ := fun i d => if n i ≤ d then 0 else chainRec (corr (r i) (ν i)) (-(chainRec (r i) 0 (n i))) d
  refine ⟨ν, c, ?_, ?_, ?_, ?_⟩
  · intro i hi
    show (if n i = 1 then (0 : ℤ) else chainRec (r i) 0 (n i)) = 0
    rw [if_pos hi]
  · intro i
    have : ¬ n i ≤ 0 := by have := hn i; omega
    show (if n i ≤ 0 then (0 : ℤ) else chainRec (corr (r i) (ν i)) (-(chainRec (r i) 0 (n i))) 0) = 0
    rw [if_neg this, chainRec_zero]
  · intro i d hd
    show (if n i ≤ d then (0 : ℤ) else chainRec (corr (r i) (ν i)) (-(chainRec (r i) 0 (n i))) d) = 0
    rw [if_pos hd]
  · intro i d hd1 hd2
    have hni : ¬ n i = 1 := by omega
    have hνi : ν i = chainRec (r i) 0 (n i) := by
      show (if n i = 1 then (0 : ℤ) else chainRec (r i) 0 (n i)) = _
      rw [if_neg hni]
    have hc : ∀ e, c i e = if n i ≤ e then 0 else chainRec (corr (r i) (ν i)) (-(chainRec (r i) 0 (n i))) e :=
      fun e => rfl
    have hcorr : corr (r i) (ν i) d = (if d = 1 then r i d - ν i else r i d) := rfl
    have key := chainRec_laplace (corr (r i) (ν i)) (-(chainRec (r i) 0 (n i))) d hd1
    have hend : chainRec (corr (r i) (ν i)) (-(chainRec (r i) 0 (n i))) (n i) = 0 := by
      rw [hνi]; exact chainRec_corr_self_eq_zero (r i) (n i) (hn i)
    rw [hc (d - 1), hc d, hc (d + 1), if_neg (by omega), if_neg (by omega), ← hcorr]
    by_cases h2 : n i ≤ d + 1
    · have heq : d + 1 = n i := by omega
      rw [if_pos h2, ← key, heq, hend]
    · rw [if_neg h2, ← key]

end S_ModularCurve_ChainDirichlet_exists_depthOne_correction_dirichlet
end P2MW

-- merged from Theorems/Thm_ModularCurve_ChainDirichlet_exists_depthOne_correction_dirichlet.lean
section
theorem ModularCurve.ChainDirichlet.exists_depthOne_correction_dirichlet {ι : Type*} [Finite ι] (n : ι → ℕ) (hn : ∀ i, 1 ≤ n i)
    (r : ι → ℕ → ℤ) :
    ∃ (ν : ι → ℤ) (c : ι → ℕ → ℤ),
      (∀ i, n i = 1 → ν i = 0) ∧ (∀ i, c i 0 = 0) ∧ (∀ i d, n i ≤ d → c i d = 0) ∧
      ∀ i d, 1 ≤ d → d + 1 ≤ n i →
        c i (d - 1) - 2 * c i d + c i (d + 1) = -(if d = 1 then r i d - ν i else r i d) := by p2m_exact_reverting @_root_.P2MW.S_ModularCurve_ChainDirichlet_exists_depthOne_correction_dirichlet.solution

end
