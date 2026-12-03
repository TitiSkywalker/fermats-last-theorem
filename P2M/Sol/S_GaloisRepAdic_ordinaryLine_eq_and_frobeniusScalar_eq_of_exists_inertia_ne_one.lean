import Definitions.Def_GaloisRep_Adic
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
namespace P2MW.S_GaloisRepAdic_ordinaryLine_eq_and_frobeniusScalar_eq_of_exists_inertia_ne_one

set_option autoImplicit false

open IsLocalRing

theorem solution
    {𝒪 : Type} [CommRing 𝒪] [IsLocalRing 𝒪] [IsDomain 𝒪]
    (ρ' : GaloisRepAdic 𝒪) (p : ℕ)
    (P : ValuationSubring (AlgebraicClosure ℚ))

    (L : Submodule 𝒪 ρ'.V)
    (hLb : ∃ b : Module.Basis (Fin 2) 𝒪 ρ'.V, L = 𝒪 ∙ b 0)
    (hLI : ∀ σ ∈ P.inertiaSubgroupIn ℚ, ∀ v : ρ'.V, ρ'.ρ σ v - v ∈ L)
    (α : 𝒪)
    (hα : ∀ σ ∈ P.decompositionSubgroup ℚ, P.IsFrobeniusAt σ p →
      ∀ v : ρ'.V, ρ'.ρ σ v - α • v ∈ L)

    (L' : Submodule 𝒪 ρ'.V)
    (hL'b : ∃ b : Module.Basis (Fin 2) 𝒪 ρ'.V, L' = 𝒪 ∙ b 0)
    (hL'I : ∀ τ ∈ P.inertiaSubgroupIn ℚ, ∀ v : ρ'.V, ρ'.ρ τ v - v ∈ L')
    (α' : 𝒪)
    (hα' : ∀ σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ, P.IsFrobeniusAt σ p →
      ∀ v : ρ'.V, ρ'.ρ σ v - α' • v ∈ L')

    (hram : ∃ τ ∈ P.inertiaSubgroupIn ℚ, ρ'.ρ τ ≠ 1) :
    L = L' ∧
      ((∃ σ ∈ P.decompositionSubgroup ℚ, P.IsFrobeniusAt σ p) → α = α') := by
  classical
  obtain ⟨b, rfl⟩ := hLb
  obtain ⟨b', rfl⟩ := hL'b

  set x : 𝒪 := b.repr (b' 0) 0 with hx
  set y : 𝒪 := b.repr (b' 0) 1 with hy
  have hb'0 : b' 0 = x • b 0 + y • b 1 := by
    have h := b.sum_repr (b' 0)
    rw [Fin.sum_univ_two] at h
    exact h.symm

  have coord1 : ∀ {v : ρ'.V}, v ∈ 𝒪 ∙ b 0 → b.repr v 1 = 0 := by
    intro v hv
    obtain ⟨a, rfl⟩ := Submodule.mem_span_singleton.mp hv
    rw [map_smul, Finsupp.smul_apply, b.repr_self, Finsupp.single_apply, if_neg (by decide), smul_zero]

  have hLL : (𝒪 ∙ b 0) = (𝒪 ∙ b' 0) := by
    by_cases hy0 : y = 0
    ·
      have hb'0' : b' 0 = x • b 0 := by rw [hb'0, hy0, zero_smul, add_zero]
      have hxu : IsUnit x := by
        have h1 : b'.repr (b' 0) 0 = 1 := by rw [b'.repr_self, Finsupp.single_eq_same]
        rw [hb'0', map_smul, Finsupp.smul_apply, smul_eq_mul] at h1
        exact IsUnit.of_mul_eq_one _ h1
      rw [hb'0', Submodule.span_singleton_smul_eq hxu]
    ·
      exfalso
      obtain ⟨τ, hτ, hτne⟩ := hram
      apply hτne
      ext v
      have h1 := hLI τ hτ v
      have h2 := hL'I τ hτ v

      obtain ⟨c, hc⟩ := Submodule.mem_span_singleton.mp h2
      have hc1 : b.repr (ρ'.ρ τ v - v) 1 = c * y := by
        rw [← hc, hb'0, smul_add, smul_smul, smul_smul, map_add, map_smul, map_smul, Finsupp.add_apply,
          Finsupp.smul_apply, Finsupp.smul_apply, b.repr_self, b.repr_self, Finsupp.single_apply, Finsupp.single_apply,
          if_neg (by decide), if_pos rfl, smul_zero, zero_add, smul_eq_mul, mul_one]
      have hc0 : c = 0 := by
        have : c * y = 0 := by rw [← hc1, coord1 h1]
        exact (mul_eq_zero.mp this).resolve_right hy0
      have hw : ρ'.ρ τ v - v = 0 := by rw [← hc, hc0, zero_smul]
      rw [Module.End.one_apply]
      exact sub_eq_zero.mp hw
  refine ⟨hLL, ?_⟩

  rintro ⟨σ, hσD, hσF⟩
  have h1 := hα σ hσD hσF (b 1)
  have h2 := hα' σ hσF (b 1)
  rw [← hLL] at h2
  have h3 : (α' - α) • b 1 ∈ 𝒪 ∙ b 0 := by
    have := Submodule.sub_mem _ h1 h2
    rwa [sub_sub_sub_cancel_left, ← sub_smul] at this
  have h4 := coord1 h3
  rw [map_smul, Finsupp.smul_apply, b.repr_self, Finsupp.single_eq_same, smul_eq_mul, mul_one] at h4
  exact (sub_eq_zero.mp h4).symm
