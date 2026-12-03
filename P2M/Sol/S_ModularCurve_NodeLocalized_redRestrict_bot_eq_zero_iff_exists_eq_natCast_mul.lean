import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.Num.Lemmas
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ENatToNat
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Mathlib
import Definitions.Def_ModularCurve_NodeDescent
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
namespace P2MW.S_ModularCurve_NodeLocalized_redRestrict_bot_eq_zero_iff_exists_eq_natCast_mul
set_option autoImplicit false

open ModularCurve ModularCurve.NodeLocalized

theorem solution
    {q : ℕ} [Fact q.Prime] {A : ValuationSubring (AlgebraicClosure ℚ)}
    {k : Type*} [Field k] [CharP k q] (red : A →+* k)
    (hker : ∀ c : A, red c = 0 ↔ c ∈ IsLocalRing.maximalIdeal A)
    (c : ↥(coeffSubring A ⊥)) :
    redRestrict red ⊥ c = 0 ↔ ∃ d, c = ((q : ℕ) : ↥(coeffSubring A ⊥)) * d := by
  classical
  have hqP : q.Prime := Fact.out
  constructor
  · intro hc

    have hcK : ((c : ↥(coeffSubring A ⊥)) : AlgebraicClosure ℚ) ∈ (⊥ : IntermediateField ℚ (AlgebraicClosure ℚ)) :=
      (Subring.mem_inf.mp c.2).2
    obtain ⟨r, hr⟩ := IntermediateField.mem_bot.mp hcK
    have hcA : ((c : ↥(coeffSubring A ⊥)) : AlgebraicClosure ℚ) ∈ A := (Subring.mem_inf.mp c.2).1

    have hintA : ∀ m : ℤ, ((m : AlgebraicClosure ℚ)) ∈ A := fun m => intCast_mem A m
    have hred_int : ∀ m : ℤ, red ⟨(m : AlgebraicClosure ℚ), hintA m⟩ = (m : k) := by
      intro m
      have e : (⟨(m : AlgebraicClosure ℚ), hintA m⟩ : A) = (m : A) := Subtype.ext (by push_cast; rfl)
      rw [e, map_intCast]
    have hunit_int : ∀ m : ℤ, ¬ (q : ℤ) ∣ m → IsUnit (⟨(m : AlgebraicClosure ℚ), hintA m⟩ : A) := by
      intro m hm
      by_contra hnu
      have hmem : (⟨(m : AlgebraicClosure ℚ), hintA m⟩ : A) ∈ IsLocalRing.maximalIdeal A :=
        (IsLocalRing.mem_maximalIdeal _).mpr hnu
      have h0 : (m : k) = 0 := by rw [← hred_int m]; exact (hker _).mpr hmem
      exact hm ((CharP.intCast_eq_zero_iff k q m).mp h0)

    set cA : A := ⟨_, hcA⟩ with hcA_def
    have hc𝔪 : cA ∈ IsLocalRing.maximalIdeal A := by
      apply (hker cA).mp
      exact hc

    have hden0 : ((r.den : ℤ) : AlgebraicClosure ℚ) ≠ 0 := by
      exact_mod_cast r.den_nz
    have hcnum : ((c : ↥(coeffSubring A ⊥)) : AlgebraicClosure ℚ) * ((r.den : ℤ) : AlgebraicClosure ℚ)
        = ((r.num : ℤ) : AlgebraicClosure ℚ) := by
      rw [← hr, eq_div_iff hden0 |>.mp]
      rw [show (algebraMap ℚ (AlgebraicClosure ℚ)) r = (r : AlgebraicClosure ℚ) from rfl]
      push_cast
      exact (Rat.cast_def r)

    have hnden : ¬ (q : ℤ) ∣ (r.den : ℤ) := by
      intro hq_den
      have hnum_unit : IsUnit (⟨((r.num : ℤ) : AlgebraicClosure ℚ), hintA r.num⟩ : A) := by
        apply hunit_int
        intro hq_num
        have h1 : (q : ℕ) ∣ Nat.gcd r.num.natAbs r.den :=
          Nat.dvd_gcd (Int.natCast_dvd.mp hq_num) (Int.natCast_dvd_natCast.mp hq_den)
        rw [r.reduced] at h1
        exact hqP.one_lt.ne' (Nat.dvd_one.mp h1)
      have hnum𝔪 : (⟨((r.num : ℤ) : AlgebraicClosure ℚ), hintA r.num⟩ : A) ∈ IsLocalRing.maximalIdeal A := by
        have e : (⟨((r.num : ℤ) : AlgebraicClosure ℚ), hintA r.num⟩ : A) = cA * ⟨((r.den : ℤ) : AlgebraicClosure ℚ), hintA r.den⟩ :=
          Subtype.ext hcnum.symm
        rw [e]
        exact Ideal.mul_mem_right _ _ hc𝔪
      exact (IsLocalRing.mem_maximalIdeal _).mp hnum𝔪 hnum_unit

    have hden_unit : IsUnit (⟨((r.den : ℤ) : AlgebraicClosure ℚ), hintA r.den⟩ : A) := hunit_int _ hnden
    have hqnum : (q : ℤ) ∣ r.num := by
      have hnum𝔪 : (⟨((r.num : ℤ) : AlgebraicClosure ℚ), hintA r.num⟩ : A) ∈ IsLocalRing.maximalIdeal A := by
        have e : (⟨((r.num : ℤ) : AlgebraicClosure ℚ), hintA r.num⟩ : A) = cA * ⟨((r.den : ℤ) : AlgebraicClosure ℚ), hintA r.den⟩ :=
          Subtype.ext hcnum.symm
        rw [e]
        exact Ideal.mul_mem_right _ _ hc𝔪
      have h0 : ((r.num : ℤ) : k) = 0 := by rw [← hred_int]; exact (hker _).mpr hnum𝔪
      exact (CharP.intCast_eq_zero_iff k q _).mp h0
    obtain ⟨n', hn'⟩ := hqnum

    obtain ⟨v, hv⟩ := hden_unit
    have hvinv : (((v⁻¹ : (↥A)ˣ) : A) : AlgebraicClosure ℚ) = (((r.den : ℤ) : AlgebraicClosure ℚ))⁻¹ := by
      have h1 : (((v : A) : AlgebraicClosure ℚ)) * (((v⁻¹ : (↥A)ˣ) : A) : AlgebraicClosure ℚ) = 1 := by
        rw [← Subring.coe_mul, ← Units.val_mul, mul_inv_cancel, Units.val_one]; rfl
      rw [hv] at h1
      exact (eq_inv_of_mul_eq_one_right h1)
    have hdA : ((n' : AlgebraicClosure ℚ)) * (((r.den : ℤ) : AlgebraicClosure ℚ))⁻¹ ∈ A := by
      rw [← hvinv]
      exact mul_mem (hintA n') (SetLike.coe_mem _)
    have hdK : ((n' : AlgebraicClosure ℚ)) * (((r.den : ℤ) : AlgebraicClosure ℚ))⁻¹ ∈ (⊥ : IntermediateField ℚ (AlgebraicClosure ℚ)) := by
      refine IntermediateField.mem_bot.mpr ⟨(n' : ℚ) / (r.den : ℚ), ?_⟩
      rw [show (algebraMap ℚ (AlgebraicClosure ℚ)) ((n' : ℚ) / (r.den : ℚ)) = (((n' : ℚ) / (r.den : ℚ) : ℚ) : AlgebraicClosure ℚ) from rfl]
      push_cast
      rw [div_eq_mul_inv]
    refine ⟨⟨_, Subring.mem_inf.mpr ⟨hdA, hdK⟩⟩, Subtype.ext ?_⟩
    show ((c : ↥(coeffSubring A ⊥)) : AlgebraicClosure ℚ) = ((q : ℕ) : AlgebraicClosure ℚ) * (((n' : AlgebraicClosure ℚ)) * (((r.den : ℤ) : AlgebraicClosure ℚ))⁻¹)
    rw [← mul_assoc, eq_mul_inv_iff_mul_eq₀ hden0, hcnum, hn']
    push_cast
    ring
  · rintro ⟨d, rfl⟩
    rw [map_mul, map_natCast, CharP.cast_eq_zero, zero_mul]
