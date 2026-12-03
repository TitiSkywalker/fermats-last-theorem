import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Divisibility.Finite
import Mathlib.Algebra.MvPolynomial.Division
import Mathlib.Data.Num.Lemmas
import Mathlib.Order.Category.Semilat
import Mathlib.RingTheory.HahnSeries.Multiplication
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib
import Definitions.Def_CerednikDrinfeld_FormalUpperHalfPlaneChartRings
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
namespace P2MW.S_CerednikDrinfeld_FormalOmega_chartERing_isReduced_quotient_level_zero

set_option autoImplicit false

open CerednikDrinfeld CerednikDrinfeld.FormalOmega

open MvPolynomial

namespace SFShared

theorem not_X_one_dvd_X_zero (k : Type) [CommRing k] [Nontrivial k] :
    ¬ (X (1 : Fin 2) : MvPolynomial (Fin 2) k) ∣ X 0 := by
  rintro ⟨g, hg⟩
  have := congrArg (MvPolynomial.eval (fun i : Fin 2 => if i = 0 then (1 : k) else 0)) hg
  simp at this

theorem X_dvd_of_X_dvd_pow (k : Type) [CommRing k] [IsDomain k] (i : Fin 2) (f : MvPolynomial (Fin 2) k)
    (n : ℕ) (h : (X i : MvPolynomial (Fin 2) k) ∣ f ^ n) : n = 0 ∨ (X i : MvPolynomial (Fin 2) k) ∣ f := by
  induction n with
  | zero => exact Or.inl rfl
  | succ m ih =>
    right
    rw [pow_succ, MvPolynomial.X_dvd_mul_iff] at h
    rcases h with h | h
    · rcases ih h with h0 | h1
      · subst h0; simp at h
        exact absurd h (by
          rintro ⟨g, hg⟩
          have := congrArg (MvPolynomial.eval (fun _ : Fin 2 => (0 : k))) hg
          simp at this)
      · exact h1
    · exact h

theorem isRadical_span_X_mul_X (k : Type) [CommRing k] [IsDomain k] :
    (Ideal.span {(X 0 * X 1 : MvPolynomial (Fin 2) k)}).IsRadical := by
  intro f hf
  obtain ⟨n, hn⟩ := hf
  rw [Ideal.mem_span_singleton] at hn ⊢
  rcases Nat.eq_zero_or_pos n with h0 | hpos
  · subst h0
    rw [pow_zero] at hn

    exfalso
    obtain ⟨g, hg⟩ := hn
    have := congrArg (MvPolynomial.eval (fun _ : Fin 2 => (0 : k))) hg
    simp at this
  have h0 : (X 0 : MvPolynomial (Fin 2) k) ∣ f := by
    rcases X_dvd_of_X_dvd_pow k 0 f n ((dvd_mul_right _ _).trans hn) with h | h
    · omega
    · exact h
  have h1 : (X 1 : MvPolynomial (Fin 2) k) ∣ f := by
    rcases X_dvd_of_X_dvd_pow k 1 f n ((dvd_mul_left _ _).trans hn) with h | h
    · omega
    · exact h
  obtain ⟨g, rfl⟩ := h0
  rw [MvPolynomial.X_dvd_mul_iff] at h1
  rcases h1 with h | ⟨g', rfl⟩
  · exact absurd h (not_X_one_dvd_X_zero k)
  · exact ⟨g', by ring⟩

theorem isReduced_quotient_span_X_mul_X (k : Type) [CommRing k] [IsDomain k] :
    IsReduced (MvPolynomial (Fin 2) k ⧸ Ideal.span {(X 0 * X 1 : MvPolynomial (Fin 2) k)}) :=
  (Ideal.isRadical_iff_quotient_reduced _).mp (isRadical_span_X_mul_X k)

theorem span_rel_sup_span_C_eq (𝒪 : Type) [CommRing 𝒪] (π : 𝒪) :
    Ideal.span {(X 0 * X 1 - C π : MvPolynomial (Fin 2) 𝒪)} ⊔ Ideal.span {C π} =
      (Ideal.span {π}).map (C : 𝒪 →+* MvPolynomial (Fin 2) 𝒪) ⊔ Ideal.span {(X 0 * X 1 : MvPolynomial (Fin 2) 𝒪)} := by
  rw [Ideal.map_span, Set.image_singleton]
  apply le_antisymm
  · apply sup_le
    · rw [Ideal.span_singleton_le_iff_mem]
      exact Ideal.sub_mem _ (Ideal.mem_sup_right (Ideal.subset_span rfl)) (Ideal.mem_sup_left (Ideal.subset_span rfl))
    · exact le_sup_left
  · apply sup_le
    · exact le_sup_right
    · rw [Ideal.span_singleton_le_iff_mem]
      have hmem : (X 0 * X 1 - C π : MvPolynomial (Fin 2) 𝒪) + C π ∈
          Ideal.span {(X 0 * X 1 - C π : MvPolynomial (Fin 2) 𝒪)} ⊔ Ideal.span {C π} :=
        Ideal.add_mem _ (Ideal.mem_sup_left (Ideal.subset_span rfl)) (Ideal.mem_sup_right (Ideal.subset_span rfl))
      rwa [sub_add_cancel] at hmem

noncomputable def quotRelPiEquiv (𝒪 : Type) [CommRing 𝒪] (π : 𝒪) :
    (MvPolynomial (Fin 2) 𝒪 ⧸ (Ideal.span {(X 0 * X 1 - C π : MvPolynomial (Fin 2) 𝒪)} ⊔ Ideal.span {C π})) ≃+*
      (MvPolynomial (Fin 2) (𝒪 ⧸ Ideal.span {π}) ⧸ Ideal.span {(X 0 * X 1 : MvPolynomial (Fin 2) (𝒪 ⧸ Ideal.span {π}))}) := by
  classical
  let I : Ideal (MvPolynomial (Fin 2) 𝒪) := (Ideal.span {π}).map (C : 𝒪 →+* MvPolynomial (Fin 2) 𝒪)
  let J : Ideal (MvPolynomial (Fin 2) 𝒪) := Ideal.span {(X 0 * X 1 : MvPolynomial (Fin 2) 𝒪)}
  let qe := (MvPolynomial.quotientEquivQuotientMvPolynomial (σ := Fin 2) (Ideal.span ({π} : Set 𝒪))).toRingEquiv
  let e := qe.symm
  have hqe : qe (X 0 * X 1) = Ideal.Quotient.mk I (X 0 * X 1) := by
    show (MvPolynomial.quotientEquivQuotientMvPolynomial (σ := Fin 2) (Ideal.span ({π} : Set 𝒪))) (X 0 * X 1) = _
    rw [map_mul, map_mul]
    simp [MvPolynomial.quotientEquivQuotientMvPolynomial, I]
  have he : e (Ideal.Quotient.mk I (X 0 * X 1)) = X 0 * X 1 := by
    rw [← hqe]; exact qe.symm_apply_apply _
  refine (Ideal.quotEquivOfEq (span_rel_sup_span_C_eq 𝒪 π)).trans
    ((DoubleQuot.quotQuotEquivQuotSup I J).symm.trans (Ideal.quotientEquiv _ _ e ?_))

  rw [Ideal.map_map, Ideal.map_span, Set.image_singleton]
  congr 1
  apply congrArg
  exact he.symm

theorem isReduced_quot_rel_pi (𝒪 : Type) [CommRing 𝒪] (π : 𝒪) (hπ : (Ideal.span ({π} : Set 𝒪)).IsMaximal) :
    IsReduced (MvPolynomial (Fin 2) 𝒪 ⧸ (Ideal.span {(X 0 * X 1 - C π : MvPolynomial (Fin 2) 𝒪)} ⊔ Ideal.span {C π})) := by
  haveI : (Ideal.span ({π} : Set 𝒪)).IsPrime := hπ.isPrime
  haveI : IsDomain (𝒪 ⧸ Ideal.span ({π} : Set 𝒪)) := Ideal.Quotient.isDomain _
  haveI := isReduced_quotient_span_X_mul_X (𝒪 ⧸ Ideal.span ({π} : Set 𝒪))
  exact isReduced_of_injective (quotRelPiEquiv 𝒪 π) (quotRelPiEquiv 𝒪 π).injective

end SFShared

open CerednikDrinfeld.FormalOmega in
set_option maxHeartbeats 3200000 in
theorem solution
    (𝒪 : Type) [CommRing 𝒪] (π : 𝒪) (r : ℕ) (hπ : (Ideal.span ({π} : Set 𝒪)).IsMaximal) :
    IsReduced ((chartERing 𝒪 π r) ⧸ (Ideal.span {(algebraMap 𝒪 (chartERing 𝒪 π r) π) ^ (0 + 1)})) := by
  classical
  rw [show (0 : ℕ) + 1 = 1 from rfl, pow_one]

  let P := MvPolynomial (Fin 2) 𝒪
  let Irel : Ideal P := Ideal.span {edgeRel 𝒪 π}
  let B := edgeQuot 𝒪 π
  let A := chartERing 𝒪 π r
  let JB : Ideal B := Ideal.span {algebraMap 𝒪 B π}

  have hJB : JB = (Ideal.span {(C π : P)}).map (Ideal.Quotient.mk Irel) := by
    rw [Ideal.map_span, Set.image_singleton]; rfl
  have hredB : IsReduced (B ⧸ JB) := by
    have e1 : (B ⧸ JB) ≃+* (P ⧸ (Irel ⊔ Ideal.span {(C π : P)})) :=
      (Ideal.quotEquivOfEq hJB).trans (DoubleQuot.quotQuotEquivQuotSup Irel (Ideal.span {(C π : P)}))
    haveI := SFShared.isReduced_quot_rel_pi 𝒪 π hπ
    exact isReduced_of_injective e1 e1.injective
  have hradB : JB.IsRadical := (Ideal.isRadical_iff_quotient_reduced JB).mpr hredB

  have hJA : Ideal.span {algebraMap 𝒪 A π} = JB.map (algebraMap B A) := by
    rw [Ideal.map_span, Set.image_singleton, ← IsScalarTower.algebraMap_apply]
  have hradA : (Ideal.span {algebraMap 𝒪 A π}).IsRadical := by
    rw [hJA, ← Ideal.radical_eq_iff,
      ← IsLocalization.map_radical (Submonoid.powers (edgeQuot.discr 𝒪 π r)) A JB, hradB.radical]
  exact (Ideal.isRadical_iff_quotient_reduced _).mp hradA
