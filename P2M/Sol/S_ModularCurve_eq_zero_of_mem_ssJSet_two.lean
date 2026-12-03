import Mathlib.AlgebraicGeometry.EllipticCurve.ModelsWithJ
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib
import Definitions.Def_ModularCurve_SupersingularModuli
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
namespace P2MW.S_ModularCurve_eq_zero_of_mem_ssJSet_two

set_option autoImplicit false

open ModularCurve WeierstrassCurve

namespace GaussPencil
namespace SS

theorem two_eq_zero (k : Type*) [Ring k] [CharP k 2] : (2 : k) = 0 := by
  simpa using CharP.cast_eq_zero k 2

theorem cast1728_eq_zero_of_two (k : Type*) [Ring k] [CharP k 2] : (1728 : k) = 0 := by
  rw [show (1728 : k) = 2 * 864 by norm_num, two_eq_zero k, zero_mul]

theorem exists_two_torsion_char_two {k : Type*} [Field k] [CharP k 2] [DecidableEq k]
    (a : k) (h0 : a ≠ 0) (ha4 : a ^ 4 = a) :
    ∃ P : (ofJNe0Or1728 a).toAffine.Point, P ≠ 0 ∧ 2 • P = 0 := by
  have h1728 : (1728 : k) = 0 := cast1728_eq_zero_of_two k
  have ha3 : a ^ 3 = 1 := by
    have : a * (a ^ 3 - 1) = 0 := by rw [mul_sub, mul_one, ← pow_succ', ha4, sub_self]
    rcases mul_eq_zero.mp this with h | h
    · exact absurd h h0
    · exact sub_eq_zero.mp h
  have hneg : ∀ x : k, -x = x := fun x => CharTwo.neg_eq x

  have heq : (ofJNe0Or1728 a).toAffine.Equation 0 a := by
    rw [WeierstrassCurve.Affine.equation_iff]
    simp only [ofJNe0Or1728, h1728, sub_zero]
    have : a ^ 5 = a ^ 2 := by rw [show (5 : ℕ) = 3 + 2 by norm_num, pow_add, ha3, one_mul]
    rw [this]
    linear_combination a ^ 2 * two_eq_zero k
  haveI : Fact (IsUnit a) := ⟨isUnit_iff_ne_zero.mpr h0⟩
  haveI : Fact (IsUnit (a - 1728)) := ⟨by rw [h1728, sub_zero]; exact isUnit_iff_ne_zero.mpr h0⟩
  have hns : (ofJNe0Or1728 a).toAffine.Nonsingular 0 a :=
    (WeierstrassCurve.Affine.equation_iff_nonsingular (W := ofJNe0Or1728 a)).mp heq
  refine ⟨WeierstrassCurve.Affine.Point.some _ _ hns, WeierstrassCurve.Affine.Point.some_ne_zero hns, ?_⟩
  have hy : a = (ofJNe0Or1728 a).toAffine.negY 0 a := by
    simp only [WeierstrassCurve.Affine.negY, ofJNe0Or1728, mul_zero, sub_zero]
    exact (hneg a).symm
  rw [two_nsmul]
  exact WeierstrassCurve.Affine.Point.add_self_of_Y_eq hy

end GaussPencil.SS

theorem solution
    {k : Type*} [Field k] [CharP k 2] [DecidableEq k]
    (a : k) (ha : a ∈ ssJSet 2 k) (ha2 : a ^ (2 ^ 2) = a) : a = 0 := by
  by_contra h0
  haveI : Fact (IsUnit a) := ⟨isUnit_iff_ne_zero.mpr h0⟩
  haveI : Fact (IsUnit (a - 1728)) :=
    ⟨by rw [GaussPencil.SS.cast1728_eq_zero_of_two k, sub_zero]; exact isUnit_iff_ne_zero.mpr h0⟩
  obtain ⟨P, hP0, hP2⟩ := GaussPencil.SS.exists_two_torsion_char_two a h0 (by simpa using ha2)
  exact hP0 (ha (ofJNe0Or1728 a) (ofJNe0Or1728_j a) P hP2)
