import Definitions.Def_CerednikDrinfeld_FormalUpperHalfPlaneDatum
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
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
namespace P2MW.S_CerednikDrinfeld_FormalOmega_frobTwist_eq_of_comp_frobTwist_eq_comp_of_squareZero

set_option autoImplicit false

open CerednikDrinfeld CerednikDrinfeld.FormalOmega

namespace FrobCancel

open Polynomial

theorem mk_pow_apply {𝒪 : Type} [CommRing 𝒪] (π : 𝒪) (r : ℕ)
    (Onr : Type) [CommRing Onr] [Algebra 𝒪 Onr] (Fr : Onr ≃ₐ[𝒪] Onr)
    (hFr : ∀ x : Onr, Fr x - x ^ r ∈ Ideal.span {algebraMap 𝒪 Onr π}) (m : ℕ) (x : Onr) :
    Ideal.Quotient.mk (Ideal.span {algebraMap 𝒪 Onr π}) ((Fr ^ m) x) =
      Ideal.Quotient.mk (Ideal.span {algebraMap 𝒪 Onr π}) x ^ (r ^ m) := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [pow_succ', AlgEquiv.mul_apply, pow_succ, pow_mul, ← ih, ← map_pow, eq_comm, ← sub_eq_zero, ← map_sub,
      Ideal.Quotient.eq_zero_iff_mem]
    have := hFr ((Fr ^ m) x)
    rwa [← Ideal.neg_mem_iff, neg_sub] at this

theorem main
    {𝒪 : Type} [CommRing 𝒪] (π : 𝒪) (r : ℕ) [Fact r.Prime]
    (Onr : Type) [CommRing Onr] [Algebra 𝒪 Onr] (Fr : Onr ≃ₐ[𝒪] Onr)
    (hOnr_closed : ∀ q : Polynomial Onr, q.Monic → 0 < q.natDegree → ∃ x : Onr, Polynomial.eval x q ∈ Ideal.span {algebraMap 𝒪 Onr π})
    (hFr : ∀ x : Onr, Fr x - x ^ r ∈ Ideal.span {algebraMap 𝒪 Onr π})
    {B B₀ : Type} [CommRing B] [Algebra 𝒪 B] [CommRing B₀] [Algebra 𝒪 B₀]
    (hB₀ : IsNilpotent (algebraMap 𝒪 B₀ π))
    (p : B →ₐ[𝒪] B₀) (hp2 : ∀ s t : B, p s = 0 → p t = 0 → s * t = 0)
    (χ : Onr →ₐ[𝒪] B) (k : ℤ)
    (h : p.comp (frobTwist Onr Fr k χ) = p.comp χ) :
    frobTwist Onr Fr k χ = χ := by
  classical
  set I : Ideal Onr := Ideal.span {algebraMap 𝒪 Onr π} with hI

  have hpt : ∀ x, p (χ ((Fr ^ k) x)) = p (χ x) := fun x => by
    have := AlgHom.congr_fun h x
    simpa [frobTwist] using this

  by_cases hB : (1 : B) = 0
  · have : Subsingleton B := subsingleton_of_zero_eq_one hB.symm
    exact AlgHom.ext fun _ => Subsingleton.elim _ _

  by_cases hk : k = 0
  · subst hk; ext x; simp [frobTwist]
  obtain ⟨m, hm, hS⟩ : ∃ m : ℕ, 0 < m ∧ ∀ x, p (χ ((Fr ^ m) x)) = p (χ x) := by
    rcases Int.eq_nat_or_neg k with ⟨m, rfl | rfl⟩
    · refine ⟨m, Nat.pos_of_ne_zero (by rintro rfl; exact hk (by simp)), fun x => ?_⟩
      have := hpt x; rwa [zpow_natCast] at this
    · refine ⟨m, Nat.pos_of_ne_zero (by rintro rfl; exact hk (by simp)), fun x => ?_⟩
      have := hpt ((Fr ^ m) x)
      rw [zpow_neg, zpow_natCast, ← AlgEquiv.mul_apply, inv_mul_cancel, AlgEquiv.one_apply] at this
      exact this.symm

  have hr2 : 2 ≤ r ^ m := by
    calc 2 ≤ r := (Fact.out : r.Prime).two_le
      _ = r ^ 1 := (pow_one r).symm
      _ ≤ r ^ m := Nat.pow_le_pow_right (Fact.out : r.Prime).pos hm

  have hx : ∃ x : Onr, (Fr ^ m) x - x - 1 ∈ I := by
    rcases subsingleton_or_nontrivial Onr with hO | hO
    · exact ⟨0, by rw [Subsingleton.elim ((Fr ^ m) 0 - 0 - 1) 0]; exact I.zero_mem⟩
    · have hlt : (X + C 1 : Polynomial Onr).natDegree < (X ^ (r ^ m) : Polynomial Onr).natDegree := by
        rw [Polynomial.natDegree_X_pow]
        calc (X + C 1 : Polynomial Onr).natDegree ≤ 1 := by
                refine (Polynomial.natDegree_add_le _ _).trans (max_le ?_ ?_)
                · exact Polynomial.natDegree_X_le
                · exact (Polynomial.natDegree_C 1).le.trans zero_le_one
          _ < r ^ m := hr2
      have hdeg' : (X ^ (r ^ m) - (X + C 1) : Polynomial Onr).natDegree = r ^ m := by
        rw [Polynomial.natDegree_sub_eq_left_of_natDegree_lt hlt, Polynomial.natDegree_X_pow]
      have hmonic : (X ^ (r ^ m) - (X + C 1) : Polynomial Onr).Monic :=
        Polynomial.Monic.sub_of_left (Polynomial.monic_X_pow _) (Polynomial.degree_lt_degree hlt)
      have hdeg : 0 < (X ^ (r ^ m) - (X + C 1) : Polynomial Onr).natDegree := by rw [hdeg']; omega
      obtain ⟨x, hxr⟩ := hOnr_closed _ hmonic hdeg
      refine ⟨x, ?_⟩
      have e2 : (Fr ^ m) x - x ^ (r ^ m) ∈ I := by
        rw [← Ideal.Quotient.eq_zero_iff_mem, map_sub, sub_eq_zero, mk_pow_apply π r Onr Fr hFr m x, map_pow]
      have e3 : x ^ (r ^ m) - (x + 1) ∈ I := by
        simpa [Polynomial.eval_sub, Polynomial.eval_pow, Polynomial.eval_X, Polynomial.eval_add, Polynomial.eval_C] using hxr
      have := I.add_mem e2 e3
      convert this using 1
      ring
  obtain ⟨x, hx⟩ := hx
  obtain ⟨y, hy⟩ := Ideal.mem_span_singleton'.mp hx

  have key : p (χ ((Fr ^ m) x)) - p (χ x) = 1 + algebraMap 𝒪 B₀ π * p (χ y) := by
    have hx' : (Fr ^ m) x = x + 1 + y * algebraMap 𝒪 Onr π := by rw [hy]; ring
    rw [hx', map_add, map_add, map_add, map_add, map_one, map_one, map_mul, map_mul, AlgHom.commutes, AlgHom.commutes]
    ring
  have h0 : (1 : B₀) + algebraMap 𝒪 B₀ π * p (χ y) = 0 := by rw [← key, hS x, sub_self]
  have hnil : IsNilpotent (algebraMap 𝒪 B₀ π * p (χ y)) := by
    obtain ⟨N, hN⟩ := hB₀
    exact ⟨N, by rw [mul_pow, hN, zero_mul]⟩
  have hu := hnil.isUnit_one_add
  rw [h0, isUnit_zero_iff] at hu
  have hp1 : p 1 = 0 := by rw [map_one, ← hu]
  exact absurd (by simpa using hp2 1 1 hp1 hp1) hB

end FrobCancel

theorem solution
    {𝒪 : Type} [CommRing 𝒪] (π : 𝒪) (r : ℕ) [Fact r.Prime]
    (Onr : Type) [CommRing Onr] [Algebra 𝒪 Onr] (Fr : Onr ≃ₐ[𝒪] Onr)
    (hOnr_closed : ∀ q : Polynomial Onr, q.Monic → 0 < q.natDegree → ∃ x : Onr, Polynomial.eval x q ∈ Ideal.span {algebraMap 𝒪 Onr π})
    (hFr : ∀ x : Onr, Fr x - x ^ r ∈ Ideal.span {algebraMap 𝒪 Onr π})
    {B B₀ : Type} [CommRing B] [Algebra 𝒪 B] [CommRing B₀] [Algebra 𝒪 B₀]
    (hB₀ : IsNilpotent (algebraMap 𝒪 B₀ π))
    (p : B →ₐ[𝒪] B₀) (hp2 : ∀ s t : B, p s = 0 → p t = 0 → s * t = 0)
    (χ : Onr →ₐ[𝒪] B) (k : ℤ)
    (h : p.comp (frobTwist Onr Fr k χ) = p.comp χ) :
    frobTwist Onr Fr k χ = χ :=
  FrobCancel.main π r Onr Fr hOnr_closed hFr hB₀ p hp2 χ k h
