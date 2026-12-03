import Mathlib.Algebra.Ring.CentroidHom
import Mathlib
import Definitions.Def_AlgebraicCurve_SemistableChartsComap
import Definitions.Def_AlgebraicCurve_AffinoidCentre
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
namespace P2MW.S_AlgebraicCurve_ComponentChart_exists_tubeBounded_residue_eq_of_mem_adjoin

set_option autoImplicit false

open AlgebraicCurve IsLocalRing

theorem solution {L : Type*} [Field L] {A : ValuationSubring L} {F : Type*} [Field F] [Algebra L F]
    {Fbar : Type*} [Field Fbar] [Algebra (ResidueField A) Fbar]
    (C : ComponentChart A F Fbar) (hrat : ∀ P ∈ C.dom, P.IsRational)
    {ι : Type*} (g : ι → F) (hg : ∀ i, g i ∈ C.integers) (hbd : ∀ i, C.tubeBounded (g i))
    (y : Fbar) (hy : y ∈ Algebra.adjoin (ResidueField A) (Set.range fun i => C.residue ⟨g i, hg i⟩)) :
    ∃ (f : F) (hf : f ∈ C.integers), C.tubeBounded f ∧ C.residue ⟨f, hf⟩ = y := by
  classical

  have tb_of_regular : ∀ (f : F) (hf : f ∈ C.integers), (∀ P ∈ C.dom, f ∈ P.toValuationSubring) →
      C.tubeBounded f := by
    intro f hf hreg P hP
    refine ⟨hreg P hP, ?_⟩
    obtain ⟨-, h, -⟩ := C.pointwise P hP (hrat P hP) f hf (fun w hw _ => hreg w hw)
    exact h

  let S : Subalgebra (ResidueField A) Fbar :=
    { carrier := {y | ∃ (f : F) (hf : f ∈ C.integers), C.tubeBounded f ∧ C.residue ⟨f, hf⟩ = y}
      mul_mem' := by
        rintro a b ⟨f₁, hf₁, hb₁, rfl⟩ ⟨f₂, hf₂, hb₂, rfl⟩
        refine ⟨f₁ * f₂, mul_mem hf₁ hf₂, ?_, ?_⟩
        · exact tb_of_regular _ (mul_mem hf₁ hf₂) fun P hP => mul_mem (hb₁ P hP).1 (hb₂ P hP).1
        · rw [← map_mul]; rfl
      add_mem' := by
        rintro a b ⟨f₁, hf₁, hb₁, rfl⟩ ⟨f₂, hf₂, hb₂, rfl⟩
        refine ⟨f₁ + f₂, add_mem hf₁ hf₂, ?_, ?_⟩
        · exact tb_of_regular _ (add_mem hf₁ hf₂) fun P hP => add_mem (hb₁ P hP).1 (hb₂ P hP).1
        · rw [← map_add]; rfl
      algebraMap_mem' := by
        intro r
        obtain ⟨a, rfl⟩ := IsLocalRing.residue_surjective r
        refine ⟨algebraMap L F a, (C.algebraMap_mem_iff a).mpr a.2, ?_, ?_⟩
        · exact tb_of_regular _ ((C.algebraMap_mem_iff a).mpr a.2) fun P _ => P.algebraMap_mem' (a : L)
        · exact C.residue_algebraMap a }
  have hle : Algebra.adjoin (ResidueField A) (Set.range fun i => C.residue ⟨g i, hg i⟩) ≤ S := by
    refine Algebra.adjoin_le ?_
    rintro y ⟨i, rfl⟩
    exact ⟨g i, hg i, hbd i, rfl⟩
  obtain ⟨f, hf, hb, he⟩ := hle hy
  exact ⟨f, hf, hb, he⟩
