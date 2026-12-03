import Mathlib.Algebra.Category.CommBialgCat
import Mathlib
import Definitions.Def_DedekindDomain_Completion_BaseChange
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
namespace P2MW.S_IsDedekindDomain_HeightOneSpectrum_exists_unique_extension_algEquiv_adicCompletion_of_isField_tensor

set_option autoImplicit false

open NumberField IsDedekindDomain
open scoped TensorProduct
open scoped TensorProduct.RightActions

namespace TensorCompletionField

theorem nonempty_and_subsingleton_of_isField_pi {ι : Type*} (K : ι → Type*) [∀ i, Field (K i)]
    (h : IsField (∀ i, K i)) : Nonempty ι ∧ ∀ i j : ι, i = j := by
  classical
  constructor
  · by_contra hι
    rw [not_nonempty_iff] at hι
    obtain ⟨x, y, hxy⟩ := h.exists_pair_ne
    exact hxy (Subsingleton.elim x y)
  · intro i j
    by_contra hij
    letI := h.toField
    have hx : (Pi.single i (1 : K i) : ∀ k, K k) ≠ 0 := by
      intro h0
      have := congr_fun h0 i
      rw [Pi.single_eq_same, Pi.zero_apply] at this
      exact one_ne_zero this
    have hy : (Pi.single j (1 : K j) : ∀ k, K k) ≠ 0 := by
      intro h0
      have := congr_fun h0 j
      rw [Pi.single_eq_same, Pi.zero_apply] at this
      exact one_ne_zero this
    have hprod : (Pi.single i (1 : K i) : ∀ k, K k) * Pi.single j (1 : K j) = 0 := by
      funext k
      rw [Pi.mul_apply, Pi.zero_apply]
      by_cases hk : k = i
      · subst hk
        rw [Pi.single_eq_of_ne hij, mul_zero]
      · rw [Pi.single_eq_of_ne hk, zero_mul]
    exact (mul_ne_zero hx hy) hprod

open IsDedekindDomain.HeightOneSpectrum

theorem main (F M : Type) [Field F] [NumberField F] [Field M] [NumberField M] [Algebra F M]
    (v : HeightOneSpectrum (𝓞 F)) (hA : IsField (M ⊗[F] v.adicCompletion F)) :
    ∃ (w : v.Extension (𝓞 M))
      (e : (M ⊗[F] v.adicCompletion F) ≃ₐ[v.adicCompletion F] w.1.adicCompletion M),
      (∀ w' : v.Extension (𝓞 M), w' = w) ∧
      (∀ x : M, e (x ⊗ₜ[F] 1) = algebraMap M (w.1.adicCompletion M) x) ∧
      Module.finrank (v.adicCompletion F) (w.1.adicCompletion M) = Module.finrank F M := by
  classical
  have hF : IsField (∀ w : v.Extension (𝓞 M), w.1.adicCompletion M) :=
    MulEquiv.isField hA (adicCompletion.baseChangeAlgEquiv F M (𝓞 M) v).symm.toMulEquiv
  obtain ⟨⟨w⟩, huniq⟩ :=
    nonempty_and_subsingleton_of_isField_pi (fun w : v.Extension (𝓞 M) => w.1.adicCompletion M) hF
  let e₀ : M ⊗[F] v.adicCompletion F →ₐ[v.adicCompletion F] w.1.adicCompletion M :=
    (Pi.evalAlgHom (v.adicCompletion F) (fun w' : v.Extension (𝓞 M) => w'.1.adicCompletion M) w).comp
      (adicCompletion.baseChangeRight F M (𝓞 M) v)
  have he₀_apply : ∀ a, e₀ a = adicCompletion.baseChange F M (𝓞 M) v a w := fun a => rfl
  have hbij := adicCompletion.baseChange_bijective F M (𝓞 M) v
  have he₀ : Function.Bijective e₀ := by
    constructor
    · intro a b hab
      apply hbij.1
      funext w'
      obtain rfl := huniq w' w
      rw [he₀_apply, he₀_apply] at hab
      exact hab
    · intro y
      obtain ⟨z, hz⟩ := hbij.2 (Function.update 0 w y)
      refine ⟨z, ?_⟩
      rw [he₀_apply, hz, Function.update_self]
  let e : (M ⊗[F] v.adicCompletion F) ≃ₐ[v.adicCompletion F] w.1.adicCompletion M :=
    AlgEquiv.ofBijective e₀ he₀
  have he_apply : ∀ a, e a = adicCompletion.baseChange F M (𝓞 M) v a w := fun a => rfl
  have he_tmul_one : ∀ x : M, e (x ⊗ₜ[F] 1) = algebraMap M (w.1.adicCompletion M) x := by
    intro x
    rw [he_apply, adicCompletion.baseChange_tmul_apply, map_one, mul_one]
  have hfr : Module.finrank (v.adicCompletion F) (w.1.adicCompletion M) = Module.finrank F M :=
    e.toLinearEquiv.finrank_eq.symm.trans (TensorProduct.finrank_rightAlgebra M)
  exact ⟨w, e, fun w' => huniq w' w, he_tmul_one, hfr⟩

end TensorCompletionField

theorem solution
    (F M : Type) [Field F] [NumberField F] [Field M] [NumberField M] [Algebra F M]
    (v : HeightOneSpectrum (𝓞 F)) (hA : IsField (M ⊗[F] v.adicCompletion F)) :
    ∃ (w : v.Extension (𝓞 M))
      (e : (M ⊗[F] v.adicCompletion F) ≃ₐ[v.adicCompletion F] w.1.adicCompletion M),
      (∀ w' : v.Extension (𝓞 M), w' = w) ∧
      (∀ x : M, e (x ⊗ₜ[F] 1) = algebraMap M (w.1.adicCompletion M) x) ∧
      Module.finrank (v.adicCompletion F) (w.1.adicCompletion M) = Module.finrank F M :=
  TensorCompletionField.main F M v hA
