import Mathlib.RingTheory.DiscreteValuationRing.Basic
import Mathlib.RingTheory.DedekindDomain.Dvr
import Mathlib.Data.Nat.Prime.Int
import Definitions.Def_GaloisRep_Flat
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
namespace P2MW.S_GaloisRep_isDiscreteValuationRing_ratLocalizedAt

namespace SCMFlatB0B

private lemma mem_ratLocalizedAt_iff {p : ℕ} {q : ℚ} :
    q ∈ GaloisRep.ratLocalizedAt p ↔ q.den.Coprime p := Iff.rfl

private def ratMonoid (p : ℕ) : Submonoid ℤ where
  carrier := {z : ℤ | z ≠ 0 ∧ ((z : ℚ)⁻¹ ∈ GaloisRep.ratLocalizedAt p)}
  one_mem' := by
    refine ⟨one_ne_zero, ?_⟩
    rw [Int.cast_one, inv_one, mem_ratLocalizedAt_iff]
    simp
  mul_mem' := by
    rintro a b ⟨ha0, ha⟩ ⟨hb0, hb⟩
    refine ⟨mul_ne_zero ha0 hb0, ?_⟩
    rw [Int.cast_mul, mul_inv]
    exact mul_mem ha hb

private lemma natCast_den_mem_ratMonoid {p : ℕ} {q : ℚ}
    (hq : q ∈ GaloisRep.ratLocalizedAt p) : ((q.den : ℤ)) ∈ ratMonoid p := by
  refine ⟨Int.natCast_ne_zero.mpr q.den_nz, ?_⟩
  rw [mem_ratLocalizedAt_iff, Int.cast_natCast, Rat.inv_natCast_den_of_pos q.pos]
  exact hq

private theorem isLocalization_ratMonoid (p : ℕ) :
    IsLocalization (ratMonoid p) (GaloisRep.ratLocalizedAt p) :=
  (isLocalization_iff (ratMonoid p) (GaloisRep.ratLocalizedAt p)).mpr
    ⟨by
      rintro ⟨z, hz0, hzi⟩
      refine isUnit_iff_exists_inv.mpr ⟨⟨(z : ℚ)⁻¹, hzi⟩, Subtype.ext ?_⟩
      push_cast
      exact mul_inv_cancel₀ (Int.cast_ne_zero.mpr hz0),
    by
      rintro ⟨x, hx⟩
      refine ⟨⟨x.num, ⟨(x.den : ℤ), natCast_den_mem_ratMonoid hx⟩⟩, Subtype.ext ?_⟩
      push_cast
      exact (eq_div_iff (by exact_mod_cast x.den_nz)).mp (Rat.num_div_den x).symm,
    by
      intro a b h
      obtain rfl : a = b := Int.cast_injective (show ((a : ℚ)) = (b : ℚ) by
        exact_mod_cast congrArg Subtype.val h)
      exact ⟨1, rfl⟩⟩

private theorem ratMonoid_eq_primeCompl {p : ℕ} (hp : p.Prime)
    [(Ideal.span {(p : ℤ)}).IsPrime] :
    ratMonoid p = (Ideal.span {(p : ℤ)}).primeCompl := by
  ext z
  show (z ≠ 0 ∧ ((z : ℚ)⁻¹ ∈ GaloisRep.ratLocalizedAt p)) ↔ z ∉ Ideal.span {(p : ℤ)}
  constructor
  · rintro ⟨hz0, hden⟩ hmem
    rw [mem_ratLocalizedAt_iff, Rat.inv_intCast_den, if_neg hz0] at hden
    rw [Ideal.mem_span_singleton] at hmem
    exact (hp.coprime_iff_not_dvd.mp hden.symm) (Int.natCast_dvd.mp hmem)
  · intro hz
    have hz0 : z ≠ 0 := by
      rintro rfl
      exact hz (Ideal.zero_mem _)
    refine ⟨hz0, ?_⟩
    rw [mem_ratLocalizedAt_iff, Rat.inv_intCast_den, if_neg hz0]
    exact (hp.coprime_iff_not_dvd.mpr fun hd =>
      hz (Ideal.mem_span_singleton.mpr (Int.natCast_dvd.mpr hd))).symm

end SCMFlatB0B

theorem solution (p : ℕ) (hp : p.Prime) :
    IsDiscreteValuationRing (GaloisRep.ratLocalizedAt p) := by
  have hpz : (p : ℤ) ≠ 0 := Int.natCast_ne_zero.mpr hp.ne_zero
  haveI hPprime : (Ideal.span {(p : ℤ)}).IsPrime :=
    (Ideal.span_singleton_prime hpz).mpr (Nat.prime_iff_prime_int.mp hp)
  haveI : IsLocalization.AtPrime (GaloisRep.ratLocalizedAt p) (Ideal.span {(p : ℤ)}) := by
    have h := SCMFlatB0B.isLocalization_ratMonoid p
    rwa [SCMFlatB0B.ratMonoid_eq_primeCompl hp] at h
  exact IsLocalization.AtPrime.isDiscreteValuationRing_of_dedekind_domain ℤ
    (fun h => hpz (Ideal.span_singleton_eq_bot.mp h)) (GaloisRep.ratLocalizedAt p)
