import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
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
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.MvPolynomial.EulerIdentity
import Mathlib.RingTheory.MvPolynomial.IrreducibleQuadratic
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
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.Lie.Prod
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.MvPolynomial.NoZeroDivisors
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.Module.Constructions
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Filtered
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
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
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Equiv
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

namespace P2MW.S_LanglandsTunnell_CubicInduction_isHomogeneous_sub_two_and_sum_pderiv_pderiv_eq_zero_lowerTwo_xi

set_option autoImplicit false

namespace WsB
namespace L2H

open MvPolynomial

noncomputable section

abbrev R3 := MvPolynomial (Fin 3) ℂ

theorem pderiv_comm (i j : Fin 3) (p : R3) :
    pderiv i (pderiv j p) = pderiv j (pderiv i p) := by
  have h : ⁅(pderiv i : Derivation ℂ R3 R3), (pderiv j : Derivation ℂ R3 R3)⁆ = 0 := by
    refine MvPolynomial.derivation_ext (fun k => ?_)
    rw [Derivation.commutator_apply]
    classical
    simp only [pderiv_X, Pi.single_apply]
    split_ifs <;> simp
  have h2 := congrArg (fun D : Derivation ℂ R3 R3 => D p) h
  simp only [Derivation.commutator_apply] at h2
  have h3 : pderiv i (pderiv j p) - pderiv j (pderiv i p) = 0 := by simpa using h2
  exact sub_eq_zero.mp h3

theorem sort10 (q : R3) : pderiv 0 (pderiv 1 q) = pderiv 1 (pderiv 0 q) := pderiv_comm 0 1 q
theorem sort20 (q : R3) : pderiv 0 (pderiv 2 q) = pderiv 2 (pderiv 0 q) := pderiv_comm 0 2 q
theorem sort21 (q : R3) : pderiv 1 (pderiv 2 q) = pderiv 2 (pderiv 1 q) := pderiv_comm 1 2 q

theorem max01 : max (0 : Fin 3) 1 = 1 := by decide
theorem max10 : max (1 : Fin 3) 0 = 1 := by decide
theorem max02 : max (0 : Fin 3) 2 = 2 := by decide
theorem max20 : max (2 : Fin 3) 0 = 2 := by decide
theorem max12 : max (1 : Fin 3) 2 = 2 := by decide
theorem max21 : max (2 : Fin 3) 1 = 2 := by decide
theorem min01 : min (0 : Fin 3) 1 = 0 := by decide
theorem min10 : min (1 : Fin 3) 0 = 0 := by decide
theorem min02 : min (0 : Fin 3) 2 = 0 := by decide
theorem min20 : min (2 : Fin 3) 0 = 0 := by decide
theorem min12 : min (1 : Fin 3) 2 = 1 := by decide
theorem min21 : min (2 : Fin 3) 1 = 1 := by decide
theorem ne01 : (0 : Fin 3) ≠ 1 := by decide
theorem ne10 : (1 : Fin 3) ≠ 0 := by decide
theorem ne02 : (0 : Fin 3) ≠ 2 := by decide
theorem ne20 : (2 : Fin 3) ≠ 0 := by decide
theorem ne12 : (1 : Fin 3) ≠ 2 := by decide
theorem ne21 : (2 : Fin 3) ≠ 1 := by decide
theorem rho0 : (![1, 0, -1] : Fin 3 → ℂ) 0 = 1 := rfl
theorem rho1 : (![1, 0, -1] : Fin 3 → ℂ) 1 = 0 := rfl
theorem rho2 : (![1, 0, -1] : Fin 3 → ℂ) 2 = -1 := rfl

def Xi (ν : Fin 3 → ℂ) (p : R3) : Matrix (Fin 3) (Fin 3) (MvPolynomial (Fin 3) ℂ) :=
  Matrix.of fun c d =>
    if c = d then MvPolynomial.C (2 * (ν c + (![1, 0, -1] : Fin 3 → ℂ) c)) * p
    else -(MvPolynomial.X (max c d) * MvPolynomial.pderiv (min c d) p -
      MvPolynomial.X (min c d) * MvPolynomial.pderiv (max c d) p)

def lower2 (M : Matrix (Fin 3) (Fin 3) (MvPolynomial (Fin 3) ℂ)) : MvPolynomial (Fin 3) ℂ :=
  ∑ c : Fin 3, ∑ d : Fin 3, MvPolynomial.pderiv c (MvPolynomial.pderiv d (M c d))

theorem Xi_diag (ν : Fin 3 → ℂ) (p : R3) (c : Fin 3) :
    Xi ν p c c = C (2 * (ν c + (![1, 0, -1] : Fin 3 → ℂ) c)) * p := by
  simp [Xi]

theorem Xi_off (ν : Fin 3 → ℂ) (p : R3) (c d : Fin 3) (h : c ≠ d) :
    Xi ν p c d = -(X (max c d) * pderiv (min c d) p - X (min c d) * pderiv (max c d) p) := by
  simp [Xi, h]

theorem lower2_Xi (ν : Fin 3 → ℂ) (p : R3) :
    lower2 (Xi ν p) =
      C (2 * (ν 0 - 1)) * pderiv 0 (pderiv 0 p) + C (2 * ν 1) * pderiv 1 (pderiv 1 p)
        + C (2 * (ν 2 + 1)) * pderiv 2 (pderiv 2 p)
      + C 2 * (X 0 * pderiv 1 (pderiv 1 (pderiv 0 p)) - X 1 * pderiv 1 (pderiv 0 (pderiv 0 p)))
      + C 2 * (X 0 * pderiv 2 (pderiv 2 (pderiv 0 p)) - X 2 * pderiv 2 (pderiv 0 (pderiv 0 p)))
      + C 2 * (X 1 * pderiv 2 (pderiv 2 (pderiv 1 p)) - X 2 * pderiv 2 (pderiv 1 (pderiv 1 p))) := by
  simp only [lower2, Fin.sum_univ_three]
  rw [Xi_diag, Xi_diag, Xi_diag, Xi_off ν p 0 1 ne01, Xi_off ν p 0 2 ne02, Xi_off ν p 1 0 ne10,
    Xi_off ν p 1 2 ne12, Xi_off ν p 2 0 ne20, Xi_off ν p 2 1 ne21]
  simp only [max01, max10, max02, max20, max12, max21, min01, min10, min02, min20, min12, min21,
    map_add, map_sub, map_neg, map_zero, pderiv_mul, pderiv_C, pderiv_X_self,
    pderiv_X_of_ne ne01, pderiv_X_of_ne ne10, pderiv_X_of_ne ne02, pderiv_X_of_ne ne20,
    pderiv_X_of_ne ne12, pderiv_X_of_ne ne21, zero_mul, one_mul, mul_zero, zero_add, add_zero,
    sort10, sort20, sort21]
  simp only [rho0, rho1, rho2, map_mul, map_add, map_sub, map_neg, map_ofNat, map_one, map_zero,
    add_zero]
  ring

theorem X_mul_pderiv_isHomogeneous {p : R3} {ℓ : ℕ} (hp : p.IsHomogeneous ℓ) (a b : Fin 3) :
    (X a * pderiv b p).IsHomogeneous ℓ := by
  rcases Nat.eq_zero_or_pos ℓ with h | h
  · subst h
    rw [← totalDegree_zero_iff_isHomogeneous, totalDegree_eq_zero_iff_eq_C] at hp
    rw [hp, pderiv_C, mul_zero]
    apply isHomogeneous_zero
  · have := (isHomogeneous_X ℂ a).mul (hp.pderiv (i := b))
    rwa [show 1 + (ℓ - 1) = ℓ by omega] at this

theorem Xi_isHomogeneous (ν : Fin 3 → ℂ) {p : R3} {ℓ : ℕ} (hp : p.IsHomogeneous ℓ) (c d : Fin 3) :
    (Xi ν p c d).IsHomogeneous ℓ := by
  unfold Xi
  rw [Matrix.of_apply]
  split_ifs with h
  · exact hp.C_mul _
  · exact ((X_mul_pderiv_isHomogeneous hp _ _).sub (X_mul_pderiv_isHomogeneous hp _ _)).neg

theorem main (ν : Fin 3 → ℂ) (ℓ : ℕ) (p : MvPolynomial (Fin 3) ℂ) (hp : p.IsHomogeneous ℓ)
    (hharm : (∑ i : Fin 3, MvPolynomial.pderiv i (MvPolynomial.pderiv i p)) = 0) :
    (lower2 (Xi ν p)).IsHomogeneous (ℓ - 2) ∧
      (∑ i : Fin 3, MvPolynomial.pderiv i (MvPolynomial.pderiv i (lower2 (Xi ν p)))) = 0 := by
  refine ⟨?_, ?_⟩
  · unfold lower2
    refine IsHomogeneous.sum _ _ _ (fun c _ => IsHomogeneous.sum _ _ _ (fun d _ => ?_))
    rw [show ℓ - 2 = ℓ - 1 - 1 by omega]
    exact ((Xi_isHomogeneous ν hp c d).pderiv).pderiv
  · rw [lower2_Xi]
    have H00 := congrArg (fun q => pderiv 0 (pderiv 0 q)) hharm
    have H11 := congrArg (fun q => pderiv 1 (pderiv 1 q)) hharm
    have H22 := congrArg (fun q => pderiv 2 (pderiv 2 q)) hharm
    have H110 := congrArg (fun q => pderiv 1 (pderiv 1 (pderiv 0 q))) hharm
    have H100 := congrArg (fun q => pderiv 1 (pderiv 0 (pderiv 0 q))) hharm
    have H220 := congrArg (fun q => pderiv 2 (pderiv 2 (pderiv 0 q))) hharm
    have H200 := congrArg (fun q => pderiv 2 (pderiv 0 (pderiv 0 q))) hharm
    have H221 := congrArg (fun q => pderiv 2 (pderiv 2 (pderiv 1 q))) hharm
    have H211 := congrArg (fun q => pderiv 2 (pderiv 1 (pderiv 1 q))) hharm
    simp only [Fin.sum_univ_three, map_add, map_zero, sort10, sort20, sort21] at H00 H11 H22 H110 H100 H220 H200 H221 H211
    simp only [Fin.sum_univ_three, map_add, map_sub, map_zero, pderiv_mul, pderiv_C, pderiv_one,
      Derivation.map_one_eq_zero, pderiv_X_self,
      pderiv_X_of_ne ne01, pderiv_X_of_ne ne10, pderiv_X_of_ne ne02, pderiv_X_of_ne ne20,
      pderiv_X_of_ne ne12, pderiv_X_of_ne ne21, zero_mul, mul_zero, one_mul, zero_add, add_zero,
      sort10, sort20, sort21]
    linear_combination (C (2 * (ν 0 - 1))) * H00 + (C (2 * ν 1)) * H11 + (C (2 * (ν 2 + 1))) * H22
      + (C 2 * X 0) * H110 - (C 2 * X 1) * H100 + (C 2 * X 0) * H220 - (C 2 * X 2) * H200
      + (C 2 * X 1) * H221 - (C 2 * X 2) * H211

end

end WsB.L2H

open WsB.L2H in
theorem solution
    (ν : Fin 3 → ℂ) (ℓ : ℕ) (p : MvPolynomial (Fin 3) ℂ) (hp : p.IsHomogeneous ℓ)
    (hharm : (∑ i : Fin 3, MvPolynomial.pderiv i (MvPolynomial.pderiv i p)) = 0) :
    let Ξ : (Fin 3 → ℂ) → MvPolynomial (Fin 3) ℂ → Matrix (Fin 3) (Fin 3) (MvPolynomial (Fin 3) ℂ) :=
      fun ν p => Matrix.of fun c d =>
        if c = d then MvPolynomial.C (2 * (ν c + (![1, 0, -1] : Fin 3 → ℂ) c)) * p
        else -(MvPolynomial.X (max c d) * MvPolynomial.pderiv (min c d) p -
          MvPolynomial.X (min c d) * MvPolynomial.pderiv (max c d) p)
    let lower₂ : Matrix (Fin 3) (Fin 3) (MvPolynomial (Fin 3) ℂ) → MvPolynomial (Fin 3) ℂ :=
      fun M => ∑ c : Fin 3, ∑ d : Fin 3, MvPolynomial.pderiv c (MvPolynomial.pderiv d (M c d))
    (lower₂ (Ξ ν p)).IsHomogeneous (ℓ - 2) ∧
      (∑ i : Fin 3, MvPolynomial.pderiv i (MvPolynomial.pderiv i (lower₂ (Ξ ν p)))) = 0 := by
  exact WsB.L2H.main ν ℓ p hp hharm

end S_LanglandsTunnell_CubicInduction_isHomogeneous_sub_two_and_sum_pderiv_pderiv_eq_zero_lowerTwo_xi
end P2MW

-- merged from Theorems/Thm_LanglandsTunnell_CubicInduction_isHomogeneous_sub_two_and_sum_pderiv_pderiv_eq_zero_lowerTwo_xi.lean
section
set_option autoImplicit false

theorem LanglandsTunnell.CubicInduction.isHomogeneous_sub_two_and_sum_pderiv_pderiv_eq_zero_lowerTwo_xi
    (ν : Fin 3 → ℂ) (ℓ : ℕ) (p : MvPolynomial (Fin 3) ℂ) (hp : p.IsHomogeneous ℓ)
    (hharm : (∑ i : Fin 3, MvPolynomial.pderiv i (MvPolynomial.pderiv i p)) = 0) :
    let Ξ : (Fin 3 → ℂ) → MvPolynomial (Fin 3) ℂ → Matrix (Fin 3) (Fin 3) (MvPolynomial (Fin 3) ℂ) :=
      fun ν p => Matrix.of fun c d =>
        if c = d then MvPolynomial.C (2 * (ν c + (![1, 0, -1] : Fin 3 → ℂ) c)) * p
        else -(MvPolynomial.X (max c d) * MvPolynomial.pderiv (min c d) p -
          MvPolynomial.X (min c d) * MvPolynomial.pderiv (max c d) p)
    let lower₂ : Matrix (Fin 3) (Fin 3) (MvPolynomial (Fin 3) ℂ) → MvPolynomial (Fin 3) ℂ :=
      fun M => ∑ c : Fin 3, ∑ d : Fin 3, MvPolynomial.pderiv c (MvPolynomial.pderiv d (M c d))
    (lower₂ (Ξ ν p)).IsHomogeneous (ℓ - 2) ∧
      (∑ i : Fin 3, MvPolynomial.pderiv i (MvPolynomial.pderiv i (lower₂ (Ξ ν p)))) = 0 := by p2m_exact_reverting @_root_.P2MW.S_LanglandsTunnell_CubicInduction_isHomogeneous_sub_two_and_sum_pderiv_pderiv_eq_zero_lowerTwo_xi.solution

end
