import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.Quaternion
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.Monotonicity.Lemmas
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib
import Definitions.Def_GaloisRep_CompletionBridge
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
import Definitions.Def_FLTPrelim_Ramification
namespace P2MW.S_Padic_forall_mem_inertiaSubgroupIn_apply_eq_of_sq_eq_of_nnnorm_eq_one

open scoped NNReal Pointwise

namespace E87GS

theorem apply_mem_and_sub_mem_nonunits_of_mem_inertiaSubgroupIn {K L : Type*} [Field K] [Field L]
    [Algebra K L] (A : ValuationSubring L) {τ : L ≃ₐ[K] L} (hτ : τ ∈ A.inertiaSubgroupIn K)
    (a : L) (ha : a ∈ A) :
    τ a ∈ A ∧ τ a - a ∈ A.nonunits := by
  obtain ⟨g, hg, rfl⟩ := Subgroup.mem_map.mp hτ
  have hgA : (g : L ≃ₐ[K] L) • A = A := g.2
  have hmem : (g : L ≃ₐ[K] L) a ∈ A := by
    have : (g : L ≃ₐ[K] L) • a ∈ (g : L ≃ₐ[K] L) • (A : ValuationSubring L) :=
      Set.smul_mem_smul_set (a := (g : L ≃ₐ[K] L)) ha
    rw [hgA] at this
    exact this
  refine ⟨hmem, ?_⟩
  have hker := (MonoidHom.mem_ker).mp hg
  have hres : IsLocalRing.residue A (g • (⟨a, ha⟩ : A)) = IsLocalRing.residue A ⟨a, ha⟩ := by
    have h1 := congrArg (fun φ => φ (IsLocalRing.residue A ⟨a, ha⟩)) hker
    simpa using h1
  have hsub : g • (⟨a, ha⟩ : A) - ⟨a, ha⟩ ∈ IsLocalRing.maximalIdeal A :=
    (Ideal.Quotient.mk_eq_mk_iff_sub_mem _ _).mp hres
  have hcoe : ((g • (⟨a, ha⟩ : A) - ⟨a, ha⟩ : A) : L) = (g : L ≃ₐ[K] L) a - a := rfl
  rw [← ValuationSubring.coe_mem_nonunits_iff, hcoe] at hsub
  exact hsub

variable (p : ℕ) [Fact p.Prime]

theorem main (hp2 : p ≠ 2) (d : ℚ_[p]) (hd : ‖d‖₊ = 1)
    (s : PadicAlgCl p) (hs : s ^ 2 = algebraMap ℚ_[p] (PadicAlgCl p) d) :
    ∀ τ : PadicAlgCl p ≃ₐ[ℚ_[p]] PadicAlgCl p,
      τ ∈ (padicIntegers p).inertiaSubgroupIn ℚ_[p] → τ s = s := by
  intro τ hτ

  have hs1 : ‖s‖₊ = 1 := by
    have h := congrArg (fun x => ‖x‖₊) hs
    simp only [nnnorm_pow] at h
    rw [show ‖algebraMap ℚ_[p] (PadicAlgCl p) d‖₊ = ‖d‖₊ from by
      rw [← NNReal.coe_inj, coe_nnnorm, coe_nnnorm]; exact PadicAlgCl.norm_extends p d, hd] at h
    exact (pow_eq_one_iff_of_nonneg zero_le two_ne_zero).mp h
  have hsA : s ∈ padicIntegers p := by rw [mem_padicIntegers_iff, hs1]
  obtain ⟨hτs, hdiff⟩ := apply_mem_and_sub_mem_nonunits_of_mem_inertiaSubgroupIn (padicIntegers p) hτ s hsA

  have hsq : (τ s) ^ 2 = s ^ 2 := by rw [← map_pow, hs, AlgEquiv.commutes]
  rcases eq_or_eq_neg_of_sq_eq_sq _ _ hsq with h | h
  · exact h
  · exfalso

    have h2 : τ s - s = -(2 : PadicAlgCl p) * s := by rw [h]; ring
    rw [h2] at hdiff
    have htwo : ‖(2 : PadicAlgCl p)‖₊ = 1 := by
      have : ((2 : PadicAlgCl p)) = algebraMap ℚ_[p] (PadicAlgCl p) (2 : ℚ_[p]) := (map_ofNat _ 2).symm
      rw [this, ← NNReal.coe_inj, coe_nnnorm, NNReal.coe_one]
      erw [PadicAlgCl.norm_extends p (2 : ℚ_[p])]
      have h2' : ((2 : ℚ_[p])) = ((2 : ℕ) : ℚ_[p]) := by norm_num
      rw [h2', Padic.norm_natCast_eq_one_iff]
      exact (Nat.coprime_primes Fact.out Nat.prime_two).mpr hp2
    have hnorm : ‖-(2 : PadicAlgCl p) * s‖₊ = 1 := by
      rw [nnnorm_mul, nnnorm_neg, hs1, mul_one, htwo]
    rcases (ValuationSubring.mem_nonunits_iff_or (padicIntegers p)).mp hdiff with h0 | hinv
    · have : ‖-(2 : PadicAlgCl p) * s‖₊ = 0 := by rw [h0, nnnorm_zero]
      rw [hnorm] at this
      exact one_ne_zero this
    · apply hinv
      rw [mem_padicIntegers_iff, nnnorm_inv, hnorm, inv_one]

end E87GS

theorem solution
    (p : ℕ) [Fact p.Prime] (hp2 : p ≠ 2) (d : ℚ_[p]) (hd : ‖d‖₊ = 1)
    (s : AlgebraicClosure ℚ_[p]) (hs : s ^ 2 = algebraMap ℚ_[p] (AlgebraicClosure ℚ_[p]) d) :
    ∀ τ : AlgebraicClosure ℚ_[p] ≃ₐ[ℚ_[p]] AlgebraicClosure ℚ_[p],
      τ ∈ (padicIntegers p).inertiaSubgroupIn ℚ_[p] → τ s = s :=
  E87GS.main p hp2 d hd s hs
