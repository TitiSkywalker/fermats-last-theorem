import Definitions.Def_CerednikDrinfeld_FormalUpperHalfPlaneDatum
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.IsPoly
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
namespace P2MW.S_CerednikDrinfeld_FormalOmega_eq_of_frobTwist_eq_frobTwist_of_isNilpotent_of_nontrivial

set_option autoImplicit false

open CerednikDrinfeld CerednikDrinfeld.FormalOmega

namespace F530

variable {𝒪 : Type} [CommRing 𝒪] {Onr : Type} [CommRing Onr] [Algebra 𝒪 Onr] (Fr : Onr ≃ₐ[𝒪] Onr)

theorem frobTwist_frobTwist {B : Type} [CommRing B] [Algebra 𝒪 B] (a b : ℤ) (ψ : Onr →ₐ[𝒪] B) :
    frobTwist Onr Fr a (frobTwist Onr Fr b ψ) = frobTwist Onr Fr (b + a) ψ := by
  apply AlgHom.ext
  intro x
  simp [frobTwist, AlgHom.comp_apply, zpow_add, AlgEquiv.mul_apply]

theorem frobTwist_zero {B : Type} [CommRing B] [Algebra 𝒪 B] (ψ : Onr →ₐ[𝒪] B) :
    frobTwist Onr Fr 0 ψ = ψ := by
  apply AlgHom.ext
  intro x
  simp [frobTwist]

theorem apply_pow_aux {r : ℕ} (π' : Onr) {F : Type} [CommRing F] (φ : Onr →+* F)
    (hφ : ∀ x ∈ Ideal.span ({π'} : Set Onr), φ x = 0)
    (hFr : ∀ x : Onr, Fr x - x ^ r ∈ Ideal.span ({π'} : Set Onr)) :
    ∀ (k : ℕ) (x : Onr), φ ((Fr ^ k) x) = φ x ^ (r ^ k) := by
  intro k
  induction k with
  | zero => intro x; simp
  | succ k ih =>
      intro x
      rw [pow_succ, AlgEquiv.mul_apply, ih (Fr x)]
      have h1 : φ (Fr x) = φ x ^ r := by
        have := hφ _ (hFr x)
        rw [map_sub, sub_eq_zero, map_pow] at this
        exact this
      rw [h1, ← pow_mul, pow_succ']

theorem eq_zero_of_frobTwist_eq {r : ℕ} [Fact r.Prime] (π : 𝒪) [Nontrivial Onr]
    (hOnr_closed : ∀ p : Polynomial Onr, p.Monic → 0 < p.natDegree → ∃ x : Onr, Polynomial.eval x p ∈ Ideal.span {algebraMap 𝒪 Onr π})
    (hFr : ∀ x : Onr, Fr x - x ^ r ∈ Ideal.span {algebraMap 𝒪 Onr π})
    {B : Type} [CommRing B] [Algebra 𝒪 B] [Nontrivial B] (hB : IsNilpotent (algebraMap 𝒪 B π))
    (ψ : Onr →ₐ[𝒪] B) (m : ℤ) (hm : frobTwist Onr Fr m ψ = ψ) : m = 0 := by
  classical

  have key : ∀ k : ℕ, frobTwist Onr Fr (k : ℤ) ψ = ψ → k = 0 := by
    intro k hk
    by_contra hk0
    have hk1 : 1 ≤ k := Nat.one_le_iff_ne_zero.mpr hk0

    obtain ⟨𝔫, h𝔫⟩ := Ideal.exists_maximal B
    letI : Field (B ⧸ 𝔫) := Ideal.Quotient.field 𝔫
    set φ : Onr →+* B ⧸ 𝔫 := (Ideal.Quotient.mk 𝔫).comp (ψ : Onr →+* B) with hφdef
    have hφπ : φ (algebraMap 𝒪 Onr π) = 0 := by
      have h1 : (ψ : Onr →+* B) (algebraMap 𝒪 Onr π) = algebraMap 𝒪 B π := ψ.commutes π
      have h2 : IsNilpotent (φ (algebraMap 𝒪 Onr π)) := by
        rw [hφdef, RingHom.comp_apply, h1]
        exact hB.map _
      exact h2.eq_zero
    have hφI : ∀ x ∈ Ideal.span ({algebraMap 𝒪 Onr π} : Set Onr), φ x = 0 := by
      intro x hx
      obtain ⟨y, rfl⟩ := Ideal.mem_span_singleton'.mp hx
      rw [map_mul, hφπ, mul_zero]

    have hfix : ∀ x : Onr, φ x ^ (r ^ k) = φ x := by
      intro x
      rw [← apply_pow_aux Fr (algebraMap 𝒪 Onr π) φ hφI hFr k x]
      have := AlgHom.congr_fun hk x
      simp only [frobTwist, AlgHom.comp_apply, zpow_natCast, AlgEquiv.coe_algHom] at this
      rw [hφdef, RingHom.comp_apply, RingHom.comp_apply]
      exact congrArg (Ideal.Quotient.mk 𝔫) this

    set q : ℕ := r ^ k with hq
    have hr2 : 2 ≤ r := (Fact.out : r.Prime).two_le
    have hq2 : 2 ≤ q := by
      rw [hq]
      calc 2 ≤ r := hr2
        _ = r ^ 1 := (pow_one r).symm
        _ ≤ r ^ k := Nat.pow_le_pow_right (by omega) hk1
    have hlt : (Polynomial.X - Polynomial.C (1 : Onr)).natDegree < (Polynomial.X ^ q : Polynomial Onr).natDegree := by
      rw [Polynomial.natDegree_X_sub_C, Polynomial.natDegree_X_pow]; omega
    have hmonic : (Polynomial.X ^ q - (Polynomial.X - Polynomial.C (1 : Onr))).Monic :=
      Polynomial.Monic.sub_of_left (Polynomial.monic_X_pow q) (Polynomial.degree_lt_degree hlt)
    have hdeg : 0 < (Polynomial.X ^ q - (Polynomial.X - Polynomial.C (1 : Onr))).natDegree := by
      rw [Polynomial.natDegree_sub_eq_left_of_natDegree_lt hlt, Polynomial.natDegree_X_pow]; omega
    obtain ⟨x₀, hx₀⟩ := hOnr_closed _ hmonic hdeg
    have h0 := hφI _ hx₀
    simp only [Polynomial.eval_sub, Polynomial.eval_pow, Polynomial.eval_X, Polynomial.eval_C, map_sub, map_pow,
      map_one] at h0
    rw [hfix x₀] at h0
    simp at h0
  rcases Int.eq_nat_or_neg m with ⟨k, rfl | rfl⟩
  · exact_mod_cast key k hm
  · have hk : frobTwist Onr Fr (k : ℤ) ψ = ψ := by
      have := congrArg (frobTwist Onr Fr (k : ℤ)) hm
      rw [frobTwist_frobTwist, neg_add_cancel, frobTwist_zero] at this
      exact this.symm
    have := key k hk
    simp [this]

theorem eq_of_frobTwist_eq_frobTwist {r : ℕ} [Fact r.Prime] (π : 𝒪) [Nontrivial Onr]
    (hOnr_closed : ∀ p : Polynomial Onr, p.Monic → 0 < p.natDegree → ∃ x : Onr, Polynomial.eval x p ∈ Ideal.span {algebraMap 𝒪 Onr π})
    (hFr : ∀ x : Onr, Fr x - x ^ r ∈ Ideal.span {algebraMap 𝒪 Onr π})
    {B : Type} [CommRing B] [Algebra 𝒪 B] [Nontrivial B] (hB : IsNilpotent (algebraMap 𝒪 B π))
    (ψ : Onr →ₐ[𝒪] B) (a b : ℤ) (h : frobTwist Onr Fr a ψ = frobTwist Onr Fr b ψ) : a = b := by
  have h2 : frobTwist Onr Fr (a - b) ψ = ψ := by
    have := congrArg (frobTwist Onr Fr (-b)) h
    rw [frobTwist_frobTwist, frobTwist_frobTwist, add_neg_cancel, frobTwist_zero] at this
    rw [← sub_eq_add_neg] at this
    exact this
  have := eq_zero_of_frobTwist_eq Fr π hOnr_closed hFr hB ψ (a - b) h2
  omega

end F530

theorem solution
    {𝒪 : Type} [CommRing 𝒪] (π : 𝒪) {r : ℕ} [Fact r.Prime]
    (Onr : Type) [CommRing Onr] [Nontrivial Onr] [Algebra 𝒪 Onr] (Fr : Onr ≃ₐ[𝒪] Onr)
    (hOnr_closed : ∀ p : Polynomial Onr, p.Monic → 0 < p.natDegree →
      ∃ x : Onr, Polynomial.eval x p ∈ Ideal.span {algebraMap 𝒪 Onr π})
    (hFr : ∀ x : Onr, Fr x - x ^ r ∈ Ideal.span {algebraMap 𝒪 Onr π})
    (B : Type) [CommRing B] [Algebra 𝒪 B] [Nontrivial B] (hB : IsNilpotent (algebraMap 𝒪 B π))
    (ψ : Onr →ₐ[𝒪] B) (a b : ℤ) (h : frobTwist Onr Fr a ψ = frobTwist Onr Fr b ψ) : a = b :=
  F530.eq_of_frobTwist_eq_frobTwist Fr π hOnr_closed hFr hB ψ a b h
