import Mathlib.Algebra.Lie.Derivation.Basic
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.ModelTheory.Order
import Mathlib.RingTheory.Coalgebra.MonoidAlgebra
import Mathlib.RingTheory.MvPolynomial.IrreducibleQuadratic
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.Tactic.ENatToNat
import Mathlib
import Definitions.Def_HopfAlgebra_CartierDual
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
namespace P2MW.S_CartierDual_exists_isIdempotentElem_eq_sum_single_of_coalgHom_addMonoidAlgebra

set_option autoImplicit false

universe u v w

open IsLocalRing
open scoped TensorProduct

open Coalgebra in
theorem solution
    {S : Type u} [CommRing S] {B : Type v} [CommRing B] [Bialgebra S B] [Module.Finite S B] [Module.Free S B]
    (M : Type w) [Fintype M] [DecidableEq M]
    (f : B →ₗc[S] AddMonoidAlgebra S M) :
    ∃ e : M → CartierDual S B,
      (∀ m, IsIdempotentElem (e m)) ∧ (∀ a b, a ≠ b → e a * e b = 0) ∧ ∑ m, e m = 1 ∧
      ∀ b : B, f b = ∑ m, AddMonoidAlgebra.single m (e m b) := by
  classical

  let L : M → Module.Dual S B := fun m =>
    ((Finsupp.lapply m).comp (AddMonoidAlgebra.coeffLinearEquiv S).toLinearMap).comp
      (f : B →ₗ[S] AddMonoidAlgebra S M)
  let e : M → CartierDual S B := fun m => CartierDual.ofDual S B (L m)
  have he : ∀ m b, e m b = (f b).coeff m := fun m b => rfl

  let ev : B → (CartierDual S B →+ S) := fun b =>
    { toFun := fun φ => φ b, map_zero' := rfl, map_add' := fun _ _ => rfl }
  have hev : ∀ b φ, ev b φ = φ b := fun _ _ => rfl

  have hrepr : ∀ b : B, f b = ∑ m, AddMonoidAlgebra.single m ((f b).coeff m) := fun b =>
    (AddMonoidAlgebra.coeffLinearEquiv S).injective (by
      simp only [map_sum, AddMonoidAlgebra.coeffLinearEquiv_apply, AddMonoidAlgebra.coeff_single]
      exact (Finsupp.univ_sum_single (f b).coeff).symm)
  have hreprL : ∀ b : B, (f : B →ₗ[S] AddMonoidAlgebra S M) b =
      ∑ m, AddMonoidAlgebra.single m ((f b).coeff m) :=
    fun b => hrepr b

  have key : ∀ (a c : M) (x : B), (e a * e c) x = if a = c then e a x else 0 := by
    intro a c x
    rw [CartierDual.mul_apply]
    simp only [CartierDual.toDual_ofDual, e]

    have hnat : (TensorProduct.dualDistrib S B B (L a ⊗ₜ[S] L c)) =
        (TensorProduct.dualDistrib S (AddMonoidAlgebra S M) (AddMonoidAlgebra S M)
          (((Finsupp.lapply a).comp (AddMonoidAlgebra.coeffLinearEquiv S).toLinearMap) ⊗ₜ[S]
            ((Finsupp.lapply c).comp (AddMonoidAlgebra.coeffLinearEquiv S).toLinearMap))).comp
          (TensorProduct.map (f : B →ₗ[S] AddMonoidAlgebra S M) (f : B →ₗ[S] AddMonoidAlgebra S M)) := by
      apply TensorProduct.ext'
      intro u v
      simp [TensorProduct.dualDistrib_apply, L]
    rw [hnat, LinearMap.comp_apply, ← LinearMap.comp_apply (TensorProduct.map _ _) comul,
      CoalgHomClass.map_comp_comul, LinearMap.comp_apply, hreprL x, map_sum, map_sum]
    simp only [AddMonoidAlgebra.comul_single, CommSemiring.comul_apply, TensorProduct.map_tmul,
      TensorProduct.dualDistrib_apply]

    have hR : ((CartierDual.ofDual S B) (L a)) x = (f x).coeff a := rfl
    rw [hR]
    change ∑ m, (AddMonoidAlgebra.single m (1 : S)).coeff a *
      (AddMonoidAlgebra.single m ((f x).coeff m)).coeff c = _
    simp only [AddMonoidAlgebra.coeff_single]
    by_cases hac : a = c
    · subst hac
      rw [if_pos rfl, Finset.sum_eq_single a]
      · simp [Finsupp.single_apply]
      · intro m _ hma
        simp [Finsupp.single_apply, hma]
      · intro h; exact absurd (Finset.mem_univ a) h
    · rw [if_neg hac]
      refine Finset.sum_eq_zero (fun m _ => ?_)
      by_cases hma : m = a
      · subst hma; simp [Finsupp.single_apply, hac]
      · simp [Finsupp.single_apply, hma]
  refine ⟨e, ?_, ?_, ?_, ?_⟩
  ·
    intro m
    apply CartierDual.ext
    intro x
    rw [key]
    simp
  ·
    intro a c hac
    apply CartierDual.ext
    intro x
    rw [key, if_neg hac]
    rfl
  ·
    apply CartierDual.ext
    intro x
    rw [← hev x, map_sum]
    simp only [hev, he, CartierDual.one_apply]

    have h1 : (∑ m, (f x).coeff m) = counit (R := S) (f x) := by
      conv_rhs => rw [hrepr x]
      rw [map_sum]
      simp [AddMonoidAlgebra.counit_single, CommSemiring.counit_apply]
    rw [h1, CoalgHomClass.counit_comp_apply]
  · intro b
    simp only [he]
    exact hrepr b
