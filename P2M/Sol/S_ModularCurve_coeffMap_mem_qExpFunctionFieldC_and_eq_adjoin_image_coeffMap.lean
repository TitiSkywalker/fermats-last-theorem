import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Group.Submonoid.Saturation
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.RepresentationTheory.Continuous.TopRep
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
namespace P2MW.S_ModularCurve_coeffMap_mem_qExpFunctionFieldC_and_eq_adjoin_image_coeffMap

set_option autoImplicit false

open ModularCurve
open scoped MatrixGroups

namespace TBC

theorem coeffMap_ofPowerSeries {R S : Type*} [CommRing R] [CommRing S] (f : R →+* S) (q : PowerSeries R) :
    coeffMap f (HahnSeries.ofPowerSeries ℤ R q) = HahnSeries.ofPowerSeries ℤ S (q.map f) := by
  ext n
  rw [coeffMap_coeff]
  rcases le_or_gt 0 n with hn | hn
  · lift n to ℕ using hn
    rw [HahnSeries.ofPowerSeries_apply_coeff, HahnSeries.ofPowerSeries_apply_coeff, PowerSeries.coeff_map]
  · rw [ofPowerSeries_coeff_of_neg _ hn, ofPowerSeries_coeff_of_neg _ hn, map_zero]

theorem coeffMap_intSeriesC {K K' : Type*} [Field K] [Field K'] (φ : K →+* K') (q : PowerSeries ℤ) :
    coeffMap φ (intSeriesC K q) = intSeriesC K' q := by
  rw [intSeriesC, intSeriesC, coeffMap_ofPowerSeries]
  congr 1
  rw [← RingHom.comp_apply (PowerSeries.map φ), ← PowerSeries.map_comp, RingHom.ext_int (φ.comp (Int.castRingHom K)) (Int.castRingHom K')]

theorem coeffMap_mem_adjoin {K K' : Type*} [Field K] [Field K'] (φ : K →+* K') (S : Set (LaurentSeries K))
    (T : IntermediateField K' (LaurentSeries K')) (hST : ∀ s ∈ S, coeffMap φ s ∈ T)
    {f : LaurentSeries K} (hf : f ∈ IntermediateField.adjoin K S) : coeffMap φ f ∈ T := by
  have hf' : f ∈ (IntermediateField.adjoin K S).toSubfield := hf
  rw [IntermediateField.adjoin_toSubfield] at hf'
  clear hf
  induction hf' using Subfield.closure_induction with
  | mem x hx =>
    rcases hx with ⟨c, rfl⟩ | hx
    · rw [ModularCurve.algebraMap_laurentSeries_eq_single, coeffMap_single, ← ModularCurve.algebraMap_laurentSeries_eq_single]
      exact T.algebraMap_mem _
    · exact hST x hx
  | one => rw [map_one]; exact one_mem T
  | add x y _ _ hx hy => rw [map_add]; exact add_mem hx hy
  | neg x _ hx => rw [map_neg]; exact neg_mem hx
  | inv x _ hx => rw [map_inv₀]; exact inv_mem hx
  | mul x y _ _ hx hy => rw [map_mul]; exact mul_mem hx hy

theorem coeffMap_mem_qExpFunctionFieldC {K K' : Type*} [Field K] [Field K'] (φ : K →+* K') (Γ : Subgroup SL(2, ℤ))
    {f : LaurentSeries K} (hf : f ∈ qExpFunctionFieldC K Γ) : coeffMap φ f ∈ qExpFunctionFieldC K' Γ := by
  refine coeffMap_mem_adjoin φ (intFormRatiosC K Γ) (qExpFunctionFieldC K' Γ) ?_ hf
  rintro s ⟨w, fm, gm, pf, pg, hpf, hpg, hne, rfl⟩
  rw [map_div₀, coeffMap_intSeriesC, coeffMap_intSeriesC]
  by_cases h0 : intSeriesC K' pg = 0
  · rw [h0, div_zero]; exact zero_mem _
  · exact intFormRatiosC_subset K' Γ ⟨w, fm, gm, pf, pg, hpf, hpg, h0, rfl⟩

end TBC

open TBC in
theorem solution
    (K K' : Type*) [Field K] [Field K'] (ι : K →+* K') (Γ : Subgroup SL(2, ℤ)) :
    (∀ x ∈ qExpFunctionFieldC K Γ, coeffMap ι x ∈ qExpFunctionFieldC K' Γ) ∧
    qExpFunctionFieldC K' Γ =
      IntermediateField.adjoin K' (coeffMap ι '' (qExpFunctionFieldC K Γ : Set (LaurentSeries K))) := by
  classical
  refine ⟨fun x hx => coeffMap_mem_qExpFunctionFieldC ι Γ hx, le_antisymm ?_ ?_⟩
  ·
    rw [qExpFunctionFieldC, IntermediateField.adjoin_le_iff]
    rintro s ⟨w, fm, gm, pf, pg, hpf, hpg, hne, rfl⟩
    have hne' : intSeriesC K pg ≠ 0 := by
      intro h0; apply hne
      rw [← coeffMap_intSeriesC ι pg, h0, map_zero]
    refine IntermediateField.subset_adjoin _ _ ⟨intSeriesC K pf / intSeriesC K pg, ?_, ?_⟩
    · exact intFormRatiosC_subset K Γ ⟨w, fm, gm, pf, pg, hpf, hpg, hne', rfl⟩
    · rw [map_div₀, coeffMap_intSeriesC, coeffMap_intSeriesC]
  · rw [IntermediateField.adjoin_le_iff]
    rintro y ⟨x, hx, rfl⟩
    exact coeffMap_mem_qExpFunctionFieldC ι Γ hx
