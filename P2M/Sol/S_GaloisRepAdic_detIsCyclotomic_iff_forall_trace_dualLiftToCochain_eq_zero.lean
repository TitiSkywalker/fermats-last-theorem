import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.LinearAlgebra.Matrix.DualNumber
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Cyclotomic.CyclotomicCharacter
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.DualNumber
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib
import Definitions.Def_GaloisRep_LocalConditions
import Definitions.Def_GroupCohomology_TangentSpace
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
namespace P2MW.S_GaloisRepAdic_detIsCyclotomic_iff_forall_trace_dualLiftToCochain_eq_zero

set_option autoImplicit false

open IsLocalRing groupCohomology TrivSqZeroExt
open scoped DualNumber

theorem solution
    (k : Type) [Field k] (ρbar : ResidualGaloisRep k)
    (p : ℕ) (hp : (p : k) = 0) (hp0 : 0 < p)
    (hdet : ∀ (σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) (a : ℕ),
      (∀ μ : AlgebraicClosure ℚ, μ ^ p = 1 → σ μ = μ ^ a) →
      LinearMap.det (ρbar.ρ σ) = (a : k))
    (ρ : GaloisRepAdic (DualNumber k))
    (ρd : (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) →* (DualNumber (Module.End k ρbar.V))ˣ)
    (hρd : IsDualLift ρbar.ρ.toHomUnits ρd)
    (b : Module.Basis (Fin 2) (DualNumber k) ρ.V) (bbar : Module.Basis (Fin 2) k ρbar.V)
    (hdict : ∀ σ, LinearMap.toMatrix b b (ρ.ρ σ) =
      Matrix.dualNumberEquiv.symm
        ⟨LinearMap.toMatrix bbar bbar ((ρd σ : DualNumber (Module.End k ρbar.V)).fst),
          LinearMap.toMatrix bbar bbar ((ρd σ : DualNumber (Module.End k ρbar.V)).snd)⟩) :
    ρ.DetIsCyclotomic p ↔
      ∀ σ, LinearMap.trace k ρbar.V (dualLiftToCochain ρbar.ρ.toHomUnits ρd σ) = 0 := by
  classical

  have hdetf : ∀ σ, LinearMap.det (ρ.ρ σ) =
      inl (LinearMap.det (ρbar.ρ σ)) + inr (LinearMap.det (ρbar.ρ σ) *
        LinearMap.trace k ρbar.V (dualLiftToCochain ρbar.ρ.toHomUnits ρd σ)) := by
    intro σ
    have hfst : (ρd σ : DualNumber (Module.End k ρbar.V)).fst = ρbar.ρ σ := hρd σ
    have hsnd : (ρd σ : DualNumber (Module.End k ρbar.V)).snd =
        dualLiftToCochain ρbar.ρ.toHomUnits ρd σ * ρbar.ρ σ :=
      (Units.inv_mul_cancel_right _ (ρbar.ρ.toHomUnits σ)).symm
    rw [← LinearMap.det_toMatrix b, hdict σ, hfst, hsnd, LinearMap.toMatrix_mul,
      ← LinearMap.det_toMatrix bbar (ρbar.ρ σ), LinearMap.trace_eq_matrix_trace k bbar]
    generalize LinearMap.toMatrix bbar bbar (ρbar.ρ σ) = X
    generalize LinearMap.toMatrix bbar bbar (dualLiftToCochain ρbar.ρ.toHomUnits ρd σ) = C
    rw [Matrix.det_fin_two, Matrix.det_fin_two, Matrix.trace_fin_two]
    simp only [Matrix.dualNumberEquiv_symm_apply, Matrix.of_apply]
    ext
    · simp
    · simp only [snd_sub, snd_add, DualNumber.snd_mul, fst_mk, snd_mk, snd_inl, snd_inr, zero_add,
        Matrix.mul_apply, Fin.sum_univ_two]
      ring

  have hpA : ((p : ℕ) : DualNumber k) = 0 := by
    rw [← inl_natCast, hp, inl_zero]
  have hspan : ∀ n : ℕ, 0 < n → Ideal.span {((p ^ n : ℕ) : DualNumber k)} = ⊥ := by
    intro n hn
    rw [Ideal.span_singleton_eq_bot, Nat.cast_pow, hpA, zero_pow hn.ne']

  have hexp : ∀ σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ,
      ∃ a : ℕ, ∀ μ : AlgebraicClosure ℚ, μ ^ p = 1 → σ μ = μ ^ a := by
    haveI : NeZero p := ⟨hp0.ne'⟩
    intro σ
    refine ⟨(modularCyclotomicCharacter.toFun p σ.toRingEquiv).val, fun μ hμ => ?_⟩
    have h := modularCyclotomicCharacter.toFun_spec' σ.toRingEquiv (rootsOfUnity.mkOfPowEq μ hμ).2
    simpa using h

  have hunit : ∀ σ, IsUnit (LinearMap.det (ρbar.ρ σ)) := fun σ =>
    (ρbar.ρ.toHomUnits σ).isUnit.map LinearMap.det
  constructor
  · rintro ⟨-, H⟩ σ
    obtain ⟨a, ha⟩ := hexp σ
    have h1 := H 1 σ a (fun μ hμ => ha μ (by rwa [pow_one] at hμ))
    rw [hspan 1 one_pos, Ideal.mem_bot, sub_eq_zero, hdetf σ] at h1
    have h2 := congrArg TrivSqZeroExt.snd h1
    simp only [snd_add, snd_inl, snd_inr, zero_add, snd_natCast] at h2
    exact (mul_eq_zero.mp h2).resolve_left (hunit σ).ne_zero
  · intro htr
    refine ⟨by rw [hpA]; exact Ideal.zero_mem _, fun n σ a ha => ?_⟩
    cases n with
    | zero => simp
    | succ n =>
      have ha1 : ∀ μ : AlgebraicClosure ℚ, μ ^ p = 1 → σ μ = μ ^ a := fun μ hμ =>
        ha μ (by rw [pow_succ', pow_mul, hμ, one_pow])
      rw [hspan (n + 1) n.succ_pos, Ideal.mem_bot, sub_eq_zero, hdetf σ, htr σ, mul_zero, inr_zero,
        add_zero, hdet σ a ha1, inl_natCast]
