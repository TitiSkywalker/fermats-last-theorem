import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.MvPolynomial.Division
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.RingTheory.HahnSeries.Multiplication
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.Perfection
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.DiscreteValuationRing
import Mathlib
import Definitions.Def_CerednikDrinfeld_FormalUpperHalfPlaneChartRings
import Definitions.Def_CerednikDrinfeld_EdgeFamilyConstants
import Definitions.Def_CerednikDrinfeld_SpecialFormalModule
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
namespace P2MW.S_CerednikDrinfeld_EdgeFamily_isReduced_edgeRingCharP_wittVector_quotient_of_isAlgClosed

set_option autoImplicit false

open CerednikDrinfeld CerednikDrinfeld.SpecialFormal

theorem solution
    (p : ℕ) [Fact p.Prime] (k : Type) [Field k] [CharP k p] [IsAlgClosed k] :
    IsReduced (EdgeFamily.edgeRingCharP p (WittVector p k ⧸ pIdeal p (WittVector p k))) := by
  classical

  have hmax : (pIdeal p (WittVector p k)).IsMaximal := by
    have h := (WittVector.irreducible p (k := k)).maximalIdeal_eq
    rw [pIdeal, ← h]
    exact IsLocalRing.maximalIdeal.isMaximal (WittVector p k)
  letI hF : Field (WittVector p k ⧸ pIdeal p (WittVector p k)) := @Ideal.Quotient.field _ _ (pIdeal p (WittVector p k)) hmax

  have hrel : FormalOmega.edgeRel (WittVector p k ⧸ pIdeal p (WittVector p k)) (0 : (WittVector p k ⧸ pIdeal p (WittVector p k))) =
      (MvPolynomial.X 0 : MvPolynomial (Fin 2) (WittVector p k ⧸ pIdeal p (WittVector p k))) * MvPolynomial.X 1 := by
    simp [FormalOmega.edgeRel]
  have hX0 : Prime (MvPolynomial.X (R := (WittVector p k ⧸ pIdeal p (WittVector p k))) (0 : Fin 2)) := MvPolynomial.X_prime
  have hX1 : Prime (MvPolynomial.X (R := (WittVector p k ⧸ pIdeal p (WittVector p k))) (1 : Fin 2)) := MvPolynomial.X_prime
  have hI : Ideal.span {FormalOmega.edgeRel (WittVector p k ⧸ pIdeal p (WittVector p k)) (0 : (WittVector p k ⧸ pIdeal p (WittVector p k)))} =
      Ideal.span {(MvPolynomial.X 0 : MvPolynomial (Fin 2) (WittVector p k ⧸ pIdeal p (WittVector p k)))} ⊓ Ideal.span {(MvPolynomial.X 1 : MvPolynomial (Fin 2) (WittVector p k ⧸ pIdeal p (WittVector p k)))} := by
    rw [hrel]
    apply le_antisymm
    · rw [Ideal.span_singleton_le_iff_mem, Submodule.mem_inf, Ideal.mem_span_singleton, Ideal.mem_span_singleton]
      exact ⟨dvd_mul_right _ _, dvd_mul_left _ _⟩
    · intro f hf
      rw [Submodule.mem_inf, Ideal.mem_span_singleton, Ideal.mem_span_singleton] at hf
      obtain ⟨h0, h1⟩ := hf
      rw [Ideal.mem_span_singleton]
      obtain ⟨g, rfl⟩ := h1
      rcases hX0.dvd_or_dvd h0 with h | h
      · exfalso
        rw [MvPolynomial.X_dvd_X] at h
        exact absurd h (by decide)
      · have h2 := mul_dvd_mul_left (MvPolynomial.X (R := (WittVector p k ⧸ pIdeal p (WittVector p k))) (1 : Fin 2)) h
        rwa [mul_comm (MvPolynomial.X (R := (WittVector p k ⧸ pIdeal p (WittVector p k))) (1 : Fin 2)) (MvPolynomial.X 0)] at h2
  have hrad : (Ideal.span {FormalOmega.edgeRel (WittVector p k ⧸ pIdeal p (WittVector p k)) (0 : (WittVector p k ⧸ pIdeal p (WittVector p k)))}).IsRadical := by
    rw [hI]
    exact (Ideal.IsPrime.isRadical ((Ideal.span_singleton_prime hX0.ne_zero).mpr hX0)).inf
      (Ideal.IsPrime.isRadical ((Ideal.span_singleton_prime hX1.ne_zero).mpr hX1))
  haveI : IsReduced (FormalOmega.edgeQuot (WittVector p k ⧸ pIdeal p (WittVector p k)) (0 : (WittVector p k ⧸ pIdeal p (WittVector p k)))) := by
    unfold FormalOmega.edgeQuot
    exact (Ideal.isRadical_iff_quotient_reduced _).mp hrad
  exact inferInstance
