import Mathlib.Algebra.GradedMonoid
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Div
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Quantale
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Galois.IsFundamentalgroup
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Module.Cardinality
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.ProperAction.Basic
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.Card
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup
import Mathlib.AlgebraicTopology.FundamentalGroupoid.InducedMaps
import Mathlib.AlgebraicTopology.FundamentalGroupoid.PUnit
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Galois.Topology
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monad.Types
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
import Mathlib.LinearAlgebra.Projectivization.Basic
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
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Valuation.DiscreteValuativeRel
import Mathlib.SetTheory.Cardinal.CountableCover
import Mathlib.Topology.Algebra.Module.Compact
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Mathlib.Topology.Algebra.Valued.LocallyCompact
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Homotopy.Contractible
import Mathlib.Topology.Order.LowerUpperTopology
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_LanglandsTunnell_RankinSelberg_rsLocal_fe32_of_mul_eq_middle_of_eq_rational

set_option autoImplicit false

namespace MatchAlg

open Polynomial

theorem differentiable_const_cpow (N : ℕ) (hN : 1 < N) {g : ℂ → ℂ} (hg : Differentiable ℂ g) :
    Differentiable ℂ fun s : ℂ => (N : ℂ) ^ (g s) := by
  have hN0 : (N : ℂ) ≠ 0 := by exact_mod_cast (show N ≠ 0 by omega)
  exact fun s => (hg s).const_cpow (Or.inl hN0)

theorem differentiable_eval_comp (P : Polynomial ℂ) {g : ℂ → ℂ} (hg : Differentiable ℂ g) :
    Differentiable ℂ fun s : ℂ => P.eval (g s) :=
  (Polynomial.differentiable P).comp hg

theorem eq_zero_of_forall_lt_re (F : ℂ → ℂ) (hF : Differentiable ℂ F) (σ : ℝ)
    (h : ∀ s : ℂ, σ < s.re → F s = 0) : ∀ s : ℂ, F s = 0 := by
  have hA : AnalyticOnNhd ℂ F Set.univ := hF.differentiableOn.analyticOnNhd isOpen_univ
  set z₀ : ℂ := ((σ + 1 : ℝ) : ℂ) with hz₀
  have hopen : IsOpen {s : ℂ | σ < s.re} := isOpen_lt continuous_const Complex.continuous_re
  have hmem : z₀ ∈ {s : ℂ | σ < s.re} := by
    show σ < z₀.re; simp only [hz₀, Complex.ofReal_re]; linarith
  have hev : F =ᶠ[nhds z₀] 0 :=
    Filter.eventuallyEq_of_mem (hopen.mem_nhds hmem) fun s hs => h s hs
  have := hA.eqOn_zero_of_preconnected_of_eventuallyEq_zero isPreconnected_univ (Set.mem_univ z₀) hev
  intro s
  exact this (Set.mem_univ s)

theorem eq_zero_of_forall_lt_re_one_sub (F : ℂ → ℂ) (hF : Differentiable ℂ F) (σ : ℝ)
    (h : ∀ s : ℂ, σ < (1 - s).re → F s = 0) : ∀ s : ℂ, F s = 0 := by
  have h' : ∀ s : ℂ, σ < s.re → F (1 - s) = 0 := fun s hs => h (1 - s) (by simpa using hs)
  have := eq_zero_of_forall_lt_re (fun s => F (1 - s)) (hF.comp (differentiable_const _ |>.sub differentiable_id)) σ h'
  intro s
  simpa using this (1 - s)

theorem countable_eval_cpow_eq_zero (N : ℕ) (hN : 1 < N) (q : Polynomial ℂ) (hq : q ≠ 0)
    (ℓ : ℂ → ℂ) (hℓ : Function.Injective ℓ) :
    {s : ℂ | q.eval ((N : ℂ) ^ (ℓ s)) = 0}.Countable := by
  have hNpos : 0 < N := by omega
  have hN0 : (N : ℂ) ≠ 0 := by exact_mod_cast hNpos.ne'
  have hlog : Complex.log (N : ℂ) ≠ 0 := by
    rw [← Complex.natCast_log]
    exact_mod_cast (Real.log_pos (by exact_mod_cast hN)).ne'
  have hcpow : ∀ s : ℂ, (N : ℂ) ^ (ℓ s) = Complex.exp (Complex.log N * ℓ s) := fun s => by
    rw [Complex.cpow_def, if_neg hN0]
  have hsub : {s : ℂ | q.eval ((N : ℂ) ^ (ℓ s)) = 0} ⊆
      (fun s => Complex.log N * ℓ s) ⁻¹' (Complex.exp ⁻¹' {z : ℂ | q.eval z = 0}) := by
    intro s hs
    simpa [hcpow s] using hs
  refine Set.Countable.mono hsub ?_
  refine Set.Countable.preimage ?_ ?_
  · rw [Complex.countable_preimage_exp]
    exact (q.roots.toFinset.finite_toSet).countable.mono fun z hz => by
      simpa [Multiset.mem_toFinset, Polynomial.mem_roots hq] using hz
  · intro a b hab
    exact hℓ (mul_left_cancel₀ hlog hab)

end MatchAlg

open MatchAlg Polynomial in
theorem solution
    (N : ℕ) (hN : 1 < N) (Z D : ℂ → ℂ) (E Ed : Polynomial ℂ) (ε a₁ a₂ : ℂ)
    (p q pd qd : Polynomial ℂ) (σ₂ σ₃ : ℝ) (hq : q ≠ 0) (hqd : qd ≠ 0)
    (hZ : ∀ s : ℂ, σ₂ < s.re → Z s * q.eval ((N : ℂ) ^ (-s)) = p.eval ((N : ℂ) ^ (-s)))
    (hD : ∀ s : ℂ, σ₃ < (1 - s).re →
      D s * qd.eval ((N : ℂ) ^ (-(1 - s))) = pd.eval ((N : ℂ) ^ (-(1 - s))))

    (m₁ m₂ : Polynomial ℂ) (k : ℤ) (hm₂ : m₂ ≠ 0)
    (σP σD : ℝ)
    (hP : ∀ s : ℂ, σP < s.re →
      Z s * E.eval (a₁ * (N : ℂ) ^ (-(s + 1 / 2))) * E.eval (a₂ * (N : ℂ) ^ (-(s + 1 / 2))) *
          m₂.eval ((N : ℂ) ^ (-s)) =
        m₁.eval ((N : ℂ) ^ (-s)) * (N : ℂ) ^ ((k : ℂ) * s))
    (hDM : ∀ s : ℂ, σD < (1 - s).re →
      D s * Ed.eval (a₁⁻¹ * (N : ℂ) ^ (-(1 / 2 - s))) * Ed.eval (a₂⁻¹ * (N : ℂ) ^ (-(1 / 2 - s))) *
          m₂.eval ((N : ℂ) ^ (-s)) =
        ε ^ 2 * (m₁.eval ((N : ℂ) ^ (-s)) * (N : ℂ) ^ ((k : ℂ) * s))) :
    ∀ s : ℂ,
      pd.eval ((N : ℂ) ^ (-(1 - s))) * q.eval ((N : ℂ) ^ (-s)) *
          Ed.eval (a₁⁻¹ * (N : ℂ) ^ (-(1 / 2 - s))) *
          Ed.eval (a₂⁻¹ * (N : ℂ) ^ (-(1 / 2 - s))) =
        p.eval ((N : ℂ) ^ (-s)) * qd.eval ((N : ℂ) ^ (-(1 - s))) *
          E.eval (a₁ * (N : ℂ) ^ (-(s + 1 / 2))) *
          E.eval (a₂ * (N : ℂ) ^ (-(s + 1 / 2))) *
          ε ^ 2 := by
  have hNpos : 0 < N := by omega
  have hN0 : (N : ℂ) ≠ 0 := by exact_mod_cast hNpos.ne'

  have d1 : Differentiable ℂ fun s : ℂ => (N : ℂ) ^ (-s) := differentiable_const_cpow N hN differentiable_neg
  have d2 : Differentiable ℂ fun s : ℂ => (N : ℂ) ^ (-(1 - s)) :=
    differentiable_const_cpow N hN ((differentiable_const _ |>.sub differentiable_id).neg)
  have d3 : Differentiable ℂ fun s : ℂ => (N : ℂ) ^ (-(1 / 2 - s)) :=
    differentiable_const_cpow N hN ((differentiable_const _ |>.sub differentiable_id).neg)
  have d4 : Differentiable ℂ fun s : ℂ => (N : ℂ) ^ (-(s + 1 / 2)) :=
    differentiable_const_cpow N hN ((differentiable_id.add (differentiable_const _)).neg)
  have d5 : Differentiable ℂ fun s : ℂ => (N : ℂ) ^ ((k : ℂ) * s) :=
    differentiable_const_cpow N hN ((differentiable_const _).mul differentiable_id)

  have hI : ∀ s : ℂ,
      p.eval ((N : ℂ) ^ (-s)) * E.eval (a₁ * (N : ℂ) ^ (-(s + 1 / 2))) * E.eval (a₂ * (N : ℂ) ^ (-(s + 1 / 2))) *
          m₂.eval ((N : ℂ) ^ (-s)) -
        q.eval ((N : ℂ) ^ (-s)) * (m₁.eval ((N : ℂ) ^ (-s)) * (N : ℂ) ^ ((k : ℂ) * s)) = 0 := by
    refine eq_zero_of_forall_lt_re _ ?_ (max σ₂ σP) ?_
    · have e1 := differentiable_eval_comp p d1
      have e2 := differentiable_eval_comp E ((differentiable_const a₁).mul d4)
      have e3 := differentiable_eval_comp E ((differentiable_const a₂).mul d4)
      have e4 := differentiable_eval_comp m₂ d1
      have e5 := differentiable_eval_comp q d1
      have e6 := differentiable_eval_comp m₁ d1
      exact (((e1.mul e2).mul e3).mul e4).sub (e5.mul (e6.mul d5))
    · intro s hs
      have e1 := hZ s (lt_of_le_of_lt (le_max_left _ _) hs)
      have e2 := hP s (lt_of_le_of_lt (le_max_right _ _) hs)
      linear_combination (-(E.eval (a₁ * (N : ℂ) ^ (-(s + 1 / 2))) * E.eval (a₂ * (N : ℂ) ^ (-(s + 1 / 2))) *
          m₂.eval ((N : ℂ) ^ (-s)))) * e1 + q.eval ((N : ℂ) ^ (-s)) * e2

  have hII : ∀ s : ℂ,
      pd.eval ((N : ℂ) ^ (-(1 - s))) * Ed.eval (a₁⁻¹ * (N : ℂ) ^ (-(1 / 2 - s))) *
          Ed.eval (a₂⁻¹ * (N : ℂ) ^ (-(1 / 2 - s))) * m₂.eval ((N : ℂ) ^ (-s)) -
        qd.eval ((N : ℂ) ^ (-(1 - s))) * (ε ^ 2 * (m₁.eval ((N : ℂ) ^ (-s)) * (N : ℂ) ^ ((k : ℂ) * s))) = 0 := by
    refine eq_zero_of_forall_lt_re_one_sub _ ?_ (max σ₃ σD) ?_
    · have e1 := differentiable_eval_comp pd d2
      have e2 := differentiable_eval_comp Ed ((differentiable_const a₁⁻¹).mul d3)
      have e3 := differentiable_eval_comp Ed ((differentiable_const a₂⁻¹).mul d3)
      have e4 := differentiable_eval_comp m₂ d1
      have e5 := differentiable_eval_comp qd d2
      have e6 := differentiable_eval_comp m₁ d1
      exact (((e1.mul e2).mul e3).mul e4).sub (e5.mul ((differentiable_const _).mul (e6.mul d5)))
    · intro s hs
      have e1 := hD s (lt_of_le_of_lt (le_max_left _ _) hs)
      have e2 := hDM s (lt_of_le_of_lt (le_max_right _ _) hs)
      linear_combination (-(Ed.eval (a₁⁻¹ * (N : ℂ) ^ (-(1 / 2 - s))) *
          Ed.eval (a₂⁻¹ * (N : ℂ) ^ (-(1 / 2 - s))) * m₂.eval ((N : ℂ) ^ (-s)))) * e1 +
        qd.eval ((N : ℂ) ^ (-(1 - s))) * e2

  let L : ℂ → ℂ := fun s =>
    pd.eval ((N : ℂ) ^ (-(1 - s))) * q.eval ((N : ℂ) ^ (-s)) *
      Ed.eval (a₁⁻¹ * (N : ℂ) ^ (-(1 / 2 - s))) * Ed.eval (a₂⁻¹ * (N : ℂ) ^ (-(1 / 2 - s)))
  let R : ℂ → ℂ := fun s =>
    p.eval ((N : ℂ) ^ (-s)) * qd.eval ((N : ℂ) ^ (-(1 - s))) *
      E.eval (a₁ * (N : ℂ) ^ (-(s + 1 / 2))) * E.eval (a₂ * (N : ℂ) ^ (-(s + 1 / 2))) * ε ^ 2

  have hGF : ∀ s : ℂ, m₂.eval ((N : ℂ) ^ (-s)) * (L s - R s) = 0 := by
    intro s
    have e1 := hI s
    have e2 := hII s
    simp only [L, R]
    linear_combination q.eval ((N : ℂ) ^ (-s)) * e2 - (qd.eval ((N : ℂ) ^ (-(1 - s))) * ε ^ 2) * e1

  set S : Set ℂ := {s : ℂ | m₂.eval ((N : ℂ) ^ (-s)) = 0} with hS
  have hSc : S.Countable := countable_eval_cpow_eq_zero N hN m₂ hm₂ (fun s => -s) neg_injective
  have hdense : Dense Sᶜ := Set.Countable.dense_compl ℂ hSc
  have hzero : Set.EqOn (fun s => L s - R s) (fun _ => 0) Sᶜ := by
    intro s hs
    have hs' : m₂.eval ((N : ℂ) ^ (-s)) ≠ 0 := by
      simpa only [hS, Set.mem_compl_iff, Set.mem_setOf_eq] using hs
    exact (mul_eq_zero.1 (hGF s)).resolve_left hs'
  have hcont : Continuous fun s => L s - R s := by
    simp only [L, R]
    have c1 := d1.continuous
    have c2 := d2.continuous
    have c3 := d3.continuous
    have c4 := d4.continuous
    fun_prop [Polynomial.continuous]
  have hall : Set.EqOn (fun s => L s - R s) (fun _ => 0) (closure Sᶜ) :=
    hzero.closure hcont continuous_const
  intro s
  have := hall (by rw [hdense.closure_eq]; exact Set.mem_univ s)
  exact sub_eq_zero.1 this

end S_LanglandsTunnell_RankinSelberg_rsLocal_fe32_of_mul_eq_middle_of_eq_rational
end P2MW

-- merged from Theorems/Thm_LanglandsTunnell_RankinSelberg_rsLocal_fe32_of_mul_eq_middle_of_eq_rational.lean
section
set_option autoImplicit false

theorem LanglandsTunnell.RankinSelberg.rsLocal_fe32_of_mul_eq_middle_of_eq_rational
    (N : ℕ) (hN : 1 < N) (Z D : ℂ → ℂ) (E Ed : Polynomial ℂ) (ε a₁ a₂ : ℂ)
    (p q pd qd : Polynomial ℂ) (σ₂ σ₃ : ℝ) (hq : q ≠ 0) (hqd : qd ≠ 0)
    (hZ : ∀ s : ℂ, σ₂ < s.re → Z s * q.eval ((N : ℂ) ^ (-s)) = p.eval ((N : ℂ) ^ (-s)))
    (hD : ∀ s : ℂ, σ₃ < (1 - s).re →
      D s * qd.eval ((N : ℂ) ^ (-(1 - s))) = pd.eval ((N : ℂ) ^ (-(1 - s))))

    (m₁ m₂ : Polynomial ℂ) (k : ℤ) (hm₂ : m₂ ≠ 0)
    (σP σD : ℝ)
    (hP : ∀ s : ℂ, σP < s.re →
      Z s * E.eval (a₁ * (N : ℂ) ^ (-(s + 1 / 2))) * E.eval (a₂ * (N : ℂ) ^ (-(s + 1 / 2))) *
          m₂.eval ((N : ℂ) ^ (-s)) =
        m₁.eval ((N : ℂ) ^ (-s)) * (N : ℂ) ^ ((k : ℂ) * s))
    (hDM : ∀ s : ℂ, σD < (1 - s).re →
      D s * Ed.eval (a₁⁻¹ * (N : ℂ) ^ (-(1 / 2 - s))) * Ed.eval (a₂⁻¹ * (N : ℂ) ^ (-(1 / 2 - s))) *
          m₂.eval ((N : ℂ) ^ (-s)) =
        ε ^ 2 * (m₁.eval ((N : ℂ) ^ (-s)) * (N : ℂ) ^ ((k : ℂ) * s))) :
    ∀ s : ℂ,
      pd.eval ((N : ℂ) ^ (-(1 - s))) * q.eval ((N : ℂ) ^ (-s)) *
          Ed.eval (a₁⁻¹ * (N : ℂ) ^ (-(1 / 2 - s))) *
          Ed.eval (a₂⁻¹ * (N : ℂ) ^ (-(1 / 2 - s))) =
        p.eval ((N : ℂ) ^ (-s)) * qd.eval ((N : ℂ) ^ (-(1 - s))) *
          E.eval (a₁ * (N : ℂ) ^ (-(s + 1 / 2))) *
          E.eval (a₂ * (N : ℂ) ^ (-(s + 1 / 2))) *
          ε ^ 2 := by p2m_exact_reverting @_root_.P2MW.S_LanglandsTunnell_RankinSelberg_rsLocal_fe32_of_mul_eq_middle_of_eq_rational.solution

end
