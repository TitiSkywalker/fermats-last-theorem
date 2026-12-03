import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib
import Definitions.Def_MvFormalGroup_NegV2
import Definitions.Def_MvFormalGroup_CartierModule
import Definitions.Def_MvFormalGroup_CartierModuleHomothety
import Definitions.Def_MvFormalGroup_CartierModuleWittAction
import Definitions.Def_MvFormalGroup_CartierModuleIntVerschiebung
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
namespace P2MW.S_MvFormalGroup_CartierModule_verschiebungInt_injective_of_isNilpotent

set_option autoImplicit false

universe u

noncomputable section

open MvPowerSeries

namespace VInjNilpSol

variable {R : Type u} [CommRing R]

theorem map_eq_of_forall_coeff_sub_mem {σ : Type*} (I : Ideal R) {a b : MvPowerSeries σ R}
    (h : ∀ e, coeff e a - coeff e b ∈ I) :
    map (Ideal.Quotient.mk I) a = map (Ideal.Quotient.mk I) b := by
  ext e
  rw [coeff_map, coeff_map, Ideal.Quotient.eq]
  exact h e

theorem coeff_sub_mem_of_map_eq {σ : Type*} (I : Ideal R) {a b : MvPowerSeries σ R}
    (h : map (Ideal.Quotient.mk I) a = map (Ideal.Quotient.mk I) b) (e : σ →₀ ℕ) :
    coeff e a - coeff e b ∈ I := by
  have h' := congrArg (coeff e) h
  rw [coeff_map, coeff_map, Ideal.Quotient.eq] at h'
  exact h'

theorem coeff_subst_sub_coeff_subst_mem {σ τ : Type*} (I : Ideal R)
    {a b : σ → MvPowerSeries τ R} (ha : HasSubst a) (hb : HasSubst b)
    (h : ∀ s e, coeff e (a s) - coeff e (b s) ∈ I) (f : MvPowerSeries σ R) (e : τ →₀ ℕ) :
    coeff e (subst a f) - coeff e (subst b f) ∈ I := by
  apply coeff_sub_mem_of_map_eq I
  rw [map_subst ha, map_subst hb]
  congr 1
  funext s
  exact map_eq_of_forall_coeff_sub_mem I (h s)

variable {p : ℕ} [hp : Fact p.Prime]

theorem coeff_frobPolyFam_sub_mem (n : ℕ) (e : ℕ →₀ ℕ) :
    coeff e (MvFormalGroup.WittLaw.frobPolyFam p R n) - coeff e (MvFormalGroup.WittLaw.frobFam p R n) ∈
      Ideal.span {(p : R)} := by
  rw [MvFormalGroup.WittLaw.frobPolyFam_apply, MvFormalGroup.WittLaw.frobPoly_eq_map,
    MvFormalGroup.WittLaw.frobFam_apply, MvPolynomial.coeff_coe, MvPolynomial.coeff_map,
    WittVector.frobeniusPoly, MvPolynomial.coeff_add, MvPolynomial.coeff_C_mul, map_add, map_mul]
  have hX : coeff e ((X n : MvPowerSeries ℕ R) ^ p) =
      Int.castRingHom R (MvPolynomial.coeff e ((MvPolynomial.X n : MvPolynomial ℕ ℤ) ^ p)) := by
    rw [← MvPolynomial.coeff_map, map_pow (MvPolynomial.map (Int.castRingHom R)), MvPolynomial.map_X,
      ← MvPolynomial.coeff_coe, MvPolynomial.coe_pow, MvPolynomial.coe_X]
  rw [hX, add_sub_cancel_left, eq_intCast, Int.cast_natCast]
  exact Ideal.mul_mem_right _ _ (Ideal.mem_span_singleton_self _)

theorem coeff_mem_span_pow_succ (k : ℕ) (φ : MvPowerSeries ℕ R)
    (hφ : ∀ e, coeff e φ ∈ Ideal.span {(p : R) ^ k})
    (hV : subst (MvFormalGroup.WittLaw.frobPolyFam p R) φ = 0) (e : ℕ →₀ ℕ) :
    coeff e φ ∈ Ideal.span {(p : R) ^ (k + 1)} := by

  have hc : ∀ e', ∃ c : R, c * (p : R) ^ k = coeff e' φ := fun e' =>
    Ideal.mem_span_singleton'.mp (hφ e')
  choose c hc using hc
  let g : MvPowerSeries ℕ R := fun e' => c e'
  have hg : φ = ((p : R) ^ k) • g := by
    ext e'
    rw [coeff_smul, ← hc e', mul_comm]
    rfl

  have hF := MvFormalGroup.WittLaw.hasSubst_frobPolyFam (p := p) (R := R)
  have hXp := MvFormalGroup.WittLaw.hasSubst_frobFam (p := p) (R := R)
  have h1 : subst (MvFormalGroup.WittLaw.frobPolyFam p R) φ =
      ((p : R) ^ k) • subst (MvFormalGroup.WittLaw.frobPolyFam p R) g := by
    rw [hg, subst_smul hF]

  obtain ⟨w, hw⟩ : ∃ w : R, coeff (p • e) (subst (MvFormalGroup.WittLaw.frobPolyFam p R) g) =
      coeff (p • e) (subst (MvFormalGroup.WittLaw.frobFam p R) g) + (p : R) * w := by
    have hmem := coeff_subst_sub_coeff_subst_mem (Ideal.span {(p : R)}) hF hXp
      (fun s e' => coeff_frobPolyFam_sub_mem (p := p) s e') g (p • e)
    obtain ⟨w, hw⟩ := Ideal.mem_span_singleton'.mp hmem
    exact ⟨w, by rw [mul_comm] at hw; rw [hw]; ring⟩

  have hexp : coeff (p • e) (subst (MvFormalGroup.WittLaw.frobFam p R) g) = coeff e g := by
    rw [MvFormalGroup.WittLaw.subst_frobFam, coeff_expand_smul]

  have h0 : ((p : R) ^ k) * (coeff e g + (p : R) * w) = 0 := by
    have h := congrArg (coeff (p • e)) h1
    rw [hV, map_zero, coeff_smul, hw, hexp] at h
    exact h.symm

  have hφe : coeff e φ = (p : R) ^ k * coeff e g := by
    rw [hg, coeff_smul]
  rw [hφe]
  have : (p : R) ^ k * coeff e g = -(w * (p : R) ^ (k + 1)) := by
    have h0' : (p : R) ^ k * coeff e g + (p : R) ^ (k + 1) * w = 0 := by
      rw [pow_succ]; linear_combination h0
    linear_combination h0'
  rw [this]
  exact Submodule.neg_mem _ (Ideal.mem_span_singleton'.mpr ⟨w, rfl⟩)

theorem coeff_mem_span_pow (φ : MvPowerSeries ℕ R)
    (hV : subst (MvFormalGroup.WittLaw.frobPolyFam p R) φ = 0) (k : ℕ) (e : ℕ →₀ ℕ) :
    coeff e φ ∈ Ideal.span {(p : R) ^ k} := by
  induction k generalizing e with
  | zero => rw [pow_zero, Ideal.span_singleton_one]; exact Submodule.mem_top
  | succ k ih => exact coeff_mem_span_pow_succ k φ ih hV e

theorem eq_zero_of_subst_frobPolyFam_eq_zero (hpn : IsNilpotent (p : R)) (φ : MvPowerSeries ℕ R)
    (hV : subst (MvFormalGroup.WittLaw.frobPolyFam p R) φ = 0) : φ = 0 := by
  obtain ⟨n, hn⟩ := hpn
  ext e
  have h := coeff_mem_span_pow φ hV n e
  rw [hn, Ideal.span_singleton_eq_bot.mpr rfl, Ideal.mem_bot] at h
  rw [h, coeff_zero]

end VInjNilpSol

end

open VInjNilpSol in
theorem solution
    (p : ℕ) [Fact p.Prime] {R : Type u} [CommRing R] (hp : IsNilpotent (p : R))
    {d : ℕ} (Φ : MvFormalGroup d R) [Φ.IsComm] :
    Function.Injective (MvFormalGroup.CartierModule.verschiebungInt (p := p) (Φ := Φ)) := by
  intro f g hfg
  have hV : MvFormalGroup.CartierModule.verschiebungInt (p := p) (Φ := Φ) (f - g) = 0 := by
    rw [map_sub, hfg, sub_self]
  have hzero : f - g = 0 := by
    apply MvFormalGroup.CartierModule.ext
    funext j
    have hj := congrArg (fun x => MvFormalGroup.CartierModule.toPowerSeries x j) hV
    simp only [MvFormalGroup.CartierModule.toPowerSeries_verschiebungInt,
      MvFormalGroup.CartierModule.toPowerSeries_zero] at hj
    rw [MvFormalGroup.CartierModule.toPowerSeries_zero]
    exact eq_zero_of_subst_frobPolyFam_eq_zero hp _ hj
  exact sub_eq_zero.mp hzero

