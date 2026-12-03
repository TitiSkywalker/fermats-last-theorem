import Definitions.Def_GaloisRep_Residual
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
namespace P2MW.S_ResidualGaloisRep_forall_indexTwo_stable_eq_bot_or_top_baseChangeAlong

set_option autoImplicit false

open scoped TensorProduct

namespace IDX2BCProof

theorem aux
    {k k' : Type} [Field k] [Field k'] [Algebra k k'] (ρ : ResidualGaloisRep k)
    (h : ∀ (K : Type) [Field K] [Algebra k K]
      (G : Subgroup (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)), G.index = 2 →
      ∀ V : Submodule K (ρ.baseChange K).V,
        (∀ σ ∈ G, ∀ x ∈ V, (ρ.baseChange K).ρ σ x ∈ V) → V = ⊥ ∨ V = ⊤)
    (K' : Type) [Field K'] [Algebra k' K'] [Algebra k K'] [IsScalarTower k k' K']
    (G : Subgroup (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)) (hG : G.index = 2)
    (V : Submodule K' ((ρ.baseChange k').baseChange K').V)
    (hV : ∀ σ ∈ G, ∀ x ∈ V, ((ρ.baseChange k').baseChange K').ρ σ x ∈ V) :
    V = ⊥ ∨ V = ⊤ := by
  classical
  let e : ((ρ.baseChange k').baseChange K').V ≃ₗ[K'] (ρ.baseChange K').V :=
    TensorProduct.AlgebraTensorModule.cancelBaseChange k k' K' K' ρ.V
  have he : ∀ (σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) (x : ((ρ.baseChange k').baseChange K').V),
      e (((ρ.baseChange k').baseChange K').ρ σ x) = (ρ.baseChange K').ρ σ (e x) := by
    intro σ x
    change TensorProduct.AlgebraTensorModule.cancelBaseChange k k' K' K' ρ.V
        (LinearMap.baseChange K' (LinearMap.baseChange k' (ρ.ρ σ)) x) =
      LinearMap.baseChange K' (ρ.ρ σ) (TensorProduct.AlgebraTensorModule.cancelBaseChange k k' K' K' ρ.V x)
    induction x using TensorProduct.induction_on with
    | zero => simp only [map_zero]
    | add x y hx hy => simp only [map_add, hx, hy]
    | tmul a y =>
      induction y using TensorProduct.induction_on with
      | zero => simp only [TensorProduct.tmul_zero, map_zero]
      | add y z hy hz => simp only [TensorProduct.tmul_add, map_add, hy, hz]
      | tmul b v =>
        simp only [LinearMap.baseChange_tmul, TensorProduct.AlgebraTensorModule.cancelBaseChange_tmul]
  have hV' : ∀ σ ∈ G, ∀ x ∈ V.map (e : _ →ₗ[K'] _), (ρ.baseChange K').ρ σ x ∈ V.map (e : _ →ₗ[K'] _) := by
    rintro σ hσ _ ⟨y, hy, rfl⟩
    exact ⟨_, hV σ hσ y hy, he σ y⟩
  rcases h K' G hG (V.map (e : _ →ₗ[K'] _)) hV' with h0 | h1
  · left
    apply (Submodule.orderIsoMapComap e).injective
    rw [map_bot]
    exact h0
  · right
    apply (Submodule.orderIsoMapComap e).injective
    rw [map_top]
    exact h1

end IDX2BCProof

theorem solution
    {k k' : Type} [Field k] [Field k'] (ι : k →+* k') (ρ : ResidualGaloisRep k)
    (h : ∀ (K : Type) [Field K] [Algebra k K]
      (G : Subgroup (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)), G.index = 2 →
      ∀ V : Submodule K (ρ.baseChange K).V,
        (∀ σ ∈ G, ∀ x ∈ V, (ρ.baseChange K).ρ σ x ∈ V) → V = ⊥ ∨ V = ⊤)
    (K' : Type) [Field K'] [Algebra k' K']
    (G : Subgroup (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)) (hG : G.index = 2)
    (V : Submodule K' ((ρ.baseChangeAlong ι).baseChange K').V)
    (hV : ∀ σ ∈ G, ∀ x ∈ V, ((ρ.baseChangeAlong ι).baseChange K').ρ σ x ∈ V) :
    V = ⊥ ∨ V = ⊤ :=
  letI : Algebra k k' := ι.toAlgebra
  letI : Algebra k K' := ((algebraMap k' K').comp ι).toAlgebra
  haveI : IsScalarTower k k' K' := IsScalarTower.of_algebraMap_eq (fun _ => rfl)
  IDX2BCProof.aux ρ h K' G hG V hV
