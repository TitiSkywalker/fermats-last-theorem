import Mathlib.Algebra.Azumaya.Basic
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace.ResidueField
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.TotallySplit
import Mathlib
import Definitions.Def_MvFormalGroup_NegV2
import Definitions.Def_CerednikDrinfeld_SpecialFormalModule
import Definitions.Def_CerednikDrinfeld_FormalUpperHalfPlaneDatum
import Definitions.Def_CerednikDrinfeld_DrinfeldQuadruple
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
namespace P2MW.S_CerednikDrinfeld_FormalOmega_hasDetIndex_of_forall_mem_iff_exists_mulVec_eq_pow_smul

set_option autoImplicit false

open CerednikDrinfeld CerednikDrinfeld.SpecialFormal CerednikDrinfeld.FormalOmega

open scoped PadicInt Padic

namespace LIBody

open Matrix LT.LatticeTree

variable {p : ℕ} [Fact p.Prime]

noncomputable def up (w : Fin 2 → ℤ_[p]) : Fin 2 → ℚ_[p] := fun i => ((w i : ℤ_[p]) : ℚ_[p])

theorem up_eq_comp (w : Fin 2 → ℤ_[p]) : up w = (algebraMap ℤ_[p] ℚ_[p]) ∘ w := by
  funext i; simp [up, PadicInt.algebraMap_apply]

theorem up_smul (a : ℤ_[p]) (w : Fin 2 → ℤ_[p]) : up (a • w) = (a : ℚ_[p]) • up w := by
  funext i; simp [up]

theorem mem_stdLattice_iff (v : Fin 2 → ℚ_[p]) :
    v ∈ stdLattice ℤ_[p] ℚ_[p] ↔ ∃ w : Fin 2 → ℤ_[p], v = up w := by
  rw [mem_stdLattice]
  constructor
  · intro hv
    choose w hw using hv
    refine ⟨w, ?_⟩
    funext i; simp [up, ← hw i, PadicInt.algebraMap_apply]
  · rintro ⟨w, rfl⟩ i
    exact ⟨w i, by simp [up, PadicInt.algebraMap_apply]⟩

theorem up_mem_stdLattice (w : Fin 2 → ℤ_[p]) : up w ∈ stdLattice ℤ_[p] ℚ_[p] :=
  (mem_stdLattice_iff _).2 ⟨w, rfl⟩

noncomputable def upM (γ : Matrix (Fin 2) (Fin 2) ℤ_[p]) : Matrix (Fin 2) (Fin 2) ℚ_[p] :=
  γ.map (algebraMap ℤ_[p] ℚ_[p])

theorem upM_mulVec (γ : Matrix (Fin 2) (Fin 2) ℤ_[p]) (w : Fin 2 → ℤ_[p]) :
    upM γ *ᵥ up w = up (γ *ᵥ w) := by
  funext i
  rw [up_eq_comp, up_eq_comp, Function.comp_apply, RingHom.map_mulVec]
  rfl

theorem upM_det (γ : Matrix (Fin 2) (Fin 2) ℤ_[p]) : (upM γ).det = (γ.det : ℚ_[p]) := by
  have := RingHom.map_det (algebraMap ℤ_[p] ℚ_[p]) γ
  rw [RingHom.mapMatrix_apply, PadicInt.algebraMap_apply] at this
  exact this.symm

theorem upM_adjugate (γ : Matrix (Fin 2) (Fin 2) ℤ_[p]) : (upM γ).adjugate = upM γ.adjugate := by
  have := RingHom.map_adjugate (algebraMap ℤ_[p] ℚ_[p]) γ
  simpa [upM, RingHom.mapMatrix_apply] using this.symm

theorem p_ne_zero : (p : ℚ_[p]) ≠ 0 := by exact_mod_cast (Fact.out : p.Prime).ne_zero

theorem ppow_ne_zero (n : ℕ) : (p : ℚ_[p]) ^ n ≠ 0 := pow_ne_zero _ p_ne_zero

theorem clause_iff (γ : Matrix (Fin 2) (Fin 2) ℤ_[p]) (u : ℤ_[p]ˣ) (e h : ℕ)
    (hγ : γ.det = (u : ℤ_[p]) * (p : ℤ_[p]) ^ h) (v : Fin 2 → ℚ_[p]) :
    (∃ (m : ℕ) (w c : Fin 2 → ℤ_[p]),
        (p : ℚ_[p]) ^ m • v = (fun i => ((w i : ℤ_[p]) : ℚ_[p])) ∧
          γ.mulVec w = (p : ℤ_[p]) ^ (e + m) • c) ↔
      ∃ c : Fin 2 → ℤ_[p], upM γ *ᵥ v = (p : ℚ_[p]) ^ e • up c := by
  constructor
  · rintro ⟨m, w, c, hv, hw⟩
    refine ⟨c, ?_⟩
    have h1 : upM γ *ᵥ ((p : ℚ_[p]) ^ m • v) = (p : ℚ_[p]) ^ m • ((p : ℚ_[p]) ^ e • up c) := by
      rw [show (fun i => ((w i : ℤ_[p]) : ℚ_[p])) = up w from rfl] at hv
      rw [hv, upM_mulVec, show γ *ᵥ w = γ.mulVec w from rfl, hw, up_smul, smul_smul]
      congr 1
      push_cast
      ring
    rw [Matrix.mulVec_smul] at h1
    exact smul_right_injective _ (ppow_ne_zero m) h1
  · rintro ⟨c, hc⟩

    refine ⟨h, ((u⁻¹ : ℤ_[p]ˣ) : ℤ_[p]) • ((p : ℤ_[p]) ^ e • (γ.adjugate *ᵥ c)), c, ?_, ?_⟩
    ·
      have h1 : (upM γ).adjugate *ᵥ (upM γ *ᵥ v) = (p : ℚ_[p]) ^ e • up (γ.adjugate *ᵥ c) := by
        rw [hc, Matrix.mulVec_smul, upM_adjugate, upM_mulVec]
      rw [Matrix.mulVec_mulVec, Matrix.adjugate_mul, Matrix.smul_mulVec, Matrix.one_mulVec,
        upM_det, hγ] at h1

      change (p : ℚ_[p]) ^ h • v = up _
      rw [up_smul, up_smul]
      have hu : ((u : ℤ_[p]) : ℚ_[p]) * (((u⁻¹ : ℤ_[p]ˣ) : ℤ_[p]) : ℚ_[p]) = 1 := by
        rw [← PadicInt.coe_mul, Units.mul_inv, PadicInt.coe_one]
      have hu' : (((u⁻¹ : ℤ_[p]ˣ) : ℤ_[p]) : ℚ_[p]) * ((u : ℤ_[p]) : ℚ_[p]) = 1 := by
        rw [mul_comm]; exact hu
      have h2 := congrArg (fun x => (((u⁻¹ : ℤ_[p]ˣ) : ℤ_[p]) : ℚ_[p]) • x) h1
      simp only [smul_smul] at h2
      rw [PadicInt.coe_mul, ← mul_assoc, hu', one_mul, PadicInt.coe_pow, PadicInt.coe_natCast] at h2
      rw [h2, PadicInt.coe_pow, PadicInt.coe_natCast, smul_smul]
    ·
      rw [Matrix.mulVec_smul, Matrix.mulVec_smul, Matrix.mulVec_mulVec, Matrix.mul_adjugate,
        Matrix.smul_mulVec, Matrix.one_mulVec, hγ, smul_smul, smul_smul, pow_add]
      congr 1
      have hu : ((u⁻¹ : ℤ_[p]ˣ) : ℤ_[p]) * (u : ℤ_[p]) = 1 := Units.inv_mul _
      linear_combination ((p : ℤ_[p]) ^ e * (p : ℤ_[p]) ^ h) * hu

noncomputable def γGL (γ : Matrix (Fin 2) (Fin 2) ℤ_[p]) (hdet : (upM γ).det ≠ 0) : GL (Fin 2) ℚ_[p] :=
  Matrix.GeneralLinearGroup.mkOfDetNeZero (upM γ) hdet

noncomputable def sGL (e : ℕ) : GL (Fin 2) ℚ_[p] :=
  Matrix.GeneralLinearGroup.mkOfDetNeZero ((p : ℚ_[p]) ^ e • (1 : Matrix (Fin 2) (Fin 2) ℚ_[p]))
    (by rw [Matrix.det_smul, Matrix.det_one, mul_one]; exact pow_ne_zero _ (ppow_ne_zero e))

end LIBody

open LIBody Matrix LT.LatticeTree in
theorem solution
    (p : ℕ) [Fact p.Prime] (γ : Matrix (Fin 2) (Fin 2) ℤ_[p]) (u : ℤ_[p]ˣ) (e h : ℕ)
    (hγ : γ.det = (u : ℤ_[p]) * (p : ℤ_[p]) ^ h)
    (N : Submodule ℤ_[p] (Fin 2 → ℚ_[p]))
    (hN : ∀ v : Fin 2 → ℚ_[p], v ∈ N ↔
      ∃ (m : ℕ) (w c : Fin 2 → ℤ_[p]),
        (p : ℚ_[p]) ^ m • v = (fun i => ((w i : ℤ_[p]) : ℚ_[p])) ∧
          γ.mulVec w = (p : ℤ_[p]) ^ (e + m) • c) :
    FormalOmega.HasDetIndex (K := ℚ_[p]) (p : ℤ_[p]) N (2 * (e : ℤ) - (h : ℤ)) := by
  classical

  have hu0 : ((u : ℤ_[p]) : ℚ_[p]) ≠ 0 := by
    rw [PadicInt.coe_ne_zero]; exact u.ne_zero
  have hdet : (upM γ).det = ((u : ℤ_[p]) : ℚ_[p]) * (p : ℚ_[p]) ^ h := by
    rw [upM_det, hγ, PadicInt.coe_mul, PadicInt.coe_pow, PadicInt.coe_natCast]
  have hdet0 : (upM γ).det ≠ 0 := by rw [hdet]; exact mul_ne_zero hu0 (ppow_ne_zero h)
  set G : GL (Fin 2) ℚ_[p] := γGL γ hdet0 with hG
  have hGval : (G : Matrix (Fin 2) (Fin 2) ℚ_[p]) = upM γ := by
    rw [hG]; rfl
  set g : GL (Fin 2) ℚ_[p] := sGL e * G⁻¹ with hg

  have hmem : ∀ v : Fin 2 → ℚ_[p], v ∈ N ↔ ∃ c : Fin 2 → ℤ_[p], upM γ *ᵥ v = (p : ℚ_[p]) ^ e • up c :=
    fun v => (hN v).trans (clause_iff γ u e h hγ v)
  refine ⟨g, ?_, u⁻¹, ?_⟩
  ·
    ext v
    rw [mem_latticeMap, hmem]
    have hsval : ((sGL (p := p) e : GL (Fin 2) ℚ_[p]) : Matrix (Fin 2) (Fin 2) ℚ_[p]) =
        (p : ℚ_[p]) ^ e • 1 := rfl
    have hgmul : ∀ x, (g : Matrix (Fin 2) (Fin 2) ℚ_[p]) *ᵥ x =
        (p : ℚ_[p]) ^ e • (((G⁻¹ : GL (Fin 2) ℚ_[p]) : Matrix (Fin 2) (Fin 2) ℚ_[p]) *ᵥ x) := by
      intro x
      rw [hg, Matrix.GeneralLinearGroup.coe_mul, ← Matrix.mulVec_mulVec, hsval, Matrix.smul_mulVec,
        Matrix.one_mulVec]
    have hGG : upM γ * (((G⁻¹ : GL (Fin 2) ℚ_[p]) : Matrix (Fin 2) (Fin 2) ℚ_[p])) = 1 := by
      rw [← hGval, ← Matrix.GeneralLinearGroup.coe_mul, mul_inv_cancel, Matrix.GeneralLinearGroup.coe_one]
    have hGG' : (((G⁻¹ : GL (Fin 2) ℚ_[p]) : Matrix (Fin 2) (Fin 2) ℚ_[p])) * upM γ = 1 := by
      rw [← hGval, ← Matrix.GeneralLinearGroup.coe_mul, inv_mul_cancel, Matrix.GeneralLinearGroup.coe_one]
    constructor
    · rintro ⟨w, hw, rfl⟩
      obtain ⟨c, rfl⟩ := (mem_stdLattice_iff w).1 hw
      refine ⟨c, ?_⟩
      rw [hgmul, Matrix.mulVec_smul, Matrix.mulVec_mulVec, hGG, Matrix.one_mulVec]
    · rintro ⟨c, hc⟩
      refine ⟨up c, up_mem_stdLattice c, ?_⟩
      have := congrArg (fun x => (((G⁻¹ : GL (Fin 2) ℚ_[p]) : Matrix (Fin 2) (Fin 2) ℚ_[p])) *ᵥ x) hc
      simp only [Matrix.mulVec_mulVec, hGG', Matrix.one_mulVec, Matrix.mulVec_smul] at this
      rw [hgmul, ← this]
  ·
    rw [hg, map_mul, map_inv, Units.val_mul, Units.val_inv_eq_inv_val,
      Matrix.GeneralLinearGroup.val_det_apply, Matrix.GeneralLinearGroup.val_det_apply, hGval, hdet]
    have hsval : ((sGL (p := p) e : GL (Fin 2) ℚ_[p]) : Matrix (Fin 2) (Fin 2) ℚ_[p]) =
        (p : ℚ_[p]) ^ e • 1 := rfl
    rw [hsval, Matrix.det_smul, Matrix.det_one, mul_one, Fintype.card_fin]
    rw [PadicInt.algebraMap_apply, PadicInt.algebraMap_apply]
    have hu1 : (((u⁻¹ : ℤ_[p]ˣ) : ℤ_[p]) : ℚ_[p]) = (((u : ℤ_[p]) : ℚ_[p]))⁻¹ :=
      eq_inv_of_mul_eq_one_left (by rw [← PadicInt.coe_mul, Units.inv_mul, PadicInt.coe_one])
    rw [hu1, PadicInt.coe_natCast, zpow_sub₀ p_ne_zero,
      show (2 * (e : ℤ)) = ((2 * e : ℕ) : ℤ) by push_cast; ring, zpow_natCast, zpow_natCast,
      div_eq_mul_inv, mul_inv, ← pow_mul']
    ring
