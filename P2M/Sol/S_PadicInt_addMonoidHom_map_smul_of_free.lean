import Mathlib.Algebra.Category.Grp.AB
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.Padics.RingHoms
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.HopfAlgebra.Basic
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.Biproducts
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Homology.ShortComplex.Ab
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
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
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.GrothendieckCategory.Basic
import Mathlib.CategoryTheory.Action.Basic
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
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_PadicInt_addMonoidHom_map_smul_of_free

set_option autoImplicit false

universe u v

namespace ZpLinAux

variable {p : ℕ} [Fact p.Prime]

theorem eq_zero_of_forall_mem_span_pow (z : ℤ_[p]) (hz : ∀ k : ℕ, z ∈ Ideal.span {(p : ℤ_[p]) ^ k}) : z = 0 := by
  by_contra hne
  have hp : (1 : ℝ) < p := by exact_mod_cast (Fact.out : p.Prime).one_lt
  have h1 : ‖z‖ ≤ (p : ℝ) ^ (-((z.valuation + 1 : ℕ) : ℤ)) :=
    (PadicInt.norm_le_pow_iff_mem_span_pow z _).mpr (hz _)
  rw [PadicInt.norm_eq_zpow_neg_valuation hne, zpow_le_zpow_iff_right₀ hp] at h1
  push_cast at h1
  omega

theorem apply_eq_smul_apply_one {M : Type v} [AddCommGroup M] [Module ℤ_[p] M] [Module.Free ℤ_[p] M]
    (g : ℤ_[p] →+ M) (c : ℤ_[p]) : g c = c • g 1 := by

  let h : ℤ_[p] →+ M := g - (AddMonoidHom.mk' (fun a : ℤ_[p] => a • g 1) (fun a b => add_smul a b _))
  have hh : ∀ a : ℤ_[p], h a = g a - a • g 1 := fun a => rfl
  have h_nat : ∀ n : ℕ, h (n : ℤ_[p]) = 0 := by
    intro n
    rw [hh, sub_eq_zero, ← nsmul_one, map_nsmul, nsmul_one, Nat.cast_smul_eq_nsmul]

  have hk : ∀ k : ℕ, ∃ m : M, h c = ((p : ℤ_[p]) ^ k) • m := by
    intro k
    obtain ⟨d, hd⟩ := Ideal.mem_span_singleton'.mp (PadicInt.appr_spec k c)
    refine ⟨h d, ?_⟩
    have hc : c = (c.appr k : ℤ_[p]) + ((p ^ k : ℕ) : ℤ_[p]) * d := by
      push_cast; linear_combination (-1 : ℤ_[p]) * hd
    rw [hc, map_add, h_nat, zero_add, ← nsmul_eq_mul, map_nsmul, ← Nat.cast_smul_eq_nsmul ℤ_[p]]
    push_cast
    rfl

  suffices h0 : h c = 0 by
    rw [hh] at h0; exact sub_eq_zero.mp h0
  let b := Module.Free.chooseBasis ℤ_[p] M
  refine b.ext_elem fun i => ?_
  rw [map_zero, Finsupp.zero_apply]
  apply eq_zero_of_forall_mem_span_pow
  intro k
  obtain ⟨m, hm⟩ := hk k
  rw [hm, map_smul, Finsupp.smul_apply, smul_eq_mul, mul_comm]
  exact Ideal.mem_span_singleton'.mpr ⟨_, rfl⟩

end ZpLinAux

theorem solution
    (p : ℕ) [Fact p.Prime] {N : Type u} {M : Type v}
    [AddCommGroup N] [Module ℤ_[p] N] [Module.Free ℤ_[p] N]
    [AddCommGroup M] [Module ℤ_[p] M] [Module.Free ℤ_[p] M]
    (f : N →+ M) (c : ℤ_[p]) (x : N) :
    f (c • x) = c • f x := by
  let b := Module.Free.chooseBasis ℤ_[p] N

  have key : ∀ (i : Module.Free.ChooseBasisIndex ℤ_[p] N) (a : ℤ_[p]), f (a • b i) = a • f (b i) := by
    intro i a
    have := ZpLinAux.apply_eq_smul_apply_one
      (AddMonoidHom.mk' (fun a : ℤ_[p] => f (a • b i)) (fun a a' => by simp only [add_smul, map_add])) a
    simpa using this

  conv_lhs => rw [← b.linearCombination_repr x]
  conv_rhs => rw [← b.linearCombination_repr x]
  rw [Finsupp.linearCombination_apply, Finsupp.smul_sum, map_finsuppSum, map_finsuppSum, Finsupp.smul_sum]
  simp only [Finsupp.sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [smul_smul, key, key, smul_smul]

end S_PadicInt_addMonoidHom_map_smul_of_free
end P2MW

-- merged from Theorems/Thm_PadicInt_addMonoidHom_map_smul_of_free.lean
section
set_option autoImplicit false

universe u v

theorem PadicInt.addMonoidHom_map_smul_of_free
    (p : ℕ) [Fact p.Prime] {N : Type u} {M : Type v}
    [AddCommGroup N] [Module ℤ_[p] N] [Module.Free ℤ_[p] N]
    [AddCommGroup M] [Module ℤ_[p] M] [Module.Free ℤ_[p] M]
    (f : N →+ M) (c : ℤ_[p]) (x : N) :
    f (c • x) = c • f x := by p2m_exact_reverting @_root_.P2MW.S_PadicInt_addMonoidHom_map_smul_of_free.solution

end
