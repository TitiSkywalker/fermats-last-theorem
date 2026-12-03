import Definitions.Def_AutomorphicForm_LocalOrbitalBase
import Definitions.Def_DedekindDomain_Completion_BaseChange
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.NumberTheory.NumberField.CMField
import Definitions.Def_AutomorphicForm_FactorizableTestFn
import Definitions.Def_DedekindDomain_AdicValuation_InlineSpecific
import Definitions.Def_Mathlib_Algebra_Algebra_Hom
import Definitions.Def_Mathlib_IsModuleTopology
import Definitions.Def_Mathlib_RightActionInstances
import Definitions.Def_Mathlib_RingTheory_Localization_BaseChange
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
namespace P2MW.S_AutomorphicForm_isLocalTestFn_indicator_scalar_mul_localIntegralSet_and_indicator_principalCongruence

set_option autoImplicit false

open MeasureTheory NumberField
open IsDedekindDomain
open scoped TensorProduct
open scoped TensorProduct.RightActions

namespace Ws31
namespace ITF

theorem isLocalTestFn_indicator_comp_mul_left (K : Type) [Field K] [NumberField K] (v : HeightOneSpectrum (𝓞 K))
    (z : GL (Fin 2) (v.adicCompletion K)) {S : Set (GL (Fin 2) (v.adicCompletion K))}
    (ho : IsOpen S) (hc : IsCompact S) :
    AutomorphicForm.IsLocalTestFn K v (fun g => S.indicator (fun _ => (1 : ℂ)) (z * g)) := by
  have e : (fun g => S.indicator (fun _ => (1 : ℂ)) (z * g))
      = (S.indicator fun _ => (1 : ℂ)) ∘ (Homeomorph.mulLeft z) := rfl
  rw [e]
  exact ⟨(AutomorphicForm.isLocallyConstant_indicator_one ho hc.isClosed).comp_continuous
      (Homeomorph.mulLeft z).continuous,
    (HasCompactSupport.intro hc (fun _ hg => by simp [hg])).comp_homeomorph (Homeomorph.mulLeft z)⟩

theorem isOpen_isCompact_principalCongruence (K : Type) [Field K] [NumberField K] (v : HeightOneSpectrum (𝓞 K)) :
    IsOpen {k : GL (Fin 2) (v.adicCompletion K) | k ∈ AutomorphicForm.localIntegralSet K v ∧
        ∀ i j, Valued.v (((k : Matrix (Fin 2) (Fin 2) (v.adicCompletion K)) - 1) i j) < 1} ∧
    IsCompact {k : GL (Fin 2) (v.adicCompletion K) | k ∈ AutomorphicForm.localIntegralSet K v ∧
        ∀ i j, Valued.v (((k : Matrix (Fin 2) (Fin 2) (v.adicCompletion K)) - 1) i j) < 1} := by
  have hcont : ∀ i j : Fin 2, Continuous fun k : GL (Fin 2) (v.adicCompletion K) =>
      ((k : Matrix (Fin 2) (Fin 2) (v.adicCompletion K)) - 1) i j := fun i j =>
    (Units.continuous_val.sub continuous_const).matrix_elem i j
  have hclopen : ∀ i j : Fin 2, IsClopen {k : GL (Fin 2) (v.adicCompletion K) |
      Valued.v (((k : Matrix (Fin 2) (Fin 2) (v.adicCompletion K)) - 1) i j) < 1} := fun i j => by
    have h0 := (Valued.isClopen_ball (R := v.adicCompletion K) 1).preimage (hcont i j)
    convert h0 using 1
    ext k
    simp only [Set.mem_setOf_eq, Set.mem_preimage]
    exact (Valuation.restrict_lt_one_iff (v := Valued.v)).symm
  have hset : {k : GL (Fin 2) (v.adicCompletion K) | k ∈ AutomorphicForm.localIntegralSet K v ∧
        ∀ i j, Valued.v (((k : Matrix (Fin 2) (Fin 2) (v.adicCompletion K)) - 1) i j) < 1}
      = AutomorphicForm.localIntegralSet K v ∩ ⋂ i : Fin 2, ⋂ j : Fin 2,
          {k : GL (Fin 2) (v.adicCompletion K) |
            Valued.v (((k : Matrix (Fin 2) (Fin 2) (v.adicCompletion K)) - 1) i j) < 1} := by
    ext k
    simp only [Set.mem_setOf_eq, Set.mem_inter_iff, Set.mem_iInter]
  have ho2 : IsOpen (⋂ i : Fin 2, ⋂ j : Fin 2, {k : GL (Fin 2) (v.adicCompletion K) |
      Valued.v (((k : Matrix (Fin 2) (Fin 2) (v.adicCompletion K)) - 1) i j) < 1}) :=
    isOpen_iInter_of_finite fun i => isOpen_iInter_of_finite fun j => (hclopen i j).isOpen
  have hc2 : IsClosed (⋂ i : Fin 2, ⋂ j : Fin 2, {k : GL (Fin 2) (v.adicCompletion K) |
      Valued.v (((k : Matrix (Fin 2) (Fin 2) (v.adicCompletion K)) - 1) i j) < 1}) :=
    isClosed_iInter fun i => isClosed_iInter fun j => (hclopen i j).isClosed
  rw [hset]
  exact ⟨(AutomorphicForm.isOpen_localIntegralSet K v).inter ho2,
    (AutomorphicForm.isCompact_localIntegralSet K v).inter_right hc2⟩

end Ws31.ITF

theorem solution
    (K : Type) [Field K] [NumberField K] (v : HeightOneSpectrum (𝓞 K))
    (c : (v.adicCompletion K)ˣ) :
    AutomorphicForm.IsLocalTestFn K v (fun g =>
      (AutomorphicForm.localIntegralSet K v).indicator (fun _ => (1 : ℂ))
        ((Matrix.GeneralLinearGroup.scalar (Fin 2) c)⁻¹ * g)) ∧
    AutomorphicForm.IsLocalTestFn K v (fun g =>
      {k : GL (Fin 2) (v.adicCompletion K) | k ∈ AutomorphicForm.localIntegralSet K v ∧
          ∀ i j, Valued.v (((k : Matrix (Fin 2) (Fin 2) (v.adicCompletion K)) - 1) i j) < 1}.indicator (fun _ => (1 : ℂ))
        ((Matrix.GeneralLinearGroup.scalar (Fin 2) c)⁻¹ * g)) := by
  refine ⟨Ws31.ITF.isLocalTestFn_indicator_comp_mul_left K v _
      (AutomorphicForm.isOpen_localIntegralSet K v) (AutomorphicForm.isCompact_localIntegralSet K v), ?_⟩
  obtain ⟨ho, hc⟩ := Ws31.ITF.isOpen_isCompact_principalCongruence K v
  exact Ws31.ITF.isLocalTestFn_indicator_comp_mul_left K v _ ho hc
