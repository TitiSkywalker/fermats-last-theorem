import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib
import Definitions.Def_GroupCohomology_Kummer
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
namespace P2MW.S_groupCohomology_Kummer_exists_pow_eq_iff_exists_rootOfUnity_coboundary

set_option autoImplicit false

universe u v

open groupCohomology groupCohomology.Kummer

private theorem mem_range_algebraMap_of_forall_smul_eq
    {K : Type u} {L : Type v} [Field K] [Field L] [Algebra K L] [IsGalois K L] {x : L}
    (hx : ∀ σ : L ≃ₐ[K] L, σ x = x) : x ∈ Set.range (algebraMap K L) := by
  have hmem : x ∈ IntermediateField.fixedField (⊤ : Subgroup (L ≃ₐ[K] L)) :=
    (IntermediateField.mem_fixedField_iff _ _).2 fun σ _ => hx σ
  rw [InfiniteGalois.fixedField_bot, IntermediateField.mem_bot] at hmem
  exact hmem

theorem solution
    {K : Type u} {L : Type v} [Field K] [Field L] [Algebra K L] [IsGalois K L]
    {p : ℕ} {a : Kˣ} {α : Lˣ} (hα : algebraMap K L (a : K) = (α : L) ^ p) :
    (∃ b : Kˣ, b ^ p = a) ↔
      ∃ ζ : Lˣ, ζ ^ p = 1 ∧ ∀ σ : L ≃ₐ[K] L, σ • ζ / ζ = kummerCocycle α σ := by
  constructor
  · rintro ⟨b, rfl⟩
    set β : Lˣ := Units.map (algebraMap K L : K →* L) b with hβ_def
    have hβval : (β : L) = algebraMap K L (b : K) := rfl
    have hβrange : (β : L) ∈ Set.range (algebraMap K L) := ⟨b, hβval.symm⟩
    have hβp : β ^ p = α ^ p := by
      ext
      rw [Units.val_pow_eq_pow_val, Units.val_pow_eq_pow_val, hβval, ← map_pow, ← hα,
        Units.val_pow_eq_pow_val]
    refine ⟨α / β, ?_, fun σ => ?_⟩
    · rw [div_pow, hβp, div_self']
    · rw [smul_units_div, smul_units_eq_self_of_mem_range σ hβrange, kummerCocycle_apply,
        div_div_div_comm, div_self', div_one]
  · rintro ⟨ζ, hζp, hζ⟩
    have hfix : ∀ σ : L ≃ₐ[K] L, σ ((α / ζ : Lˣ) : L) = ((α / ζ : Lˣ) : L) := by
      intro σ
      rw [← val_smul_units, smul_units_div]
      congr 1
      rw [div_eq_div_iff_mul_eq_mul]
      have h1 : σ • ζ * α = σ • α * ζ := div_eq_div_iff_mul_eq_mul.mp (hζ σ)
      rw [mul_comm (α : Lˣ) (σ • ζ)]
      exact h1.symm
    obtain ⟨c, hc⟩ := mem_range_algebraMap_of_forall_smul_eq (hfix)
    have hc0 : c ≠ 0 := by
      rintro rfl
      exact (α / ζ).ne_zero (by rw [← hc, map_zero])
    refine ⟨Units.mk0 c hc0, ?_⟩
    ext
    rw [Units.val_pow_eq_pow_val, Units.val_mk0]
    apply (algebraMap K L).injective
    rw [map_pow, hc, hα, Units.val_div_eq_div_val, div_pow, ← Units.val_pow_eq_pow_val,
      ← Units.val_pow_eq_pow_val, hζp, Units.val_one, div_one]
