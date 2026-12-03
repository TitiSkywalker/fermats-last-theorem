import Definitions.Def_ModularCurve_WeierstrassLevelCarrier
import Definitions.Def_ModularCurve_WeierstrassLevelModuliDatum
import Definitions.Def_ModularCurve_WeierstrassLevelComponents
import Definitions.Def_ModularCurve_WeierstrassGamma0Sqf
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
namespace P2MW.S_WeierstrassCurve_IsTwoKernel_variableChange

set_option autoImplicit false

universe u

open ModularCurve Polynomial

namespace TwoKerVC

variable {T : Type u} [CommRing T]

theorem Ψ₂Sq_variableChange (W : WeierstrassCurve T) (C : WeierstrassCurve.VariableChange T) :
    (C • W).Ψ₂Sq = Polynomial.C (((C.u⁻¹ : Tˣ) : T) ^ 6) *
      (W.Ψ₂Sq).comp (Polynomial.C ((C.u : Tˣ) : T) ^ 2 * X + Polynomial.C C.r) := by
  have hu : ((C.u⁻¹ : Tˣ) : T) * ((C.u : Tˣ) : T) = 1 := by rw [Units.inv_mul]
  have hab : (Polynomial.C ((C.u⁻¹ : Tˣ) : T) : T[X]) * Polynomial.C ((C.u : Tˣ) : T) = 1 := by
    rw [← Polynomial.C_mul, hu, Polynomial.C_1]
  simp only [WeierstrassCurve.Ψ₂Sq, WeierstrassCurve.variableChange_b₂, WeierstrassCurve.variableChange_b₄,
    WeierstrassCurve.variableChange_b₆, add_comp, mul_comp, pow_comp, X_comp, C_comp,
    Polynomial.ofNat_comp, Polynomial.C_mul, Polynomial.C_pow, Polynomial.C_add, map_ofNat]
  linear_combination (-(4 * X ^ 3 * (1 + (Polynomial.C ((C.u⁻¹ : Tˣ) : T) * Polynomial.C ((C.u : Tˣ) : T))
        + (Polynomial.C ((C.u⁻¹ : Tˣ) : T) * Polynomial.C ((C.u : Tˣ) : T)) ^ 2
        + (Polynomial.C ((C.u⁻¹ : Tˣ) : T) * Polynomial.C ((C.u : Tˣ) : T)) ^ 3
        + (Polynomial.C ((C.u⁻¹ : Tˣ) : T) * Polynomial.C ((C.u : Tˣ) : T)) ^ 4
        + (Polynomial.C ((C.u⁻¹ : Tˣ) : T) * Polynomial.C ((C.u : Tˣ) : T)) ^ 5)
      + Polynomial.C ((C.u⁻¹ : Tˣ) : T) ^ 2 * (Polynomial.C W.b₂ + 12 * Polynomial.C C.r) * X ^ 2 *
          (1 + (Polynomial.C ((C.u⁻¹ : Tˣ) : T) * Polynomial.C ((C.u : Tˣ) : T))
            + (Polynomial.C ((C.u⁻¹ : Tˣ) : T) * Polynomial.C ((C.u : Tˣ) : T)) ^ 2
            + (Polynomial.C ((C.u⁻¹ : Tˣ) : T) * Polynomial.C ((C.u : Tˣ) : T)) ^ 3)
      + 2 * Polynomial.C ((C.u⁻¹ : Tˣ) : T) ^ 4 *
          (Polynomial.C W.b₄ + Polynomial.C C.r * Polynomial.C W.b₂ + 6 * Polynomial.C C.r ^ 2) * X *
          (1 + (Polynomial.C ((C.u⁻¹ : Tˣ) : T) * Polynomial.C ((C.u : Tˣ) : T))))) * hab

theorem eq_X_add_C (W : WeierstrassCurve T) {h : T[X]} (hh : W.IsTwoKernel h) :
    h = X + Polynomial.C (h.coeff 0) := by
  have := Polynomial.eq_X_add_C_of_natDegree_le_one hh.natDegree_le
  rw [hh.coeff_eq_one, Polynomial.C_1, one_mul] at this
  exact this

end TwoKerVC

open TwoKerVC in
theorem solution
    {T : Type u} [CommRing T] (W : WeierstrassCurve T) (C : WeierstrassCurve.VariableChange T)
    (h : Polynomial T) (hh : W.IsTwoKernel h) :
    (C • W).IsTwoKernel (ModularCurve.kernelVariableChangeDeg C 1 h) := by
  have hu : ((C.u⁻¹ : Tˣ) : T) * ((C.u : Tˣ) : T) = 1 := by rw [Units.inv_mul]
  have hX := eq_X_add_C W hh

  have hK : ModularCurve.kernelVariableChangeDeg C 1 h =
      X + Polynomial.C (((C.u⁻¹ : Tˣ) : T) ^ 2 * (C.r + h.coeff 0)) := by
    unfold ModularCurve.kernelVariableChangeDeg
    conv_lhs => rw [hX]
    simp only [add_comp, X_comp, C_comp, mul_one, Polynomial.C_mul, Polynomial.C_pow, Polynomial.C_add]
    have hab : (Polynomial.C ((C.u⁻¹ : Tˣ) : T) : T[X]) * Polynomial.C ((C.u : Tˣ) : T) = 1 := by
      rw [← Polynomial.C_mul, hu, Polynomial.C_1]
    linear_combination (X * (1 + Polynomial.C ((C.u⁻¹ : Tˣ) : T) * Polynomial.C ((C.u : Tˣ) : T))) * hab
  refine ⟨?_, ?_, ?_⟩
  · rw [hK]; exact (Polynomial.natDegree_add_le _ _).trans (max_le Polynomial.natDegree_X_le (by rw [Polynomial.natDegree_C]; exact Nat.zero_le _))
  · rw [hK, Polynomial.coeff_add, Polynomial.coeff_X_one, Polynomial.coeff_C, if_neg one_ne_zero, add_zero]
  ·
    obtain ⟨g, hg⟩ := hh.dvd_Ψ₂Sq
    rw [Ψ₂Sq_variableChange W C, hg, mul_comp]
    refine ⟨Polynomial.C (((C.u⁻¹ : Tˣ) : T) ^ 4) * g.comp (Polynomial.C ((C.u : Tˣ) : T) ^ 2 * X + Polynomial.C C.r), ?_⟩
    unfold ModularCurve.kernelVariableChangeDeg
    simp only [mul_one]
    rw [show (((C.u⁻¹ : Tˣ) : T) ^ 6) = ((C.u⁻¹ : Tˣ) : T) ^ (2 * 1) * ((C.u⁻¹ : Tˣ) : T) ^ 4 by ring, Polynomial.C_mul]
    ring
