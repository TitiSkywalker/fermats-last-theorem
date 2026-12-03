import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.Order.Category.PartOrdEmb
import Mathlib
import Definitions.Def_ModularCurve_X1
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
namespace P2MW.S_ModularCurve_exists_ringHom_qExpFunctionFieldC_coe_eq_coeffMap

set_option autoImplicit false

open ModularCurve
open scoped MatrixGroups

theorem solution
    {k₀ k : Type*} [Field k₀] [Field k] (σ : k₀ →+* k) (Γ : Subgroup SL(2, ℤ)) :
    ∃ ι : ↥(ModularCurve.qExpFunctionFieldC k₀ Γ) →+* ↥(ModularCurve.qExpFunctionFieldC k Γ),
      ∀ x : ↥(ModularCurve.qExpFunctionFieldC k₀ Γ),
        ((ι x : ↥(ModularCurve.qExpFunctionFieldC k Γ)) : LaurentSeries k) = coeffMap σ (x : LaurentSeries k₀) := by
  classical
  set φ : LaurentSeries k₀ →+* LaurentSeries k := coeffMap σ with hφ
  have hint : ∀ p : PowerSeries ℤ, φ (intSeriesC k₀ p) = intSeriesC k p := by
    intro p
    ext n
    rw [hφ, coeffMap_coeff, intSeriesC, intSeriesC]
    rcases le_or_gt 0 n with hn | hn
    · obtain ⟨m, rfl⟩ := Int.eq_ofNat_of_zero_le hn
      rw [HahnSeries.ofPowerSeries_apply_coeff, HahnSeries.ofPowerSeries_apply_coeff, PowerSeries.coeff_map,
        PowerSeries.coeff_map, eq_intCast, eq_intCast, map_intCast]
    · rw [ofPowerSeries_coeff_of_neg _ hn, ofPowerSeries_coeff_of_neg _ hn, map_zero]
  have hgen : ∀ x ∈ intFormRatiosC k₀ Γ, φ x ∈ intFormRatiosC k Γ := by
    rintro x ⟨w, f, g, pf, pg, hf, hg, hg0, rfl⟩
    have hg0' : intSeriesC k pg ≠ 0 := by rw [← hint]; exact (map_ne_zero φ).mpr hg0
    refine ⟨w, f, g, pf, pg, hf, hg, hg0', ?_⟩
    rw [map_div₀, hint, hint]
  have hconst : ∀ a : k₀, φ (algebraMap k₀ (LaurentSeries k₀) a) = algebraMap k (LaurentSeries k) (σ a) := by
    intro a
    rw [algebraMap_laurentSeries_eq_single, algebraMap_laurentSeries_eq_single, hφ, coeffMap_single]
  have hcl : ∀ y : LaurentSeries k₀,
      y ∈ Subfield.closure (Set.range (algebraMap k₀ (LaurentSeries k₀)) ∪ intFormRatiosC k₀ Γ) →
      φ y ∈ ModularCurve.qExpFunctionFieldC k Γ := by
    intro y hy
    induction hy using Subfield.closure_induction with
    | mem y hy =>
      rcases hy with ⟨a, rfl⟩ | hy
      · rw [hconst]; exact IntermediateField.algebraMap_mem _ _
      · exact IntermediateField.subset_adjoin _ _ (hgen y hy)
    | one => rw [map_one]; exact IntermediateField.one_mem _
    | add y z _ _ hy hz => rw [map_add]; exact IntermediateField.add_mem _ hy hz
    | neg y _ hy => rw [map_neg]; exact IntermediateField.neg_mem _ hy
    | inv y _ hy => rw [map_inv₀]; exact IntermediateField.inv_mem _ hy
    | mul y z _ _ hy hz => rw [map_mul]; exact IntermediateField.mul_mem _ hy hz
  have hmap : ∀ x : ↥(ModularCurve.qExpFunctionFieldC k₀ Γ), φ x ∈ ModularCurve.qExpFunctionFieldC k Γ := by
    intro x
    apply hcl
    rw [← IntermediateField.adjoin_toSubfield]; exact x.2
  refine ⟨RingHom.codRestrict (φ.comp (ModularCurve.qExpFunctionFieldC k₀ Γ).toSubfield.subtype)
    (ModularCurve.qExpFunctionFieldC k Γ) (fun x => hmap x), fun x => rfl⟩
