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
namespace P2MW.S_WeierstrassCurve_level_add_of_branch_eq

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

lemma curve_a₄ : (curve W).a₄ = (W.a₄ : AlgebraicClosure ℚ) := by
  show algebraMap ℚ (AlgebraicClosure ℚ) ((Int.castRingHom ℚ) W.a₄) = _
  rw [eq_intCast, map_intCast]

lemma curve_a₆ : (curve W).a₆ = (W.a₆ : AlgebraicClosure ℚ) := by
  show algebraMap ℚ (AlgebraicClosure ℚ) ((Int.castRingHom ℚ) W.a₆) = _
  rw [eq_intCast, map_intCast]

lemma equation_iff_cast (x y : AlgebraicClosure ℚ) :
    (curve W).toAffine.Equation x y ↔
      y ^ 2 + (W.a₁ : AlgebraicClosure ℚ) * x * y + (W.a₃ : AlgebraicClosure ℚ) * y
        = x ^ 3 + (W.a₂ : AlgebraicClosure ℚ) * x ^ 2 + (W.a₄ : AlgebraicClosure ℚ) * x
          + (W.a₆ : AlgebraicClosure ℚ) := by
  rw [equation_iff]
  show y ^ 2 + (curve W).a₁ * x * y + (curve W).a₃ * y
      = x ^ 3 + (curve W).a₂ * x ^ 2 + (curve W).a₄ * x + (curve W).a₆ ↔ _
  rw [curve_a₁, curve_a₂, curve_a₃, curve_a₄, curve_a₆]

lemma negY_cast (x y : AlgebraicClosure ℚ) :
    (curve W).toAffine.negY x y = -y - (W.a₁ : AlgebraicClosure ℚ) * x - (W.a₃ : AlgebraicClosure ℚ) := by
  show -y - (curve W).a₁ * x - (curve W).a₃ = _
  rw [curve_a₁, curve_a₃]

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

lemma dichotomy {m n X : AlgebraicClosure ℚ} (hmn : v (m * n) < v X * v X)
    (hdiff : v (m - n) = v X) :
    (v m < v X ∧ v n = v X) ∨ (v n < v X ∧ v m = v X) := by
  rcases lt_or_ge (v m) (v X) with hm | hm
  · left
    refine ⟨hm, ?_⟩
    rcases lt_trichotomy (v n) (v X) with hn | hn | hn
    · exfalso
      have := Valuation.map_sub (v) m n
      rw [hdiff] at this
      exact absurd this (not_le.mpr (max_lt hm hn))
    · exact hn
    · exfalso
      rw [Valuation.map_sub_eq_of_lt_right _ (hm.trans hn)] at hdiff
      exact absurd hdiff (ne_of_gt hn)
  · right
    have hn : v n < v X := by
      by_contra hge
      rw [not_lt] at hge
      rw [map_mul] at hmn
      exact absurd hmn (not_lt.mpr (mul_le_mul' hm hge))
    refine ⟨hn, ?_⟩
    rw [Valuation.map_sub_eq_of_lt_left _ (hn.trans_le hm)] at hdiff
    exact hdiff

lemma exists_tangent_slopes {x₀ : AlgebraicClosure ℚ} (hx₀ : x₀ ∈ A)
    (hnode : v ((W.b₂ : AlgebraicClosure ℚ) + 12 * x₀) = 1) :
    ∃ α β : AlgebraicClosure ℚ, α ∈ A ∧ β ∈ A ∧ α + β = -(W.a₁ : AlgebraicClosure ℚ) ∧
      α * β = -((W.a₂ : AlgebraicClosure ℚ) + 3 * x₀) ∧ v (α - β) = 1 := by
  obtain ⟨δ, hδ⟩ := IsAlgClosed.exists_pow_nat_eq ((W.b₂ : AlgebraicClosure ℚ) + 12 * x₀) two_pos
  have hb₂ : (W.b₂ : AlgebraicClosure ℚ) = (W.a₁ : AlgebraicClosure ℚ) ^ 2 + 4 * W.a₂ := by
    show ((W.a₁ ^ 2 + 4 * W.a₂ : ℤ) : AlgebraicClosure ℚ) = _
    push_cast
    ring
  set α := (-(W.a₁ : AlgebraicClosure ℚ) + δ) / 2 with hαdef
  set β := (-(W.a₁ : AlgebraicClosure ℚ) - δ) / 2 with hβdef
  have h2 : (2 : AlgebraicClosure ℚ) ≠ 0 := two_ne_zero
  have hsum : α + β = -(W.a₁ : AlgebraicClosure ℚ) := by
    rw [hαdef, hβdef]; field_simp; ring
  have hdiff : α - β = δ := by rw [hαdef, hβdef]; field_simp; ring
  have hprod : α * β = -((W.a₂ : AlgebraicClosure ℚ) + 3 * x₀) := by
    rw [hαdef, hβdef]
    field_simp
    linear_combination -hδ - hb₂
  have hvδ : v δ = 1 := by
    have h2' : v δ ^ 2 = 1 := by rw [← map_pow, hδ]; exact hnode
    rcases lt_trichotomy (v δ) 1 with hlt | heq | hgt
    · exact absurd h2' (ne_of_lt (pow_lt_one₀ zero_le' hlt two_ne_zero))
    · exact heq
    · exact absurd h2' (ne_of_gt (one_lt_pow₀ hgt two_ne_zero))

  have ha₁ : v (W.a₁ : AlgebraicClosure ℚ) ≤ 1 := (A.valuation_le_one_iff _).mpr (intCast_mem A _)
  have hcA : v ((W.a₂ : AlgebraicClosure ℚ) + 3 * x₀) ≤ 1 :=
    (A.valuation_le_one_iff _).mpr (add_mem (intCast_mem A _)
      (mul_mem (ofNat_mem A 3) hx₀))
  have hαA : α ∈ A := by
    by_contra hαA
    have hvα : 1 < v α := lt_of_not_ge fun hle => hαA ((A.valuation_le_one_iff α).mp hle)
    have hα0 : v α ≠ 0 := ne_of_gt (lt_trans zero_lt_one hvα)
    have hroot : α ^ 2 = -(W.a₁ : AlgebraicClosure ℚ) * α + ((W.a₂ : AlgebraicClosure ℚ) + 3 * x₀) := by
      linear_combination α * hsum - hprod
    have hlt2 : v α < v (α ^ 2) := by
      rw [map_pow, sq]
      calc v α = v α * 1 := (mul_one _).symm
        _ < v α * v α := mul_lt_mul_of_pos_left hvα (zero_lt_iff.mpr hα0)
    have hr : v (-(W.a₁ : AlgebraicClosure ℚ) * α + ((W.a₂ : AlgebraicClosure ℚ) + 3 * x₀)) < v (α ^ 2) := by
      refine lt_of_le_of_lt (Valuation.map_add _ _ _) (max_lt ?_ (lt_of_le_of_lt hcA (hvα.trans hlt2)))
      rw [map_mul, Valuation.map_neg]
      calc v (W.a₁ : AlgebraicClosure ℚ) * v α ≤ 1 * v α := mul_le_mul' ha₁ le_rfl
        _ = v α := one_mul _
        _ < v (α ^ 2) := hlt2
    rw [← hroot] at hr
    exact lt_irrefl _ hr
  have hβA : β ∈ A := by
    have : β = -(W.a₁ : AlgebraicClosure ℚ) - α := by linear_combination hsum
    rw [this]
    exact sub_mem (neg_mem (intCast_mem A _)) hαA
  exact ⟨α, β, hαA, hβA, hsum, hprod, hdiff ▸ hvδ⟩

section cancel
variable {Γ : Type*} [LinearOrderedCommGroupWithZero Γ]

lemma lt_of_mul_lt_mul_right'' {a b c : Γ} (h : a * c < b * c) : a < b := by
  by_contra hle
  exact absurd h (not_lt.mpr (mul_le_mul' (not_lt.mp hle) le_rfl))

lemma le_of_mul_le_mul_right'' {a b c : Γ} (hc : 0 < c) (h : a * c ≤ b * c) : a ≤ b := by
  by_contra hlt
  exact absurd h (not_le.mpr (mul_lt_mul_of_pos_right (not_le.mp hlt) hc))

lemma le_of_mul_le_mul_left'' {a b c : Γ} (hc : 0 < c) (h : c * a ≤ c * b) : a ≤ b := by
  by_contra hlt
  exact absurd h (not_le.mpr (mul_lt_mul_of_pos_left (not_le.mp hlt) hc))

end cancel

theorem level_core {F₀ X₁ X₂ S u κ X₃ L n₃ τ₁ δ : AlgebraicClosure ℚ}
    (hX₁ : v X₁ < 1) (hX₂ : v X₂ < 1) (he₁ : v X₁ ≠ 0) (he₂ : v X₂ ≠ 0)
    (hsh₁ : v F₀ < v X₁ ^ 2) (hsh₂ : v F₀ < v X₂ ^ 2)
    (hS : v S ≤ max (v X₁) (v X₂)) (hu : v u = 1) (hδ : v δ = 1) (hτ₁ : v τ₁ < 1)
    (hκ : κ * u * (X₁ * X₂) = -((X₁ * X₂) ^ 2 + F₀ * S))
    (hV : X₁ * X₂ * X₃ = κ ^ 2 + F₀)
    (hLτ : L * X₁ = τ₁ * X₁ - κ)
    (hn₃ : n₃ = -L * X₃ - κ)
    (hcurve₃ : (n₃ + δ * X₃) * n₃ = X₃ ^ 3 - F₀) :
    v X₃ < 1 ∧
    (v F₀ < (v X₁ * v X₂) ^ 2 → v X₃ = v X₁ * v X₂ ∧ v ((n₃ + δ * X₃) / X₃ - τ₁) < 1) ∧
    (v F₀ = (v X₁ * v X₂) ^ 2 → v X₃ ^ 2 ≤ v F₀) ∧
    ((v X₁ * v X₂) ^ 2 < v F₀ →
      v X₃ * (v X₁ * v X₂) = v F₀ ∧ v ((n₃ + δ * X₃) / X₃ - τ₁) = 1) := by

  have he₁pos : 0 < v X₁ := zero_lt_iff.mpr he₁
  have he₂pos : 0 < v X₂ := zero_lt_iff.mpr he₂
  have hEpos : 0 < v X₁ * v X₂ := mul_pos he₁pos he₂pos
  have hE0 : v X₁ * v X₂ ≠ 0 := ne_of_gt hEpos
  have hEe₁ : v X₁ * v X₂ < v X₁ := by
    calc v X₁ * v X₂ < v X₁ * 1 := mul_lt_mul_of_pos_left hX₂ he₁pos
      _ = v X₁ := mul_one _
  have hE1 : v X₁ * v X₂ < 1 := hEe₁.trans hX₁
  have hvX₁X₂ : v (X₁ * X₂) = v X₁ * v X₂ := map_mul _ _ _
  have hS1 : v S < 1 := hS.trans_lt (max_lt hX₁ hX₂)

  have hfE : v F₀ < v X₁ * v X₂ := by
    rcases le_total (v X₁) (v X₂) with h | h
    · calc v F₀ < v X₁ ^ 2 := hsh₁
        _ = v X₁ * v X₁ := sq _
        _ ≤ v X₁ * v X₂ := mul_le_mul' le_rfl h
    · calc v F₀ < v X₂ ^ 2 := hsh₂
        _ = v X₂ * v X₂ := sq _
        _ ≤ v X₁ * v X₂ := mul_le_mul' h le_rfl

  have hfS₁ : v F₀ * v S < v X₁ * (v X₁ * v X₂) := by
    rcases le_total (v X₁) (v X₂) with h | h
    · have hS' : v S ≤ v X₂ := hS.trans (max_le h le_rfl)
      calc v F₀ * v S ≤ v F₀ * v X₂ := mul_le_mul' le_rfl hS'
        _ < v X₁ ^ 2 * v X₂ := mul_lt_mul_of_pos_right hsh₁ he₂pos
        _ = v X₁ * (v X₁ * v X₂) := by rw [sq, mul_assoc]
    · have hS' : v S ≤ v X₁ := hS.trans (max_le le_rfl h)
      calc v F₀ * v S ≤ v F₀ * v X₁ := mul_le_mul' le_rfl hS'
        _ < (v X₁ * v X₂) * v X₁ := mul_lt_mul_of_pos_right hfE he₁pos
        _ = v X₁ * (v X₁ * v X₂) := mul_comm _ _
  have hfSS : v F₀ * v S * v S < (v X₁ * v X₂) * (v X₁ * v X₂) := by
    rcases le_total (v X₁) (v X₂) with h | h
    · have hS' : v S ≤ v X₂ := hS.trans (max_le h le_rfl)
      calc v F₀ * v S * v S ≤ v F₀ * v X₂ * v X₂ := mul_le_mul' (mul_le_mul' le_rfl hS') hS'
        _ = v F₀ * (v X₂ * v X₂) := mul_assoc _ _ _
        _ < v X₁ ^ 2 * (v X₂ * v X₂) := mul_lt_mul_of_pos_right hsh₁ (mul_pos he₂pos he₂pos)
        _ = (v X₁ * v X₂) * (v X₁ * v X₂) := by rw [sq, mul_mul_mul_comm]
    · have hS' : v S ≤ v X₁ := hS.trans (max_le le_rfl h)
      calc v F₀ * v S * v S ≤ v F₀ * v X₁ * v X₁ := mul_le_mul' (mul_le_mul' le_rfl hS') hS'
        _ = v F₀ * (v X₁ * v X₁) := mul_assoc _ _ _
        _ < v X₂ ^ 2 * (v X₁ * v X₁) := mul_lt_mul_of_pos_right hsh₂ (mul_pos he₁pos he₁pos)
        _ = (v X₁ * v X₂) * (v X₁ * v X₂) := by rw [sq, mul_mul_mul_comm, mul_comm (v X₂) (v X₁)]

  have hsum_le : v ((X₁ * X₂) ^ 2 + F₀ * S) ≤ max ((v X₁ * v X₂) ^ 2) (v F₀ * v S) := by
    refine (Valuation.map_add _ _ _).trans ?_
    rw [map_pow, hvX₁X₂, map_mul]
  have hκE : v κ * (v X₁ * v X₂) = v ((X₁ * X₂) ^ 2 + F₀ * S) := by
    have h := congrArg (v) hκ
    rw [map_mul, map_mul, hu, mul_one, hvX₁X₂, Valuation.map_neg] at h
    exact h
  have hVv : (v X₁ * v X₂) * v X₃ = v (κ ^ 2 + F₀) := by
    have h := congrArg (v) hV
    rw [map_mul, hvX₁X₂] at h
    exact h

  have hκe₁ : v κ < v X₁ := by
    have h1 : v κ * (v X₁ * v X₂) < v X₁ * (v X₁ * v X₂) := by
      rw [hκE]
      refine hsum_le.trans_lt (max_lt ?_ hfS₁)
      rw [sq]
      exact mul_lt_mul_of_pos_right hEe₁ hEpos
    exact lt_of_mul_lt_mul_right'' h1
  have hL : v L < 1 := by
    have h1 : v (L * X₁) < v X₁ := by
      rw [hLτ]
      refine lt_of_le_of_lt (Valuation.map_sub _ _ _) (max_lt ?_ hκe₁)
      rw [map_mul]
      calc v τ₁ * v X₁ < 1 * v X₁ := mul_lt_mul_of_pos_right hτ₁ he₁pos
        _ = v X₁ := one_mul _
    rw [map_mul] at h1
    exact lt_of_mul_lt_mul_right'' (by rw [one_mul]; exact h1)

  have clause_i : v F₀ < (v X₁ * v X₂) ^ 2 →
      v X₃ = v X₁ * v X₂ ∧ v ((n₃ + δ * X₃) / X₃ - τ₁) < 1 := by
    intro hi
    have hFS : v (F₀ * S) < v ((X₁ * X₂) ^ 2) := by
      rw [map_mul, map_pow, hvX₁X₂]
      calc v F₀ * v S ≤ v F₀ * 1 := mul_le_mul' le_rfl hS1.le
        _ = v F₀ := mul_one _
        _ < (v X₁ * v X₂) ^ 2 := hi
    have hs : v ((X₁ * X₂) ^ 2 + F₀ * S) = (v X₁ * v X₂) ^ 2 := by
      rw [Valuation.map_add_eq_of_lt_left _ hFS, map_pow, hvX₁X₂]
    have hvκ : v κ = v X₁ * v X₂ := mul_right_cancel₀ hE0 (by rw [hκE, hs, sq])
    have hk2 : v F₀ < v (κ ^ 2) := by rw [map_pow, hvκ]; exact hi
    have hX₃ : v X₃ = v X₁ * v X₂ :=
      mul_left_cancel₀ hE0 (by rw [hVv, Valuation.map_add_eq_of_lt_left _ hk2, map_pow, hvκ, sq])
    refine ⟨hX₃, ?_⟩
    have hX₃pos : 0 < v X₃ := by rw [hX₃]; exact hEpos
    have hn₃v : v n₃ = v X₁ * v X₂ := by
      have hlt : v (L * X₃) < v κ := by
        rw [map_mul, hX₃, hvκ]
        calc v L * (v X₁ * v X₂) < 1 * (v X₁ * v X₂) := mul_lt_mul_of_pos_right hL hEpos
          _ = v X₁ * v X₂ := one_mul _
      rw [hn₃, show -L * X₃ - κ = -(L * X₃ + κ) by ring, Valuation.map_neg,
        Valuation.map_add_eq_of_lt_right _ hlt, hvκ]
    have hm₃v : v (n₃ + δ * X₃) < v X₁ * v X₂ := by
      have h1 : v ((n₃ + δ * X₃) * n₃) < (v X₁ * v X₂) * (v X₁ * v X₂) := by
        rw [hcurve₃]
        refine lt_of_le_of_lt (Valuation.map_sub _ _ _) (max_lt ?_ ?_)
        · rw [map_pow, hX₃]
          calc (v X₁ * v X₂) ^ 3 = (v X₁ * v X₂) * (v X₁ * v X₂) * (v X₁ * v X₂) := by
                rw [pow_succ, sq]
            _ < (v X₁ * v X₂) * (v X₁ * v X₂) * 1 :=
                mul_lt_mul_of_pos_left hE1 (mul_pos hEpos hEpos)
            _ = (v X₁ * v X₂) * (v X₁ * v X₂) := mul_one _
        · rw [← sq]; exact hi
      rw [map_mul, hn₃v] at h1
      exact lt_of_mul_lt_mul_right'' h1
    refine lt_of_le_of_lt (Valuation.map_sub _ _ _) (max_lt ?_ hτ₁)
    rw [map_div₀, hX₃, div_lt_one₀ hEpos]
    exact hm₃v

  have clause_ii : v F₀ = (v X₁ * v X₂) ^ 2 → v X₃ ^ 2 ≤ v F₀ := by
    intro hii
    have hf0 : v F₀ ≠ 0 := by rw [hii]; exact pow_ne_zero 2 hE0
    have hFS : v (F₀ * S) < v ((X₁ * X₂) ^ 2) := by
      rw [map_mul, map_pow, hvX₁X₂, ← hii]
      calc v F₀ * v S < v F₀ * 1 := mul_lt_mul_of_pos_left hS1 (zero_lt_iff.mpr hf0)
        _ = v F₀ := mul_one _
    have hs : v ((X₁ * X₂) ^ 2 + F₀ * S) = (v X₁ * v X₂) ^ 2 := by
      rw [Valuation.map_add_eq_of_lt_left _ hFS, map_pow, hvX₁X₂]
    have hvκ : v κ = v X₁ * v X₂ := mul_right_cancel₀ hE0 (by rw [hκE, hs, sq])
    have h1 : (v X₁ * v X₂) * v X₃ ≤ (v X₁ * v X₂) * (v X₁ * v X₂) := by
      rw [hVv]
      refine (Valuation.map_add _ _ _).trans (max_le ?_ ?_)
      · rw [map_pow, hvκ, sq]
      · rw [hii, sq]
    have hX₃le : v X₃ ≤ v X₁ * v X₂ := le_of_mul_le_mul_left'' hEpos h1
    calc v X₃ ^ 2 = v X₃ * v X₃ := sq _
      _ ≤ (v X₁ * v X₂) * (v X₁ * v X₂) := mul_le_mul' hX₃le hX₃le
      _ = (v X₁ * v X₂) ^ 2 := (sq _).symm
      _ = v F₀ := hii.symm

  have clause_iii : (v X₁ * v X₂) ^ 2 < v F₀ →
      v X₃ * (v X₁ * v X₂) = v F₀ ∧ v ((n₃ + δ * X₃) / X₃ - τ₁) = 1 := by
    intro hiii
    have hfpos : 0 < v F₀ := lt_of_le_of_lt zero_le' hiii
    have hf0 : v F₀ ≠ 0 := ne_of_gt hfpos
    have hk2 : v (κ ^ 2) < v F₀ := by
      rcases le_or_gt (v F₀ * v S) ((v X₁ * v X₂) ^ 2) with hc | hc
      · have h1 : v κ * (v X₁ * v X₂) ≤ (v X₁ * v X₂) * (v X₁ * v X₂) := by
          rw [hκE, ← sq]; exact hsum_le.trans (max_le le_rfl hc)
        have h2 : v κ ≤ v X₁ * v X₂ := le_of_mul_le_mul_right'' hEpos h1
        calc v (κ ^ 2) = v κ * v κ := by rw [map_pow, sq]
          _ ≤ (v X₁ * v X₂) * (v X₁ * v X₂) := mul_le_mul' h2 h2
          _ = (v X₁ * v X₂) ^ 2 := (sq _).symm
          _ < v F₀ := hiii
      · have h1 : v κ * (v X₁ * v X₂) ≤ v F₀ * v S := by
          rw [hκE]; exact hsum_le.trans (max_le hc.le le_rfl)
        have h2 : (v κ * (v X₁ * v X₂)) * (v κ * (v X₁ * v X₂)) ≤ (v F₀ * v S) * (v F₀ * v S) :=
          mul_le_mul' h1 h1
        have h3 : (v F₀ * v S) * (v F₀ * v S) < v F₀ * ((v X₁ * v X₂) * (v X₁ * v X₂)) := by
          rw [show (v F₀ * v S) * (v F₀ * v S) = v F₀ * (v F₀ * v S * v S) by
            simp only [mul_assoc, mul_left_comm (v S) (v F₀) (v S)]]
          exact mul_lt_mul_of_pos_left hfSS hfpos
        have h4 : (v κ * v κ) * ((v X₁ * v X₂) * (v X₁ * v X₂))
            < v F₀ * ((v X₁ * v X₂) * (v X₁ * v X₂)) := by
          calc (v κ * v κ) * ((v X₁ * v X₂) * (v X₁ * v X₂))
                = (v κ * (v X₁ * v X₂)) * (v κ * (v X₁ * v X₂)) := mul_mul_mul_comm _ _ _ _
            _ ≤ (v F₀ * v S) * (v F₀ * v S) := h2
            _ < v F₀ * ((v X₁ * v X₂) * (v X₁ * v X₂)) := h3
        rw [map_pow, sq]
        exact lt_of_mul_lt_mul_right'' h4
    have hsumv : v (κ ^ 2 + F₀) = v F₀ := Valuation.map_add_eq_of_lt_right _ hk2
    have hX₃ : v X₃ * (v X₁ * v X₂) = v F₀ := by rw [mul_comm, hVv, hsumv]
    refine ⟨hX₃, ?_⟩
    have hX₃0' : v X₃ ≠ 0 := fun h => hf0 (by rw [← hX₃, h, zero_mul])
    have hX₃pos : 0 < v X₃ := zero_lt_iff.mpr hX₃0'
    have hX₃0 : X₃ ≠ 0 := (Valuation.ne_zero_iff _).mp hX₃0'
    have hκX₃ : v κ < v X₃ := by
      have h1 : v κ * (v X₁ * v X₂) < v X₃ * (v X₁ * v X₂) := by
        rw [hX₃, hκE]
        refine hsum_le.trans_lt (max_lt hiii ?_)
        calc v F₀ * v S < v F₀ * 1 := mul_lt_mul_of_pos_left hS1 hfpos
          _ = v F₀ := mul_one _
      exact lt_of_mul_lt_mul_right'' h1
    have hn₃v : v n₃ < v X₃ := by
      rw [hn₃, show -L * X₃ - κ = -(L * X₃ + κ) by ring, Valuation.map_neg]
      refine lt_of_le_of_lt (Valuation.map_add _ _ _) (max_lt ?_ hκX₃)
      rw [map_mul]
      calc v L * v X₃ < 1 * v X₃ := mul_lt_mul_of_pos_right hL hX₃pos
        _ = v X₃ := one_mul _
    have hsplit : (n₃ + δ * X₃) / X₃ - τ₁ = (n₃ / X₃ - τ₁) + δ := by
      field_simp
      ring
    have hsmall : v (n₃ / X₃ - τ₁) < v δ := by
      rw [hδ]
      refine lt_of_le_of_lt (Valuation.map_sub _ _ _) (max_lt ?_ hτ₁)
      rw [map_div₀, div_lt_one₀ hX₃pos]
      exact hn₃v
    rw [hsplit, Valuation.map_add_eq_of_lt_right _ hsmall, hδ]

  refine ⟨?_, clause_i, clause_ii, clause_iii⟩
  rcases lt_trichotomy (v F₀) ((v X₁ * v X₂) ^ 2) with h | h | h
  · rw [(clause_i h).1]; exact hE1
  · have h2 := clause_ii h
    by_contra hge
    rw [not_lt] at hge
    have h3 : (1 : A.ValueGroup) ≤ v X₃ ^ 2 := by
      calc (1 : A.ValueGroup) = 1 * 1 := (mul_one 1).symm
        _ ≤ v X₃ * v X₃ := mul_le_mul' hge hge
        _ = v X₃ ^ 2 := (sq _).symm
    exact absurd ((h3.trans h2).trans_lt (hfE.trans hE1)) (lt_irrefl 1)
  · have h1 := (clause_iii h).1
    have h2 : v X₃ * (v X₁ * v X₂) < 1 * (v X₁ * v X₂) := by rw [h1, one_mul]; exact hfE
    exact lt_of_mul_lt_mul_right'' h2

lemma frame_equation {x₀ y₀ : AlgebraicClosure ℚ}
    (hFy : 2 * y₀ + (W.a₁ : AlgebraicClosure ℚ) * x₀ + W.a₃ = 0)
    (hFx : (W.a₁ : AlgebraicClosure ℚ) * y₀ = 3 * x₀ ^ 2 + 2 * W.a₂ * x₀ + W.a₄)
    {x y : AlgebraicClosure ℚ} (h : (curve W).toAffine.Equation x y) :
    (y - y₀) ^ 2 + (W.a₁ : AlgebraicClosure ℚ) * (x - x₀) * (y - y₀)
      = (x - x₀) ^ 3 + ((W.a₂ : AlgebraicClosure ℚ) + 3 * x₀) * (x - x₀) ^ 2
        - (y₀ ^ 2 + W.a₁ * x₀ * y₀ + W.a₃ * y₀ - (x₀ ^ 3 + W.a₂ * x₀ ^ 2 + W.a₄ * x₀ + W.a₆)) := by
  have heq := (equation_iff_cast W x y).mp h
  linear_combination heq - (y - y₀) * hFy - (x - x₀) * hFx

theorem level_add_of_branch_eq {x₀ y₀ : AlgebraicClosure ℚ} (hx₀ : x₀ ∈ A)
    (hFy : 2 * y₀ + (W.a₁ : AlgebraicClosure ℚ) * x₀ + W.a₃ = 0)
    (hFx : (W.a₁ : AlgebraicClosure ℚ) * y₀ = 3 * x₀ ^ 2 + 2 * W.a₂ * x₀ + W.a₄)
    (hnode : v ((W.b₂ : AlgebraicClosure ℚ) + 12 * x₀) = 1)
    {x₁ y₁ x₂ y₂ : AlgebraicClosure ℚ}
    (h₁ : (curve W).toAffine.Nonsingular x₁ y₁) (h₂ : (curve W).toAffine.Nonsingular x₂ y₂)
    (hX₁ : v (x₁ - x₀) < 1) (hX₂ : v (x₂ - x₀) < 1)
    (hsh₁ : v (y₀ ^ 2 + W.a₁ * x₀ * y₀ + W.a₃ * y₀
      - (x₀ ^ 3 + W.a₂ * x₀ ^ 2 + W.a₄ * x₀ + W.a₆)) < v (x₁ - x₀) ^ 2)
    (hsh₂ : v (y₀ ^ 2 + W.a₁ * x₀ * y₀ + W.a₃ * y₀
      - (x₀ ^ 3 + W.a₂ * x₀ ^ 2 + W.a₄ * x₀ + W.a₆)) < v (x₂ - x₀) ^ 2)
    (hbr : v ((y₁ - y₀) / (x₁ - x₀) - (y₂ - y₀) / (x₂ - x₀)) < 1) :
    ∃ (x₃ y₃ : AlgebraicClosure ℚ) (h₃ : (curve W).toAffine.Nonsingular x₃ y₃),
      Point.some x₁ y₁ h₁ + .some x₂ y₂ h₂ = .some x₃ y₃ h₃ ∧ v (x₃ - x₀) < 1 ∧
      (v (y₀ ^ 2 + W.a₁ * x₀ * y₀ + W.a₃ * y₀ - (x₀ ^ 3 + W.a₂ * x₀ ^ 2 + W.a₄ * x₀ + W.a₆))
          < (v (x₁ - x₀) * v (x₂ - x₀)) ^ 2 →
        v (x₃ - x₀) = v (x₁ - x₀) * v (x₂ - x₀) ∧
        v ((y₃ - y₀) / (x₃ - x₀) - (y₁ - y₀) / (x₁ - x₀)) < 1) ∧
      (v (y₀ ^ 2 + W.a₁ * x₀ * y₀ + W.a₃ * y₀ - (x₀ ^ 3 + W.a₂ * x₀ ^ 2 + W.a₄ * x₀ + W.a₆))
          = (v (x₁ - x₀) * v (x₂ - x₀)) ^ 2 →
        v (x₃ - x₀) ^ 2 ≤
          v (y₀ ^ 2 + W.a₁ * x₀ * y₀ + W.a₃ * y₀ - (x₀ ^ 3 + W.a₂ * x₀ ^ 2 + W.a₄ * x₀ + W.a₆))) ∧
      ((v (x₁ - x₀) * v (x₂ - x₀)) ^ 2
          < v (y₀ ^ 2 + W.a₁ * x₀ * y₀ + W.a₃ * y₀ - (x₀ ^ 3 + W.a₂ * x₀ ^ 2 + W.a₄ * x₀ + W.a₆)) →
        v (x₃ - x₀) * (v (x₁ - x₀) * v (x₂ - x₀)) =
          v (y₀ ^ 2 + W.a₁ * x₀ * y₀ + W.a₃ * y₀ - (x₀ ^ 3 + W.a₂ * x₀ ^ 2 + W.a₄ * x₀ + W.a₆)) ∧
        v ((y₃ - y₀) / (x₃ - x₀) - (y₁ - y₀) / (x₁ - x₀)) = 1) := by

  obtain ⟨F₀, hF₀⟩ : ∃ F₀ : AlgebraicClosure ℚ, F₀ = y₀ ^ 2 + W.a₁ * x₀ * y₀ + W.a₃ * y₀
      - (x₀ ^ 3 + W.a₂ * x₀ ^ 2 + W.a₄ * x₀ + W.a₆) := ⟨_, rfl⟩
  rw [← hF₀] at hsh₁ hsh₂ ⊢
  obtain ⟨α, β, hαA, hβA, hsum, hprod, hαβ⟩ := exists_tangent_slopes W A hx₀ hnode
  have he₁ : v (x₁ - x₀) ≠ 0 := by
    intro h0; rw [h0, zero_pow two_ne_zero] at hsh₁; exact absurd hsh₁ (not_lt.mpr zero_le')
  have he₂ : v (x₂ - x₀) ≠ 0 := by
    intro h0; rw [h0, zero_pow two_ne_zero] at hsh₂; exact absurd hsh₂ (not_lt.mpr zero_le')
  have hX₁0 : x₁ - x₀ ≠ 0 := (Valuation.ne_zero_iff _).mp he₁
  have hX₂0 : x₂ - x₀ ≠ 0 := (Valuation.ne_zero_iff _).mp he₂
  have hfr₁ := frame_equation W hFy hFx h₁.1
  have hfr₂ := frame_equation W hFy hFx h₂.1
  rw [← hF₀] at hfr₁ hfr₂

  have branch : ∀ {x y : AlgebraicClosure ℚ}, (curve W).toAffine.Equation x y →
      v (x - x₀) ≠ 0 → v (x - x₀) < 1 → v F₀ < v (x - x₀) ^ 2 →
      ∀ {γ γ' : AlgebraicClosure ℚ}, γ + γ' = -(W.a₁ : AlgebraicClosure ℚ) →
      γ * γ' = -((W.a₂ : AlgebraicClosure ℚ) + 3 * x₀) → v (γ - γ') = 1 →
      (v ((y - y₀) - γ * (x - x₀)) < v (x - x₀) ∨ v ((y - y₀) - γ' * (x - x₀)) < v (x - x₀)) := by
    intro x y hxy hv0 hvlt1 hsh γ γ' hs hp hu
    have hfr := frame_equation W hFy hFx hxy
    rw [← hF₀] at hfr
    have hmn : ((y - y₀) - γ * (x - x₀)) * ((y - y₀) - γ' * (x - x₀)) = (x - x₀) ^ 3 - F₀ := by
      linear_combination hfr - (x - x₀) * (y - y₀) * hs + (x - x₀) ^ 2 * hp
    have hvmn : v (((y - y₀) - γ * (x - x₀)) * ((y - y₀) - γ' * (x - x₀)))
        < v (x - x₀) * v (x - x₀) := by
      rw [hmn]
      refine lt_of_le_of_lt (Valuation.map_sub _ _ _) (max_lt ?_ ?_)
      · rw [map_pow, pow_succ, sq]
        calc v (x - x₀) * v (x - x₀) * v (x - x₀) < v (x - x₀) * v (x - x₀) * 1 :=
              mul_lt_mul_of_pos_left hvlt1 (mul_pos (zero_lt_iff.mpr hv0) (zero_lt_iff.mpr hv0))
          _ = v (x - x₀) * v (x - x₀) := mul_one _
      · rw [← sq]; exact hsh
    have hvdf : v (((y - y₀) - γ * (x - x₀)) - ((y - y₀) - γ' * (x - x₀))) = v (x - x₀) := by
      rw [show ((y - y₀) - γ * (x - x₀)) - ((y - y₀) - γ' * (x - x₀)) = (γ' - γ) * (x - x₀) by ring,
        map_mul, Valuation.map_sub_swap, hu, one_mul]
    rcases dichotomy A hvmn hvdf with ⟨hm, _⟩ | ⟨hn, _⟩
    · exact Or.inl hm
    · exact Or.inr hn

  have main : ∀ {γ γ' : AlgebraicClosure ℚ}, γ + γ' = -(W.a₁ : AlgebraicClosure ℚ) →
      γ * γ' = -((W.a₂ : AlgebraicClosure ℚ) + 3 * x₀) → v (γ - γ') = 1 →
      v ((y₁ - y₀) - γ * (x₁ - x₀)) < v (x₁ - x₀) →
      ∃ (x₃ y₃ : AlgebraicClosure ℚ) (h₃ : (curve W).toAffine.Nonsingular x₃ y₃),
      Point.some x₁ y₁ h₁ + .some x₂ y₂ h₂ = .some x₃ y₃ h₃ ∧ v (x₃ - x₀) < 1 ∧
      (v F₀ < (v (x₁ - x₀) * v (x₂ - x₀)) ^ 2 →
        v (x₃ - x₀) = v (x₁ - x₀) * v (x₂ - x₀) ∧
        v ((y₃ - y₀) / (x₃ - x₀) - (y₁ - y₀) / (x₁ - x₀)) < 1) ∧
      (v F₀ = (v (x₁ - x₀) * v (x₂ - x₀)) ^ 2 → v (x₃ - x₀) ^ 2 ≤ v F₀) ∧
      ((v (x₁ - x₀) * v (x₂ - x₀)) ^ 2 < v F₀ →
        v (x₃ - x₀) * (v (x₁ - x₀) * v (x₂ - x₀)) = v F₀ ∧
        v ((y₃ - y₀) / (x₃ - x₀) - (y₁ - y₀) / (x₁ - x₀)) = 1) := by
    intro γ γ' hs hp hγγ' hm₁
    have hδ : v (γ' - γ) = 1 := by rw [Valuation.map_sub_swap]; exact hγγ'

    obtain ⟨τ₁, hτ₁d⟩ : ∃ τ₁ : AlgebraicClosure ℚ, τ₁ = (y₁ - y₀) / (x₁ - x₀) - γ := ⟨_, rfl⟩
    obtain ⟨τ₂, hτ₂d⟩ : ∃ τ₂ : AlgebraicClosure ℚ, τ₂ = (y₂ - y₀) / (x₂ - x₀) - γ := ⟨_, rfl⟩
    have hτ₁X : τ₁ * (x₁ - x₀) = (y₁ - y₀) - γ * (x₁ - x₀) := by
      rw [hτ₁d]; field_simp
    have hτ₂X : τ₂ * (x₂ - x₀) = (y₂ - y₀) - γ * (x₂ - x₀) := by
      rw [hτ₂d]; field_simp
    have hτ₁ : v τ₁ < 1 := by
      have h := hm₁
      rw [← hτ₁X, map_mul] at h
      exact lt_of_mul_lt_mul_right'' (by rw [one_mul]; exact h)
    have hτ₂ : v τ₂ < 1 := by
      have hid : τ₂ = τ₁ - ((y₁ - y₀) / (x₁ - x₀) - (y₂ - y₀) / (x₂ - x₀)) := by
        rw [hτ₁d, hτ₂d]; ring
      rw [hid]
      exact lt_of_le_of_lt (Valuation.map_sub _ _ _) (max_lt hτ₁ hbr)

    obtain ⟨u, hud⟩ : ∃ u : AlgebraicClosure ℚ,
        u = (y₁ - y₀) / (x₁ - x₀) + (y₂ - y₀) / (x₂ - x₀) + W.a₁ := ⟨_, rfl⟩
    have hu_eq : u = (τ₁ + τ₂) + (γ - γ') := by
      rw [hud, hτ₁d, hτ₂d]; linear_combination hs
    have hvu : v u = 1 := by
      rw [hu_eq, Valuation.map_add_eq_of_lt_right _ (by
        rw [hγγ']; exact lt_of_le_of_lt (Valuation.map_add _ _ _) (max_lt hτ₁ hτ₂)), hγγ']
    have hu0 : u ≠ 0 := (Valuation.ne_zero_iff _).mp (by rw [hvu]; exact one_ne_zero)

    have convert_t : ∀ {X₃ Y₃ n₃ : AlgebraicClosure ℚ}, X₃ ≠ 0 → n₃ = Y₃ - γ' * X₃ →
        (n₃ + (γ' - γ) * X₃) / X₃ - τ₁ = Y₃ / X₃ - (y₁ - y₀) / (x₁ - x₀) := by
      intro X₃ Y₃ n₃ hX₃0 hn
      rw [hn, hτ₁d]
      field_simp
      ring
    by_cases hx : x₁ = x₂
    · subst hx
      rcases Y_eq_of_X_eq h₁.1 h₂.1 rfl with hy | hy
      ·
        subst hy
        have hY₁u : u * (x₁ - x₀) = 2 * (y₁ - y₀) + (W.a₁ : AlgebraicClosure ℚ) * (x₁ - x₀) := by
          rw [hud, add_mul, add_mul, div_mul_cancel₀ _ hX₁0]; ring
        have hΨ_eq : y₁ - (curve W).toAffine.negY x₁ y₁ = u * (x₁ - x₀) := by
          rw [negY_cast, hY₁u]
          linear_combination hFy
        have hΨ : y₁ ≠ (curve W).toAffine.negY x₁ y₁ := by
          intro h0
          have : u * (x₁ - x₀) = 0 := by rw [← hΨ_eq, ← h0, sub_self]
          rcases mul_eq_zero.mp this with h' | h'
          · exact hu0 h'
          · exact hX₁0 h'
        rw [add_of_Y_ne hΨ]
        refine ⟨_, _, _, rfl, ?_⟩
        have h₃ := nonsingular_add h₁ h₂ fun hxy => hΨ hxy.2
        set L := (curve W).toAffine.slope x₁ x₁ y₁ y₁ with hLd
        have hLeq : L = (3 * x₁ ^ 2 + 2 * (curve W).a₂ * x₁ + (curve W).a₄ - (curve W).a₁ * y₁)
            / (y₁ - (curve W).toAffine.negY x₁ y₁) := slope_of_Y_ne rfl hΨ

        have hLΨ : L * (u * (x₁ - x₀)) = 3 * (x₁ - x₀) ^ 2 + 2 * ((W.a₂ : AlgebraicClosure ℚ)
            + 3 * x₀) * (x₁ - x₀) - (W.a₁ : AlgebraicClosure ℚ) * (y₁ - y₀) := by
          have hden : y₁ - (curve W).toAffine.negY x₁ y₁ ≠ 0 := sub_ne_zero.mpr hΨ
          have h1 : L * (y₁ - (curve W).toAffine.negY x₁ y₁)
              = 3 * x₁ ^ 2 + 2 * (curve W).a₂ * x₁ + (curve W).a₄ - (curve W).a₁ * y₁ := by
            rw [hLeq, div_mul_cancel₀ _ hden]
          rw [hΨ_eq, curve_a₁, curve_a₂, curve_a₄] at h1
          linear_combination h1 - hFx

        obtain ⟨κ, hκd⟩ : ∃ κ : AlgebraicClosure ℚ, κ = (y₁ - y₀) - L * (x₁ - x₀) := ⟨_, rfl⟩
        have hx₃ : (curve W).toAffine.addX x₁ x₁ L - x₀ = L ^ 2 + (W.a₁ : AlgebraicClosure ℚ) * L
            - ((W.a₂ : AlgebraicClosure ℚ) + 3 * x₀) - (x₁ - x₀) - (x₁ - x₀) := by
          rw [addX_cast]; ring
        have hy₃ : (curve W).toAffine.addY x₁ x₁ y₁ L - y₀
            = -L * (((curve W).toAffine.addX x₁ x₁ L - x₀) - (x₁ - x₀)) - (y₁ - y₀)
              - (W.a₁ : AlgebraicClosure ℚ) * ((curve W).toAffine.addX x₁ x₁ L - x₀) := by
          rw [addY_cast]; linear_combination -hFy
        have hκ : κ * u * ((x₁ - x₀) * (x₁ - x₀))
            = -(((x₁ - x₀) * (x₁ - x₀)) ^ 2 + F₀ * ((x₁ - x₀) + (x₁ - x₀))) := by
          have h1 : κ * (u * (x₁ - x₀)) = -((x₁ - x₀) ^ 3 + 2 * F₀) := by
            rw [hY₁u]
            rw [hY₁u] at hLΨ
            linear_combination 2 * hfr₁ - (x₁ - x₀) * hLΨ + (2 * (y₁ - y₀)
              + (W.a₁ : AlgebraicClosure ℚ) * (x₁ - x₀)) * hκd
          linear_combination (x₁ - x₀) * h1
        have hV : (x₁ - x₀) * (x₁ - x₀) * ((curve W).toAffine.addX x₁ x₁ L - x₀) = κ ^ 2 + F₀ := by
          rw [hx₃]
          rw [hY₁u] at hLΨ
          linear_combination -hfr₁ + (x₁ - x₀) * hLΨ - (κ + (y₁ - y₀) - L * (x₁ - x₀)) * hκd
        have hLτ : (L - γ) * (x₁ - x₀) = τ₁ * (x₁ - x₀) - κ := by
          rw [hτ₁X, hκd]; ring
        obtain ⟨n₃, hn₃d⟩ : ∃ n₃ : AlgebraicClosure ℚ, n₃ = ((curve W).toAffine.addY x₁ x₁ y₁ L - y₀)
            - γ' * ((curve W).toAffine.addX x₁ x₁ L - x₀) := ⟨_, rfl⟩
        have hn₃ : n₃ = -(L - γ) * ((curve W).toAffine.addX x₁ x₁ L - x₀) - κ := by
          rw [hn₃d, hy₃, hκd]
          linear_combination -((curve W).toAffine.addX x₁ x₁ L - x₀) * hs
        have hfr₃ := frame_equation W hFy hFx h₃.1
        rw [← hF₀] at hfr₃
        have hcurve₃ : (n₃ + (γ' - γ) * ((curve W).toAffine.addX x₁ x₁ L - x₀)) * n₃
            = ((curve W).toAffine.addX x₁ x₁ L - x₀) ^ 3 - F₀ := by
          rw [hn₃d]
          linear_combination hfr₃ - ((curve W).toAffine.addX x₁ x₁ L - x₀)
            * ((curve W).toAffine.addY x₁ x₁ y₁ L - y₀) * hs
            + ((curve W).toAffine.addX x₁ x₁ L - x₀) ^ 2 * hp
        have hS : v ((x₁ - x₀) + (x₁ - x₀)) ≤ max (v (x₁ - x₀)) (v (x₁ - x₀)) :=
          Valuation.map_add _ _ _
        obtain ⟨hlt, hi, hii, hiii⟩ := level_core A hX₁ hX₁ he₁ he₁ hsh₁ hsh₁ hS hvu hδ hτ₁
          hκ hV hLτ hn₃ hcurve₃
        refine ⟨hlt, fun hf => ?_, hii, fun hf => ?_⟩
        · obtain ⟨hX₃, hb⟩ := hi hf
          have hX₃0 : (curve W).toAffine.addX x₁ x₁ L - x₀ ≠ 0 :=
            (Valuation.ne_zero_iff _).mp (by rw [hX₃]; exact mul_ne_zero he₁ he₁)
          rw [convert_t hX₃0 hn₃d] at hb
          exact ⟨hX₃, hb⟩
        · obtain ⟨hX₃, hb⟩ := hiii hf
          have hvX₃0 : v ((curve W).toAffine.addX x₁ x₁ L - x₀) ≠ 0 := by
            intro h0
            rw [h0, zero_mul] at hX₃
            exact absurd hf (by rw [← hX₃]; exact not_lt.mpr zero_le')
          have hX₃0 : (curve W).toAffine.addX x₁ x₁ L - x₀ ≠ 0 := (Valuation.ne_zero_iff _).mp hvX₃0
          rw [convert_t hX₃0 hn₃d] at hb
          exact ⟨hX₃, hb⟩
      ·
        exfalso
        have h1 : u * (x₁ - x₀) = (y₁ - y₀) + (y₂ - y₀) + (W.a₁ : AlgebraicClosure ℚ) * (x₁ - x₀) := by
          rw [hud, add_mul, add_mul, div_mul_cancel₀ _ hX₁0, div_mul_cancel₀ _ hX₁0]
        rw [hy, negY_cast] at h1
        have h2 : u * (x₁ - x₀) = 0 := by rw [h1]; linear_combination -hFy
        rcases mul_eq_zero.mp h2 with h | h
        · exact hu0 h
        · exact hX₁0 h
    ·
      rw [add_of_X_ne hx]
      refine ⟨_, _, _, rfl, ?_⟩
      have h₃ := nonsingular_add h₁ h₂ fun hxy => hx hxy.1
      set L := (curve W).toAffine.slope x₁ x₂ y₁ y₂ with hLd
      have hD0 : x₁ - x₂ ≠ 0 := sub_ne_zero.mpr hx
      have hLD : L * ((x₁ - x₀) - (x₂ - x₀)) = (y₁ - y₀) - (y₂ - y₀) := by
        rw [hLd, slope_of_X_ne hx]; field_simp; ring
      obtain ⟨κ, hκd⟩ : ∃ κ : AlgebraicClosure ℚ, κ = (y₁ - y₀) - L * (x₁ - x₀) := ⟨_, rfl⟩
      have hx₃ : (curve W).toAffine.addX x₁ x₂ L - x₀ = L ^ 2 + (W.a₁ : AlgebraicClosure ℚ) * L
          - ((W.a₂ : AlgebraicClosure ℚ) + 3 * x₀) - (x₁ - x₀) - (x₂ - x₀) := by
        rw [addX_cast]; ring
      have hy₃ : (curve W).toAffine.addY x₁ x₂ y₁ L - y₀
          = -L * (((curve W).toAffine.addX x₁ x₂ L - x₀) - (x₁ - x₀)) - (y₁ - y₀)
            - (W.a₁ : AlgebraicClosure ℚ) * ((curve W).toAffine.addX x₁ x₂ L - x₀) := by
        rw [addY_cast]; linear_combination -hFy
      have hu_mul : u * ((x₁ - x₀) * (x₂ - x₀)) = (y₁ - y₀) * (x₂ - x₀) + (y₂ - y₀) * (x₁ - x₀)
          + (W.a₁ : AlgebraicClosure ℚ) * ((x₁ - x₀) * (x₂ - x₀)) := by
        rw [hud]; field_simp
      have hκ : κ * u * ((x₁ - x₀) * (x₂ - x₀))
          = -(((x₁ - x₀) * (x₂ - x₀)) ^ 2 + F₀ * ((x₁ - x₀) + (x₂ - x₀))) := by
        have key : ((x₁ - x₀) - (x₂ - x₀)) * (κ * ((y₁ - y₀) * (x₂ - x₀) + (y₂ - y₀) * (x₁ - x₀)
            + (W.a₁ : AlgebraicClosure ℚ) * ((x₁ - x₀) * (x₂ - x₀)))
            + (((x₁ - x₀) * (x₂ - x₀)) ^ 2 + F₀ * ((x₁ - x₀) + (x₂ - x₀)))) = 0 := by
          rw [hκd]
          linear_combination (-(x₂ - x₀) ^ 2) * hfr₁ + (x₁ - x₀) ^ 2 * hfr₂
            + (-((x₁ - x₀) * ((x₁ - x₀) * (x₂ - x₀) * (W.a₁ : AlgebraicClosure ℚ)
              + (x₁ - x₀) * (y₂ - y₀) + (x₂ - x₀) * (y₁ - y₀)))) * hLD
        have hD0' : (x₁ - x₀) - (x₂ - x₀) ≠ 0 := by rw [sub_sub_sub_cancel_right]; exact hD0
        have key' := (mul_eq_zero.mp key).resolve_left hD0'
        rw [mul_assoc, hu_mul]
        linear_combination key'
      have hV : (x₁ - x₀) * (x₂ - x₀) * ((curve W).toAffine.addX x₁ x₂ L - x₀) = κ ^ 2 + F₀ := by
        have key : ((x₁ - x₀) - (x₂ - x₀)) ^ 2 * ((x₁ - x₀) * (x₂ - x₀)
            * ((curve W).toAffine.addX x₁ x₂ L - x₀) - (κ ^ 2 + F₀)) = 0 := by
          rw [hx₃, hκd]
          linear_combination ((x₂ - x₀) * ((x₁ - x₀) - (x₂ - x₀))) * hfr₁
            - ((x₁ - x₀) * ((x₁ - x₀) - (x₂ - x₀))) * hfr₂
            + ((x₁ - x₀) * ((x₁ - x₀) - (x₂ - x₀)) * (-L * ((x₁ - x₀) - (x₂ - x₀))
              + (W.a₁ : AlgebraicClosure ℚ) * (x₂ - x₀) + (y₁ - y₀) + (y₂ - y₀))) * hLD
        have hD0' : ((x₁ - x₀) - (x₂ - x₀)) ^ 2 ≠ 0 := by
          rw [sub_sub_sub_cancel_right]; exact pow_ne_zero 2 hD0
        exact sub_eq_zero.mp ((mul_eq_zero.mp key).resolve_left hD0')
      have hLτ : (L - γ) * (x₁ - x₀) = τ₁ * (x₁ - x₀) - κ := by
        rw [hτ₁X, hκd]; ring
      obtain ⟨n₃, hn₃d⟩ : ∃ n₃ : AlgebraicClosure ℚ, n₃ = ((curve W).toAffine.addY x₁ x₂ y₁ L - y₀)
          - γ' * ((curve W).toAffine.addX x₁ x₂ L - x₀) := ⟨_, rfl⟩
      have hn₃ : n₃ = -(L - γ) * ((curve W).toAffine.addX x₁ x₂ L - x₀) - κ := by
        rw [hn₃d, hy₃, hκd]
        linear_combination -((curve W).toAffine.addX x₁ x₂ L - x₀) * hs
      have hfr₃ := frame_equation W hFy hFx h₃.1
      rw [← hF₀] at hfr₃
      have hcurve₃ : (n₃ + (γ' - γ) * ((curve W).toAffine.addX x₁ x₂ L - x₀)) * n₃
          = ((curve W).toAffine.addX x₁ x₂ L - x₀) ^ 3 - F₀ := by
        rw [hn₃d]
        linear_combination hfr₃ - ((curve W).toAffine.addX x₁ x₂ L - x₀)
          * ((curve W).toAffine.addY x₁ x₂ y₁ L - y₀) * hs
          + ((curve W).toAffine.addX x₁ x₂ L - x₀) ^ 2 * hp
      have hS : v ((x₁ - x₀) + (x₂ - x₀)) ≤ max (v (x₁ - x₀)) (v (x₂ - x₀)) :=
        Valuation.map_add _ _ _
      obtain ⟨hlt, hi, hii, hiii⟩ := level_core A hX₁ hX₂ he₁ he₂ hsh₁ hsh₂ hS hvu hδ hτ₁
        hκ hV hLτ hn₃ hcurve₃
      refine ⟨hlt, fun hf => ?_, hii, fun hf => ?_⟩
      · obtain ⟨hX₃, hb⟩ := hi hf
        have hX₃0 : (curve W).toAffine.addX x₁ x₂ L - x₀ ≠ 0 :=
          (Valuation.ne_zero_iff _).mp (by rw [hX₃]; exact mul_ne_zero he₁ he₂)
        rw [convert_t hX₃0 hn₃d] at hb
        exact ⟨hX₃, hb⟩
      · obtain ⟨hX₃, hb⟩ := hiii hf
        have hvX₃0 : v ((curve W).toAffine.addX x₁ x₂ L - x₀) ≠ 0 := by
          intro h0
          rw [h0, zero_mul] at hX₃
          exact absurd hf (by rw [← hX₃]; exact not_lt.mpr zero_le')
        have hX₃0 : (curve W).toAffine.addX x₁ x₂ L - x₀ ≠ 0 := (Valuation.ne_zero_iff _).mp hvX₃0
        rw [convert_t hX₃0 hn₃d] at hb
        exact ⟨hX₃, hb⟩

  rcases branch h₁.1 he₁ hX₁ hsh₁ hsum hprod hαβ with hm₁ | hn₁
  · exact main hsum hprod hαβ hm₁
  · have hsum' : β + α = -(W.a₁ : AlgebraicClosure ℚ) := by rw [add_comm]; exact hsum
    have hprod' : β * α = -((W.a₂ : AlgebraicClosure ℚ) + 3 * x₀) := by rw [mul_comm]; exact hprod
    have hβα : v (β - α) = 1 := by rw [Valuation.map_sub_swap]; exact hαβ
    exact main hsum' hprod' hβα hn₁

end NodeChord

theorem solution
    (W : WeierstrassCurve ℤ) (A : ValuationSubring (AlgebraicClosure ℚ))
    {x₀ y₀ : AlgebraicClosure ℚ} (hx₀ : x₀ ∈ A) (hy₀ : y₀ ∈ A)
    (hFy : 2 * y₀ + (W.a₁ : AlgebraicClosure ℚ) * x₀ + W.a₃ = 0)
    (hFx : (W.a₁ : AlgebraicClosure ℚ) * y₀ = 3 * x₀ ^ 2 + 2 * W.a₂ * x₀ + W.a₄)
    (hnode : A.valuation ((W.b₂ : AlgebraicClosure ℚ) + 12 * x₀) = 1)
    (hbad : A.valuation (y₀ ^ 2 + W.a₁ * x₀ * y₀ + W.a₃ * y₀
      - (x₀ ^ 3 + W.a₂ * x₀ ^ 2 + W.a₄ * x₀ + W.a₆)) < 1)
    {x₁ y₁ x₂ y₂ : AlgebraicClosure ℚ}
    (h₁ : ((W.map (Int.castRingHom ℚ))⁄(AlgebraicClosure ℚ)).toAffine.Nonsingular x₁ y₁)
    (h₂ : ((W.map (Int.castRingHom ℚ))⁄(AlgebraicClosure ℚ)).toAffine.Nonsingular x₂ y₂)
    (hX₁ : A.valuation (x₁ - x₀) < 1) (hX₂ : A.valuation (x₂ - x₀) < 1)
    (hsh₁ : A.valuation (y₀ ^ 2 + W.a₁ * x₀ * y₀ + W.a₃ * y₀
      - (x₀ ^ 3 + W.a₂ * x₀ ^ 2 + W.a₄ * x₀ + W.a₆)) < A.valuation (x₁ - x₀) ^ 2)
    (hsh₂ : A.valuation (y₀ ^ 2 + W.a₁ * x₀ * y₀ + W.a₃ * y₀
      - (x₀ ^ 3 + W.a₂ * x₀ ^ 2 + W.a₄ * x₀ + W.a₆)) < A.valuation (x₂ - x₀) ^ 2)
    (hbr : A.valuation ((y₁ - y₀) / (x₁ - x₀) - (y₂ - y₀) / (x₂ - x₀)) < 1) :
    ∃ (x₃ y₃ : AlgebraicClosure ℚ)
      (h₃ : ((W.map (Int.castRingHom ℚ))⁄(AlgebraicClosure ℚ)).toAffine.Nonsingular x₃ y₃),
      Point.some x₁ y₁ h₁ + .some x₂ y₂ h₂ = .some x₃ y₃ h₃ ∧ A.valuation (x₃ - x₀) < 1 ∧
      (A.valuation (y₀ ^ 2 + W.a₁ * x₀ * y₀ + W.a₃ * y₀ - (x₀ ^ 3 + W.a₂ * x₀ ^ 2 + W.a₄ * x₀ + W.a₆))
          < (A.valuation (x₁ - x₀) * A.valuation (x₂ - x₀)) ^ 2 →
        A.valuation (x₃ - x₀) = A.valuation (x₁ - x₀) * A.valuation (x₂ - x₀) ∧
        A.valuation ((y₃ - y₀) / (x₃ - x₀) - (y₁ - y₀) / (x₁ - x₀)) < 1) ∧
      (A.valuation (y₀ ^ 2 + W.a₁ * x₀ * y₀ + W.a₃ * y₀ - (x₀ ^ 3 + W.a₂ * x₀ ^ 2 + W.a₄ * x₀ + W.a₆))
          = (A.valuation (x₁ - x₀) * A.valuation (x₂ - x₀)) ^ 2 →
        A.valuation (x₃ - x₀) ^ 2 ≤
          A.valuation (y₀ ^ 2 + W.a₁ * x₀ * y₀ + W.a₃ * y₀ - (x₀ ^ 3 + W.a₂ * x₀ ^ 2 + W.a₄ * x₀ + W.a₆))) ∧
      ((A.valuation (x₁ - x₀) * A.valuation (x₂ - x₀)) ^ 2
          < A.valuation (y₀ ^ 2 + W.a₁ * x₀ * y₀ + W.a₃ * y₀ - (x₀ ^ 3 + W.a₂ * x₀ ^ 2 + W.a₄ * x₀ + W.a₆)) →
        A.valuation (x₃ - x₀) * (A.valuation (x₁ - x₀) * A.valuation (x₂ - x₀)) =
          A.valuation (y₀ ^ 2 + W.a₁ * x₀ * y₀ + W.a₃ * y₀ - (x₀ ^ 3 + W.a₂ * x₀ ^ 2 + W.a₄ * x₀ + W.a₆)) ∧
        A.valuation ((y₃ - y₀) / (x₃ - x₀) - (y₁ - y₀) / (x₁ - x₀)) = 1) :=
  NodeChord.level_add_of_branch_eq W A hx₀ hFy hFx hnode h₁ h₂ hX₁ hX₂ hsh₁ hsh₂ hbr

end
