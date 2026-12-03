import Mathlib
import Definitions.Def_AlgebraicCurve_SemistableChartsComap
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
namespace P2MW.S_AlgebraicCurve_ComponentChart_comap_fibreParam_laws

set_option maxHeartbeats 800000
set_option synthInstance.maxHeartbeats 80000
set_option autoImplicit false

open IsLocalRing AlgebraicCurve

theorem solution
    {L : Type*} [Field L] {A : ValuationSubring L} {F : Type*} [Field F] [Algebra L F]
    {Fbar : Type*} [Field Fbar] [Algebra (IsLocalRing.ResidueField A) Fbar]
    (σ : F ≃ₐ[L] F) (C : ComponentChart A F Fbar) (P : Place L F) (hPrat : P.IsRational) (T : F)
    (hT : ∃ h : T - algebraMap L F ((σ • P).evalAt T) ∈ C.integers,
      C.residue ⟨_, h⟩ ≠ 0 ∧ (C.placeMap (σ • P)).ord (C.residue ⟨_, h⟩) = 1 ∧
      0 < (σ • P).ord (T - algebraMap L F ((σ • P).evalAt T)) ∧
      ∀ Q ∈ C.dom, C.placeMap Q = C.placeMap (σ • P) → Q ≠ σ • P →
        Q.ord (T - algebraMap L F ((σ • P).evalAt T)) = 0) :
    ∃ h : σ.symm T - algebraMap L F (P.evalAt (σ.symm T)) ∈ (C.comap σ).integers,
      (C.comap σ).residue ⟨_, h⟩ ≠ 0 ∧ ((C.comap σ).placeMap P).ord ((C.comap σ).residue ⟨_, h⟩) = 1 ∧
      0 < P.ord (σ.symm T - algebraMap L F (P.evalAt (σ.symm T))) ∧
      ∀ Q ∈ (C.comap σ).dom, (C.comap σ).placeMap Q = (C.comap σ).placeMap P → Q ≠ P →
        Q.ord (σ.symm T - algebraMap L F (P.evalAt (σ.symm T))) = 0 := by
  obtain ⟨h, hres, hord, hpos, huniq⟩ := hT
  have ev : P.evalAt (σ.symm T) = (σ • P).evalAt T := Place.Transport.evalAt_symm σ P hPrat T
  have hσt : σ (σ.symm T - algebraMap L F (P.evalAt (σ.symm T)))
      = T - algebraMap L F ((σ • P).evalAt T) := by
    rw [map_sub, AlgEquiv.apply_symm_apply, AlgEquiv.commutes, ev]
  have h' : σ.symm T - algebraMap L F (P.evalAt (σ.symm T)) ∈ (C.comap σ).integers := by
    rw [ComponentChart.mem_comap_integers, hσt]; exact h
  have hres' : (C.comap σ).residue ⟨_, h'⟩ = C.residue ⟨_, h⟩ := by
    rw [ComponentChart.comap_residue_apply]
    congr 1
    exact Subtype.ext hσt
  refine ⟨h', by rw [hres']; exact hres, by rw [hres', ComponentChart.comap_placeMap]; exact hord, ?_, ?_⟩
  · rw [← Place.ord_smul σ P, hσt]; exact hpos
  · intro Q hQ hQP hne
    have hne' : σ • Q ≠ σ • P := fun e => hne (smul_left_cancel σ e)
    rw [ComponentChart.comap_placeMap, ComponentChart.comap_placeMap] at hQP
    rw [← Place.ord_smul σ Q, hσt]
    exact huniq (σ • Q) hQ hQP hne'
