import Definitions.Def_GaloisRep_Residual
import Definitions.Def_GaloisRep_ResidualEquiv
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
namespace P2MW.S_ResidualGaloisRep_forall_decompositionStable_eq_bot_or_top_of_isEquiv_baseChangeAlong

open scoped TensorProduct

namespace DichR6

open ResidualGaloisRep

variable {k : Type} [Field k]

private theorem exists_basis_forall_mem_span_baseChangeAlong' {k' : Type} [Field k']
    (ψ : k →+* k') (ρ : ResidualGaloisRep k)
    (D : Set (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ))
    (h : ∃ b : Module.Basis (Fin 2) k ρ.V, ∀ σ ∈ D, ρ.ρ σ (b 0) ∈ k ∙ b 0) :
    ∃ b' : Module.Basis (Fin 2) k' (ρ.baseChangeAlong ψ).V,
      ∀ σ ∈ D, (ρ.baseChangeAlong ψ).ρ σ (b' 0) ∈ k' ∙ b' 0 := by
  letI : Algebra k k' := ψ.toAlgebra
  obtain ⟨b, hstab⟩ := h
  refine ⟨Algebra.TensorProduct.basis k' b, fun σ hσ => ?_⟩
  obtain ⟨a, ha⟩ := Submodule.mem_span_singleton.mp (hstab σ hσ)
  show (ρ.ρ σ).baseChange k' (Algebra.TensorProduct.basis k' b 0) ∈
    k' ∙ Algebra.TensorProduct.basis k' b 0
  rw [Algebra.TensorProduct.basis_apply, LinearMap.baseChange_tmul, ← ha, TensorProduct.tmul_smul,
    algebra_compatible_smul k' a]
  exact Submodule.smul_mem _ _ (Submodule.mem_span_singleton_self _)

private theorem exists_basis_forall_mem_span_of_equiv' {ρ₁ ρ₂ : ResidualGaloisRep k}
    (e : Equiv ρ₁ ρ₂) (D : Set (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ))
    (h : ∃ b : Module.Basis (Fin 2) k ρ₁.V, ∀ σ ∈ D, ρ₁.ρ σ (b 0) ∈ k ∙ b 0) :
    ∃ b : Module.Basis (Fin 2) k ρ₂.V, ∀ σ ∈ D, ρ₂.ρ σ (b 0) ∈ k ∙ b 0 := by
  obtain ⟨b, hstab⟩ := h
  refine ⟨b.map e.toLinearEquiv, fun σ hσ => ?_⟩
  obtain ⟨a, ha⟩ := Submodule.mem_span_singleton.mp (hstab σ hσ)
  rw [Module.Basis.map_apply, ← e.map_apply, ← ha, map_smul]
  exact Submodule.smul_mem _ a (Submodule.mem_span_singleton_self _)

private theorem span_basis_stable_ne_bot_ne_top' (ρ : ResidualGaloisRep k)
    (D : Set (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ))
    (b : Module.Basis (Fin 2) k ρ.V) (hstab : ∀ σ ∈ D, ρ.ρ σ (b 0) ∈ k ∙ b 0) :
    (∀ σ ∈ D, ∀ v ∈ k ∙ b 0, ρ.ρ σ v ∈ k ∙ b 0) ∧ (k ∙ b 0) ≠ ⊥ ∧ (k ∙ b 0) ≠ ⊤ := by
  refine ⟨fun σ hσ v hv => ?_,
    fun hbot => b.ne_zero 0 (Submodule.span_singleton_eq_bot.mp hbot), fun htop => ?_⟩
  · obtain ⟨a, rfl⟩ := Submodule.mem_span_singleton.mp hv
    rw [map_smul]
    exact Submodule.smul_mem _ a (hstab σ hσ)
  · have h1 : Module.finrank k (k ∙ b 0) = 1 := finrank_span_singleton (b.ne_zero 0)
    rw [htop, finrank_top, ρ.finrank_eq] at h1
    exact absurd h1 (by decide)

private theorem exists_basis_of_stable_ne_bot_ne_top (ρ : ResidualGaloisRep k)
    (D : Set (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ))
    (L : Submodule k ρ.V) (hstab : ∀ σ ∈ D, ∀ v ∈ L, ρ.ρ σ v ∈ L)
    (hbot : L ≠ ⊥) (htop : L ≠ ⊤) :
    ∃ b : Module.Basis (Fin 2) k ρ.V, ∀ σ ∈ D, ρ.ρ σ (b 0) ∈ k ∙ b 0 := by
  haveI : FiniteDimensional k ρ.V := .of_finrank_eq_succ ρ.finrank_eq

  obtain ⟨v, hvL, hv0⟩ := (Submodule.ne_bot_iff _).mp hbot
  obtain ⟨w, hwL⟩ : ∃ w, w ∉ L := by
    by_contra h; push Not at h; exact htop (Submodule.eq_top_iff'.mpr h)

  have hspanle : k ∙ v ≤ L := Submodule.span_le.mpr (Set.singleton_subset_iff.mpr hvL)
  have h1span : Module.finrank k ↥(k ∙ v) = 1 := finrank_span_singleton hv0
  have hlt : Module.finrank k L < 2 := ρ.finrank_eq ▸ Submodule.finrank_lt htop
  have hge : 1 ≤ Module.finrank k L := h1span ▸ Submodule.finrank_mono hspanle
  have hLv : L = k ∙ v :=
    (Submodule.eq_of_le_of_finrank_eq hspanle (by omega)).symm

  have hLI : LinearIndependent k ![v, w] := by
    rw [LinearIndependent.pair_iff]
    intro a b hab
    rcases eq_or_ne b 0 with rfl | hb
    · exact ⟨(smul_eq_zero.mp (by simpa using hab)).resolve_right hv0, rfl⟩
    · exfalso; apply hwL
      have hbwL : b • w ∈ L := by
        rw [eq_neg_of_add_eq_zero_right hab, hLv]
        exact Submodule.neg_mem _ (Submodule.smul_mem _ _ (Submodule.mem_span_singleton_self _))
      exact (Submodule.smul_mem_iff _ hb).mp hbwL
  refine ⟨basisOfLinearIndependentOfCardEqFinrank hLI (by simp [ρ.finrank_eq]),
    fun σ hσ => ?_⟩
  rw [coe_basisOfLinearIndependentOfCardEqFinrank]
  show ρ.ρ σ v ∈ k ∙ v
  exact hLv ▸ hstab σ hσ v hvL

end DichR6

theorem solution
    {k k' : Type} [Field k] [Field k'] (ψ : k →+* k')
    (ρ₁ : ResidualGaloisRep k) (ρ₂ : ResidualGaloisRep k')
    (he : (ρ₁.baseChangeAlong ψ).IsEquiv ρ₂) {p : ℕ}
    (hnsl : ∀ P : ValuationSubring (AlgebraicClosure ℚ), P.LiesOverPrime p →
      ∀ L : Submodule k' ρ₂.V,
        (∀ σ ∈ P.decompositionSubgroup ℚ, ∀ v ∈ L, ρ₂.ρ σ v ∈ L) → L = ⊥ ∨ L = ⊤) :
    ∀ P : ValuationSubring (AlgebraicClosure ℚ), P.LiesOverPrime p →
      ∀ L : Submodule k ρ₁.V,
        (∀ σ ∈ P.decompositionSubgroup ℚ, ∀ v ∈ L, ρ₁.ρ σ v ∈ L) → L = ⊥ ∨ L = ⊤ := by
  intro P hP L hstab
  by_contra hne
  push Not at hne
  obtain ⟨hbot, htop⟩ := hne
  obtain ⟨e⟩ := he

  obtain ⟨b₂, hstab₂⟩ :=
    DichR6.exists_basis_forall_mem_span_of_equiv' e _
      (DichR6.exists_basis_forall_mem_span_baseChangeAlong' ψ ρ₁ _
        (DichR6.exists_basis_of_stable_ne_bot_ne_top ρ₁ _ L hstab hbot htop))
  obtain ⟨hstabL₂, hbot₂, htop₂⟩ :=
    DichR6.span_basis_stable_ne_bot_ne_top' ρ₂ _ b₂ hstab₂
  rcases hnsl P hP (k' ∙ b₂ 0) hstabL₂ with h | h
  · exact hbot₂ h
  · exact htop₂ h
