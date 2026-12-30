module
public import Mathlib.Algebra.Algebra.Rat
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FieldSimp
import Mathlib.AlgebraicGeometry.EllipticCurve.Weierstrass
import Mathlib.Data.ZMod.Basic
import Mathlib.RingTheory.Int.Basic
import Mathlib.Data.Rat.Floor
import Definitions.Def_FLTPrelim_GaloisRep
import Mathlib.RingTheory.Valuation.ValuationSubring
public import Definitions.Def_EllipticCurve_ZeroComponentAt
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
import Std.Time.DateTime
set_option backward.proofsInPublic true
set_option Elab.async true
set_option backward.privateInPublic true
set_option backward.privateInPublic.warn false
@[expose] public section
namespace P2MW.S_WeierstrassCurve_not_inZeroComponentAt_some_iff_of_criticalCentre

open WeierstrassCurve WeierstrassCurve.Affine WeierstrassCurve.Affine.Point

namespace NE0Aux

open IsLocalRing

theorem nonsingular_of_isNode_of_ne {k : Type*} [Field k] (W : WeierstrassCurve k) (x₀ y₀ : k)
    (he : W.toAffine.Equation x₀ y₀) (hs : ¬ W.toAffine.Nonsingular x₀ y₀)
    (hnode : W.b₂ + 12 * x₀ ≠ 0) {x y : k} (h : W.toAffine.Equation x y) (hx : x ≠ x₀) :
    W.toAffine.Nonsingular x y := by

  rw [nonsingular_iff'] at hs
  push Not at hs
  obtain ⟨hFX₀, hFY₀⟩ := hs he
  have e₁ : W.toAffine.a₁ = W.a₁ := rfl
  have e₂ : W.toAffine.a₂ = W.a₂ := rfl
  have e₃ : W.toAffine.a₃ = W.a₃ := rfl
  have e₄ : W.toAffine.a₄ = W.a₄ := rfl
  have e₆ : W.toAffine.a₆ = W.a₆ := rfl
  rw [equation_iff, e₁, e₂, e₃, e₄, e₆] at he h
  rw [e₁, e₂, e₄] at hFX₀
  rw [e₁, e₃] at hFY₀

  have hc₄x₀ : W.c₄ * x₀ + (W.b₂ * W.b₄ - 18 * W.b₆) = 0 := by
    simp only [WeierstrassCurve.c₄, WeierstrassCurve.b₂, WeierstrassCurve.b₄, WeierstrassCurve.b₆]
    linear_combination (W.a₁ ^ 2 + 4 * W.a₂ + 12 * x₀) * (W.a₁ * hFY₀ - 2 * hFX₀)
      - 18 * ((2 * y₀ + W.a₁ * x₀ + W.a₃) * hFY₀ - 4 * he)
  have hc₄ : W.c₄ = (W.b₂ + 12 * x₀) ^ 2 := by
    simp only [WeierstrassCurve.c₄, WeierstrassCurve.b₂, WeierstrassCurve.b₄]
    linear_combination (-24) * (W.a₁ * hFY₀ - 2 * hFX₀)

  rw [nonsingular_iff', equation_iff, e₁, e₂, e₃, e₄, e₆]
  refine ⟨h, ?_⟩
  by_contra hxy
  push Not at hxy
  obtain ⟨hFX, hFY⟩ := hxy
  have hc₄x : W.c₄ * x + (W.b₂ * W.b₄ - 18 * W.b₆) = 0 := by
    simp only [WeierstrassCurve.c₄, WeierstrassCurve.b₂, WeierstrassCurve.b₄, WeierstrassCurve.b₆]
    linear_combination (W.a₁ ^ 2 + 4 * W.a₂ + 12 * x) * (W.a₁ * hFY - 2 * hFX)
      - 18 * ((2 * y + W.a₁ * x + W.a₃) * hFY - 4 * h)
  have hdiff : (W.b₂ + 12 * x₀) ^ 2 * (x - x₀) = 0 := by
    rw [← hc₄]; linear_combination hc₄x - hc₄x₀
  rcases mul_eq_zero.mp hdiff with h0 | h0
  · exact hnode (pow_eq_zero_iff (n := 2) (by norm_num) |>.mp h0)
  · exact hx (sub_eq_zero.mp h0)

variable {K : Type*} [Field K]

section curves

variable (A : ValuationSubring K) (W : WeierstrassCurve ℤ)

theorem baseChange_eq [Algebra ℚ K] :
    WeierstrassCurve.baseChange (W.map (Int.castRingHom ℚ)) K
      = (W.map (Int.castRingHom A)).map A.subtype := by
  rw [WeierstrassCurve.baseChange, WeierstrassCurve.map_map, WeierstrassCurve.map_map]
  exact congrArg W.map (RingHom.ext_int _ _)

theorem map_residue_eq :
    (W.map (Int.castRingHom A)).map (residue A) = W.map (Int.castRingHom (ResidueField A)) := by
  rw [WeierstrassCurve.map_map]
  exact congrArg W.map (RingHom.ext_int _ _)

end curves

theorem y_mem (A : ValuationSubring K) (W : WeierstrassCurve ℤ) {x y : K}
    (he : y ^ 2 + (W.a₁ : K) * x * y + (W.a₃ : K) * y
      = x ^ 3 + (W.a₂ : K) * x ^ 2 + (W.a₄ : K) * x + (W.a₆ : K)) (hx : x ∈ A) : y ∈ A := by
  by_contra hy
  have hy0 : y ≠ 0 := by rintro rfl; exact hy A.zero_mem

  have ht : A.valuation y⁻¹ < 1 := by
    have h1 : ¬ A.valuation y ≤ 1 := by rwa [A.valuation_le_one_iff]
    rw [not_le] at h1
    rw [map_inv₀, inv_lt_one₀ (lt_trans zero_lt_one h1)]
    exact h1

  have key : (1 : K) + ((W.a₁ : K) * x + (W.a₃ : K)) * y⁻¹
      = (x ^ 3 + (W.a₂ : K) * x ^ 2 + (W.a₄ : K) * x + (W.a₆ : K)) * y⁻¹ * y⁻¹ := by
    rw [← he]
    field_simp
    ring

  have hc : A.valuation ((W.a₁ : K) * x + (W.a₃ : K)) ≤ 1 := by
    rw [A.valuation_le_one_iff]
    exact add_mem (mul_mem (intCast_mem A _) hx) (intCast_mem A _)
  have hr : A.valuation (x ^ 3 + (W.a₂ : K) * x ^ 2 + (W.a₄ : K) * x + (W.a₆ : K)) ≤ 1 := by
    rw [A.valuation_le_one_iff]
    exact add_mem (add_mem (add_mem (pow_mem hx _) (mul_mem (intCast_mem A _)
      (pow_mem hx _))) (mul_mem (intCast_mem A _) hx)) (intCast_mem A _)
  have hL : A.valuation ((1 : K) + ((W.a₁ : K) * x + (W.a₃ : K)) * y⁻¹) = 1 := by
    rw [Valuation.map_one_add_of_lt]
    calc A.valuation (((W.a₁ : K) * x + (W.a₃ : K)) * y⁻¹)
        = A.valuation ((W.a₁ : K) * x + (W.a₃ : K)) * A.valuation y⁻¹ := map_mul _ _ _
      _ ≤ 1 * A.valuation y⁻¹ := mul_le_mul' hc le_rfl
      _ < 1 := by rw [one_mul]; exact ht
  have hR : A.valuation ((x ^ 3 + (W.a₂ : K) * x ^ 2 + (W.a₄ : K) * x + (W.a₆ : K))
      * y⁻¹ * y⁻¹) < 1 := by
    rw [map_mul, map_mul]
    calc A.valuation (x ^ 3 + (W.a₂ : K) * x ^ 2 + (W.a₄ : K) * x + (W.a₆ : K))
          * A.valuation y⁻¹ * A.valuation y⁻¹
        ≤ 1 * 1 * A.valuation y⁻¹ := mul_le_mul' (mul_le_mul' hr ht.le) le_rfl
      _ < 1 := by rw [one_mul, one_mul]; exact ht
  rw [key] at hL
  exact (lt_irrefl (1 : A.ValueGroup)) (hL ▸ hR)

end NE0Aux

open NE0Aux IsLocalRing in
theorem solution
    (W : WeierstrassCurve ℤ) (A : ValuationSubring (AlgebraicClosure ℚ))
    {x₀ y₀ : AlgebraicClosure ℚ} (hx₀ : x₀ ∈ A) (hy₀ : y₀ ∈ A)
    (hFy : 2 * y₀ + (W.a₁ : AlgebraicClosure ℚ) * x₀ + W.a₃ = 0)
    (hFx : (W.a₁ : AlgebraicClosure ℚ) * y₀ = 3 * x₀ ^ 2 + 2 * W.a₂ * x₀ + W.a₄)
    (hnode : A.valuation ((W.b₂ : AlgebraicClosure ℚ) + 12 * x₀) = 1)
    (hbad : A.valuation (y₀ ^ 2 + W.a₁ * x₀ * y₀ + W.a₃ * y₀
      - (x₀ ^ 3 + W.a₂ * x₀ ^ 2 + W.a₄ * x₀ + W.a₆)) < 1)
    {x y : AlgebraicClosure ℚ}
    (h : ((W.map (Int.castRingHom ℚ))⁄(AlgebraicClosure ℚ)).toAffine.Nonsingular x y) :
    ¬ W.InZeroComponentAt A (.some x y h) ↔ A.valuation (x - x₀) < 1 := by
  classical

  set k := ResidueField A with hk
  set Wk : WeierstrassCurve k := W.map (Int.castRingHom k) with hWk
  set x₀A : A := ⟨x₀, hx₀⟩ with hx₀A
  set y₀A : A := ⟨y₀, hy₀⟩ with hy₀A

  have hcurve := baseChange_eq (K := AlgebraicClosure ℚ) A W
  have h1 : ((W.map (Int.castRingHom A)).map A.subtype).toAffine.Equation x y := by
    rw [← hcurve]; exact h.left
  have heK : y ^ 2 + (W.a₁ : AlgebraicClosure ℚ) * x * y + (W.a₃ : AlgebraicClosure ℚ) * y
      = x ^ 3 + (W.a₂ : AlgebraicClosure ℚ) * x ^ 2 + (W.a₄ : AlgebraicClosure ℚ) * x
        + (W.a₆ : AlgebraicClosure ℚ) := by
    have := (equation_iff _ _).mp h1
    simpa only [WeierstrassCurve.map_a₁, WeierstrassCurve.map_a₂, WeierstrassCurve.map_a₃,
      WeierstrassCurve.map_a₄, WeierstrassCurve.map_a₆, eq_intCast, map_intCast] using this

  have ka₁ : Wk.toAffine.a₁ = residue A (W.a₁ : A) := by
    simp only [hWk, WeierstrassCurve.map_a₁]; rfl
  have ka₂ : Wk.toAffine.a₂ = residue A (W.a₂ : A) := by
    simp only [hWk, WeierstrassCurve.map_a₂]; rfl
  have ka₃ : Wk.toAffine.a₃ = residue A (W.a₃ : A) := by
    simp only [hWk, WeierstrassCurve.map_a₃]; rfl
  have ka₄ : Wk.toAffine.a₄ = residue A (W.a₄ : A) := by
    simp only [hWk, WeierstrassCurve.map_a₄]; rfl
  have ka₆ : Wk.toAffine.a₆ = residue A (W.a₆ : A) := by
    simp only [hWk, WeierstrassCurve.map_a₆]; rfl
  have kb₂ : Wk.b₂ = residue A (W.b₂ : A) := by
    simp only [hWk, WeierstrassCurve.map_b₂]; rfl

  set F₀A : A := y₀A ^ 2 + (W.a₁ : A) * x₀A * y₀A + (W.a₃ : A) * y₀A
    - (x₀A ^ 3 + (W.a₂ : A) * x₀A ^ 2 + (W.a₄ : A) * x₀A + (W.a₆ : A)) with hF₀A
  have hF₀ : residue A F₀A = 0 := by
    rw [residue_eq_zero_iff, A.valuation_lt_one_iff]
    have e : (F₀A : AlgebraicClosure ℚ) = y₀ ^ 2 + W.a₁ * x₀ * y₀ + W.a₃ * y₀
        - (x₀ ^ 3 + W.a₂ * x₀ ^ 2 + W.a₄ * x₀ + W.a₆) := by
      rw [hF₀A]; push_cast; ring
    rw [e]; exact hbad
  have hek₀ : Wk.toAffine.Equation (residue A x₀A) (residue A y₀A) := by
    rw [equation_iff, ka₁, ka₂, ka₃, ka₄, ka₆]
    have := hF₀
    rw [hF₀A] at this
    simp only [map_sub, map_mul, map_pow] at this
    exact sub_eq_zero.mp this
  have hsk₀ : ¬ Wk.toAffine.Nonsingular (residue A x₀A) (residue A y₀A) := by
    rw [nonsingular_iff', ka₁, ka₂, ka₃, ka₄]
    rintro ⟨-, hns⟩
    have tX : (W.a₁ : A) * y₀A - (3 * x₀A ^ 2 + 2 * (W.a₂ : A) * x₀A + (W.a₄ : A)) = 0 := by
      apply A.subtype_injective
      simp only [map_sub, map_add, map_mul, map_pow, map_ofNat, _root_.map_zero,
        ValuationSubring.subtype_apply, hx₀A, hy₀A]
      linear_combination hFx
    have tY : 2 * y₀A + (W.a₁ : A) * x₀A + (W.a₃ : A) = 0 := by
      apply A.subtype_injective
      simp only [map_add, map_mul, map_ofNat, _root_.map_zero,
        ValuationSubring.subtype_apply, hx₀A, hy₀A]
      linear_combination hFy
    have rX := congrArg (residue A) tX
    have rY := congrArg (residue A) tY
    simp only [map_sub, map_mul, map_pow, map_ofNat, _root_.map_zero] at rX rY
    rcases hns with hns | hns
    · exact hns rX
    · exact hns rY
  have hnk : Wk.b₂ + 12 * residue A x₀A ≠ 0 := by
    have hunit : IsUnit ((W.b₂ : A) + 12 * x₀A) := by
      rw [A.valuation_eq_one_iff,
        show (((W.b₂ : A) + 12 * x₀A : A) : AlgebraicClosure ℚ) = A.subtype ((W.b₂ : A) + 12 * x₀A)
          from rfl, map_add, map_mul, map_ofNat, map_intCast, ValuationSubring.subtype_apply, hx₀A]
      exact hnode
    intro h0
    rw [kb₂, ← map_ofNat (residue A) 12, ← map_mul, ← map_add, residue_eq_zero_iff,
      IsLocalRing.mem_maximalIdeal] at h0
    exact h0 hunit

  have hred : ∀ (hx : x ∈ A) (hy : y ∈ A),
      Wk.toAffine.Equation (residue A ⟨x, hx⟩) (residue A ⟨y, hy⟩) := by
    intro hx hy
    have h2 : (W.map (Int.castRingHom A)).toAffine.Equation ⟨x, hx⟩ ⟨y, hy⟩ :=
      (map_equation _ A.subtype_injective ⟨x, hx⟩ ⟨y, hy⟩).mp h1
    have h3 : ((W.map (Int.castRingHom A)).map (residue A)).toAffine.Equation
        (residue A ⟨x, hx⟩) (residue A ⟨y, hy⟩) := Equation.map (residue A) h2
    rwa [map_residue_eq] at h3

  have hres_iff : ∀ (hx : x ∈ A), residue A ⟨x, hx⟩ = residue A x₀A ↔ A.valuation (x - x₀) < 1 := by
    intro hx
    rw [← sub_eq_zero, ← map_sub, residue_eq_zero_iff, A.valuation_lt_one_iff]
    push_cast
    exact Iff.rfl
  unfold WeierstrassCurve.InZeroComponentAt
  constructor
  ·
    intro hnot
    have hx : x ∈ A := by
      by_contra hx
      exact hnot (Or.inr ⟨x, y, h, rfl, Or.inl hx⟩)
    have hy : y ∈ A := y_mem A W heK hx
    have hns : ¬ Wk.toAffine.Nonsingular (residue A ⟨x, hx⟩) (residue A ⟨y, hy⟩) :=
      fun hns => hnot (Or.inr ⟨x, y, h, rfl, Or.inr ⟨hx, hy, hns⟩⟩)
    by_contra hv
    have hne : residue A ⟨x, hx⟩ ≠ residue A x₀A := fun e => hv ((hres_iff hx).mp e)
    exact hns (nonsingular_of_isNode_of_ne Wk _ _ hek₀ hsk₀ hnk (hred hx hy) hne)
  ·
    intro hv
    have hx : x ∈ A := by
      have h' : x - x₀ ∈ A := (A.valuation_le_one_iff _).mp hv.le
      simpa using add_mem h' hx₀
    have hy : y ∈ A := y_mem A W heK hx
    have hX : residue A ⟨x, hx⟩ = residue A x₀A := (hres_iff hx).mpr hv
    have hY : residue A ⟨y, hy⟩ = residue A y₀A := by

      have T : (⟨y, hy⟩ - y₀A) ^ 2 + (W.a₁ : A) * (⟨x, hx⟩ - x₀A) * (⟨y, hy⟩ - y₀A)
          - (3 * x₀A + (W.a₂ : A)) * (⟨x, hx⟩ - x₀A) ^ 2 - (⟨x, hx⟩ - x₀A) ^ 3 + F₀A = 0 := by
        apply A.subtype_injective
        rw [hF₀A]
        simp only [map_sub, map_add, map_mul, map_pow, map_ofNat, _root_.map_zero,
          ValuationSubring.subtype_apply, hx₀A, hy₀A]
        linear_combination heK - (x - x₀) * hFx - (y - y₀) * hFy
      have rT := congrArg (residue A) T
      rw [← sub_eq_zero] at hX
      rw [← map_sub] at hX
      simp only [map_add, map_sub, map_mul, map_pow, hF₀] at rT
      rw [map_sub] at hX
      rw [hX] at rT
      simp only [mul_zero, zero_mul, sub_zero, add_zero, ne_eq, OfNat.ofNat_ne_zero,
        not_false_eq_true, zero_pow] at rT
      exact sub_eq_zero.mp (pow_eq_zero_iff (n := 2) (by norm_num) |>.mp rT)
    rintro (h0 | ⟨x', y', h', hP, hE⟩)
    · exact Point.some_ne_zero h h0
    · obtain ⟨rfl, rfl⟩ := Point.some.inj hP
      rcases hE with hx' | ⟨hx', hy', hNS⟩
      · exact hx' hx
      · apply hsk₀
        have hNS' : Wk.toAffine.Nonsingular (residue A ⟨x, hx⟩) (residue A ⟨y, hy⟩) := hNS
        rwa [hX, hY] at hNS'
