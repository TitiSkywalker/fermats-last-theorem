import Mathlib.Algebra.Category.ModuleCat.ChangeOfRings
import Mathlib
import Definitions.Def_ModularCurve_XH
import Definitions.Def_ModularCurve_XHDiamondModL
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
namespace P2MW.S_ModularCurve_exists_eq_diamondPullbackModL_of_forall_coe_mem_gamma0_apply_eq

set_option autoImplicit false

open ModularCurve
open scoped MatrixGroups

universe u

namespace D2P

set_option synthInstance.maxHeartbeats 1600000 in
set_option maxHeartbeats 3200000 in
theorem main (K : Type u) [Field K] (M : ℕ) [NeZero M]
    (ρ : CongruenceSubgroup.Gamma0 M →*
        (qExpFunctionFieldC K (CohCarrier.GammaH M ⊥) ≃ₐ[K]
          qExpFunctionFieldC K (CohCarrier.GammaH M ⊥)))
    (hfix : ∀ (H : Subgroup (ZMod M)ˣ) (y : qExpFunctionFieldC K (CohCarrier.GammaH M ⊥)),
        (y : LaurentSeries K) ∈ qExpFunctionFieldC K (CohCarrier.GammaH M H) ↔
          ∀ γ : CongruenceSubgroup.Gamma0 M, (γ : SL(2, ℤ)) ∈ CohCarrier.GammaH M H → ρ γ y = y)
    (σ : qExpFunctionFieldC K (CohCarrier.GammaH M ⊥) ≃ₐ[K] qExpFunctionFieldC K (CohCarrier.GammaH M ⊥))
    (hσ : ∀ y : qExpFunctionFieldC K (CohCarrier.GammaH M ⊥),
        (y : LaurentSeries K) ∈ qExpFunctionFieldC K (CohCarrier.GammaH M ⊤) → σ y = y) :
    ∃ γ : CongruenceSubgroup.Gamma0 M, σ = ρ γ := by
  classical

  have hker : (CohCarrier.GammaH M ⊥).subgroupOf (CongruenceSubgroup.Gamma0 M) ≤ ρ.ker := by
    intro γ hγ
    rw [Subgroup.mem_subgroupOf] at hγ
    rw [MonoidHom.mem_ker]
    apply AlgEquiv.ext
    intro y
    rw [AlgEquiv.one_apply]
    exact (hfix ⊥ y).mp y.2 γ hγ
  haveI : (CongruenceSubgroup.Gamma1 M).FiniteIndex := (CongruenceSubgroup.Gamma1_is_congruence M).finiteIndex
  haveI : (CohCarrier.GammaH M ⊥).FiniteIndex := Subgroup.finiteIndex_of_le (ModularCurve.Gamma1_le_GammaH M ⊥)
  haveI : ((CohCarrier.GammaH M ⊥).subgroupOf (CongruenceSubgroup.Gamma0 M)).FiniteIndex := inferInstance
  haveI : ρ.ker.FiniteIndex := Subgroup.finiteIndex_of_le hker
  haveI : Finite (↥(CongruenceSubgroup.Gamma0 M) ⧸ ρ.ker) := Subgroup.finite_quotient_of_finiteIndex
  haveI : Finite ρ.range := Finite.of_equiv _ (QuotientGroup.quotientKerEquivRange ρ).toEquiv

  have hfixsub : ∀ y : (qExpFunctionFieldC K (CohCarrier.GammaH M ⊥)), y ∈ FixedPoints.subfield ρ.range (qExpFunctionFieldC K (CohCarrier.GammaH M ⊥)) → σ y = y := by
    intro y hy
    apply hσ y
    rw [hfix ⊤ y]
    intro γ _
    exact hy ⟨ρ γ, γ, rfl⟩

  let σ' : (qExpFunctionFieldC K (CohCarrier.GammaH M ⊥)) ≃ₐ[FixedPoints.subfield ρ.range (qExpFunctionFieldC K (CohCarrier.GammaH M ⊥))] (qExpFunctionFieldC K (CohCarrier.GammaH M ⊥)) :=
    { (σ : (qExpFunctionFieldC K (CohCarrier.GammaH M ⊥)) ≃+* (qExpFunctionFieldC K (CohCarrier.GammaH M ⊥))) with
      commutes' := fun a => hfixsub a a.2 }
  obtain ⟨⟨g, γ, rfl⟩, hg⟩ := FixedPoints.toAlgAut_surjective ρ.range (qExpFunctionFieldC K (CohCarrier.GammaH M ⊥)) σ'
  refine ⟨γ, ?_⟩
  apply AlgEquiv.ext
  intro y
  have h1 := congrArg (fun f : (qExpFunctionFieldC K (CohCarrier.GammaH M ⊥)) ≃ₐ[FixedPoints.subfield ρ.range (qExpFunctionFieldC K (CohCarrier.GammaH M ⊥))] (qExpFunctionFieldC K (CohCarrier.GammaH M ⊥)) => f y) hg
  simp only [MulSemiringAction.toAlgAut_apply] at h1

  calc σ y = σ' y := rfl
    _ = MulSemiringAction.toAlgEquiv (↥(FixedPoints.subfield ρ.range (qExpFunctionFieldC K (CohCarrier.GammaH M ⊥)))) (qExpFunctionFieldC K (CohCarrier.GammaH M ⊥)) (⟨ρ γ, γ, rfl⟩ : ρ.range) y := h1.symm
    _ = ρ γ y := rfl

end D2P

set_option maxHeartbeats 3200000 in
set_option synthInstance.maxHeartbeats 1600000 in
theorem solution
    (K : Type u) [Field K] [IsAlgClosed K] (M : ℕ) [NeZero M] (hM : (M : K) ≠ 0)
    (ρ : CongruenceSubgroup.Gamma0 M →*
        (qExpFunctionFieldC K (CohCarrier.GammaH M ⊥) ≃ₐ[K]
          qExpFunctionFieldC K (CohCarrier.GammaH M ⊥)))
    (hρ : IsDiamondPullbackModL K M ⊥ ρ)
    (hfix : ∀ (H : Subgroup (ZMod M)ˣ) (y : qExpFunctionFieldC K (CohCarrier.GammaH M ⊥)),
        (y : LaurentSeries K) ∈ qExpFunctionFieldC K (CohCarrier.GammaH M H) ↔
          ∀ γ : CongruenceSubgroup.Gamma0 M, (γ : SL(2, ℤ)) ∈ CohCarrier.GammaH M H → ρ γ y = y)
    (σ : qExpFunctionFieldC K (CohCarrier.GammaH M ⊥) ≃ₐ[K] qExpFunctionFieldC K (CohCarrier.GammaH M ⊥))
    (hσ : ∀ y : qExpFunctionFieldC K (CohCarrier.GammaH M ⊥),
        (y : LaurentSeries K) ∈ qExpFunctionFieldC K (CohCarrier.GammaH M ⊤) → σ y = y) :
    ∃ γ : CongruenceSubgroup.Gamma0 M, σ = ρ γ := by
  exact D2P.main K M ρ hfix σ hσ
