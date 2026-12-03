import Definitions.Def_AutomorphicForm_AdelicMaximalCompact
import Definitions.Def_AutomorphicForm_SmoothAutomorphicFnAt
import Definitions.Def_NumberField_PrincipalLevel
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
namespace P2MW.S_AutomorphicForm_exists_finset_adelicMaximalCompact_finiteAdelic_coset_principalLevel

set_option autoImplicit false

open NumberField NumberField.AdelicLevel AutomorphicForm

theorem solution
    (K : Type) [Field K] [NumberField K] (N : Ideal (𝓞 K)) (hN : N ≠ ⊥) :
    ∃ (n : ℕ) (r : Fin n → AdelicGL2 (𝓞 K) K),
      (∀ i, r i ∈ adelicMaximalCompact K ∧ r i ∈ finiteAdelicGL2Subgroup K) ∧
      ∀ k ∈ adelicMaximalCompact K, k ∈ finiteAdelicGL2Subgroup K →
        ∃ i, (r i)⁻¹ * k ∈ principalLevel (𝓞 K) K N ⊓ finiteAdelicGL2Subgroup K := by
  classical
  set S : Set (AdelicGL2 (𝓞 K) K) :=
    (adelicMaximalCompact K : Set (AdelicGL2 (𝓞 K) K)) ∩ (finiteAdelicGL2Subgroup K : Set (AdelicGL2 (𝓞 K) K))
    with hS
  have hSc : IsCompact S := (isCompact_adelicMaximalCompact K).inter_right (isClosed_finiteAdelicGL2Subgroup K)
  set P : Set (AdelicGL2 (𝓞 K) K) := (principalLevel (𝓞 K) K N : Set (AdelicGL2 (𝓞 K) K)) with hP

  have hPo : IsOpen P := by
    have h1 : IsOpen (levelOne (𝓞 K) K N : Set (GL (Fin 2) (AdeleRing (𝓞 K) K))) := isOpen_levelOne (𝓞 K) K hN
    have h2 : IsOpen (((levelOne (𝓞 K) K N).map (MulAut.conj (weyl (𝓞 K) K)).toMonoidHom :
        Subgroup (GL (Fin 2) (AdeleRing (𝓞 K) K))) : Set (GL (Fin 2) (AdeleRing (𝓞 K) K))) := by
      rw [Subgroup.coe_map]
      let e : GL (Fin 2) (AdeleRing (𝓞 K) K) ≃ₜ GL (Fin 2) (AdeleRing (𝓞 K) K) :=
        (Homeomorph.mulLeft (weyl (𝓞 K) K)).trans (Homeomorph.mulRight (weyl (𝓞 K) K)⁻¹)
      have he : ((MulAut.conj (weyl (𝓞 K) K)).toMonoidHom : GL (Fin 2) (AdeleRing (𝓞 K) K) → GL (Fin 2) (AdeleRing (𝓞 K) K)) = e := by
        funext x; rfl
      rw [he]
      exact e.isOpenMap _ h1
    exact h1.inter h2

  have hcover : S ⊆ ⋃ x : ↥S, (fun y => (x : AdelicGL2 (𝓞 K) K)⁻¹ * y) ⁻¹' P := by
    intro x hx
    refine Set.mem_iUnion.mpr ⟨⟨x, hx⟩, ?_⟩
    show (x⁻¹ * x) ∈ P
    rw [inv_mul_cancel]; exact (principalLevel (𝓞 K) K N).one_mem
  obtain ⟨t, ht⟩ := hSc.elim_finite_subcover (fun x : ↥S => (fun y => (x : AdelicGL2 (𝓞 K) K)⁻¹ * y) ⁻¹' P)
    (fun x => hPo.preimage (continuous_mul_left _)) hcover
  refine ⟨t.card, fun i => ((t.equivFin.symm i : ↥S) : AdelicGL2 (𝓞 K) K), fun i => (t.equivFin.symm i).1.2, ?_⟩
  intro k hk hkf
  have hkS : k ∈ S := ⟨hk, hkf⟩
  obtain ⟨x, hxt, hkx⟩ : ∃ x ∈ t, k ∈ (fun y => (x : AdelicGL2 (𝓞 K) K)⁻¹ * y) ⁻¹' P := by
    simpa only [Set.mem_iUnion, exists_prop] using ht hkS
  refine ⟨t.equivFin ⟨x, hxt⟩, ?_⟩
  simp only [Equiv.symm_apply_apply]
  refine ⟨hkx, ?_⟩
  exact (finiteAdelicGL2Subgroup K).mul_mem ((finiteAdelicGL2Subgroup K).inv_mem x.2.2) hkf
