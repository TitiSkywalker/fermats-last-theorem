import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.IsPoly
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
namespace P2MW.S_ModularCurve_zero_mem_ssJSet_of_lt_five

set_option autoImplicit false

open ModularCurve

namespace Ws14Port

theorem doubling_identity {R : Type*} [CommRing R] (W : WeierstrassCurve R) {x y : R}
    (h : W.toAffine.Equation x y) :
    (3 * x ^ 2 + 2 * W.a₂ * x + W.a₄ - W.a₁ * y) ^ 2
      + W.a₁ * (3 * x ^ 2 + 2 * W.a₂ * x + W.a₄ - W.a₁ * y) * (y - W.toAffine.negY x y)
      - (W.a₂ + 3 * x) * (y - W.toAffine.negY x y) ^ 2
      = -(3 * x ^ 4 + W.b₂ * x ^ 3 + 3 * W.b₄ * x ^ 2 + 3 * W.b₆ * x + W.b₈) := by
  rw [WeierstrassCurve.Affine.equation_iff] at h
  simp only [WeierstrassCurve.Affine.negY, WeierstrassCurve.b₂, WeierstrassCurve.b₄,
    WeierstrassCurve.b₆, WeierstrassCurve.b₈]
  linear_combination (-(W.a₁ ^ 2 + 4 * W.a₂ + 12 * x)) * h

theorem eq_zero_of_two_nsmul_eq_zero_of_char_two {K : Type*} [Field K] [DecidableEq K] [CharP K 2]
    (W : WeierstrassCurve K) [W.IsElliptic] (hj : W.j = 0) (P : W.toAffine.Point)
    (hP : 2 • P = 0) : P = 0 := by
  have h2 : (2 : K) = 0 := by simpa using CharP.cast_eq_zero K 2
  have ha1 : W.a₁ = 0 := W.j_eq_zero_iff_of_char_two.mp hj
  rw [two_nsmul] at hP
  have hneg : P = -P := eq_neg_of_add_eq_zero_left hP
  rcases P with _ | ⟨x, y, hxy⟩
  · rfl
  exfalso
  rw [WeierstrassCurve.Affine.Point.neg_some] at hneg
  injection hneg with _ hy
  have ha3 : W.a₃ = 0 := by
    simp only [WeierstrassCurve.Affine.negY] at hy
    linear_combination hy - y * h2 - x * ha1
  apply W.Δ'.ne_zero
  rw [W.coe_Δ', W.Δ_of_char_two, ha1, ha3]
  ring

theorem eq_zero_of_three_nsmul_eq_zero_of_char_three {K : Type*} [Field K] [DecidableEq K]
    [CharP K 3] (W : WeierstrassCurve K) [W.IsElliptic] (hj : W.j = 0) (P : W.toAffine.Point)
    (hP : 3 • P = 0) : P = 0 := by
  have h3 : (3 : K) = 0 := by simpa using CharP.cast_eq_zero K 3
  have hb2 : W.b₂ = 0 := W.j_eq_zero_iff_of_char_three.mp hj
  have hΔ : W.Δ = W.b₄ ^ 3 := by
    rw [W.Δ_of_char_three, hb2]
    linear_combination (-3 * W.b₄ ^ 3) * h3
  have hb4 : W.b₄ ≠ 0 := fun h =>
    W.Δ'.ne_zero (by rw [W.coe_Δ', hΔ, h, zero_pow three_ne_zero])
  have hb8 : W.b₈ = -W.b₄ ^ 2 := by
    rw [W.b_relation_of_char_three, hb2, zero_mul, zero_sub]
  rw [show (3 : ℕ) = 2 + 1 from rfl, succ_nsmul, two_nsmul] at hP
  have h2P : P + P = -P := eq_neg_of_add_eq_zero_left hP
  rcases P with _ | ⟨x, y, hxy⟩
  · rfl
  exfalso
  by_cases hy : y = W.toAffine.negY x y
  ·
    rw [WeierstrassCurve.Affine.Point.add_self_of_Y_eq hy] at h2P
    exact WeierstrassCurve.Affine.Point.some_ne_zero _ (neg_eq_zero.mp h2P.symm)
  · rw [WeierstrassCurve.Affine.Point.add_self_of_Y_ne hy,
      WeierstrassCurve.Affine.Point.neg_some] at h2P
    injection h2P with hX _
    have hd : y - W.toAffine.negY x y ≠ 0 := sub_ne_zero.mpr hy
    set d := y - W.toAffine.negY x y with hd_def
    set n := 3 * x ^ 2 + 2 * W.a₂ * x + W.a₄ - W.a₁ * y with hn_def
    set ℓ := W.toAffine.slope x x y y with hℓ_def
    have hℓ : ℓ * d = n := by
      rw [hℓ_def, WeierstrassCurve.Affine.slope_of_Y_ne rfl hy]
      exact div_mul_cancel₀ _ hd
    simp only [WeierstrassCurve.Affine.addX] at hX

    have key : n ^ 2 + W.a₁ * n * d - (W.a₂ + 3 * x) * d ^ 2 = 0 := by
      linear_combination d ^ 2 * hX - (n + ℓ * d) * hℓ - W.a₁ * d * hℓ
    have ident := doubling_identity W hxy.1
    have hΨ : 3 * x ^ 4 + W.b₂ * x ^ 3 + 3 * W.b₄ * x ^ 2 + 3 * W.b₆ * x + W.b₈ = 0 := by
      linear_combination ident - key
    have hb4sq : W.b₄ ^ 2 = 0 := by
      linear_combination -hΨ + (x ^ 4 + W.b₄ * x ^ 2 + W.b₆ * x) * h3 + x ^ 3 * hb2 + hb8
    exact hb4 (pow_eq_zero_iff two_ne_zero |>.mp hb4sq)

end Ws14Port

theorem solution
    {q : ℕ} [Fact q.Prime] (hq : q < 5) {K : Type*} [Field K] [DecidableEq K] [CharP K q] :
    (0 : K) ∈ ssJSet q K := by
  have hp : q.Prime := Fact.out
  have hq23 : q = 2 ∨ q = 3 := by
    interval_cases q
    · exact absurd hp (by decide)
    · exact absurd hp (by decide)
    · exact Or.inl rfl
    · exact Or.inr rfl
    · exact absurd hp (by decide)
  intro W _ hj P hP
  rcases hq23 with rfl | rfl
  · exact Ws14Port.eq_zero_of_two_nsmul_eq_zero_of_char_two W hj P hP
  · exact Ws14Port.eq_zero_of_three_nsmul_eq_zero_of_char_three W hj P hP
