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
namespace P2MW.S_LT_TwistedNorm_exists_sigmaConj_diagonal_of_mem_hyperbolicCell_of_normClassMap_eq

set_option autoImplicit false

namespace R4HypA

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

end NormRep

section A

variable {F L : Type*} [Field F] [Field L] [Algebra F L] [FiniteDimensional F L] [IsGalois F L]
  {σ : L ≃ₐ[F] L}

theorem det_diag_ne_zero {p q : L} (hp : p ≠ 0) (hq : q ≠ 0) :
    Matrix.det !![p, 0; 0, q] ≠ 0 := by
  simp [hp, hq]

theorem thmA (hgen : ∀ τ : L ≃ₐ[F] L, τ ∈ Subgroup.zpowers σ)
    (γ : GL (Fin 2) F) (hγ : γ ∈ AutomorphicForm.hyperbolicCell F) (δ : GL (Fin 2) L)
    (h : normClassMap hgen (SigmaConjClasses.mk σ δ) = ConjClasses.mk γ) :
    ∃ g : GL (Fin 2) L,
      ((g⁻¹ * δ * Matrix.GeneralLinearGroup.map (σ : L →+* L) g : GL (Fin 2) L) :
          Matrix (Fin 2) (Fin 2) L) 1 0 = 0 ∧
      ((g⁻¹ * δ * Matrix.GeneralLinearGroup.map (σ : L →+* L) g : GL (Fin 2) L) :
          Matrix (Fin 2) (Fin 2) L) 0 1 = 0 := by
  obtain ⟨a, b, hab, hchar⟩ := hγ
  set N := sigmaNormPow (Matrix.GeneralLinearGroup.map (σ : L →+* L)) (Module.finrank F L) δ with hNdef
  have hτ : ∀ x : L, (⇑(σ : L →+* L))^[Module.finrank F L] x = x := fun x =>
    iterate_finrank_apply_of_generator hgen x

  have hcharN : ((N : GL (Fin 2) L) : Matrix (Fin 2) (Fin 2) L).charpoly =
      (X - C (algebraMap F L a)) * (X - C (algebraMap F L b)) := by
    rw [hNdef, ← charpoly_normRep_map hgen δ, charpoly_normRep_eq_of_normClassMap_eq hgen h, hchar]
    simp only [Polynomial.map_mul, Polynomial.map_sub, Polynomial.map_X, Polynomial.map_C]
  set p := algebraMap F L a with hp
  set q := algebraMap F L b with hq
  have hpq : p ≠ q := fun e => hab ((algebraMap F L).injective e)

  have hdetN : ((N : GL (Fin 2) L) : Matrix (Fin 2) (Fin 2) L).det = p * q := by
    rw [Matrix.det_eq_sign_charpoly_coeff, hcharN]
    simp
  have hpq0 : p * q ≠ 0 := by
    rw [← hdetN]; exact (Matrix.isUnits_det_units _).ne_zero
  have hp0 : p ≠ 0 := left_ne_zero_of_mul hpq0
  have hq0 : q ≠ 0 := right_ne_zero_of_mul hpq0

  set D : GL (Fin 2) L := Matrix.GeneralLinearGroup.mkOfDetNeZero _ (det_diag_ne_zero hp0 hq0) with hDdef
  have hD : ((D : GL (Fin 2) L) : Matrix (Fin 2) (Fin 2) L) = !![p, 0; 0, q] := rfl
  have hcharD : ((D : GL (Fin 2) L) : Matrix (Fin 2) (Fin 2) L).charpoly = (X - C p) * (X - C q) := by
    rw [hD, charpoly_of_apply_one_zero_eq_zero _ (by simp)]
    simp

  have hNs : ∀ c : L, ((N : GL (Fin 2) L) : Matrix (Fin 2) (Fin 2) L) ≠ c • (1 : Matrix (Fin 2) (Fin 2) L) := by
    intro c hc
    have hc' : ((N : GL (Fin 2) L) : Matrix (Fin 2) (Fin 2) L).charpoly = (X - C c) * (X - C c) := by
      rw [hc, charpoly_of_apply_one_zero_eq_zero _ (by simp)]
      simp
    rw [hcharN] at hc'
    exact ne_of_X_sub_C_mul_eq hpq hc' rfl
  have hDs : ∀ c : L, ((D : GL (Fin 2) L) : Matrix (Fin 2) (Fin 2) L) ≠ c • (1 : Matrix (Fin 2) (Fin 2) L) := by
    intro c hc
    have h00 := congrFun (congrFun hc 0) 0
    have h11 := congrFun (congrFun hc 1) 1
    rw [hD] at h00 h11
    simp at h00 h11
    exact hpq (h00.trans h11.symm)

  have htr : ((N : GL (Fin 2) L) : Matrix (Fin 2) (Fin 2) L).trace =
      ((D : GL (Fin 2) L) : Matrix (Fin 2) (Fin 2) L).trace := by
    rw [Matrix.trace_eq_neg_charpoly_coeff, Matrix.trace_eq_neg_charpoly_coeff, hcharN, hcharD]
  have hdet : ((N : GL (Fin 2) L) : Matrix (Fin 2) (Fin 2) L).det =
      ((D : GL (Fin 2) L) : Matrix (Fin 2) (Fin 2) L).det := by
    rw [Matrix.det_eq_sign_charpoly_coeff, Matrix.det_eq_sign_charpoly_coeff, hcharN, hcharD]
  obtain ⟨Q, hQ⟩ := GL2.exists_conj_of_trace_eq_det_eq N D hNs hDs htr hdet

  refine ⟨Q, ?_⟩
  set δ' : GL (Fin 2) L := Q⁻¹ * δ * Matrix.GeneralLinearGroup.map (σ : L →+* L) Q with hδ'
  have hN' : sigmaNormPow (Matrix.GeneralLinearGroup.map (σ : L →+* L)) (Module.finrank F L) δ' = D := by
    rw [hδ', sigmaNormPow_sigmaConj_generalLinearGroup (n := Fin 2) hτ Q δ, ← hNdef, ← hQ]
  have hσD : Matrix.GeneralLinearGroup.map (σ : L →+* L) D = D := by
    ext i j
    rw [Matrix.GeneralLinearGroup.map_apply, hD]
    fin_cases i <;> fin_cases j <;> simp [hp, hq]
  have hcomm : D = δ'⁻¹ * D * δ' := by
    have := map_sigmaNormPow_generalLinearGroup (n := Fin 2) (σ := (σ : L →+* L)) hτ δ'
    rw [hN', hσD] at this
    exact this
  have hcomm' : (δ' : Matrix (Fin 2) (Fin 2) L) * (D : Matrix (Fin 2) (Fin 2) L) =
      (D : Matrix (Fin 2) (Fin 2) L) * (δ' : Matrix (Fin 2) (Fin 2) L) := by
    have h2 : δ' * D = D * δ' := by
      conv_lhs => rw [hcomm]
      group
    have := congrArg (fun g : GL (Fin 2) L => (g : Matrix (Fin 2) (Fin 2) L)) h2
    simpa only [Units.val_mul] using this
  have h10 := congrFun (congrFun hcomm' 1) 0
  have h01 := congrFun (congrFun hcomm' 0) 1
  rw [hD] at h10 h01
  simp [Matrix.mul_apply] at h10 h01

  have hqp : q - p ≠ 0 := sub_ne_zero.mpr (Ne.symm hpq)
  have hpq' : p - q ≠ 0 := sub_ne_zero.mpr hpq
  constructor
  · have : (δ' : Matrix (Fin 2) (Fin 2) L) 1 0 * (p - q) = 0 := by
      rw [mul_sub, h10, mul_comm, sub_self]
    exact (mul_eq_zero.mp this).resolve_right hpq'
  · have : (δ' : Matrix (Fin 2) (Fin 2) L) 0 1 * (q - p) = 0 := by
      rw [mul_sub, h01, mul_comm, sub_self]
    exact (mul_eq_zero.mp this).resolve_right hqp

end A

end R4HypA

theorem solution
    {F L : Type*} [Field F] [Field L] [Algebra F L] [FiniteDimensional F L] [IsGalois F L]
    {σ : L ≃ₐ[F] L} (hgen : ∀ τ : L ≃ₐ[F] L, τ ∈ Subgroup.zpowers σ)
    (γ : Matrix.GeneralLinearGroup (Fin 2) F) (hγ : γ ∈ AutomorphicForm.hyperbolicCell F)
    (δ : Matrix.GeneralLinearGroup (Fin 2) L)
    (h : LT.TwistedNorm.normClassMap hgen (LT.TwistedNorm.SigmaConjClasses.mk σ δ) = ConjClasses.mk γ) :
    ∃ g : Matrix.GeneralLinearGroup (Fin 2) L,
      ((g⁻¹ * δ * Matrix.GeneralLinearGroup.map (σ : L →+* L) g : Matrix.GeneralLinearGroup (Fin 2) L) :
          Matrix (Fin 2) (Fin 2) L) 1 0 = 0 ∧
      ((g⁻¹ * δ * Matrix.GeneralLinearGroup.map (σ : L →+* L) g : Matrix.GeneralLinearGroup (Fin 2) L) :
          Matrix (Fin 2) (Fin 2) L) 0 1 = 0 :=
  R4HypA.thmA hgen γ hγ δ h
