module
public import Definitions.Def_DrinfeldCurve_CoordRing
import Mathlib.RingTheory.Polynomial.Eisenstein.Basic
import Mathlib.Algebra.MvPolynomial.Division
import Lean.Compiler.LCNF.Main
import Lean.Elab.AssertExists
import Lean.Elab.BinderPredicates
import Lean.Elab.BuiltinCommand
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
import Lean.Elab.BuiltinTerm
import Lean.Elab.CheckTactic
import Lean.Elab.Command.WithWeakNamespace
import Lean.Elab.ConfigEval.Builtins
import Lean.Elab.Declaration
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
import Lean.Elab.Tactic.Calc
import Lean.Elab.Tactic.Cbv
import Lean.Elab.Tactic.CbvSimproc
import Lean.Elab.Tactic.Classical
import Lean.Elab.Tactic.Congr
import Lean.Elab.Tactic.Conv.Cbv
import Lean.Elab.Tactic.Conv.Change
import Lean.Elab.Tactic.Conv.Congr
import Lean.Elab.Tactic.Conv.Delta
import Lean.Elab.Tactic.Conv.Lets
import Lean.Elab.Tactic.Conv.Pattern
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
import Lean.Elab.Tactic.Ext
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
import Lean.Elab.Tactic.Omega.Frontend
import Lean.Elab.Tactic.RCases
import Lean.Elab.Tactic.Repeat
import Lean.Elab.Tactic.Rewrites
import Lean.Elab.Tactic.Rfl
import Lean.Elab.Tactic.Show
import Lean.Elab.Tactic.ShowTerm
import Lean.Elab.Tactic.SimpArith
import Lean.Elab.Tactic.Simpa
import Lean.Elab.Tactic.Simproc
import Lean.Elab.Tactic.SolveByElim
import Lean.Elab.Tactic.Symm
import Lean.Elab.Time
import Lean.Compiler.LCNF.CompilerM
import Lean.Elab.BuiltinDo.Basic
import Lean.Elab.BuiltinDo.Forward
import Lean.Elab.Calc
import Lean.Elab.MutualDef
import Lean.Elab.MutualInductive
import Lean.Elab.Notation
import Lean.Elab.StructInstHint
import Lean.Elab.Tactic.BVDecide.BVCheck
import Lean.Elab.Tactic.Change
import Lean.Elab.Tactic.Conv.Simp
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
import Lean.Elab.Tactic.Induction
import Lean.Elab.Tactic.Lets
import Lean.Elab.Tactic.Omega.Core
import Lean.Elab.Tactic.Unfold
import Lean.Linter.MissingDocs
import Lean.Meta.CheckTactic
import Lean.Meta.Tactic
import Lean.Meta.Tactic.Cbv.CbvSimproc
import Lean.Server.CodeActions.Attr
import Std.Time.DateTime.Timestamp
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_DrinfeldCurve_isDomain_coordRing_of_ne_one

set_option autoImplicit false

universe u

namespace DrinfeldCoordRingDomain

open Polynomial

variable {k : Type u} [Field k]

private theorem irreducible_rev (m : ℕ) :
    Irreducible (X ^ (m + 2) - C ((MvPolynomial.X 0 : MvPolynomial (Fin 1) k) ^ (m + 2)) * X ^ (m + 1)
      + C (MvPolynomial.X 0 : MvPolynomial (Fin 1) k)) := by
  set y : MvPolynomial (Fin 1) k := MvPolynomial.X 0 with hy_def
  have hy : Prime y := (MvPolynomial.X_prime : Prime (MvPolynomial.X (0 : Fin 1) : MvPolynomial (Fin 1) k))
  have hy0 : y ≠ 0 := hy.ne_zero
  have hmonic : (X ^ (m + 2) - C (y ^ (m + 2)) * X ^ (m + 1) + C y).Monic := by
    monicity!
  have hdeg : (X ^ (m + 2) - C (y ^ (m + 2)) * X ^ (m + 1) + C y).natDegree = m + 2 := by
    compute_degree!
  have hP : (Ideal.span {y}).IsPrime := (Ideal.span_singleton_prime hy0).mpr hy
  refine Polynomial.IsEisensteinAt.irreducible (𝓟 := Ideal.span {y}) ⟨?_, ?_, ?_⟩ hP hmonic.isPrimitive ?_
  · rw [hmonic.leadingCoeff, Ideal.mem_span_singleton]
    exact fun h => hy.not_unit (isUnit_of_dvd_one h)
  · intro n hn
    rw [hdeg] at hn
    rw [Ideal.mem_span_singleton]
    simp only [coeff_add, coeff_sub, coeff_X_pow, coeff_C_mul, coeff_C]
    have h1 : n ≠ m + 2 := by omega
    rw [if_neg h1, zero_sub]
    refine dvd_add (dvd_neg.mpr (dvd_mul_of_dvd_left (dvd_pow_self y (by omega)) _)) ?_
    split_ifs
    · exact dvd_rfl
    · exact dvd_zero y
  · rw [Ideal.span_singleton_pow, Ideal.mem_span_singleton]
    have hc : (X ^ (m + 2) - C (y ^ (m + 2)) * X ^ (m + 1) + C y).coeff 0 = y := by
      simp
    rw [hc]
    intro h
    have h1 : y * y ∣ y * 1 := by rwa [mul_one, ← sq]
    exact hy.not_unit (isUnit_of_dvd_one ((mul_dvd_mul_iff_left hy0).mp h1))
  · omega

private theorem isUnit_of_isUnit_reverse {R : Type*} [CommRing R] [IsDomain R] {a : R[X]} (ha : a.coeff 0 ≠ 0)
    (hu : IsUnit a.reverse) : IsUnit a := by
  obtain ⟨r, hr, hra⟩ := Polynomial.isUnit_iff.mp hu
  have htrail : a.natTrailingDegree = 0 := natTrailingDegree_eq_zero.mpr (Or.inr ha)
  have hdeg : a.natDegree = 0 := by
    have h := reverse_natDegree a
    rw [htrail, Nat.sub_zero, ← hra, natDegree_C] at h
    exact h.symm
  rw [eq_C_of_natDegree_eq_zero hdeg] at hra ⊢
  rw [reverse_C] at hra
  rw [← hra]
  exact isUnit_C.mpr hr

private theorem irreducible_of_reverse {R : Type*} [CommRing R] [IsDomain R] {f : R[X]} (h0 : f.coeff 0 ≠ 0)
    (h : Irreducible f.reverse) : Irreducible f := by
  refine ⟨fun hu => h.not_isUnit ?_, fun a b hab => ?_⟩
  · obtain ⟨r, hr, rfl⟩ := Polynomial.isUnit_iff.mp hu
    rw [reverse_C]
    exact isUnit_C.mpr hr
  · have hab0 : a.coeff 0 * b.coeff 0 ≠ 0 := by rwa [← mul_coeff_zero, ← hab]
    have hrev : f.reverse = a.reverse * b.reverse := by rw [hab, reverse_mul_of_domain]
    rcases h.isUnit_or_isUnit hrev with ha | hb
    · exact Or.inl (isUnit_of_isUnit_reverse (left_ne_zero_of_mul hab0) ha)
    · exact Or.inr (isUnit_of_isUnit_reverse (right_ne_zero_of_mul hab0) hb)

private theorem irreducible_rel (m : ℕ) :
    Irreducible (C (MvPolynomial.X 0 : MvPolynomial (Fin 1) k) * X ^ (m + 2)
      - C ((MvPolynomial.X 0 : MvPolynomial (Fin 1) k) ^ (m + 2)) * X + 1) := by
  set y : MvPolynomial (Fin 1) k := MvPolynomial.X 0 with hy_def
  have hy0 : y ≠ 0 := MvPolynomial.X_ne_zero 0
  set F : Polynomial (MvPolynomial (Fin 1) k) := C y * X ^ (m + 2) - C (y ^ (m + 2)) * X + 1 with hF_def
  have hdeg : F.natDegree = m + 2 := by
    rw [hF_def]
    compute_degree!
    all_goals (rw [if_neg (by omega), sub_zero]; exact hy0)
  have h0 : F.coeff 0 ≠ 0 := by
    rw [hF_def]
    simp only [coeff_add, coeff_sub, coeff_C_mul, coeff_X_pow, coeff_one]
    rw [if_neg (by omega : (0 : ℕ) ≠ m + 2)]
    simp
  refine irreducible_of_reverse h0 ?_
  have hrev : F.reverse = X ^ (m + 2) - C (y ^ (m + 2)) * X ^ (m + 1) + C y := by
    rw [Polynomial.reverse, hdeg, hF_def, reflect_add, reflect_sub, reflect_C_mul_X_pow, ← pow_one (X : (MvPolynomial
      (Fin 1) k)[X]), reflect_C_mul_X_pow, ← C_1, reflect_C, C_1, one_mul, revAt_le (le_refl _),
      revAt_le (by omega : 1 ≤ m + 2), Nat.sub_self, pow_zero, mul_one, pow_one]
    have : m + 2 - 1 = m + 1 := by omega
    rw [this]
    ring
  rw [hrev]
  exact irreducible_rev m

private theorem prime_rel (q : ℕ) (hq : q ≠ 1) :
    Prime (1 - DrinfeldCurve.drinfeldPoly q k) := by
  rw [← MulEquiv.prime_iff (MvPolynomial.finSuccEquiv k 1)]
  have hX1 : (MvPolynomial.X 1 : MvPolynomial (Fin 2) k) = MvPolynomial.X (Fin.succ 0) := rfl
  have himg : MvPolynomial.finSuccEquiv k 1 (1 - DrinfeldCurve.drinfeldPoly q k)
      = C (MvPolynomial.X 0) * X ^ q - C ((MvPolynomial.X 0 : MvPolynomial (Fin 1) k) ^ q) * X + 1 := by
    rw [DrinfeldCurve.drinfeldPoly, hX1, map_sub, map_one, map_sub, map_mul, map_mul, map_pow, map_pow,
      MvPolynomial.finSuccEquiv_X_zero, MvPolynomial.finSuccEquiv_X_succ, ← C_pow]
    ring
  rw [himg]
  rcases q with _ | _ | m
  ·
    have : C (MvPolynomial.X 0) * X ^ 0 - C ((MvPolynomial.X 0 : MvPolynomial (Fin 1) k) ^ 0) * X + 1
        = -(X - C (MvPolynomial.X 0 + 1)) := by
      rw [pow_zero, pow_zero, mul_one, C_1, one_mul, map_add, C_1]
      ring
    rw [this]
    exact ((Associated.refl _).neg_right).prime (prime_X_sub_C _)
  · exact absurd rfl hq
  · exact (irreducible_rel m).prime

end DrinfeldCoordRingDomain

theorem solution (q : ℕ) (hq : q ≠ 1) (k : Type u) [Field k] : IsDomain (DrinfeldCurve.CoordRing q k) := by
  have hp : Prime (1 - DrinfeldCurve.drinfeldPoly q k) := DrinfeldCoordRingDomain.prime_rel q hq
  have hI : DrinfeldCurve.drinfeldIdeal q k = Ideal.span {1 - DrinfeldCurve.drinfeldPoly q k} := by
    rw [DrinfeldCurve.drinfeldIdeal, ← Ideal.span_singleton_neg, neg_sub]
  haveI hP : (Ideal.span {1 - DrinfeldCurve.drinfeldPoly q k}).IsPrime :=
    (Ideal.span_singleton_prime hp.ne_zero).mpr hp
  change IsDomain (MvPolynomial (Fin 2) k ⧸ DrinfeldCurve.drinfeldIdeal q k)
  rw [hI]
  infer_instance
