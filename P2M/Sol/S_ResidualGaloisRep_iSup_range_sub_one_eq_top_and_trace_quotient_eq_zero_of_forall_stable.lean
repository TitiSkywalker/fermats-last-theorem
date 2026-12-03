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
namespace P2MW.S_ResidualGaloisRep_iSup_range_sub_one_eq_top_and_trace_quotient_eq_zero_of_forall_stable

set_option autoImplicit false

namespace K1C3CoinvIrr

open Module

variable {k V : Type} [Field k] [AddCommGroup V] [Module k V]
variable {G : Type} [Group G]

theorem range_le_iSup (ρ : G →* Module.End k V) (I : Subgroup G) {τ : G} (hτ : τ ∈ I) :
    LinearMap.range (ρ τ - 1) ≤ ⨆ τ ∈ I, LinearMap.range (ρ τ - 1) :=
  le_iSup₂_of_le (f := fun τ (_ : τ ∈ I) => LinearMap.range (ρ τ - 1)) τ hτ le_rfl

theorem trace_eq_zero_of_eq_top (W : Submodule k V) (hW : W = ⊤)
    (E : (V ⧸ W) →ₗ[k] (V ⧸ W)) : LinearMap.trace k (V ⧸ W) E = 0 := by
  have hE : E = 0 := by
    refine Submodule.quot_hom_ext _ _ _ fun v => ?_
    obtain ⟨w, hw⟩ := Submodule.Quotient.mk_surjective W (E (Submodule.Quotient.mk v))
    rw [← hw, LinearMap.zero_apply, (Submodule.Quotient.mk_eq_zero W).mpr (hW ▸ Submodule.mem_top)]
  rw [hE, map_zero]

theorem map_le_iSup_range (ρ : G →* Module.End k V) (I : Subgroup G) {σ : G}
    (hσ : ∀ τ ∈ I, σ * τ * σ⁻¹ ∈ I) :
    ∀ v ∈ (⨆ τ ∈ I, LinearMap.range (ρ τ - 1)), ρ σ v ∈ ⨆ τ ∈ I, LinearMap.range (ρ τ - 1) := by
  intro v hv
  change v ∈ (⨆ τ ∈ I, LinearMap.range (ρ τ - 1)).comap (ρ σ)
  revert hv v
  change (⨆ τ ∈ I, LinearMap.range (ρ τ - 1)) ≤ (⨆ τ ∈ I, LinearMap.range (ρ τ - 1)).comap (ρ σ)
  refine iSup₂_le fun τ hτ => ?_
  rintro _ ⟨v, rfl⟩
  rw [Submodule.mem_comap]
  have key : ρ σ ((ρ τ - 1) v) = (ρ (σ * τ * σ⁻¹) - 1) (ρ σ v) := by
    simp only [LinearMap.sub_apply, Module.End.one_apply, map_sub, map_mul]
    congr 1
    change _ = ρ σ (ρ τ (ρ σ⁻¹ (ρ σ v)))
    rw [← Module.End.mul_apply (ρ σ⁻¹) (ρ σ) v, ← map_mul, inv_mul_cancel, map_one,
      Module.End.one_apply]
  rw [key]
  exact range_le_iSup ρ I (hσ τ hτ) ⟨ρ σ v, rfl⟩

theorem iSup_range_eq_top (ρ : G →* Module.End k V) (I D : Subgroup G)
    (hID : ∀ σ ∈ D, ∀ τ ∈ I, σ * τ * σ⁻¹ ∈ I)
    (hirr : ∀ L : Submodule k V, (∀ σ ∈ D, ∀ v ∈ L, ρ σ v ∈ L) → L = ⊥ ∨ L = ⊤)
    (hram : ∃ τ ∈ I, ρ τ ≠ 1) :
    (⨆ τ ∈ I, LinearMap.range (ρ τ - 1)) = ⊤ := by
  rcases hirr _ (fun σ hσ => map_le_iSup_range ρ I (hID σ hσ)) with hbot | htop
  · exfalso
    obtain ⟨τ, hτ, hne⟩ := hram
    apply hne
    have hr : LinearMap.range (ρ τ - 1) = ⊥ :=
      le_bot_iff.mp (hbot ▸ range_le_iSup ρ I hτ)
    exact sub_eq_zero.mp (LinearMap.range_eq_bot.mp hr)
  · exact htop

end K1C3CoinvIrr

theorem solution
    {k : Type} [Field k] (ρ : ResidualGaloisRep k)
    (P : ValuationSubring (AlgebraicClosure ℚ))
    (hirr : ∀ L : Submodule k ρ.V,
      (∀ σ ∈ P.decompositionSubgroup ℚ, ∀ v ∈ L, ρ.ρ σ v ∈ L) → L = ⊥ ∨ L = ⊤)
    (hram : ∃ τ ∈ P.inertiaSubgroupIn ℚ, ρ.ρ τ ≠ 1) :
    (⨆ τ ∈ P.inertiaSubgroupIn ℚ, LinearMap.range (ρ.ρ τ - 1)) = ⊤ ∧
    ∀ E : (ρ.V ⧸ ⨆ τ ∈ P.inertiaSubgroupIn ℚ, LinearMap.range (ρ.ρ τ - 1)) →ₗ[k]
        (ρ.V ⧸ ⨆ τ ∈ P.inertiaSubgroupIn ℚ, LinearMap.range (ρ.ρ τ - 1)),
      LinearMap.trace k _ E = 0 := by
  have hID : ∀ σ ∈ P.decompositionSubgroup ℚ, ∀ τ ∈ P.inertiaSubgroupIn ℚ,
      σ * τ * σ⁻¹ ∈ P.inertiaSubgroupIn ℚ := by
    intro σ hσ τ hτ
    obtain ⟨τ', hτ', rfl⟩ := hτ
    refine ⟨⟨σ, hσ⟩ * τ' * ⟨σ, hσ⟩⁻¹, ?_, rfl⟩
    have hN : (P.inertiaSubgroup ℚ).Normal := by
      delta ValuationSubring.inertiaSubgroup; exact MonoidHom.normal_ker _
    exact hN.conj_mem τ' hτ' ⟨σ, hσ⟩
  have hW := K1C3CoinvIrr.iSup_range_eq_top ρ.ρ (P.inertiaSubgroupIn ℚ)
    (P.decompositionSubgroup ℚ) hID hirr hram
  exact ⟨hW, fun E => K1C3CoinvIrr.trace_eq_zero_of_eq_top _ hW E⟩
