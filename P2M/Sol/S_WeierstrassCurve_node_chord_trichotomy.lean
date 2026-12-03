import Mathlib.RingTheory.Valuation.ValuationSubring
import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
import Definitions.Def_FLTPrelim_GaloisRep
import Mathlib.Algebra.Algebra.Rat
import Mathlib.Algebra.Lie.Subalgebra
import Mathlib.Algebra.Lie.Basic
import Mathlib.RingTheory.Artinian.Module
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
import Lean.Elab.MutualDef
import Lean.Elab.MutualInductive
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
namespace P2MW.S_WeierstrassCurve_node_chord_trichotomy

set_option autoImplicit false

open WeierstrassCurve WeierstrassCurve.Affine WeierstrassCurve.Affine.Point

noncomputable section

namespace NodeChord

abbrev curve (W : WeierstrassCurve ℤ) : Affine (AlgebraicClosure ℚ) :=
  (W.map (Int.castRingHom ℚ))⁄(AlgebraicClosure ℚ)

section coefficients

variable (W : WeierstrassCurve ℤ)

lemma curve_a₁ : (curve W).a₁ = (W.a₁ : AlgebraicClosure ℚ) := by
  show algebraMap ℚ (AlgebraicClosure ℚ) ((Int.castRingHom ℚ) W.a₁) = _
  rw [eq_intCast, map_intCast]

lemma curve_a₂ : (curve W).a₂ = (W.a₂ : AlgebraicClosure ℚ) := by
  show algebraMap ℚ (AlgebraicClosure ℚ) ((Int.castRingHom ℚ) W.a₂) = _
  rw [eq_intCast, map_intCast]

lemma curve_a₃ : (curve W).a₃ = (W.a₃ : AlgebraicClosure ℚ) := by
  show algebraMap ℚ (AlgebraicClosure ℚ) ((Int.castRingHom ℚ) W.a₃) = _
  rw [eq_intCast, map_intCast]

lemma addX_cast (x₁ x₂ L : AlgebraicClosure ℚ) :
    (curve W).toAffine.addX x₁ x₂ L
      = L ^ 2 + (W.a₁ : AlgebraicClosure ℚ) * L - (W.a₂ : AlgebraicClosure ℚ) - x₁ - x₂ := by
  show L ^ 2 + (curve W).a₁ * L - (curve W).a₂ - x₁ - x₂ = _
  rw [curve_a₁, curve_a₂]

lemma addY_cast (x₁ x₂ y₁ L : AlgebraicClosure ℚ) :
    (curve W).toAffine.addY x₁ x₂ y₁ L
      = -(L * ((curve W).toAffine.addX x₁ x₂ L - x₁) + y₁)
          - (W.a₁ : AlgebraicClosure ℚ) * (curve W).toAffine.addX x₁ x₂ L
          - (W.a₃ : AlgebraicClosure ℚ) := by
  show -(L * ((curve W).toAffine.addX x₁ x₂ L - x₁) + y₁)
      - (curve W).a₁ * (curve W).toAffine.addX x₁ x₂ L - (curve W).a₃ = _
  rw [curve_a₁, curve_a₃]

end coefficients

variable (W : WeierstrassCurve ℤ) (A : ValuationSubring (AlgebraicClosure ℚ))

local notation "v" => ValuationSubring.valuation A

theorem node_chord_core {xs α β : AlgebraicClosure ℚ} (hxs : xs ∈ A) (hα : α ∈ A)
    (hsum : α + β = -(W.a₁ : AlgebraicClosure ℚ))
    (hprod : α * β = -((W.a₂ : AlgebraicClosure ℚ) + 3 * xs))
    (hαβ : v (α - β) = 1)
    {x₁ y₁ x₂ y₂ : AlgebraicClosure ℚ}
    (h₁ : (curve W).toAffine.Nonsingular x₁ y₁) (h₂ : (curve W).toAffine.Nonsingular x₂ y₂)
    (hX₁ : v (x₁ - xs) < 1) (hX₂ : v (x₂ - xs) < 1) (hy₁ : y₁ ∈ A)
    (hΔ : v ((y₁ - y₂) - α * (x₁ - x₂)) = v ((y₁ - y₂) - β * (x₁ - x₂)))
    (hne : (y₁ - y₂) - α * (x₁ - x₂) ≠ 0) :
    (Point.some x₁ y₁ h₁ + Point.some x₂ y₂ h₂ : (curve W).toAffine.Point) = 0 ∨
      ∃ (x₃ y₃ : AlgebraicClosure ℚ) (h₃ : (curve W).toAffine.Nonsingular x₃ y₃),
        (Point.some x₁ y₁ h₁ + Point.some x₂ y₂ h₂ : (curve W).toAffine.Point)
            = Point.some x₃ y₃ h₃ ∧
          (x₃ ∉ A ∨ (x₃ ∈ A ∧ y₃ ∈ A ∧ v (x₃ - xs) = 1 ∧
            v (x₁ - x₂) = v ((y₁ - y₂) - α * (x₁ - x₂)))) := by
  set Ds := (y₁ - y₂) - α * (x₁ - x₂) with hDs
  set Dt := (y₁ - y₂) - β * (x₁ - x₂) with hDt
  have hst : Ds - Dt = (β - α) * (x₁ - x₂) := by rw [hDs, hDt]; ring
  by_cases hx : x₁ = x₂
  ·
    rcases Y_eq_of_X_eq h₁.1 h₂.1 hx with hy | hy
    · exfalso
      apply hne
      rw [hDs, hy, hx]
      ring
    · exact Or.inl (add_of_Y_eq hx hy)
  · right
    rw [add_of_X_ne hx]
    refine ⟨_, _, _, rfl, ?_⟩
    set L := (curve W).toAffine.slope x₁ x₂ y₁ y₂ with hL
    have hD0 : x₁ - x₂ ≠ 0 := sub_ne_zero.mpr hx
    have hLeq : L = (y₁ - y₂) / (x₁ - x₂) := slope_of_X_ne hx
    have hLα : L - α = Ds / (x₁ - x₂) := by
      rw [eq_div_iff hD0, sub_mul, hLeq, div_mul_cancel₀ _ hD0]
    have hLβ : L - β = Dt / (x₁ - x₂) := by
      rw [eq_div_iff hD0, sub_mul, hLeq, div_mul_cancel₀ _ hD0]

    have hX₃ : (curve W).toAffine.addX x₁ x₂ L - xs = (L - α) * (L - β) - ((x₁ - xs) + (x₂ - xs)) := by
      rw [addX_cast]
      linear_combination L * hsum - hprod

    have ha₁ : v (W.a₁ : AlgebraicClosure ℚ) ≤ 1 := (A.valuation_le_one_iff _).mpr (intCast_mem A _)
    have ha₂ : v (W.a₂ : AlgebraicClosure ℚ) ≤ 1 := (A.valuation_le_one_iff _).mpr (intCast_mem A _)
    have hxsv : v xs ≤ 1 := (A.valuation_le_one_iff _).mpr hxs
    have hx₁A : x₁ ∈ A := by
      simpa using add_mem ((A.valuation_le_one_iff _).mp hX₁.le) hxs
    have hx₂A : x₂ ∈ A := by
      simpa using add_mem ((A.valuation_le_one_iff _).mp hX₂.le) hxs
    have hvD_pos : 0 < v (x₁ - x₂) := (Valuation.pos_iff _).mpr hD0
    have hvD_le : v (x₁ - x₂) ≤ v Ds := by
      have h := Valuation.map_sub (v) Ds Dt
      rw [hst, map_mul, Valuation.map_sub_swap, hαβ, one_mul, ← hΔ, max_self] at h
      exact h
    rcases hvD_le.lt_or_eq with hlt | heq
    ·
      left
      have hvLα : 1 < v (L - α) := by
        rw [hLα, map_div₀, one_lt_div₀ hvD_pos]; exact hlt
      have hvL : 1 < v L := by
        have hαv : v α ≤ 1 := (A.valuation_le_one_iff α).mpr hα
        have : L = (L - α) + α := by ring
        rw [this, Valuation.map_add_eq_of_lt_left _ (lt_of_le_of_lt hαv hvLα)]
        exact hvLα
      have hvL0 : v L ≠ 0 := ne_of_gt (lt_trans zero_lt_one hvL)
      have hvL2 : v L < v (L ^ 2) := by
        rw [map_pow, sq]
        calc v L = v L * 1 := (mul_one _).symm
          _ < v L * v L := mul_lt_mul_of_pos_left hvL (zero_lt_iff.mpr hvL0)
      have h1L2 : 1 < v (L ^ 2) := hvL.trans hvL2
      have t1 : v ((W.a₁ : AlgebraicClosure ℚ) * L) < v (L ^ 2) := by
        rw [map_mul]
        calc v (W.a₁ : AlgebraicClosure ℚ) * v L ≤ 1 * v L := mul_le_mul' ha₁ le_rfl
          _ = v L := one_mul _
          _ < v (L ^ 2) := hvL2
      have e1 : v (L ^ 2 + (W.a₁ : AlgebraicClosure ℚ) * L) = v (L ^ 2) :=
        Valuation.map_add_eq_of_lt_left _ t1
      have e2 : v (L ^ 2 + (W.a₁ : AlgebraicClosure ℚ) * L - (W.a₂ : AlgebraicClosure ℚ))
          = v (L ^ 2) := by
        rw [Valuation.map_sub_eq_of_lt_left _ (by rw [e1]; exact lt_of_le_of_lt ha₂ h1L2), e1]
      have hx₁lt : v x₁ < v (L ^ 2 + (W.a₁ : AlgebraicClosure ℚ) * L - (W.a₂ : AlgebraicClosure ℚ)) := by
        rw [e2]; exact lt_of_le_of_lt ((A.valuation_le_one_iff _).mpr hx₁A) h1L2
      have e3 : v (L ^ 2 + (W.a₁ : AlgebraicClosure ℚ) * L - (W.a₂ : AlgebraicClosure ℚ) - x₁)
          = v (L ^ 2) := by
        rw [Valuation.map_sub_eq_of_lt_left _ hx₁lt, e2]
      have hx₂lt : v x₂
          < v (L ^ 2 + (W.a₁ : AlgebraicClosure ℚ) * L - (W.a₂ : AlgebraicClosure ℚ) - x₁) := by
        rw [e3]; exact lt_of_le_of_lt ((A.valuation_le_one_iff _).mpr hx₂A) h1L2
      have e4 : v (L ^ 2 + (W.a₁ : AlgebraicClosure ℚ) * L - (W.a₂ : AlgebraicClosure ℚ) - x₁ - x₂)
          = v (L ^ 2) := by
        rw [Valuation.map_sub_eq_of_lt_left _ hx₂lt, e3]
      intro hx₃A
      have hle : v ((curve W).toAffine.addX x₁ x₂ L) ≤ 1 := (A.valuation_le_one_iff _).mpr hx₃A
      rw [addX_cast, e4] at hle
      exact absurd (h1L2.trans_le hle) (lt_irrefl 1)
    ·
      right
      have hvD0 : v (x₁ - x₂) ≠ 0 := ne_of_gt hvD_pos
      have hvLα : v (L - α) = 1 := by rw [hLα, map_div₀, ← heq, div_self hvD0]
      have hvLβ : v (L - β) = 1 := by rw [hLβ, map_div₀, ← hΔ, ← heq, div_self hvD0]
      have hLA : L ∈ A := by
        simpa using add_mem ((A.valuation_le_one_iff _).mp hvLα.le) hα
      have hvsum : v ((x₁ - xs) + (x₂ - xs)) < 1 :=
        lt_of_le_of_lt (Valuation.map_add _ _ _) (max_lt hX₁ hX₂)
      have hvX₃ : v ((curve W).toAffine.addX x₁ x₂ L - xs) = 1 := by
        rw [hX₃, Valuation.map_sub_eq_of_lt_left _
          (by rw [map_mul, hvLα, hvLβ, one_mul]; exact hvsum), map_mul, hvLα, hvLβ, one_mul]
      have hx₃A : (curve W).toAffine.addX x₁ x₂ L ∈ A := by
        simpa using add_mem ((A.valuation_le_one_iff _).mp hvX₃.le) hxs
      have hy₃A : (curve W).toAffine.addY x₁ x₂ y₁ L ∈ A := by
        rw [addY_cast]
        exact sub_mem (sub_mem (neg_mem (add_mem (mul_mem hLA (sub_mem hx₃A hx₁A)) hy₁))
          (mul_mem (intCast_mem A _) hx₃A)) (intCast_mem A _)
      exact ⟨hx₃A, hy₃A, hvX₃, heq⟩

end NodeChord

theorem solution
    (W : WeierstrassCurve ℤ) (A : ValuationSubring (AlgebraicClosure ℚ))
    {x₀ α β : AlgebraicClosure ℚ} (hx₀ : x₀ ∈ A) (hα : α ∈ A)
    (hsum : α + β = -(W.a₁ : AlgebraicClosure ℚ))
    (hprod : α * β = -((W.a₂ : AlgebraicClosure ℚ) + 3 * x₀))
    (hαβ : A.valuation (α - β) = 1)
    {x₁ y₁ x₂ y₂ : AlgebraicClosure ℚ}
    (h₁ : ((W.map (Int.castRingHom ℚ))⁄(AlgebraicClosure ℚ)).toAffine.Nonsingular x₁ y₁)
    (h₂ : ((W.map (Int.castRingHom ℚ))⁄(AlgebraicClosure ℚ)).toAffine.Nonsingular x₂ y₂)
    (hX₁ : A.valuation (x₁ - x₀) < 1) (hX₂ : A.valuation (x₂ - x₀) < 1) (hy₁ : y₁ ∈ A)
    (hΔ : A.valuation ((y₁ - y₂) - α * (x₁ - x₂)) = A.valuation ((y₁ - y₂) - β * (x₁ - x₂)))
    (hne : (y₁ - y₂) - α * (x₁ - x₂) ≠ 0) :
    Point.some x₁ y₁ h₁ + Point.some x₂ y₂ h₂ = 0 ∨
      ∃ (x₃ y₃ : AlgebraicClosure ℚ) (h₃ : ((W.map (Int.castRingHom ℚ))⁄(AlgebraicClosure ℚ)).toAffine.Nonsingular x₃ y₃),
        Point.some x₁ y₁ h₁ + Point.some x₂ y₂ h₂ = .some x₃ y₃ h₃ ∧
          (x₃ ∉ A ∨ (x₃ ∈ A ∧ y₃ ∈ A ∧ A.valuation (x₃ - x₀) = 1 ∧
            A.valuation (x₁ - x₂) = A.valuation ((y₁ - y₂) - α * (x₁ - x₂)))) :=
  NodeChord.node_chord_core W A hx₀ hα hsum hprod hαβ h₁ h₂ hX₁ hX₂ hy₁ hΔ hne

end
