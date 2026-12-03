import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.MvPolynomial.IrreducibleQuadratic
import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.MvPolynomial.NoZeroDivisors
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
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
import Mathlib.Combinatorics.SimpleGraph.Walk.Counting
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
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.FDRep
import Mathlib.RepresentationTheory.Rep.Res
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.MvPowerSeries.Basic
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.MoveAdd
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.LinearMapCompletion
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_LanglandsTunnell_CubicInduction_exists_ne_and_le_span_X_of_signType_one_of_odd

set_option autoImplicit false

open MvPolynomial

namespace O1C

theorem degree_fin3 (d : Fin 3 →₀ ℕ) : Finsupp.degree d = d 0 + d 1 + d 2 := by
  have h : Finsupp.degree d = ∑ i : Fin 3, d i := by
    show ∑ i ∈ d.support, d i = _
    exact Finset.sum_subset (Finset.subset_univ _) (fun i _ hi => by simpa using hi)
  rw [h, Fin.sum_univ_three]

theorem degree_single (a : Fin 3) : Finsupp.degree (Finsupp.single a 1 : Fin 3 →₀ ℕ) = 1 := by
  rw [degree_fin3]; fin_cases a <;> simp

theorem eq_single_of_degree_eq_one {d : Fin 3 →₀ ℕ} (h : Finsupp.degree d = 1) :
    ∃ a : Fin 3, d = Finsupp.single a 1 := by
  rw [degree_fin3] at h
  have hc : (d 0 = 1 ∧ d 1 = 0 ∧ d 2 = 0) ∨ (d 0 = 0 ∧ d 1 = 1 ∧ d 2 = 0) ∨ (d 0 = 0 ∧ d 1 = 0 ∧ d 2 = 1) := by omega
  rcases hc with h | h | h
  · exact ⟨0, Finsupp.ext fun i => by fin_cases i <;> simp [h.1, h.2.1, h.2.2]⟩
  · exact ⟨1, Finsupp.ext fun i => by fin_cases i <;> simp [h.1, h.2.1, h.2.2]⟩
  · exact ⟨2, Finsupp.ext fun i => by fin_cases i <;> simp [h.1, h.2.1, h.2.2]⟩

theorem linear_form {p : MvPolynomial (Fin 3) ℂ} (hp : p.IsHomogeneous 1) :
    p = ∑ a : Fin 3, coeff (Finsupp.single a 1) p • (X a : MvPolynomial (Fin 3) ℂ) := by
  classical
  ext d
  simp only [coeff_sum, coeff_smul, coeff_X', smul_eq_mul]
  by_cases hd : Finsupp.degree d = 1
  · obtain ⟨a, rfl⟩ := eq_single_of_degree_eq_one hd
    rw [Fintype.sum_eq_single a (fun b hb => by simp [Finsupp.single_eq_single_iff, hb])]
    simp
  · rw [hp.coeff_eq_zero hd]
    symm
    refine Finset.sum_eq_zero fun a _ => ?_
    have hne : Finsupp.single a 1 ≠ d := fun h => hd (by rw [← h, degree_single])
    simp [hne]

theorem mem_span_X_of_flip {p : MvPolynomial (Fin 3) ℂ} (hp : p.IsHomogeneous 1) (m : Fin 3)
    (h : aeval (fun a : Fin 3 => C (if a = m then (-1 : ℂ) else 1) * X a) p = C (-1 : ℂ) * p) :
    p ∈ Submodule.span ℂ {(X m : MvPolynomial (Fin 3) ℂ)} := by
  classical
  set c : Fin 3 → ℂ := fun b => coeff (Finsupp.single b 1) p with hc
  have hpe := linear_form hp
  have hzero : ∀ a : Fin 3, a ≠ m → c a = 0 := by
    intro a ham
    have h2 := congrArg (coeff (Finsupp.single a 1)) h
    rw [hpe] at h2
    simp only [map_sum, map_smul, aeval_X, coeff_sum, coeff_smul, coeff_C_mul, coeff_X', smul_eq_mul,
      mul_ite, mul_one, mul_zero, Finsupp.single_left_inj one_ne_zero, Finset.sum_ite_eq', Finset.mem_univ,
      if_true, ham, if_false] at h2

    have : (2 : ℂ) * coeff (Finsupp.single a 1) p = 0 := by linear_combination h2
    simpa using this
  have hpm : p = c m • (X m : MvPolynomial (Fin 3) ℂ) := by
    rw [hpe, Fintype.sum_eq_single m (fun b hb => by
      rw [show coeff (Finsupp.single b 1) p = c b from rfl, hzero b hb, zero_smul])]
  rw [hpm]
  exact Submodule.smul_mem _ _ (Submodule.subset_span rfl)

end O1C

open O1C in
theorem solution
    (b₀ c₀ : Fin 3) (hb₀ : b₀ ≠ 0) (hc₀ : c₀ ≠ 0) (hbc : b₀ ≠ c₀)
    (ε : Fin 3 → Fin 2) (hodd : ε 0 ≠ ε b₀)
    (S : ℕ → Submodule ℂ (MvPolynomial (Fin 3) ℂ))
    (hS : (∀ ℓ, ∀ p : MvPolynomial (Fin 3) ℂ, p ∈ S ℓ →
            p.IsHomogeneous ℓ ∧ (∑ i : Fin 3, MvPolynomial.pderiv i (MvPolynomial.pderiv i p)) = 0))
    (hsign : (∀ ℓ, ∀ p ∈ S ℓ, ∀ σ : Fin 3 → Fin 2,
        MvPolynomial.aeval (fun a : Fin 3 => MvPolynomial.C ((-1 : ℂ) ^ (σ a : ℕ)) * MvPolynomial.X a) p =
          MvPolynomial.C ((-1 : ℂ) ^ (∑ a : Fin 3, ((ε a : ℕ) + ℓ + ∑ b : Fin 3, (ε b : ℕ)) * (σ a : ℕ))) * p)) :
    ∃ m : Fin 3, m ≠ c₀ ∧ S 1 ≤ Submodule.span ℂ {(MvPolynomial.X m : MvPolynomial (Fin 3) ℂ)} ∧
      (1 + ∑ a : Fin 3, (ε a : ℕ)) % 2 = (ε c₀ : ℕ) := by
  classical

  have hval : ∀ a, (ε a : ℕ) = 0 ∨ (ε a : ℕ) = 1 := fun a => by have := (ε a).isLt; omega
  have h01 : (ε 0 : ℕ) ≠ (ε b₀ : ℕ) := fun h => hodd (Fin.ext h)

  have hcases : (b₀ = 1 ∧ c₀ = 2) ∨ (b₀ = 2 ∧ c₀ = 1) := by
    fin_cases b₀ <;> fin_cases c₀ <;> simp_all
  have hsum : ∑ a : Fin 3, (ε a : ℕ) = (ε 0 : ℕ) + (ε b₀ : ℕ) + (ε c₀ : ℕ) := by
    rcases hcases with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;> simp [Fin.sum_univ_three] <;> ring
  set N : ℕ := ∑ b : Fin 3, (ε b : ℕ) with hN

  obtain ⟨m, hm0b, hpar⟩ : ∃ m : Fin 3, (m = 0 ∨ m = b₀) ∧ ((ε m : ℕ) + 1 + N) % 2 = 1 := by
    by_cases h : ((ε 0 : ℕ) + 1 + N) % 2 = 1
    · exact ⟨0, Or.inl rfl, h⟩
    · refine ⟨b₀, Or.inr rfl, ?_⟩
      rcases hval 0 with h0 | h0 <;> rcases hval b₀ with hb | hb <;> omega
  have hmc : m ≠ c₀ := by
    rcases hm0b with rfl | rfl
    · exact fun h => hc₀ h.symm
    · exact hbc
  refine ⟨m, hmc, ?_, ?_⟩
  · intro p hp
    obtain ⟨hhom, -⟩ := hS 1 p hp
    have hsg := hsign 1 p hp (fun a => if a = m then 1 else 0)
    have hexp : (∑ a : Fin 3, ((ε a : ℕ) + 1 + ∑ b : Fin 3, (ε b : ℕ)) * (((fun a => if a = m then (1 : Fin 2) else 0) a : Fin 2) : ℕ)) =
        (ε m : ℕ) + 1 + N := by
      rw [Fintype.sum_eq_single m (fun b hb => by simp [hb])]
      simp [hN]
    rw [hexp] at hsg
    have hneg : ((-1 : ℂ) ^ ((ε m : ℕ) + 1 + N)) = -1 := by
      rw [← Nat.div_add_mod ((ε m : ℕ) + 1 + N) 2, hpar, pow_add, pow_mul]; norm_num
    rw [hneg] at hsg
    have hfun : (fun a : Fin 3 => C ((-1 : ℂ) ^ (((fun a => if a = m then (1 : Fin 2) else 0) a : Fin 2) : ℕ)) * X a) =
        fun a : Fin 3 => C (if a = m then (-1 : ℂ) else 1) * X a := by
      funext a; by_cases ha : a = m <;> simp [ha]
    rw [hfun] at hsg
    exact mem_span_X_of_flip hhom m hsg
  · rw [hsum]
    rcases hval 0 with h0 | h0 <;> rcases hval b₀ with hb | hb <;> rcases hval c₀ with hc | hc <;> omega

end S_LanglandsTunnell_CubicInduction_exists_ne_and_le_span_X_of_signType_one_of_odd
end P2MW

-- merged from Theorems/Thm_LanglandsTunnell_CubicInduction_exists_ne_and_le_span_X_of_signType_one_of_odd.lean
section
set_option autoImplicit false

theorem LanglandsTunnell.CubicInduction.exists_ne_and_le_span_X_of_signType_one_of_odd
    (b₀ c₀ : Fin 3) (hb₀ : b₀ ≠ 0) (hc₀ : c₀ ≠ 0) (hbc : b₀ ≠ c₀)
    (ε : Fin 3 → Fin 2) (hodd : ε 0 ≠ ε b₀)
    (S : ℕ → Submodule ℂ (MvPolynomial (Fin 3) ℂ))
    (hS : (∀ ℓ, ∀ p : MvPolynomial (Fin 3) ℂ, p ∈ S ℓ →
            p.IsHomogeneous ℓ ∧ (∑ i : Fin 3, MvPolynomial.pderiv i (MvPolynomial.pderiv i p)) = 0))
    (hsign : (∀ ℓ, ∀ p ∈ S ℓ, ∀ σ : Fin 3 → Fin 2,
        MvPolynomial.aeval (fun a : Fin 3 => MvPolynomial.C ((-1 : ℂ) ^ (σ a : ℕ)) * MvPolynomial.X a) p =
          MvPolynomial.C ((-1 : ℂ) ^ (∑ a : Fin 3, ((ε a : ℕ) + ℓ + ∑ b : Fin 3, (ε b : ℕ)) * (σ a : ℕ))) * p)) :
    ∃ m : Fin 3, m ≠ c₀ ∧ S 1 ≤ Submodule.span ℂ {(MvPolynomial.X m : MvPolynomial (Fin 3) ℂ)} ∧
      (1 + ∑ a : Fin 3, (ε a : ℕ)) % 2 = (ε c₀ : ℕ) := by p2m_exact_reverting @_root_.P2MW.S_LanglandsTunnell_CubicInduction_exists_ne_and_le_span_X_of_signType_one_of_odd.solution

end
