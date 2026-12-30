module
public import Definitions.Def_TwistedNormClasses
public import Definitions.Def_AutomorphicForm_GL2ConjugacyCells
import Lean.Compiler.LCNF.Main
import Lean.Elab.AssertExists
import Lean.Elab.BinderPredicates
import Lean.Elab.BuiltinCommand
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
import Lean.Elab.BuiltinTerm
import Lean.Elab.CheckTactic
import Lean.Elab.Command.WithWeakNamespace
import Lean.Elab.ConfigEval.Builtins
import Lean.Elab.Declaration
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
import Lean.Elab.Tactic.Calc
import Lean.Elab.Tactic.Cbv
import Lean.Elab.Tactic.CbvSimproc
import Lean.Elab.Tactic.Classical
import Lean.Elab.Tactic.Congr
import Lean.Elab.Tactic.Conv.Cbv
import Lean.Elab.Tactic.Conv.Change
import Lean.Elab.Tactic.Conv.Congr
import Lean.Elab.Tactic.Conv.Delta
import Lean.Elab.Tactic.Conv.Lets
import Lean.Elab.Tactic.Conv.Pattern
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
import Lean.Elab.Tactic.Ext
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
import Lean.Elab.Tactic.Omega.Frontend
import Lean.Elab.Tactic.RCases
import Lean.Elab.Tactic.Repeat
import Lean.Elab.Tactic.Rewrites
import Lean.Elab.Tactic.Rfl
import Lean.Elab.Tactic.Show
import Lean.Elab.Tactic.ShowTerm
import Lean.Elab.Tactic.SimpArith
import Lean.Elab.Tactic.Simpa
import Lean.Elab.Tactic.Simproc
import Lean.Elab.Tactic.SolveByElim
import Lean.Elab.Tactic.Symm
import Lean.Elab.Time
import Lean.Linter.EnvLinter.Frontend
import Std.Sync.Channel
import Lean.Compiler.LCNF.CompilerM
import Lean.Elab.BuiltinDo.Basic
import Lean.Elab.BuiltinDo.Forward
import Lean.Elab.Calc
import Lean.Elab.MutualDef
import Lean.Elab.MutualInductive
import Lean.Elab.Notation
import Lean.Elab.StructInstHint
import Lean.Elab.Tactic.BVDecide.BVCheck
import Lean.Elab.Tactic.Change
import Lean.Elab.Tactic.Conv.Simp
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
import Lean.Elab.Tactic.Induction
import Lean.Elab.Tactic.Lets
import Lean.Elab.Tactic.Omega.Core
import Lean.Elab.Tactic.Unfold
import Lean.Linter.EnvLinter.Basic
import Lean.Linter.MissingDocs
import Lean.Meta.CheckTactic
import Lean.Meta.Tactic
import Lean.Meta.Tactic.Cbv.CbvSimproc
import Lean.Server.CodeActions.Attr
import Std.Async.IO
import Aesop.Tree.Data
import Batteries.Tactic.OpenPrivate
import Std.Time.DateTime.PlainDateTime
import Std.Time.Zoned.TimeZone
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_LT_TwistedNorm_exists_mem_hyperbolicCell_and_normClassMap_eq_iff_norm_div_ne_one

set_option autoImplicit false

namespace R4HypB

open Matrix Polynomial LT.TwistedNorm

section Poly

variable {K : Type*} [Field K]

theorem ne_of_X_sub_C_mul_eq {a b c d : K} (hab : a ≠ b)
    (h : (X - C a) * (X - C b) = (X - C c) * (X - C d)) : c ≠ d := by
  intro hcd
  subst hcd
  have ha := congrArg (Polynomial.eval a) h
  have hb := congrArg (Polynomial.eval b) h
  simp only [eval_mul, eval_sub, eval_X, eval_C, sub_self, zero_mul, mul_zero] at ha hb
  have ha' : a - c = 0 := by
    rcases mul_eq_zero.mp ha.symm with h1 | h1 <;> exact h1
  have hb' : b - c = 0 := by
    rcases mul_eq_zero.mp hb.symm with h1 | h1 <;> exact h1
  exact hab (by rw [sub_eq_zero] at ha' hb'; rw [ha', hb'])

theorem charpoly_of_apply_one_zero_eq_zero (M : Matrix (Fin 2) (Fin 2) K) (h : M 1 0 = 0) :
    M.charpoly = (X - C (M 0 0)) * (X - C (M 1 1)) := by
  rw [Matrix.charpoly_fin_two, Matrix.trace_fin_two, Matrix.det_fin_two, h, mul_zero, sub_zero,
    map_add, map_mul]
  ring

end Poly

section Galois

variable {F L : Type*} [Field F] [Field L] [Algebra F L] [FiniteDimensional F L] [IsGalois F L]
  {σ : L ≃ₐ[F] L}

theorem prod_range_iterate_eq_algebraMap_norm (hgen : ∀ τ : L ≃ₐ[F] L, τ ∈ Subgroup.zpowers σ)
    (a : L) :
    ∏ i ∈ Finset.range (Module.finrank F L), (⇑σ)^[i] a = algebraMap F L (Algebra.norm F a) := by
  rw [Algebra.norm_eq_prod_automorphisms, prod_algEquiv_eq_prod_range_of_generator hgen]
  refine Finset.prod_congr rfl fun i _ => ?_
  rw [AlgEquiv.coe_pow]

end Galois

section TriangularNorm

variable {L : Type*} [Field L] (τ : L →+* L)

theorem mul_apply_of_upper (P Q : GL (Fin 2) L)
    (hP : (P : Matrix (Fin 2) (Fin 2) L) 1 0 = 0) (hQ : (Q : Matrix (Fin 2) (Fin 2) L) 1 0 = 0) :
    ((P * Q : GL (Fin 2) L) : Matrix (Fin 2) (Fin 2) L) 1 0 = 0 ∧
    ((P * Q : GL (Fin 2) L) : Matrix (Fin 2) (Fin 2) L) 0 0 =
        (P : Matrix (Fin 2) (Fin 2) L) 0 0 * (Q : Matrix (Fin 2) (Fin 2) L) 0 0 ∧
    ((P * Q : GL (Fin 2) L) : Matrix (Fin 2) (Fin 2) L) 1 1 =
        (P : Matrix (Fin 2) (Fin 2) L) 1 1 * (Q : Matrix (Fin 2) (Fin 2) L) 1 1 := by
  refine ⟨?_, ?_, ?_⟩ <;>
    simp [Units.val_mul, Matrix.mul_apply, hP, hQ]

theorem map_apply_entries (δ : GL (Fin 2) L) (i j : Fin 2) (k : ℕ) :
    (((Matrix.GeneralLinearGroup.map (n := Fin 2) τ)^[k] δ : GL (Fin 2) L) :
        Matrix (Fin 2) (Fin 2) L) i j = (⇑τ)^[k] ((δ : Matrix (Fin 2) (Fin 2) L) i j) :=
  iterate_generalLinearGroup_map_apply τ k δ i j

theorem sigmaPartialNorm_upper (δ : GL (Fin 2) L) (hδ : (δ : Matrix (Fin 2) (Fin 2) L) 1 0 = 0)
    (r : ℕ) :
    ((sigmaPartialNorm (Matrix.GeneralLinearGroup.map τ) δ r : GL (Fin 2) L) :
        Matrix (Fin 2) (Fin 2) L) 1 0 = 0 ∧
    ((sigmaPartialNorm (Matrix.GeneralLinearGroup.map τ) δ r : GL (Fin 2) L) :
        Matrix (Fin 2) (Fin 2) L) 0 0 = ∏ i ∈ Finset.range r, (⇑τ)^[i] ((δ : Matrix (Fin 2) (Fin 2) L) 0 0) ∧
    ((sigmaPartialNorm (Matrix.GeneralLinearGroup.map τ) δ r : GL (Fin 2) L) :
        Matrix (Fin 2) (Fin 2) L) 1 1 = ∏ i ∈ Finset.range r, (⇑τ)^[i] ((δ : Matrix (Fin 2) (Fin 2) L) 1 1) := by
  induction r with
  | zero =>
      simp [sigmaPartialNorm_zero]
  | succ r ih =>
      obtain ⟨ih10, ih00, ih11⟩ := ih
      have hQ : (((Matrix.GeneralLinearGroup.map (n := Fin 2) τ)^[r] δ : GL (Fin 2) L) :
          Matrix (Fin 2) (Fin 2) L) 1 0 = 0 := by
        rw [map_apply_entries, hδ]
        exact Function.iterate_fixed (map_zero _) _
      obtain ⟨h10, h00, h11⟩ := mul_apply_of_upper
        (sigmaPartialNorm (Matrix.GeneralLinearGroup.map τ) δ r)
        ((Matrix.GeneralLinearGroup.map (n := Fin 2) τ)^[r] δ) ih10 hQ
      rw [sigmaPartialNorm_succ]
      refine ⟨h10, ?_, ?_⟩
      · rw [h00, ih00, map_apply_entries, Finset.prod_range_succ]
      · rw [h11, ih11, map_apply_entries, Finset.prod_range_succ]

end TriangularNorm

section NormRep

variable {F L : Type*} [Field F] [Field L] [Algebra F L] [FiniteDimensional F L] [IsGalois F L]
  {σ : L ≃ₐ[F] L}

theorem charpoly_normRep_map (hgen : ∀ τ : L ≃ₐ[F] L, τ ∈ Subgroup.zpowers σ) (δ : GL (Fin 2) L) :
    ((normRep hgen δ : GL (Fin 2) F) : Matrix (Fin 2) (Fin 2) F).charpoly.map (algebraMap F L) =
      ((sigmaNormPow (Matrix.GeneralLinearGroup.map (σ : L →+* L)) (Module.finrank F L) δ :
          GL (Fin 2) L) : Matrix (Fin 2) (Fin 2) L).charpoly := by
  obtain ⟨P, hP⟩ := isNormRep_normRep hgen δ
  exact charpoly_map_eq_charpoly_of_conj_eq_map hP

theorem charpoly_normRep_eq_of_normClassMap_eq (hgen : ∀ τ : L ≃ₐ[F] L, τ ∈ Subgroup.zpowers σ)
    {δ : GL (Fin 2) L} {γ : GL (Fin 2) F}
    (h : normClassMap hgen (SigmaConjClasses.mk σ δ) = ConjClasses.mk γ) :
    ((normRep hgen δ : GL (Fin 2) F) : Matrix (Fin 2) (Fin 2) F).charpoly =
      ((γ : GL (Fin 2) F) : Matrix (Fin 2) (Fin 2) F).charpoly := by
  rw [normClassMap_mk, ConjClasses.mk_eq_mk_iff_isConj, isConj_iff] at h
  obtain ⟨c, hc⟩ := h
  rw [← hc, Units.val_mul, Units.val_mul, Matrix.coe_units_inv]
  exact (Matrix.charpoly_units_conj c _).symm

theorem charpoly_sigmaNormPow_of_upper (hgen : ∀ τ : L ≃ₐ[F] L, τ ∈ Subgroup.zpowers σ)
    (δ : GL (Fin 2) L) (hδ : (δ : Matrix (Fin 2) (Fin 2) L) 1 0 = 0) :
    ((sigmaNormPow (Matrix.GeneralLinearGroup.map (σ : L →+* L)) (Module.finrank F L) δ :
          GL (Fin 2) L) : Matrix (Fin 2) (Fin 2) L).charpoly =
      (X - C (algebraMap F L (Algebra.norm F ((δ : Matrix (Fin 2) (Fin 2) L) 0 0)))) *
        (X - C (algebraMap F L (Algebra.norm F ((δ : Matrix (Fin 2) (Fin 2) L) 1 1)))) := by
  obtain ⟨h10, h00, h11⟩ := sigmaPartialNorm_upper (σ : L →+* L) δ hδ (Module.finrank F L)
  rw [sigmaNormPow_def, charpoly_of_apply_one_zero_eq_zero _ h10, h00, h11]
  have e : ∀ a : L, ∏ i ∈ Finset.range (Module.finrank F L), (⇑(σ : L →+* L))^[i] a =
      algebraMap F L (Algebra.norm F a) := fun a =>
    prod_range_iterate_eq_algebraMap_norm hgen a
  rw [e, e]

end NormRep

section B

variable {F L : Type*} [Field F] [Field L] [Algebra F L] [FiniteDimensional F L] [IsGalois F L]
  {σ : L ≃ₐ[F] L}

theorem entries_ne_zero_of_upper (δ : GL (Fin 2) L) (hδ : (δ : Matrix (Fin 2) (Fin 2) L) 1 0 = 0) :
    (δ : Matrix (Fin 2) (Fin 2) L) 0 0 ≠ 0 ∧ (δ : Matrix (Fin 2) (Fin 2) L) 1 1 ≠ 0 := by
  have hdet := Matrix.isUnits_det_units δ
  rw [Matrix.det_fin_two, hδ, mul_zero, sub_zero] at hdet
  have hne := hdet.ne_zero
  exact ⟨left_ne_zero_of_mul hne, right_ne_zero_of_mul hne⟩

theorem thmB (hgen : ∀ τ : L ≃ₐ[F] L, τ ∈ Subgroup.zpowers σ)
    (δ : GL (Fin 2) L) (hδ : (δ : Matrix (Fin 2) (Fin 2) L) 1 0 = 0) :
    (∃ γ : GL (Fin 2) F, γ ∈ AutomorphicForm.hyperbolicCell F ∧
        normClassMap hgen (SigmaConjClasses.mk σ δ) = ConjClasses.mk γ) ↔
      Algebra.norm F ((δ : Matrix (Fin 2) (Fin 2) L) 0 0 / (δ : Matrix (Fin 2) (Fin 2) L) 1 1) ≠ 1 := by
  obtain ⟨ha0, hd0⟩ := entries_ne_zero_of_upper δ hδ
  set na := Algebra.norm F ((δ : Matrix (Fin 2) (Fin 2) L) 0 0) with hna
  set nd := Algebra.norm F ((δ : Matrix (Fin 2) (Fin 2) L) 1 1) with hnd
  have hnd0 : nd ≠ 0 := Algebra.norm_ne_zero_iff.mpr hd0

  have hrep : ((normRep hgen δ : GL (Fin 2) F) : Matrix (Fin 2) (Fin 2) F).charpoly =
      (X - C na) * (X - C nd) := by
    apply Polynomial.map_injective (algebraMap F L) (algebraMap F L).injective
    rw [charpoly_normRep_map hgen δ, charpoly_sigmaNormPow_of_upper hgen δ hδ]
    simp only [Polynomial.map_mul, Polynomial.map_sub, Polynomial.map_X, Polynomial.map_C]
    rfl
  have hdiv : Algebra.norm F ((δ : Matrix (Fin 2) (Fin 2) L) 0 0 / (δ : Matrix (Fin 2) (Fin 2) L) 1 1)
      = na / nd := by
    rw [div_eq_mul_inv, map_mul, Algebra.norm_inv, ← div_eq_mul_inv]
  constructor
  · rintro ⟨γ, hγ, hclass⟩
    obtain ⟨a, b, hab, hchar⟩ := hγ
    rw [← charpoly_normRep_eq_of_normClassMap_eq hgen hclass, hrep] at hchar
    have hnn : na ≠ nd := ne_of_X_sub_C_mul_eq hab hchar.symm
    rw [hdiv]
    intro h1
    apply hnn
    rw [div_eq_one_iff_eq hnd0] at h1
    exact h1
  · intro hN
    rw [hdiv] at hN
    have hnn : na ≠ nd := by
      intro h; apply hN; rw [h, div_self hnd0]
    refine ⟨normRep hgen δ, ⟨na, nd, hnn, hrep⟩, normClassMap_mk hgen δ⟩

end B

end R4HypB

theorem solution
    {F L : Type*} [Field F] [Field L] [Algebra F L] [FiniteDimensional F L] [IsGalois F L]
    {σ : L ≃ₐ[F] L} (hgen : ∀ τ : L ≃ₐ[F] L, τ ∈ Subgroup.zpowers σ)
    (δ : Matrix.GeneralLinearGroup (Fin 2) L) (hδ : (δ : Matrix (Fin 2) (Fin 2) L) 1 0 = 0) :
    (∃ γ : Matrix.GeneralLinearGroup (Fin 2) F, γ ∈ AutomorphicForm.hyperbolicCell F ∧
        LT.TwistedNorm.normClassMap hgen (LT.TwistedNorm.SigmaConjClasses.mk σ δ) = ConjClasses.mk γ) ↔
      Algebra.norm F ((δ : Matrix (Fin 2) (Fin 2) L) 0 0 / (δ : Matrix (Fin 2) (Fin 2) L) 1 1) ≠ 1 :=
  R4HypB.thmB hgen δ hδ
