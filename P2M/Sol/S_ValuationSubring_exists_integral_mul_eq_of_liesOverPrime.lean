import Mathlib.Algebra.Algebra.Rat
import Mathlib.NumberTheory.NumberField.Basic
import Mathlib.RingTheory.DedekindDomain.Dvr
import Mathlib.RingTheory.Valuation.ValuationSubring
import Mathlib.RingTheory.Valuation.LocalSubring
import Definitions.Def_FLTPrelim_Ramification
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
namespace P2MW.S_ValuationSubring_exists_integral_mul_eq_of_liesOverPrime

open scoped NumberField

namespace M3dS12D0

variable {F : Type*} [Field F] [NumberField F]

theorem exists_div_rep_or_inv_div_rep_of_ne_bot (P : Ideal (𝓞 F)) [P.IsPrime]
    (hP : P ≠ ⊥) (x : F) (hx : x ≠ 0) :
    (∃ a s : 𝓞 F, s ∉ P ∧ x = algebraMap (𝓞 F) F a / algebraMap (𝓞 F) F s) ∨
      ∃ a s : 𝓞 F, a ∈ P ∧ s ∉ P ∧ x⁻¹ = algebraMap (𝓞 F) F a / algebraMap (𝓞 F) F s := by
  obtain ⟨n, d, hd, hnd⟩ := IsFractionRing.div_surjective (A := 𝓞 F) x
  have hφ : Function.Injective (algebraMap (𝓞 F) F) := IsFractionRing.injective (𝓞 F) F
  have hd0 : d ≠ 0 := nonZeroDivisors.ne_zero hd
  have hn0 : n ≠ 0 := by
    rintro rfl
    rw [map_zero, zero_div] at hnd
    exact hx hnd.symm
  have hnF : algebraMap (𝓞 F) F n ≠ 0 := fun h0 => hn0 (hφ (by rw [h0, map_zero]))
  have hdF : algebraMap (𝓞 F) F d ≠ 0 := fun h0 => hd0 (hφ (by rw [h0, map_zero]))
  haveI : IsDomain (Localization.AtPrime P) :=
    IsLocalization.isDomain_of_local_atPrime ‹P.IsPrime›
  haveI : IsDiscreteValuationRing (Localization.AtPrime P) :=
    IsLocalization.AtPrime.isDiscreteValuationRing_of_dedekind_domain (𝓞 F) hP _
  obtain ⟨c, hc | hc⟩ :=
    ValuationRing.cond (algebraMap (𝓞 F) (Localization.AtPrime P) n)
      (algebraMap (𝓞 F) (Localization.AtPrime P) d)
  ·
    obtain ⟨⟨a, s⟩, rfl⟩ := IsLocalization.mk'_surjective P.primeCompl c
    have hsP : (s : 𝓞 F) ∉ P := s.2
    have hsF : algebraMap (𝓞 F) F (s : 𝓞 F) ≠ 0 := fun h0 =>
      hsP (by rw [show (s : 𝓞 F) = 0 from hφ (by rw [h0, map_zero])]; exact P.zero_mem)
    have key : algebraMap (𝓞 F) (Localization.AtPrime P) (n * a)
        = algebraMap (𝓞 F) (Localization.AtPrime P) (d * s) := by
      rw [map_mul, map_mul, ← IsLocalization.mk'_spec (Localization.AtPrime P) a s, ← hc]
      ring
    obtain ⟨t, ht⟩ :=
      (IsLocalization.eq_iff_exists P.primeCompl (Localization.AtPrime P)).mp key
    have ht0 : (t : 𝓞 F) ≠ 0 :=
      nonZeroDivisors.ne_zero (P.primeCompl_le_nonZeroDivisors t.2)
    have hEq : n * a = d * (s : 𝓞 F) := mul_left_cancel₀ ht0 ht
    have hF : algebraMap (𝓞 F) F n * algebraMap (𝓞 F) F a
        = algebraMap (𝓞 F) F d * algebraMap (𝓞 F) F (s : 𝓞 F) := by
      rw [← map_mul, ← map_mul, hEq]
    have hxinv : x⁻¹ = algebraMap (𝓞 F) F a / algebraMap (𝓞 F) F (s : 𝓞 F) := by
      rw [← hnd, inv_div, div_eq_div_iff hnF hsF]
      linear_combination -hF
    by_cases haP : a ∈ P
    · exact Or.inr ⟨a, s, haP, hsP, hxinv⟩
    · refine Or.inl ⟨(s : 𝓞 F), a, haP, ?_⟩
      rw [← inv_inv x, hxinv, inv_div]
  ·
    obtain ⟨⟨a, s⟩, rfl⟩ := IsLocalization.mk'_surjective P.primeCompl c
    have hsP : (s : 𝓞 F) ∉ P := s.2
    have hsF : algebraMap (𝓞 F) F (s : 𝓞 F) ≠ 0 := fun h0 =>
      hsP (by rw [show (s : 𝓞 F) = 0 from hφ (by rw [h0, map_zero])]; exact P.zero_mem)
    have key : algebraMap (𝓞 F) (Localization.AtPrime P) (d * a)
        = algebraMap (𝓞 F) (Localization.AtPrime P) (n * s) := by
      rw [map_mul, map_mul, ← IsLocalization.mk'_spec (Localization.AtPrime P) a s, ← hc]
      ring
    obtain ⟨t, ht⟩ :=
      (IsLocalization.eq_iff_exists P.primeCompl (Localization.AtPrime P)).mp key
    have ht0 : (t : 𝓞 F) ≠ 0 :=
      nonZeroDivisors.ne_zero (P.primeCompl_le_nonZeroDivisors t.2)
    have hEq : d * a = n * (s : 𝓞 F) := mul_left_cancel₀ ht0 ht
    have hF : algebraMap (𝓞 F) F d * algebraMap (𝓞 F) F a
        = algebraMap (𝓞 F) F n * algebraMap (𝓞 F) F (s : 𝓞 F) := by
      rw [← map_mul, ← map_mul, hEq]
    refine Or.inl ⟨a, s, hsP, ?_⟩
    rw [← hnd, div_eq_div_iff hdF hsF]
    linear_combination -hF

end M3dS12D0

open M3dS12D0 in
theorem solution (A : ValuationSubring (AlgebraicClosure ℚ)) {q : ℕ} (hq : q.Prime)
    (hA : A.LiesOverPrime q) (a : AlgebraicClosure ℚ) (ha : a ∈ A) :
    ∃ x s : integralClosure ℤ (AlgebraicClosure ℚ),
      (s : AlgebraicClosure ℚ) ∉ A.nonunits ∧ a * s = x := by
  classical

  haveI halg : Algebra.IsAlgebraic ℚ (AlgebraicClosure ℚ) := by
    have h : @Algebra.IsAlgebraic ℚ (AlgebraicClosure ℚ) _ _ (AlgebraicClosure.instAlgebra ℚ) := inferInstance
    exact h

  have int_mem : ∀ b : (AlgebraicClosure ℚ), IsIntegral ℤ b → b ∈ A := by
    intro b hb

    have hbA : IsIntegral A b := by
      obtain ⟨p, hp, hpb⟩ := hb
      refine ⟨p.map (Int.castRingHom A), hp.map _, ?_⟩
      rw [Polynomial.eval₂_map]
      have : (algebraMap A (AlgebraicClosure ℚ)).comp (Int.castRingHom A)
          = algebraMap ℤ (AlgebraicClosure ℚ) := RingHom.ext_int _ _
      rw [this]
      exact hpb
    obtain ⟨y, hy⟩ :=
      (IsIntegrallyClosed.isIntegral_iff (R := A) (K := AlgebraicClosure ℚ)).mp hbA
    rw [← hy]
    exact y.2

  by_cases ha0 : a = 0
  · refine ⟨0, 1, ?_, by simp [ha0]⟩
    rw [OneMemClass.coe_one, ValuationSubring.mem_nonunits_iff, map_one]
    exact lt_irrefl 1

  have haint : IsIntegral ℚ a := Algebra.IsIntegral.isIntegral a
  let F : IntermediateField ℚ (AlgebraicClosure ℚ) := IntermediateField.adjoin ℚ {a}
  haveI hFfd : FiniteDimensional ℚ F := IntermediateField.adjoin.finiteDimensional haint
  haveI : NumberField F :=
    { to_charZero := charZero_of_injective_algebraMap (algebraMap ℚ F).injective
      to_finiteDimensional := hFfd }

  have hOA : ∀ b : 𝓞 F, algebraMap F (AlgebraicClosure ℚ) (algebraMap (𝓞 F) F b) ∈ A := fun b =>
    int_mem _ (map_isIntegral_int (algebraMap F (AlgebraicClosure ℚ)) (NumberField.RingOfIntegers.isIntegral_coe b))
  let φ : 𝓞 F →+* A :=
    ((algebraMap F (AlgebraicClosure ℚ)).comp (algebraMap (𝓞 F) F)).codRestrict A.toSubring (fun b => hOA b)
  have hφ : ∀ b : 𝓞 F, (φ b : (AlgebraicClosure ℚ)) = algebraMap F (AlgebraicClosure ℚ) (algebraMap (𝓞 F) F b) := fun b => rfl
  let P : Ideal (𝓞 F) := Ideal.comap φ (IsLocalRing.maximalIdeal A)
  haveI hPprime : P.IsPrime := Ideal.IsPrime.comap φ
  have hmemP : ∀ b : 𝓞 F, b ∈ P ↔ algebraMap F (AlgebraicClosure ℚ) (algebraMap (𝓞 F) F b) ∈ A.nonunits := by
    intro b
    rw [← hφ, ValuationSubring.coe_mem_nonunits_iff]
    rfl

  have hqP : (q : 𝓞 F) ∈ P := by
    rw [hmemP, map_natCast, map_natCast]
    exact hA
  have hPbot : P ≠ ⊥ := by
    intro hbot
    rw [hbot, Ideal.mem_bot] at hqP
    exact hq.ne_zero (Nat.cast_eq_zero.mp hqP)

  have hval1 : ∀ s : 𝓞 F, s ∉ P → A.valuation (algebraMap F (AlgebraicClosure ℚ) (algebraMap (𝓞 F) F s)) = 1 := by
    intro s hs
    refine le_antisymm ((A.valuation_le_one_iff _).mpr (hOA s)) (not_lt.mp fun hlt => hs ?_)
    rw [hmemP, ValuationSubring.mem_nonunits_iff]
    exact hlt

  let a' : F := ⟨a, IntermediateField.mem_adjoin_simple_self ℚ a⟩
  have ha' : algebraMap F (AlgebraicClosure ℚ) a' = a := rfl
  have ha'0 : a' ≠ 0 := fun h => ha0 (by rw [← ha', h, map_zero])

  have hint : ∀ b : 𝓞 F, IsIntegral ℤ (algebraMap F (AlgebraicClosure ℚ) (algebraMap (𝓞 F) F b)) := fun b =>
    map_isIntegral_int (algebraMap F (AlgebraicClosure ℚ)) (NumberField.RingOfIntegers.isIntegral_coe b)
  rcases exists_div_rep_or_inv_div_rep_of_ne_bot P hPbot a' ha'0 with
    ⟨b, s, hs, hrep⟩ | ⟨b, s, hb, hs, hrep⟩
  ·
    have hsK : algebraMap F (AlgebraicClosure ℚ) (algebraMap (𝓞 F) F s) ≠ 0 := by
      intro h0
      have := hval1 s hs
      rw [h0, map_zero] at this
      exact zero_ne_one this
    refine ⟨⟨_, hint b⟩, ⟨_, hint s⟩, ?_, ?_⟩
    · change algebraMap F (AlgebraicClosure ℚ) (algebraMap (𝓞 F) F s) ∉ A.nonunits
      rw [ValuationSubring.mem_nonunits_iff, hval1 s hs]
      exact lt_irrefl 1
    · change a * algebraMap F (AlgebraicClosure ℚ) (algebraMap (𝓞 F) F s) = algebraMap F (AlgebraicClosure ℚ) (algebraMap (𝓞 F) F b)
      rw [← ha', hrep, map_div₀, div_mul_cancel₀ _ hsK]
  ·
    exfalso
    have hlt : A.valuation a⁻¹ < 1 := by
      have : a⁻¹ = algebraMap F (AlgebraicClosure ℚ) (algebraMap (𝓞 F) F b) / algebraMap F (AlgebraicClosure ℚ) (algebraMap (𝓞 F) F s) := by
        rw [← ha', ← map_inv₀, hrep, map_div₀]
      rw [this, map_div₀, hval1 s hs, div_one, ← ValuationSubring.mem_nonunits_iff, ← hmemP]
      exact hb
    have hle : A.valuation a ≤ 1 := (A.valuation_le_one_iff a).mpr ha
    have hone : A.valuation a * A.valuation a⁻¹ = 1 := by
      rw [← map_mul, mul_inv_cancel₀ ha0, map_one]
    have hprod : A.valuation a * A.valuation a⁻¹ < 1 := by
      calc A.valuation a * A.valuation a⁻¹ ≤ A.valuation a⁻¹ := mul_le_of_le_one_left' hle
        _ < 1 := hlt
    exact absurd hone (ne_of_lt hprod)
