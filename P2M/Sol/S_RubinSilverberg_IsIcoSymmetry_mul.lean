module
public import Definitions.Def_EllipticCurve_RubinSilverbergFamily
import Mathlib.Algebra.Lie.Basic
import Mathlib.Data.SetLike.Fintype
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
namespace P2MW.S_RubinSilverberg_IsIcoSymmetry_mul

namespace M4cP2
namespace A8

open RubinSilverberg

variable {K : Type*} [Field K]

theorem mul_apply_two (g h : Matrix (Fin 2) (Fin 2) K) (i j : Fin 2) :
    (g * h) i j = g i 0 * h 0 j + g i 1 * h 1 j := by
  rw [Matrix.mul_apply, Fin.sum_univ_two]

theorem kleinVHom_smul (c n d : K) : kleinVHom (c * n) (c * d) = c ^ 12 * kleinVHom n d := by
  unfold kleinVHom; ring

theorem kleinVHom_one (u : K) : kleinVHom u 1 = kleinV u := by
  unfold kleinVHom kleinV; ring

theorem kleinVHom_zero (n : K) : kleinVHom n 0 = 0 := by
  unfold kleinVHom; ring

theorem moebDen_ne_zero {g : Matrix (Fin 2) (Fin 2) K} (hg : IsIcoSymmetry g) {u : K}
    (hV : kleinV u ≠ 0) : moebDen g u ≠ 0 := by
  intro h0
  have key := hg.2.1 u 1
  rw [mul_one, mul_one, show g 1 0 * u + g 1 1 = moebDen g u from rfl, h0, kleinVHom_zero,
    kleinVHom_one] at key
  exact hV key.symm

theorem moebDen_mul_moeb {g : Matrix (Fin 2) (Fin 2) K} {u : K} (hd : moebDen g u ≠ 0) :
    moebDen g u * moeb g u = g 0 0 * u + g 0 1 := by
  unfold moeb
  rw [show g 1 0 * u + g 1 1 = moebDen g u from rfl]
  field_simp

theorem kleinV_moeb {g : Matrix (Fin 2) (Fin 2) K} (hg : IsIcoSymmetry g) {u : K}
    (hV : kleinV u ≠ 0) : moebDen g u ^ 12 * kleinV (moeb g u) = kleinV u := by
  have hd := moebDen_ne_zero hg hV
  have key := hg.2.1 u 1
  rw [mul_one, mul_one, show g 1 0 * u + g 1 1 = moebDen g u from rfl, kleinVHom_one,
    ← moebDen_mul_moeb hd] at key
  rw [← kleinVHom_one, ← key, ← kleinVHom_smul, mul_one]

theorem kleinV_moeb_ne_zero {g : Matrix (Fin 2) (Fin 2) K} (hg : IsIcoSymmetry g) {u : K}
    (hV : kleinV u ≠ 0) : kleinV (moeb g u) ≠ 0 := by
  intro h0
  have := kleinV_moeb hg hV
  rw [h0, mul_zero] at this
  exact hV this.symm

theorem moebDen_mul {g h : Matrix (Fin 2) (Fin 2) K} {u : K} (hd : moebDen h u ≠ 0) :
    moebDen (g * h) u = moebDen h u * moebDen g (moeb h u) := by
  have e := moebDen_mul_moeb hd
  unfold moebDen at e ⊢
  rw [mul_apply_two, mul_apply_two]
  linear_combination (-(g 1 0)) * e

theorem moeb_mul {g h : Matrix (Fin 2) (Fin 2) K} {u : K} (hd : moebDen h u ≠ 0) :
    moeb (g * h) u = moeb g (moeb h u) := by
  have e := moebDen_mul_moeb hd
  have f : moebDen h u = h 1 0 * u + h 1 1 := rfl
  have num : (g * h) 0 0 * u + (g * h) 0 1 = moebDen h u * (g 0 0 * moeb h u + g 0 1) := by
    rw [mul_apply_two, mul_apply_two]
    linear_combination (-(g 0 0)) * e + (-(g 0 1)) * f
  have den : (g * h) 1 0 * u + (g * h) 1 1 = moebDen h u * (g 1 0 * moeb h u + g 1 1) := by
    rw [mul_apply_two, mul_apply_two]
    linear_combination (-(g 1 0)) * e + (-(g 1 1)) * f
  conv_lhs => unfold moeb
  rw [num, den, mul_div_mul_left _ _ hd]
  rfl

theorem isIcoSymmetry_mul {g h : Matrix (Fin 2) (Fin 2) K} (hg : IsIcoSymmetry g)
    (hh : IsIcoSymmetry h) : IsIcoSymmetry (g * h) := by
  obtain ⟨gdet, gV, gH, gT, gD⟩ := hg
  obtain ⟨hdet, hV', hH, hT, hD⟩ := hh
  have lin : ∀ n d : K,
      (g * h) 0 0 * n + (g * h) 0 1 * d
        = g 0 0 * (h 0 0 * n + h 0 1 * d) + g 0 1 * (h 1 0 * n + h 1 1 * d) ∧
      (g * h) 1 0 * n + (g * h) 1 1 * d
        = g 1 0 * (h 0 0 * n + h 0 1 * d) + g 1 1 * (h 1 0 * n + h 1 1 * d) := by
    intro n d
    simp only [mul_apply_two]
    constructor <;> ring
  refine ⟨by rw [Matrix.det_mul, gdet, hdet, mul_one], ?_, ?_, ?_, ?_⟩
  · intro n d; rw [(lin n d).1, (lin n d).2, gV, hV']
  · intro n d; rw [(lin n d).1, (lin n d).2, gH, hH]
  · intro n d; rw [(lin n d).1, (lin n d).2, gT, hT]
  · intro u hVu _
    have hg' : IsIcoSymmetry g := ⟨gdet, gV, gH, gT, gD⟩
    have hh'' : IsIcoSymmetry h := ⟨hdet, hV', hH, hT, hD⟩
    have hdh : moebDen h u ≠ 0 := moebDen_ne_zero hh'' hVu
    have hVv : kleinV (moeb h u) ≠ 0 := kleinV_moeb_ne_zero hh'' hVu
    have hdg : moebDen g (moeb h u) ≠ 0 := moebDen_ne_zero hg' hVv
    obtain ⟨gb, gc⟩ := gD (moeb h u) hVv hdg
    obtain ⟨hb, hc⟩ := hD u hVu hdh
    rw [moebDen_mul hdh, moeb_mul hdh]
    constructor
    · calc moebDen h u * moebDen g (moeb h u) * rsBeta (moeb g (moeb h u))
          = moebDen h u * (g 0 0 * rsBeta (moeb h u) + g 0 1 * rsGamma (moeb h u)) := by
            rw [mul_assoc, gb]
        _ = g 0 0 * (moebDen h u * rsBeta (moeb h u)) + g 0 1 * (moebDen h u * rsGamma (moeb h u)) := by
            ring
        _ = (g * h) 0 0 * rsBeta u + (g * h) 0 1 * rsGamma u := by
            rw [hb, hc, mul_apply_two, mul_apply_two]; ring
    · calc moebDen h u * moebDen g (moeb h u) * rsGamma (moeb g (moeb h u))
          = moebDen h u * (g 1 0 * rsBeta (moeb h u) + g 1 1 * rsGamma (moeb h u)) := by
            rw [mul_assoc, gc]
        _ = g 1 0 * (moebDen h u * rsBeta (moeb h u)) + g 1 1 * (moebDen h u * rsGamma (moeb h u)) := by
            ring
        _ = (g * h) 1 0 * rsBeta u + (g * h) 1 1 * rsGamma u := by
            rw [hb, hc, mul_apply_two, mul_apply_two]; ring

end M4cP2.A8

open RubinSilverberg in
theorem solution {K : Type*} [Field K] [CharZero K]
    {g h : Matrix (Fin 2) (Fin 2) K} (hg : IsIcoSymmetry g) (hh : IsIcoSymmetry h) :
    IsIcoSymmetry (g * h) :=
  M4cP2.A8.isIcoSymmetry_mul hg hh
