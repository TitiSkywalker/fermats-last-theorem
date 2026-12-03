import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
import Mathlib.RingTheory.Valuation.ValuationSubring
import Mathlib.Algebra.Algebra.Rat
import Definitions.Def_FLTPrelim_GaloisRep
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
namespace P2MW.S_WeierstrassCurve_addX_sub_mul_addX_neg_sub_mul_sq_of_criticalCentre

open WeierstrassCurve WeierstrassCurve.Affine WeierstrassCurve.Affine.Point

noncomputable section

namespace S04V

variable {K : Type*} [Field K] (A : ValuationSubring K)

local notation "v" => A.valuation

end S04V

section Frame

local notation "Qb" => AlgebraicClosure ℚ

variable (W : WeierstrassCurve ℤ)

@[scoped simp] lemma frame_a₁ : ((W.map (Int.castRingHom ℚ))⁄Qb).toAffine.a₁ = (W.a₁ : Qb) := by simp
@[scoped simp] lemma frame_a₂ : ((W.map (Int.castRingHom ℚ))⁄Qb).toAffine.a₂ = (W.a₂ : Qb) := by simp
@[scoped simp] lemma frame_a₃ : ((W.map (Int.castRingHom ℚ))⁄Qb).toAffine.a₃ = (W.a₃ : Qb) := by simp
@[scoped simp] lemma frame_a₄ : ((W.map (Int.castRingHom ℚ))⁄Qb).toAffine.a₄ = (W.a₄ : Qb) := by simp
@[scoped simp] lemma frame_a₆ : ((W.map (Int.castRingHom ℚ))⁄Qb).toAffine.a₆ = (W.a₆ : Qb) := by simp

lemma frame_negY (x y : Qb) :
    ((W.map (Int.castRingHom ℚ))⁄Qb).toAffine.negY x y = -y - (W.a₁ : Qb) * x - W.a₃ := by
  simp [negY]

lemma frame_eqn {x y : Qb} (h : ((W.map (Int.castRingHom ℚ))⁄Qb).toAffine.Nonsingular x y) :
    y ^ 2 + (W.a₁ : Qb) * x * y + W.a₃ * y = x ^ 3 + W.a₂ * x ^ 2 + W.a₄ * x + W.a₆ := by
  have := (equation_iff x y).mp h.left
  simpa using this

variable (A : ValuationSubring Qb)

end Frame

section IdentCore

variable {K : Type*} [Field K]

theorem S04_pm_core (x₁ y₁ x₂ y₂ x₀ y₀ a₁ a₂ a₆ : K)
    (heqn₁ : y₁ ^ 2 + a₁ * x₁ * y₁ + (-2 * y₀ - a₁ * x₀) * y₁ =
      x₁ ^ 3 + a₂ * x₁ ^ 2 + (a₁ * y₀ - 3 * x₀ ^ 2 - 2 * a₂ * x₀) * x₁ + a₆)
    (heqn₂ : y₂ ^ 2 + a₁ * x₂ * y₂ + (-2 * y₀ - a₁ * x₀) * y₂ =
      x₂ ^ 3 + a₂ * x₂ ^ 2 + (a₁ * y₀ - 3 * x₀ ^ 2 - 2 * a₂ * x₀) * x₂ + a₆) :
    (4 * ((y₁ - y₂) ^ 2 + a₁ * (y₁ - y₂) * (x₁ - x₂) - (a₂ + x₁ + x₂ + x₀) * (x₁ - x₂) ^ 2))
      * (4 * ((y₁ + y₂ + a₁ * x₂ + (-2 * y₀ - a₁ * x₀)) ^ 2
          + a₁ * (y₁ + y₂ + a₁ * x₂ + (-2 * y₀ - a₁ * x₀)) * (x₁ - x₂)
          - (a₂ + x₁ + x₂ + x₀) * (x₁ - x₂) ^ 2))
    = 16 * (((x₁ - x₀) * (x₂ - x₀)) ^ 2
        + (y₀ ^ 2 + a₁ * x₀ * y₀ + (-2 * y₀ - a₁ * x₀) * y₀
            - (x₀ ^ 3 + a₂ * x₀ ^ 2 + (a₁ * y₀ - 3 * x₀ ^ 2 - 2 * a₂ * x₀) * x₀ + a₆))
          * (4 * (x₁ - x₀) + 4 * (x₂ - x₀) + (a₁ ^ 2 + 4 * a₂ + 12 * x₀))) * (x₁ - x₂) ^ 2 := by
  linear_combination
    (4 * (((2 * (y₁ - y₀) + a₁ * (x₁ - x₀)) ^ 2 - (2 * (y₂ - y₀) + a₁ * (x₂ - x₀)) ^ 2
        + (4 * (x₁ - x₀) ^ 3 + (a₁ ^ 2 + 4 * a₂ + 12 * x₀) * (x₁ - x₀) ^ 2
            - 4 * (y₀ ^ 2 + a₁ * x₀ * y₀ + (-2 * y₀ - a₁ * x₀) * y₀
              - (x₀ ^ 3 + a₂ * x₀ ^ 2 + (a₁ * y₀ - 3 * x₀ ^ 2 - 2 * a₂ * x₀) * x₀ + a₆)))
        - (4 * (x₂ - x₀) ^ 3 + (a₁ ^ 2 + 4 * a₂ + 12 * x₀) * (x₂ - x₀) ^ 2
            - 4 * (y₀ ^ 2 + a₁ * x₀ * y₀ + (-2 * y₀ - a₁ * x₀) * y₀
              - (x₀ ^ 3 + a₂ * x₀ ^ 2 + (a₁ * y₀ - 3 * x₀ ^ 2 - 2 * a₂ * x₀) * x₀ + a₆))))
        - 2 * ((a₁ ^ 2 + 4 * a₂ + 12 * x₀) + 4 * (x₁ - x₀) + 4 * (x₂ - x₀)) * (x₁ - x₂) ^ 2))
      * heqn₁
    + (4 * (-(((2 * (y₁ - y₀) + a₁ * (x₁ - x₀)) ^ 2 - (2 * (y₂ - y₀) + a₁ * (x₂ - x₀)) ^ 2
        + (4 * (x₁ - x₀) ^ 3 + (a₁ ^ 2 + 4 * a₂ + 12 * x₀) * (x₁ - x₀) ^ 2
            - 4 * (y₀ ^ 2 + a₁ * x₀ * y₀ + (-2 * y₀ - a₁ * x₀) * y₀
              - (x₀ ^ 3 + a₂ * x₀ ^ 2 + (a₁ * y₀ - 3 * x₀ ^ 2 - 2 * a₂ * x₀) * x₀ + a₆)))
        - (4 * (x₂ - x₀) ^ 3 + (a₁ ^ 2 + 4 * a₂ + 12 * x₀) * (x₂ - x₀) ^ 2
            - 4 * (y₀ ^ 2 + a₁ * x₀ * y₀ + (-2 * y₀ - a₁ * x₀) * y₀
              - (x₀ ^ 3 + a₂ * x₀ ^ 2 + (a₁ * y₀ - 3 * x₀ ^ 2 - 2 * a₂ * x₀) * x₀ + a₆)))))
        - 2 * ((a₁ ^ 2 + 4 * a₂ + 12 * x₀) + 4 * (x₁ - x₀) + 4 * (x₂ - x₀)) * (x₁ - x₂) ^ 2))
      * heqn₂

end IdentCore

section IdentFrame

local notation "Qb" => AlgebraicClosure ℚ

variable (W : WeierstrassCurve ℤ)

theorem S04_pm_ident {x₀ y₀ : Qb}
    (hFy : 2 * y₀ + (W.a₁ : Qb) * x₀ + W.a₃ = 0)
    (hFx : (W.a₁ : Qb) * y₀ = 3 * x₀ ^ 2 + 2 * W.a₂ * x₀ + W.a₄)
    {x₁ y₁ x₂ y₂ : Qb}
    (h₁ : ((W.map (Int.castRingHom ℚ))⁄Qb).toAffine.Nonsingular x₁ y₁)
    (h₂ : ((W.map (Int.castRingHom ℚ))⁄Qb).toAffine.Nonsingular x₂ y₂) (hx : x₁ ≠ x₂) :
    (((W.map (Int.castRingHom ℚ))⁄Qb).toAffine.addX x₁ x₂
        (((W.map (Int.castRingHom ℚ))⁄Qb).toAffine.slope x₁ x₂ y₁ y₂) - x₀)
      * (((W.map (Int.castRingHom ℚ))⁄Qb).toAffine.addX x₁ x₂
          (((W.map (Int.castRingHom ℚ))⁄Qb).toAffine.slope x₁ x₂ y₁
            (((W.map (Int.castRingHom ℚ))⁄Qb).toAffine.negY x₂ y₂)) - x₀)
      * (x₁ - x₂) ^ 2 =
    ((x₁ - x₀) * (x₂ - x₀)) ^ 2
      + (y₀ ^ 2 + W.a₁ * x₀ * y₀ + W.a₃ * y₀ - (x₀ ^ 3 + W.a₂ * x₀ ^ 2 + W.a₄ * x₀ + W.a₆))
          * (4 * (x₁ - x₀) + 4 * (x₂ - x₀) + ((W.b₂ : Qb) + 12 * x₀)) := by
  have ha₃ : (W.a₃ : Qb) = -2 * y₀ - (W.a₁ : Qb) * x₀ := by linear_combination hFy
  have ha₄ : (W.a₄ : Qb) = (W.a₁ : Qb) * y₀ - 3 * x₀ ^ 2 - 2 * (W.a₂ : Qb) * x₀ := by
    linear_combination -hFx
  have heqn₁ := frame_eqn W h₁
  have heqn₂ := frame_eqn W h₂
  have hδ : x₁ - x₂ ≠ 0 := sub_ne_zero.mpr hx
  rw [slope_of_X_ne hx, slope_of_X_ne hx]
  simp only [addX, frame_a₁, frame_a₂, frame_negY, WeierstrassCurve.b₂]
  push_cast
  rw [ha₃, ha₄] at heqn₁ heqn₂ ⊢
  set a₁ := (W.a₁ : Qb) with ha₁
  set a₂ := (W.a₂ : Qb) with ha₂
  set a₆ := (W.a₆ : Qb) with ha₆
  set μ := (y₁ - y₂) / (x₁ - x₂) with hμ
  set ν := (y₁ - (-y₂ - a₁ * x₂ - (-2 * y₀ - a₁ * x₀))) / (x₁ - x₂) with hν
  have hμδ : μ * (x₁ - x₂) = y₁ - y₂ := div_mul_cancel₀ _ hδ
  have hνδ : ν * (x₁ - x₂) = y₁ - (-y₂ - a₁ * x₂ - (-2 * y₀ - a₁ * x₀)) := div_mul_cancel₀ _ hδ
  have eU : (μ ^ 2 + a₁ * μ - a₂ - x₁ - x₂ - x₀) * (4 * (x₁ - x₂) ^ 2) =
      4 * ((y₁ - y₂) ^ 2 + a₁ * (y₁ - y₂) * (x₁ - x₂) - (a₂ + x₁ + x₂ + x₀) * (x₁ - x₂) ^ 2) := by
    have e : (μ ^ 2 + a₁ * μ - a₂ - x₁ - x₂ - x₀) * (4 * (x₁ - x₂) ^ 2) =
        4 * ((μ * (x₁ - x₂)) ^ 2 + a₁ * (μ * (x₁ - x₂)) * (x₁ - x₂)
          - (a₂ + x₁ + x₂ + x₀) * (x₁ - x₂) ^ 2) := by ring
    rw [e, hμδ]
  have eV : (ν ^ 2 + a₁ * ν - a₂ - x₁ - x₂ - x₀) * (4 * (x₁ - x₂) ^ 2) =
      4 * ((y₁ + y₂ + a₁ * x₂ + (-2 * y₀ - a₁ * x₀)) ^ 2
          + a₁ * (y₁ + y₂ + a₁ * x₂ + (-2 * y₀ - a₁ * x₀)) * (x₁ - x₂)
          - (a₂ + x₁ + x₂ + x₀) * (x₁ - x₂) ^ 2) := by
    have e : (ν ^ 2 + a₁ * ν - a₂ - x₁ - x₂ - x₀) * (4 * (x₁ - x₂) ^ 2) =
        4 * ((ν * (x₁ - x₂)) ^ 2 + a₁ * (ν * (x₁ - x₂)) * (x₁ - x₂)
          - (a₂ + x₁ + x₂ + x₀) * (x₁ - x₂) ^ 2) := by ring
    rw [e, hνδ]; ring
  have h16 : (16 : Qb) * (x₁ - x₂) ^ 2 ≠ 0 := mul_ne_zero (by norm_num) (pow_ne_zero 2 hδ)
  apply mul_right_cancel₀ h16
  have core := S04_pm_core x₁ y₁ x₂ y₂ x₀ y₀ a₁ a₂ a₆ heqn₁ heqn₂
  calc (μ ^ 2 + a₁ * μ - a₂ - x₁ - x₂ - x₀) * (ν ^ 2 + a₁ * ν - a₂ - x₁ - x₂ - x₀) * (x₁ - x₂) ^ 2
        * (16 * (x₁ - x₂) ^ 2)
      = ((μ ^ 2 + a₁ * μ - a₂ - x₁ - x₂ - x₀) * (4 * (x₁ - x₂) ^ 2))
        * ((ν ^ 2 + a₁ * ν - a₂ - x₁ - x₂ - x₀) * (4 * (x₁ - x₂) ^ 2)) := by ring
    _ = _ := by rw [eU, eV, core]; ring

end IdentFrame

end

theorem solution
    (W : WeierstrassCurve ℤ) {x₀ y₀ : AlgebraicClosure ℚ}
    (hFy : 2 * y₀ + (W.a₁ : AlgebraicClosure ℚ) * x₀ + W.a₃ = 0)
    (hFx : (W.a₁ : AlgebraicClosure ℚ) * y₀ = 3 * x₀ ^ 2 + 2 * W.a₂ * x₀ + W.a₄)
    {x₁ y₁ x₂ y₂ : AlgebraicClosure ℚ}
    (h₁ : ((W.map (Int.castRingHom ℚ))⁄(AlgebraicClosure ℚ)).toAffine.Nonsingular x₁ y₁)
    (h₂ : ((W.map (Int.castRingHom ℚ))⁄(AlgebraicClosure ℚ)).toAffine.Nonsingular x₂ y₂)
    (hx : x₁ ≠ x₂) :
    (((W.map (Int.castRingHom ℚ))⁄(AlgebraicClosure ℚ)).toAffine.addX x₁ x₂
        (((W.map (Int.castRingHom ℚ))⁄(AlgebraicClosure ℚ)).toAffine.slope x₁ x₂ y₁ y₂) - x₀)
      * (((W.map (Int.castRingHom ℚ))⁄(AlgebraicClosure ℚ)).toAffine.addX x₁ x₂
          (((W.map (Int.castRingHom ℚ))⁄(AlgebraicClosure ℚ)).toAffine.slope x₁ x₂ y₁
            (((W.map (Int.castRingHom ℚ))⁄(AlgebraicClosure ℚ)).toAffine.negY x₂ y₂)) - x₀)
      * (x₁ - x₂) ^ 2 =
    ((x₁ - x₀) * (x₂ - x₀)) ^ 2
      + (y₀ ^ 2 + W.a₁ * x₀ * y₀ + W.a₃ * y₀ - (x₀ ^ 3 + W.a₂ * x₀ ^ 2 + W.a₄ * x₀ + W.a₆))
          * (4 * (x₁ - x₀) + 4 * (x₂ - x₀) + ((W.b₂ : AlgebraicClosure ℚ) + 12 * x₀)) :=
  S04_pm_ident W hFy hFx h₁ h₂ hx
