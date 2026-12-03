import Definitions.Def_AlgebraicGeometry_FormalGroupAlongSection
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.Order.Quantale
import Mathlib.CategoryTheory.Action.Continuous
import Mathlib.Computability.Primrec.Basic
import Mathlib.Data.Pi.Interval
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.Topology.Algebra.Nonarchimedean.TotallyDisconnected
import Mathlib.Topology.Category.Compactum
import Mathlib.Topology.Connected.Separation
import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Topology.MetricSpace.Ultra.TotallySeparated
import Mathlib.Topology.Order.Priestley
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.Separation.Lemmas
import Lean.Compiler.LCNF.Main
import Lean.Elab.BinderPredicates
import Lean.Elab.BuiltinDo.For
import Lean.Elab.BuiltinDo.If
import Lean.Elab.BuiltinDo.Jump
import Lean.Elab.BuiltinDo.Let
import Lean.Elab.BuiltinDo.Match
import Lean.Elab.BuiltinDo.MatchExpr
import Lean.Elab.BuiltinDo.Misc
import Lean.Elab.BuiltinDo.Repeat
import Lean.Elab.BuiltinDo.TryCatch
import Lean.Elab.BuiltinEvalCommand
import Lean.Elab.CheckTactic
import Lean.Elab.Command.WithWeakNamespace
import Lean.Elab.ConfigEval.Builtins
import Lean.Elab.DocString
import Lean.Elab.ErrorExplanation
import Lean.Elab.Extra
import Lean.Elab.GenInjective
import Lean.Elab.GuardMsgs
import Lean.Elab.Idbg
import Lean.Elab.Inductive
import Lean.Elab.InfoTrees
import Lean.Elab.InheritDoc
import Lean.Elab.LetRec
import Lean.Elab.Macro
import Lean.Elab.MacroRules
import Lean.Elab.MatchExpr
import Lean.Elab.Mixfix
import Lean.Elab.Print
import Lean.Elab.Quotation
import Lean.Elab.RecommendedSpelling
import Lean.Elab.StructInst
import Lean.Elab.Structure
import Lean.Elab.Tactic.AsAuxLemma
import Lean.Elab.Tactic.BVDecide.BVTrace
import Lean.Elab.Tactic.BVDecide.Normalize
import Lean.Elab.Tactic.Cbv
import Lean.Elab.Tactic.CbvSimproc
import Lean.Elab.Tactic.Congr
import Lean.Elab.Tactic.Conv.Cbv
import Lean.Elab.Tactic.Conv.Change
import Lean.Elab.Tactic.Conv.Congr
import Lean.Elab.Tactic.Conv.Delta
import Lean.Elab.Tactic.Conv.Lets
import Lean.Elab.Tactic.Conv.Rewrite
import Lean.Elab.Tactic.Conv.Unfold
import Lean.Elab.Tactic.Decide
import Lean.Elab.Tactic.DiscrTreeKey
import Lean.Elab.Tactic.Do.Internal.VCGen.Frontend
import Lean.Elab.Tactic.Do.ProofMode.Cases
import Lean.Elab.Tactic.Do.ProofMode.Clear
import Lean.Elab.Tactic.Do.ProofMode.Constructor
import Lean.Elab.Tactic.Do.ProofMode.Delab
import Lean.Elab.Tactic.Do.ProofMode.Exfalso
import Lean.Elab.Tactic.Do.ProofMode.Have
import Lean.Elab.Tactic.Do.ProofMode.LeftRight
import Lean.Elab.Tactic.Do.ProofMode.Refine
import Lean.Elab.Tactic.Do.ProofMode.RenameI
import Lean.Elab.Tactic.Do.ProofMode.Revert
import Lean.Elab.Tactic.Do.ProofMode.Specialize
import Lean.Elab.Tactic.Do.Spec
import Lean.Elab.Tactic.Do.Syntax
import Lean.Elab.Tactic.ExposeNames
import Lean.Elab.Tactic.Generalize
import Lean.Elab.Tactic.Grind.BuiltinTactic
import Lean.Elab.Tactic.Grind.Cbv
import Lean.Elab.Tactic.Grind.DSimp
import Lean.Elab.Tactic.Grind.DSimprocDSLBuiltin
import Lean.Elab.Tactic.Grind.Have
import Lean.Elab.Tactic.Grind.Lint
import Lean.Elab.Tactic.Grind.RegisterSymDSimp
import Lean.Elab.Tactic.Grind.RegisterSymSimp
import Lean.Elab.Tactic.Grind.Rewrite
import Lean.Elab.Tactic.Grind.ShowState
import Lean.Elab.Tactic.Grind.SimprocDSLBuiltin
import Lean.Elab.Tactic.Grind.Sym
import Lean.Elab.Tactic.Grind.Trace
import Lean.Elab.Tactic.Guard
import Lean.Elab.Tactic.Impossible
import Lean.Elab.Tactic.Injection
import Lean.Elab.Tactic.Match
import Lean.Elab.Tactic.NormCast
import Lean.Elab.Tactic.Repeat
import Lean.Elab.Tactic.Rewrites
import Lean.Elab.Tactic.Rfl
import Lean.Elab.Tactic.Show
import Lean.Elab.Tactic.ShowTerm
import Lean.Elab.Tactic.SimpArith
import Lean.Elab.Tactic.Simpa
import Lean.Elab.Tactic.Simproc
import Lean.Elab.Tactic.Symm
import Lean.Elab.Time
import Lean.Compiler.LCNF.CompilerM
import Lean.Elab.BuiltinDo.Basic
import Lean.Elab.BuiltinDo.Forward
import Lean.Elab.Notation
import Lean.Elab.StructInstHint
import Lean.Elab.Tactic.BVDecide.BVCheck
import Lean.Elab.Tactic.Change
import Lean.Elab.Tactic.Delta
import Lean.Elab.Tactic.Do.Internal.VCGen.Driver
import Lean.Elab.Tactic.Do.Internal.VCGen.FrameProcAttr
import Lean.Elab.Tactic.Do.ProofMode.Assumption
import Lean.Elab.Tactic.Do.ProofMode.Frame
import Lean.Elab.Tactic.Do.ProofMode.Intro
import Lean.Elab.Tactic.Do.ProofMode.Pure
import Lean.Elab.Tactic.Do.VCGen
import Lean.Elab.Tactic.Do.VCGen.SuggestInvariant
import Lean.Elab.Tactic.Grind.Filter
import Lean.Elab.Tactic.Lets
import Lean.Elab.Tactic.Unfold
import Lean.Linter.MissingDocs
import Lean.Meta.CheckTactic
import Lean.Meta.Tactic
import Lean.Meta.Tactic.Cbv.CbvSimproc
namespace P2MW.S_MvFormalGroup_nilEval_subst_of_mem

set_option autoImplicit false

open MvPowerSeries

namespace N2Aux

theorem prod_pow_eq_zero {σ : Type} {B' : Type} [CommRing B'] (J : Ideal B') (n : ℕ) (hJ : J ^ (n + 1) = ⊥)
    (s : σ → B') (hs : ∀ i, s i ∈ J) (d : σ →₀ ℕ) (hd : n + 1 ≤ d.degree) :
    (d.prod fun i e => s i ^ e) = 0 := by
  classical
  have hmem : (d.prod fun i e => s i ^ e) ∈ J ^ d.degree := by
    rw [Finsupp.degree_apply, ← Finset.prod_pow_eq_pow_sum]
    exact Ideal.prod_mem_prod fun i _ => Ideal.pow_mem_pow (hs i) _
  have h2 := Ideal.pow_le_pow_right hd hmem
  rwa [hJ, Submodule.mem_bot] at h2

theorem hasEval {σ : Type} [Fintype σ] {B' : Type} [CommRing B'] [TopologicalSpace B'] (J : Ideal B') (n : ℕ) (hJ : J ^ (n + 1) = ⊥)
    (s : σ → B') (hs : ∀ i, s i ∈ J) : MvPowerSeries.HasEval s := by
  refine ⟨fun i => IsNilpotent.isTopologicallyNilpotent ⟨n + 1, ?_⟩, ?_⟩
  · have := Ideal.pow_mem_pow (hs i) (n + 1)
    rwa [hJ, Submodule.mem_bot] at this
  · rw [Filter.cofinite_eq_bot]; exact Filter.tendsto_bot

theorem nilEval_eq_eval₂ {σ : Type} [Fintype σ] [DecidableEq σ] {B B' : Type} [CommRing B] [CommRing B'] [Algebra B B']
    [UniformSpace B] [DiscreteUniformity B] [UniformSpace B'] [DiscreteUniformity B']
    (J : Ideal B') (n : ℕ) (hJ : J ^ (n + 1) = ⊥) (s : σ → B') (hs : ∀ i, s i ∈ J) (χ : MvPowerSeries σ B) :
    MvFormalGroup.nilEval n χ s = MvPowerSeries.eval₂ (algebraMap B B') s χ := by
  classical
  have ha := hasEval J n hJ s hs
  set N : σ →₀ ℕ := Finsupp.equivFunOnFinite.symm fun _ => n with hN
  have hNi : ∀ i, N i = n := fun i => by rw [hN]; simp

  have hout : ∀ d : σ →₀ ℕ, ¬ d ≤ N → (d.prod fun i e => s i ^ e) = 0 := by
    intro d hd
    apply prod_pow_eq_zero J n hJ s hs d
    obtain ⟨i, hi⟩ : ∃ i, n + 1 ≤ d i := by
      by_contra h
      push Not at h
      exact hd fun i => by rw [hNi]; exact Nat.lt_succ_iff.mp (h i)
    calc n + 1 ≤ d i := hi
      _ ≤ d.degree := by
        rw [Finsupp.degree_eq_sum]
        exact Finset.single_le_sum (fun j _ => Nat.zero_le (d j)) (Finset.mem_univ i)

  rw [MvPowerSeries.eval₂_eq_tsum continuous_of_discreteTopology ha χ,
    tsum_eq_sum (s := Finset.Iic N) (fun d hd => by
      rw [Finset.mem_Iic] at hd
      rw [hout d hd, mul_zero])]

  unfold MvFormalGroup.nilEval
  rw [MvPolynomial.aeval_def, MvPolynomial.eval₂_eq]
  rw [← hN]
  have hsupp : (MvPowerSeries.trunc' B N χ).support ⊆ Finset.Iic N := by
    intro d hd
    rw [Finset.mem_Iic]
    by_contra h
    rw [MvPolynomial.mem_support_iff, MvPowerSeries.coeff_trunc', if_neg h] at hd
    exact hd rfl
  rw [Finset.sum_subset hsupp (fun d _ hd => by
    rw [MvPolynomial.notMem_support_iff.mp hd, map_zero, zero_mul])]
  refine Finset.sum_congr rfl fun d hd => ?_
  rw [Finset.mem_Iic] at hd
  rw [MvPowerSeries.coeff_trunc', if_pos hd]
  rfl

end N2Aux

theorem solution
    {σ τ : Type} [Fintype σ] [DecidableEq σ] [Fintype τ] [DecidableEq τ]
    {B B' : Type} [CommRing B] [CommRing B'] [Algebra B B']
    (J : Ideal B') (n : ℕ) (hJ : J ^ (n + 1) = ⊥) (s : τ → B') (hs : ∀ i, s i ∈ J)
    (φ : σ → MvPowerSeries τ B) (hφ : ∀ j, MvPowerSeries.constantCoeff (φ j) = 0) (ψ : MvPowerSeries σ B) :
    (∀ j, MvFormalGroup.nilEval n (φ j) s ∈ J) ∧
    MvFormalGroup.nilEval n (MvPowerSeries.subst φ ψ) s =
      MvFormalGroup.nilEval n ψ (fun j => MvFormalGroup.nilEval n (φ j) s) := by
  classical
  letI : UniformSpace B' := ⊥
  letI : UniformSpace B := ⊥
  have hsub : MvPowerSeries.HasSubst φ := MvPowerSeries.hasSubst_of_constantCoeff_zero hφ
  have ha := N2Aux.hasEval J n hJ s hs

  have hin : ∀ j, MvFormalGroup.nilEval n (φ j) s ∈ J := by
    intro j
    unfold MvFormalGroup.nilEval
    rw [MvPolynomial.aeval_def, MvPolynomial.eval₂_eq]
    refine Ideal.sum_mem _ fun d hd => ?_
    by_cases hd0 : d = 0
    · subst hd0
      exfalso
      rw [MvPolynomial.mem_support_iff, MvPowerSeries.coeff_trunc'] at hd
      simp only [zero_le, if_true] at hd
      exact hd (by simpa [MvPowerSeries.coeff_zero_eq_constantCoeff_apply] using hφ j)
    · obtain ⟨i, hi⟩ : ∃ i, d i ≠ 0 := by
        by_contra h; push Not at h; exact hd0 (Finsupp.ext h)
      apply Ideal.mul_mem_left
      have hi' : i ∈ d.support := Finsupp.mem_support_iff.mpr hi
      rw [← Finset.mul_prod_erase _ _ hi']
      exact Ideal.mul_mem_right _ _ (Ideal.pow_mem_of_mem J (hs i) (d i) (Nat.pos_of_ne_zero hi))
  refine ⟨hin, ?_⟩
  rw [N2Aux.nilEval_eq_eval₂ J n hJ s hs, N2Aux.nilEval_eq_eval₂ J n hJ _ hin,
    MvPowerSeries.eval₂_subst hsub ha ψ]
  congr 1
  funext j
  exact (N2Aux.nilEval_eq_eval₂ J n hJ s hs (φ j)).symm
