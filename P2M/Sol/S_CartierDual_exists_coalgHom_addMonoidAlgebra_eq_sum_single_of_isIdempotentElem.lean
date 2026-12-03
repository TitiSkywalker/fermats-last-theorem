import Mathlib.RingTheory.Coalgebra.MonoidAlgebra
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
namespace P2MW.S_CartierDual_exists_coalgHom_addMonoidAlgebra_eq_sum_single_of_isIdempotentElem

set_option autoImplicit false

universe u v w

open IsLocalRing
open scoped TensorProduct

namespace TLGenL4e

variable {S : Type u} [CommRing S] {B : Type v} [CommRing B] [Bialgebra S B] [Module.Finite S B] [Module.Free S B]
variable {M : Type w} [Fintype M] [DecidableEq M]

noncomputable def famLin (e : M → CartierDual S B) : B →ₗ[S] AddMonoidAlgebra S M :=
  ∑ m : M, (AddMonoidAlgebra.lsingle m : S →ₗ[S] AddMonoidAlgebra S M) ∘ₗ (CartierDual.toDual S B (e m))

omit [DecidableEq M] [Module.Finite S B] [Module.Free S B] in
theorem famLin_apply (e : M → CartierDual S B) (b : B) :
    famLin e b = ∑ m : M, AddMonoidAlgebra.single m (e m b) := by
  simp only [famLin, LinearMap.coe_sum, Finset.sum_apply, LinearMap.coe_comp, Function.comp_apply,
    CartierDual.toDual_apply]
  rfl

omit [DecidableEq M] in
theorem counit_famLin (e : M → CartierDual S B) (hsum : ∑ m, e m = 1) (b : B) :
    Coalgebra.counit (R := S) (famLin e b) = Coalgebra.counit (R := S) b := by
  rw [famLin_apply, map_sum]
  simp only [AddMonoidAlgebra.counit_single, CommSemiring.counit_apply]
  have := congrArg (fun φ : CartierDual S B => φ b) hsum
  rw [CartierDual.one_apply] at this
  rw [← this]
  change _ = CartierDual.toDual S B (∑ m, e m) b
  rw [map_sum, LinearMap.sum_apply]
  rfl

omit [DecidableEq M] [Fintype M] in

theorem mul_apply_repr (φ ψ : CartierDual S B) (b : B) {ι : Type*} (rep : Coalgebra.Repr S b ι) :
    (φ * ψ) b = ∑ i ∈ rep.index, φ (rep.left i) * ψ (rep.right i) := by
  rw [CartierDual.mul_apply, ← rep.eq, map_sum]
  simp only [LinearMap.coe_sum, Finset.sum_apply, TensorProduct.dualDistrib_apply, CartierDual.toDual_apply]

theorem comul_famLin (e : M → CartierDual S B)
    (hidem : ∀ m, IsIdempotentElem (e m)) (horth : ∀ a b, a ≠ b → e a * e b = 0) (b : B) :
    TensorProduct.map (famLin e) (famLin e) (Coalgebra.comul (R := S) b) =
      Coalgebra.comul (R := S) (famLin e b) := by
  classical
  let rep := Coalgebra.Repr.arbitrary S b

  rw [famLin_apply, map_sum]
  simp only [AddMonoidAlgebra.comul_single, CommSemiring.comul_apply, TensorProduct.map_tmul]

  conv_lhs => rw [← rep.eq]
  rw [map_sum]
  simp only [TensorProduct.map_tmul, famLin_apply, TensorProduct.sum_tmul, TensorProduct.tmul_sum]

  have key : ∀ a c : M, ∑ i ∈ rep.index,
      (AddMonoidAlgebra.single a (e a (rep.left i)) ⊗ₜ[S] AddMonoidAlgebra.single c (e c (rep.right i)) :
        AddMonoidAlgebra S M ⊗[S] AddMonoidAlgebra S M) =
      ((e a * e c) b) • (AddMonoidAlgebra.single a (1 : S) ⊗ₜ[S] AddMonoidAlgebra.single c (1 : S)) := by
    intro a c
    rw [mul_apply_repr (e a) (e c) b rep, Finset.sum_smul]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [← TensorProduct.smul_tmul_smul, AddMonoidAlgebra.smul_single, AddMonoidAlgebra.smul_single, smul_eq_mul,
      smul_eq_mul, mul_one, mul_one]
  rw [Finset.sum_comm]
  simp_rw [Finset.sum_comm (s := rep.index), key]

  refine Finset.sum_congr rfl fun a _ => ?_
  rw [Finset.sum_eq_single a]
  · rw [(hidem a).eq]
    change _ = AddMonoidAlgebra.single a (1 : S) ⊗ₜ[S] AddMonoidAlgebra.single a (e a b)
    rw [TensorProduct.smul_tmul', TensorProduct.smul_tmul, AddMonoidAlgebra.smul_single, smul_eq_mul, mul_one]
  · intro c _ hca
    first
      | rw [horth c a hca]
      | rw [horth a c (Ne.symm hca)]
    change (0 : B →ₗ[S] S) b • _ = 0
    rw [LinearMap.zero_apply, zero_smul]
  · intro ha; exact absurd (Finset.mem_univ a) ha

end TLGenL4e

theorem solution
    {S : Type u} [CommRing S] {B : Type v} [CommRing B] [Bialgebra S B] [Module.Finite S B] [Module.Free S B]
    (M : Type w) [Fintype M] [DecidableEq M]
    (e : M → CartierDual S B)
    (hidem : ∀ m, IsIdempotentElem (e m)) (horth : ∀ a b, a ≠ b → e a * e b = 0) (hsum : ∑ m, e m = 1) :
    ∃ f : B →ₗc[S] AddMonoidAlgebra S M, ∀ b : B, f b = ∑ m, AddMonoidAlgebra.single m (e m b) := by
  classical
  refine ⟨{ TLGenL4e.famLin e with
      counit_comp := ?_
      map_comp_comul := ?_ }, fun b => TLGenL4e.famLin_apply e b⟩
  · ext b
    exact TLGenL4e.counit_famLin e hsum b
  · ext b
    exact TLGenL4e.comul_famLin e hidem horth b
