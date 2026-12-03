import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Semigrp.Basic
import Mathlib.Algebra.Order.Ring.StandardPart
import Mathlib.Algebra.Quaternion
import Mathlib.Data.Finsupp.MonomialOrder
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.Monotonicity.Lemmas
import Mathlib.Tactic.ReduceModChar
import Mathlib
import Definitions.Def_ModularCurve_IgusaFunctionFieldX1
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
namespace P2MW.S_ModularCurve_adjoin_image_coeffMap_igusaFunctionFieldX1C_eq

set_option autoImplicit false

open ModularCurve

namespace MapIndep

theorem igusaFunctionFieldX1C_eq_igusaFunctionFieldX1C
    (κ : Type*) [Field κ] (M : ℕ) (w w' : IntegralWeightOneForm κ M) :
    igusaFunctionFieldX1C κ M w = igusaFunctionFieldX1C κ M w' := by

  have key : ∀ (u u' : IntegralWeightOneForm κ M), u'.hasseRootFn ∈ igusaFunctionFieldX1C κ M u := by
    intro u u'
    have hr : intSeriesC κ u.series / intSeriesC κ u'.series ∈ x1FunctionFieldC κ M :=
      intFormRatiosC_subset κ _ (mem_intFormRatiosC u.form u'.form u.isIntegralQExp u'.isIntegralQExp u'.intSeriesC_ne_zero)
    have h1 : u'.hasseRootFn = u.hasseRootFn * (intSeriesC κ u.series / intSeriesC κ u'.series) := by
      simp only [IntegralWeightOneForm.hasseRootFn]
      rw [div_eq_mul_inv, ← mul_assoc, inv_mul_cancel₀ u.intSeriesC_ne_zero, one_mul]
    rw [h1]
    exact mul_mem (hasseRootFn_mem_igusaFunctionFieldX1C κ M u)
      (x1FunctionFieldC_le_igusaFunctionFieldX1C κ M u hr)
  have hle : ∀ (u u' : IntegralWeightOneForm κ M), igusaFunctionFieldX1C κ M u' ≤ igusaFunctionFieldX1C κ M u := by
    intro u u'
    change IntermediateField.adjoin κ ((x1FunctionFieldC κ M : Set (LaurentSeries κ)) ∪ {u'.hasseRootFn}) ≤ _
    rw [IntermediateField.adjoin_le_iff]
    rintro x (hx | hx)
    · exact x1FunctionFieldC_le_igusaFunctionFieldX1C κ M u hx
    · rw [Set.mem_singleton_iff] at hx
      rw [hx]
      exact key u u'
  exact le_antisymm (hle w' w) (hle w w')

end MapIndep

theorem solution
    (κ : Type*) [Field κ] (k : Type*) [Field k] [Algebra κ k] (M : ℕ)
    (w : IntegralWeightOneForm κ M) (w' : IntegralWeightOneForm k M) :
    IntermediateField.adjoin k
        (⇑(coeffMap (algebraMap κ k)) '' (igusaFunctionFieldX1C κ M w : Set (LaurentSeries κ))) =
      igusaFunctionFieldX1C k M w' := by
  classical
  set g : κ →+* k := algebraMap κ k with hg
  set Φ : LaurentSeries κ →+* LaurentSeries k := coeffMap g with hΦ
  have hΦapp : ∀ x : LaurentSeries κ, Φ x = x.map g := fun x => rfl

  have hint : ∀ p : PowerSeries ℤ, Φ (intSeriesC κ p) = intSeriesC k p := by
    intro p
    ext n
    change g ((HahnSeries.ofPowerSeries ℤ κ (p.map (Int.castRingHom κ))).coeff n) =
      (HahnSeries.ofPowerSeries ℤ k (p.map (Int.castRingHom k))).coeff n
    rcases le_or_gt 0 n with hn | hn
    · obtain ⟨m, rfl⟩ := Int.eq_ofNat_of_zero_le hn
      rw [HahnSeries.ofPowerSeries_apply_coeff, HahnSeries.ofPowerSeries_apply_coeff, PowerSeries.coeff_map,
        PowerSeries.coeff_map, eq_intCast, eq_intCast, map_intCast]
    · have hr : n ∉ Set.range (fun m : ℕ => (m : ℤ)) := by
        rintro ⟨m, hm⟩
        simp only at hm
        omega
      rw [HahnSeries.ofPowerSeries_apply, HahnSeries.embDomain_notin_range hr, HahnSeries.ofPowerSeries_apply,
        HahnSeries.embDomain_notin_range hr, map_zero]

  have hinj : Function.Injective Φ := Φ.injective

  have hrat : ⇑Φ '' intFormRatiosC κ (CongruenceSubgroup.Gamma1 M) = intFormRatiosC k (CongruenceSubgroup.Gamma1 M) := by
    ext x
    constructor
    · rintro ⟨y, ⟨wt, f, f', pf, pg, hf, hg', hg0, rfl⟩, rfl⟩
      refine ⟨wt, f, f', pf, pg, hf, hg', ?_, ?_⟩
      · rw [← hint]; exact fun h0 => hg0 (hinj (by rw [h0, map_zero]))
      · rw [map_div₀, hint, hint]
    · rintro ⟨wt, f, f', pf, pg, hf, hg', hg0, rfl⟩
      refine ⟨intSeriesC κ pf / intSeriesC κ pg, ⟨wt, f, f', pf, pg, hf, hg', ?_, rfl⟩, ?_⟩
      · intro h0; apply hg0; rw [← hint, h0, map_zero]
      · rw [map_div₀, hint, hint]

  have hC : ∀ c : κ, Φ (algebraMap κ (LaurentSeries κ) c) = algebraMap k (LaurentSeries k) (g c) := by
    intro c
    have h1 : algebraMap κ (LaurentSeries κ) c = HahnSeries.C c := by
      first
        | rfl
        | (rw [HahnSeries.algebraMap_apply']; simp)
        | (rw [HahnSeries.algebraMap_apply]; simp)
        | simp
    have h2 : algebraMap k (LaurentSeries k) (g c) = HahnSeries.C (g c) := by
      first
        | rfl
        | (rw [HahnSeries.algebraMap_apply']; simp)
        | (rw [HahnSeries.algebraMap_apply]; simp)
        | simp
    rw [h1, h2, hΦapp, HahnSeries.map_C]

  have hadj : ∀ T : Set (LaurentSeries κ),
      IntermediateField.adjoin k (⇑Φ '' (IntermediateField.adjoin κ T : Set (LaurentSeries κ))) =
        IntermediateField.adjoin k (⇑Φ '' T) := by
    intro T
    apply le_antisymm
    · rw [IntermediateField.adjoin_le_iff]
      rintro _ ⟨z, hz, rfl⟩
      have hz' : z ∈ Subfield.closure (Set.range (algebraMap κ (LaurentSeries κ)) ∪ T) := hz
      have hΦz : Φ z ∈ (Subfield.closure (Set.range (algebraMap κ (LaurentSeries κ)) ∪ T)).map Φ := ⟨z, hz', rfl⟩
      rw [RingHom.map_field_closure] at hΦz
      refine (Subfield.closure_le (t := (IntermediateField.adjoin k (⇑Φ '' T)).toSubfield)).mpr ?_ hΦz
      rintro _ ⟨y, hy | hy, rfl⟩
      · obtain ⟨c, rfl⟩ := hy
        rw [hC]
        exact (IntermediateField.adjoin k (⇑Φ '' T)).algebraMap_mem (g c)
      · exact IntermediateField.subset_adjoin k _ ⟨y, hy, rfl⟩
    · exact IntermediateField.adjoin.mono _ _ _ (Set.image_mono (IntermediateField.subset_adjoin κ T))

  have hne : intSeriesC k w.series ≠ 0 := by
    rw [← hint]; exact fun h0 => w.intSeriesC_ne_zero (hinj (by rw [h0, map_zero]))
  let wk : IntegralWeightOneForm k M := ⟨w.form, w.series, w.isIntegralQExp, hne⟩
  have ha : Φ w.hasseRootFn = wk.hasseRootFn := by
    change Φ (intSeriesC κ w.series)⁻¹ = (intSeriesC k w.series)⁻¹
    rw [map_inv₀, hint]
  rw [MapIndep.igusaFunctionFieldX1C_eq_igusaFunctionFieldX1C k M w' wk]
  have hK0 : IntermediateField.adjoin k (⇑Φ '' (x1FunctionFieldC κ M : Set (LaurentSeries κ))) = x1FunctionFieldC k M := by
    change IntermediateField.adjoin k (⇑Φ '' (IntermediateField.adjoin κ (intFormRatiosC κ (CongruenceSubgroup.Gamma1 M)) : Set _)) =
      IntermediateField.adjoin k (intFormRatiosC k (CongruenceSubgroup.Gamma1 M))
    rw [hadj, hrat]
  change IntermediateField.adjoin k (⇑Φ '' (IntermediateField.adjoin κ ((x1FunctionFieldC κ M : Set (LaurentSeries κ)) ∪ {w.hasseRootFn}) : Set _)) =
    IntermediateField.adjoin k ((x1FunctionFieldC k M : Set (LaurentSeries k)) ∪ {wk.hasseRootFn})
  rw [hadj, Set.image_union, Set.image_singleton, ha]
  apply le_antisymm
  · rw [IntermediateField.adjoin_le_iff]
    rintro x (hx | hx)
    · have hx' : x ∈ x1FunctionFieldC k M := by
        rw [← hK0]; exact IntermediateField.subset_adjoin k _ hx
      exact IntermediateField.subset_adjoin k _ (Or.inl hx')
    · exact IntermediateField.subset_adjoin k _ (Or.inr hx)
  · rw [IntermediateField.adjoin_le_iff]
    rintro x (hx | hx)
    · have hx' : x ∈ IntermediateField.adjoin k (⇑Φ '' (x1FunctionFieldC κ M : Set (LaurentSeries κ))) := by rw [hK0]; exact hx
      exact IntermediateField.adjoin.mono k _ _ Set.subset_union_left hx'
    · exact IntermediateField.subset_adjoin k _ (Or.inr hx)

