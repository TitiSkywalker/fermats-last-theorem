import Definitions.Def_ModularCurve_FullLevelJacobian
import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Quandle
import Mathlib.CategoryTheory.Limits.Sifted
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.ModelTheory.Order
import Mathlib.RingTheory.Coalgebra.CoassocSimps
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.TotallySplit
import Definitions.Def_ModularCurve_JZeroTateModule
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
namespace P2MW.S_FullLevelTate_eq_zero_of_forall_sum_baseChange_apply_eq_zero_of_baseChange_apply_eq_zero

set_option autoImplicit false

open scoped TensorProduct

namespace FullLevelTate
namespace C1ciiAux

variable {F : Type*} [Field F] {V X : Type*} [AddCommGroup V] [Module F V] [AddCommGroup X] [Module F X]
  {ι : Type*} (A : ι → Module.End F V) (sp : V →ₗ[F] X)
  (K : Type*) [CommRing K] [Algebra F K]

private def jointMap : V →ₗ[F] X × (ι → V) := sp.prod (LinearMap.pi A)

private theorem jointMap_injective (h : ∀ v : V, (∀ i, A i v = 0) → sp v = 0 → v = 0) :
    Function.Injective (jointMap A sp) := by
  rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
  intro v hv
  have h1 : sp v = 0 := congr_arg Prod.fst hv
  have h2 : (fun i => A i v) = 0 := congr_arg Prod.snd hv
  exact h v (fun i => congr_fun h2 i) h1

private theorem eq_sum_of_baseChange_proj [Fintype ι] [DecidableEq ι] (y : K ⊗[F] (X × (ι → V))) :
    y = (LinearMap.inl F X (ι → V)).baseChange K ((LinearMap.fst F X (ι → V)).baseChange K y) +
      ∑ i, (LinearMap.inr F X (ι → V) ∘ₗ LinearMap.single F (fun _ : ι => V) i).baseChange K
        ((LinearMap.proj i ∘ₗ LinearMap.snd F X (ι → V)).baseChange K y) := by
  induction y using TensorProduct.induction_on with
  | zero => simp
  | tmul k m =>
      simp only [LinearMap.baseChange_tmul, LinearMap.comp_apply, LinearMap.fst_apply, LinearMap.snd_apply,
        LinearMap.proj_apply, LinearMap.inl_apply, LinearMap.inr_apply, LinearMap.coe_single]
      rw [← TensorProduct.tmul_sum, ← TensorProduct.tmul_add]
      congr 1
      refine Prod.ext ?_ ?_ <;> simp [Prod.fst_sum, Prod.snd_sum, Finset.univ_sum_single]
  | add y z hy hz =>
      conv_lhs => rw [hy, hz]
      simp only [map_add, Finset.sum_add_distrib]
      abel

private theorem eq_zero_of_forall_baseChange_apply_eq_zero [Finite ι]
    (h : ∀ v : V, (∀ i, A i v = 0) → sp v = 0 → v = 0)
    (y : K ⊗[F] V) (hA : ∀ i, (A i).baseChange K y = 0) (hsp : sp.baseChange K y = 0) : y = 0 := by
  classical
  cases nonempty_fintype ι
  have hinj : Function.Injective ((jointMap A sp).baseChange K) := by
    rw [LinearMap.baseChange_eq_ltensor]
    exact Module.Flat.lTensor_preserves_injective_linearMap _ (jointMap_injective A sp h)
  apply hinj
  rw [map_zero, eq_sum_of_baseChange_proj K ((jointMap A sp).baseChange K y)]
  have e1 : (LinearMap.fst F X (ι → V)).baseChange K ((jointMap A sp).baseChange K y) = 0 := by
    rw [← LinearMap.comp_apply, ← LinearMap.baseChange_comp, jointMap, LinearMap.fst_prod, hsp]
  have e2 : ∀ i, (LinearMap.proj i ∘ₗ LinearMap.snd F X (ι → V)).baseChange K
      ((jointMap A sp).baseChange K y) = 0 := by
    intro i
    rw [← LinearMap.comp_apply, ← LinearMap.baseChange_comp, jointMap, LinearMap.comp_assoc,
      LinearMap.snd_prod, LinearMap.proj_pi, hA]
  simp [e1, e2]

private theorem baseChange_finset_sum {R : Type*} [CommSemiring R] (A' : Type*) [Semiring A'] [Algebra R A']
    {M N : Type*} [AddCommMonoid M] [Module R M] [AddCommMonoid N] [Module R N]
    {κ : Type*} (s : Finset κ) (f : κ → M →ₗ[R] N) :
    (∑ i ∈ s, f i).baseChange A' = ∑ i ∈ s, (f i).baseChange A' :=
  map_sum (LinearMap.baseChangeHom R A' M N) f s

end FullLevelTate.C1ciiAux

theorem solution
    (q : ℕ) [Fact q.Prime] (M' : ℕ) (lam : ℕ) [Fact lam.Prime] (X : Type) [AddCommGroup X] [Module ℚ_[lam] X]
    (sp₀ : ModularCurve.RationalTateModule lam (ModularCurve.FullLevel.Jac q M') →ₗ[ℚ_[lam]] X)
    (K : Type) [CommRing K] [Algebra ℚ_[lam] K] :
    (∀ v : ModularCurve.RationalTateModule lam (ModularCurve.FullLevel.Jac q M'),
        (∀ g : CuspidalType.GL2 q,
          (∑ t : ZMod q, (ModularCurve.FullLevel.tateGL2 q M' lam (CuspidalType.unipotent q t)).baseChange ℚ_[lam] *
              (ModularCurve.FullLevel.tateGL2 q M' lam g).baseChange ℚ_[lam]) v = 0) →
        sp₀ v = 0 → v = 0) →
      ∀ v' : K ⊗[ℚ_[lam]] ModularCurve.RationalTateModule lam (ModularCurve.FullLevel.Jac q M'),
        (∀ g : CuspidalType.GL2 q,
          (∑ t : ZMod q,
            ((ModularCurve.FullLevel.tateGL2 q M' lam (CuspidalType.unipotent q t)).baseChange ℚ_[lam]).baseChange K *
              ((ModularCurve.FullLevel.tateGL2 q M' lam g).baseChange ℚ_[lam]).baseChange K) v' = 0) →
          sp₀.baseChange K v' = 0 → v' = 0 := by
  intro h v' hA hsp
  refine FullLevelTate.C1ciiAux.eq_zero_of_forall_baseChange_apply_eq_zero
    (fun g : CuspidalType.GL2 q =>
      ∑ t : ZMod q, (ModularCurve.FullLevel.tateGL2 q M' lam (CuspidalType.unipotent q t)).baseChange ℚ_[lam] *
        (ModularCurve.FullLevel.tateGL2 q M' lam g).baseChange ℚ_[lam])
    sp₀ K h v' (fun g => ?_) hsp
  rw [FullLevelTate.C1ciiAux.baseChange_finset_sum]
  simp_rw [LinearMap.baseChange_mul]
  exact hA g
