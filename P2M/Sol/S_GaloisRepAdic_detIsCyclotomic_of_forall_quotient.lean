import Mathlib.RingTheory.Filtration
import Definitions.Def_GaloisRep_LocalConditions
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
namespace P2MW.S_GaloisRepAdic_detIsCyclotomic_of_forall_quotient

open IsLocalRing Module

namespace LCMazur

private theorem nontrivial_quotient_maximalIdeal_pow_succ {A : Type} [CommRing A]
    [IsLocalRing A] (m : ℕ) : Nontrivial (A ⧸ maximalIdeal A ^ (m + 1)) :=
  Ideal.Quotient.nontrivial_iff.mpr (ne_top_of_le_ne_top (Ideal.IsMaximal.ne_top inferInstance)
    (Ideal.pow_le_self (Nat.succ_ne_zero m)))

attribute [local instance] nontrivial_quotient_maximalIdeal_pow_succ

private theorem isLocalRing_quotient_maximalIdeal_pow_succ {A : Type} [CommRing A]
    [IsLocalRing A] (m : ℕ) : IsLocalRing (A ⧸ maximalIdeal A ^ (m + 1)) :=
  IsLocalRing.of_surjective' (Ideal.Quotient.mk _) Ideal.Quotient.mk_surjective

attribute [local instance] isLocalRing_quotient_maximalIdeal_pow_succ

private theorem isLocalHom_mk_maximalIdeal_pow_succ {A : Type} [CommRing A] [IsLocalRing A]
    (m : ℕ) : IsLocalHom (Ideal.Quotient.mk (maximalIdeal A ^ (m + 1))) :=
  IsLocalHom.of_surjective _ Ideal.Quotient.mk_surjective

private theorem mem_of_forall_mem_sup_maximalIdeal_pow {A : Type} [CommRing A] [IsLocalRing A]
    [IsNoetherianRing A] (I : Ideal A) {x : A}
    (hx : ∀ m : ℕ, x ∈ I ⊔ maximalIdeal A ^ m) : x ∈ I := by
  rw [← Ideal.Quotient.eq_zero_iff_mem]
  have hK := Ideal.iInf_pow_smul_eq_bot_of_isLocalRing (M := A ⧸ I) (maximalIdeal A)
    (maximalIdeal.isMaximal A).ne_top
  have hmem : Ideal.Quotient.mk I x ∈ (⨅ m : ℕ, maximalIdeal A ^ m • ⊤ : Submodule A (A ⧸ I)) := by
    refine (Submodule.mem_iInf _).mpr fun m => ?_
    obtain ⟨i, hi, y, hy, rfl⟩ := Submodule.mem_sup.mp (hx m)
    rw [map_add, Ideal.Quotient.eq_zero_iff_mem.mpr hi, zero_add,
      show Ideal.Quotient.mk I y = y • (1 : A ⧸ I) by
        rw [Algebra.smul_def, mul_one, Ideal.Quotient.algebraMap_eq]]
    exact Submodule.smul_mem_smul hy Submodule.mem_top
  rwa [hK, Submodule.mem_bot] at hmem

private theorem mem_of_forall_mk_mem_map {A : Type} [CommRing A] [IsLocalRing A]
    [IsNoetherianRing A] (I : Ideal A) {x : A}
    (hx : ∀ m : ℕ, Ideal.Quotient.mk (maximalIdeal A ^ (m + 1)) x ∈
      I.map (Ideal.Quotient.mk (maximalIdeal A ^ (m + 1)))) : x ∈ I :=
  mem_of_forall_mem_sup_maximalIdeal_pow I fun m =>
    (sup_le_sup_left (Ideal.pow_le_pow_right m.le_succ) I)
      (Ideal.mem_quotient_iff_mem_sup.mp (hx m))

private theorem det_baseChangeAlong_apply {A B : Type} [CommRing A] [IsLocalRing A] [CommRing B]
    [IsLocalRing B] (φ : A →+* B) (hφ : IsLocalHom φ) (ρ : GaloisRepAdic A)
    (σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) :
    LinearMap.det ((ρ.baseChangeAlong φ hφ).ρ σ) = φ (LinearMap.det (ρ.ρ σ)) := by
  letI := φ.toAlgebra
  exact LinearMap.det_baseChange (ρ.ρ σ)

end LCMazur

attribute [local instance] LCMazur.nontrivial_quotient_maximalIdeal_pow_succ
  LCMazur.isLocalRing_quotient_maximalIdeal_pow_succ

theorem solution {A : Type} [CommRing A]
    [IsLocalRing A] [IsNoetherianRing A] (ρ : GaloisRepAdic A) {p : ℕ}
    (h : ∀ m : ℕ,
      haveI : Nontrivial (A ⧸ IsLocalRing.maximalIdeal A ^ (m + 1)) :=
        Ideal.Quotient.nontrivial_iff.mpr (ne_top_of_le_ne_top
          (Ideal.IsMaximal.ne_top inferInstance) (Ideal.pow_le_self (Nat.succ_ne_zero m)))
      haveI : IsLocalRing (A ⧸ IsLocalRing.maximalIdeal A ^ (m + 1)) :=
        IsLocalRing.of_surjective' (Ideal.Quotient.mk _) Ideal.Quotient.mk_surjective
      (ρ.baseChangeAlong (Ideal.Quotient.mk (IsLocalRing.maximalIdeal A ^ (m + 1)))
          (IsLocalHom.of_surjective _ Ideal.Quotient.mk_surjective)).DetIsCyclotomic p) :
    ρ.DetIsCyclotomic p := by
  have h' : ∀ m : ℕ, (ρ.baseChangeAlong (Ideal.Quotient.mk (maximalIdeal A ^ (m + 1)))
      (LCMazur.isLocalHom_mk_maximalIdeal_pow_succ m)).DetIsCyclotomic p := h
  refine ⟨?_, fun n σ a ha => ?_⟩
  · have h0 := (h' 0).1
    rw [IsLocalRing.mem_maximalIdeal, mem_nonunits_iff] at h0 ⊢
    exact fun hu => h0 (by
      simpa only [map_natCast] using hu.map (Ideal.Quotient.mk (maximalIdeal A ^ (0 + 1))))
  · refine LCMazur.mem_of_forall_mk_mem_map _ fun m => ?_
    have h2 := (h' m).2 n σ a ha
    rwa [LCMazur.det_baseChangeAlong_apply,
      ← map_natCast (Ideal.Quotient.mk (maximalIdeal A ^ (m + 1))) a, ← map_sub,
      ← map_natCast (Ideal.Quotient.mk (maximalIdeal A ^ (m + 1))) (p ^ n),
      ← Set.image_singleton, ← Ideal.map_span] at h2
