import Mathlib.Tactic.Polynomial.Basic
import Mathlib
import Definitions.Def_GaloisRep_AdZeroMatrixGlue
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
import Definitions.Def_GaloisRep_AdZero
namespace P2MW.S_ResidualGaloisRep_finrank_ker_adZeroRep_sub_one_eq

universe u

theorem solution {k : Type} [Field k] (ρbar : ResidualGaloisRep k) (b : Module.Basis (Fin 2) k ρbar.V)
    (σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) :
    Module.finrank k (LinearMap.ker (ρbar.adZeroRep σ - 1))
      = Module.finrank k ((LinearMap.ker (TaylorWiles.adAction (LinearMap.toMatrix b b (ρbar.ρ σ)))).comap (TaylorWiles.traceZero k).subtype) := by
  set e := ρbar.adZeroEquivTraceZero b with he
  set T := (LinearMap.toMatrix b b : Module.End k ρbar.V ≃ₗ[k] Matrix (Fin 2) (Fin 2) k) with hT
  have h1 : ρbar.ρ σ⁻¹ * ρbar.ρ σ = 1 := by rw [← map_mul, inv_mul_cancel, map_one]
  have h2 : ρbar.ρ σ * ρbar.ρ σ⁻¹ = 1 := by rw [← map_mul, mul_inv_cancel, map_one]

  have key : ∀ f : LinearMap.ker (LinearMap.trace k ρbar.V),
      f ∈ LinearMap.ker (ρbar.adZeroRep σ - 1) ↔
        (e f) ∈ (LinearMap.ker (TaylorWiles.adAction (T (ρbar.ρ σ)))).comap (TaylorWiles.traceZero k).subtype := by
    intro f
    rw [LinearMap.mem_ker, LinearMap.sub_apply, Module.End.one_apply, sub_eq_zero, Subtype.ext_iff,
      ResidualGaloisRep.adZeroRep_apply_coe]
    rw [Submodule.mem_comap, Submodule.subtype_apply, LinearMap.mem_ker, TaylorWiles.adAction_apply, sub_eq_zero,
      ResidualGaloisRep.adZeroEquivTraceZero_apply_coe]
    change _ ↔ T (ρbar.ρ σ) * T (f : Module.End k ρbar.V) = T (f : Module.End k ρbar.V) * T (ρbar.ρ σ)
    rw [← LinearMap.toMatrix_mul, ← LinearMap.toMatrix_mul]
    change _ ↔ T (ρbar.ρ σ * (f : Module.End k ρbar.V)) = T ((f : Module.End k ρbar.V) * ρbar.ρ σ)
    rw [T.injective.eq_iff]
    constructor
    · intro h
      calc ρbar.ρ σ * (f : Module.End k ρbar.V)
          = ρbar.ρ σ * (f : Module.End k ρbar.V) * (ρbar.ρ σ⁻¹ * ρbar.ρ σ) := by rw [h1, mul_one]
        _ = (ρbar.ρ σ * (f : Module.End k ρbar.V) * ρbar.ρ σ⁻¹) * ρbar.ρ σ := by simp only [mul_assoc]
        _ = (f : Module.End k ρbar.V) * ρbar.ρ σ := by rw [h]
    · intro h
      calc ρbar.ρ σ * (f : Module.End k ρbar.V) * ρbar.ρ σ⁻¹
          = (f : Module.End k ρbar.V) * (ρbar.ρ σ * ρbar.ρ σ⁻¹) := by rw [h, mul_assoc]
        _ = (f : Module.End k ρbar.V) := by rw [h2, mul_one]
  have hmap : (LinearMap.ker (ρbar.adZeroRep σ - 1)).map (e : LinearMap.ker (LinearMap.trace k ρbar.V) →ₗ[k] TaylorWiles.traceZero k)
      = (LinearMap.ker (TaylorWiles.adAction (T (ρbar.ρ σ)))).comap (TaylorWiles.traceZero k).subtype := by
    ext X
    constructor
    · rintro ⟨f, hf, rfl⟩
      exact (key f).1 hf
    · intro hX
      refine ⟨e.symm X, (key _).2 ?_, by simp⟩
      simpa using hX
  exact (e.ofSubmodules _ _ hmap).finrank_eq
