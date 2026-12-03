import Mathlib.GroupTheory.SpecificGroups.ZGroup
import Mathlib
import Definitions.Def_AlgebraicCurve_SemistableChartsComap
import Definitions.Def_AlgebraicCurve_AffinoidCentre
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
namespace P2MW.S_AlgebraicCurve_ComponentChart_ord_residue_pos_iff_of_isCentre_of_comap_eq

set_option autoImplicit false

open AlgebraicCurve IsLocalRing
open scoped Pointwise

theorem solution {L : Type*} [Field L] {A : ValuationSubring L} {F : Type*} [Field F] [Algebra L F]
    {Fbar : Type*} [Field Fbar] [Algebra (ResidueField A) Fbar] (σ : F ≃ₐ[L] F) (C : ComponentChart A F Fbar)
    (N : Finset (Place (ResidueField A) Fbar))
    (hint : (C.comap σ).integers = C.integers) (hdom : (C.comap σ).dom = C.dom)
    (hrat : ∀ P ∈ C.dom, P.IsRational)
    (O : ValuationSubring F) (hfix : O.comap σ.toAlgHom.toRingHom = O)
    {Q : Place (ResidueField A) Fbar} (hQ : C.IsCentre N O Q)
    (f : F) (hf : f ∈ C.integers) (hσf : σ f ∈ C.integers) (hbd : C.tubeBounded f) :
    0 < Q.ord (C.residue ⟨f, hf⟩) ↔ 0 < Q.ord (C.residue ⟨σ f, hσf⟩) := by
  classical

  have hdom' : ∀ P : Place L F, σ • P ∈ C.dom ↔ P ∈ C.dom := fun P => by
    rw [← ComponentChart.mem_comap_dom σ C P, hdom]

  have hbdσ : C.tubeBounded (σ f) := by
    intro P hP
    have hP' : σ⁻¹ • P ∈ C.dom := (hdom' (σ⁻¹ • P)).mp (by rwa [smul_inv_smul])
    obtain ⟨hmem, hval⟩ := hbd (σ⁻¹ • P) hP'
    have e : σ • σ⁻¹ • P = P := smul_inv_smul σ P
    refine ⟨?_, ?_⟩
    · rw [← e]; exact (Place.Transport.mem_smul_iff' σ (σ⁻¹ • P) f).mpr hmem
    · rw [← e, Place.Transport.evalAt_smul σ (σ⁻¹ • P) (hrat _ hP') f]; exact hval

  have hnu : ∀ (O' : ValuationSubring F) (g : F), g ∈ O'.nonunits ↔ g = 0 ∨ g⁻¹ ∉ O' := by
    intro O' g
    rw [ValuationSubring.mem_nonunits_iff]
    rcases eq_or_ne g 0 with rfl | hg
    · simp
    · rw [← ValuationSubring.valuation_le_one_iff, map_inv₀, not_le,
        one_lt_inv₀ (zero_lt_iff.mpr ((map_ne_zero _).mpr hg))]
      simp [hg]
  have hσnu : ∀ (O' : ValuationSubring F), O'.comap σ.toAlgHom.toRingHom = O' →
      ∀ g : F, σ g ∈ O'.nonunits ↔ g ∈ O'.nonunits := by
    intro O' hfix' g
    have hmem : ∀ g : F, σ g ∈ O' ↔ g ∈ O' := fun g => by
      have e : g ∈ O'.comap σ.toAlgHom.toRingHom ↔ g ∈ O' := by rw [hfix']
      exact ValuationSubring.mem_comap.symm.trans e
    rw [hnu, hnu, map_eq_zero_iff _ σ.injective, ← map_inv₀, hmem]
  have hmax : ∀ g : F, (∃ h : g ∈ O, (⟨g, h⟩ : O) ∈ maximalIdeal O) ↔ g ∈ O.nonunits := fun g =>
    ValuationSubring.mem_nonunits_iff_exists_mem_maximalIdeal.symm

  have hintC : C.integers.comap σ.toAlgHom.toRingHom = C.integers := hint
  have hz : C.residue ⟨f, hf⟩ = 0 ↔ C.residue ⟨σ f, hσf⟩ = 0 := by
    rw [← RingHom.mem_ker, ← RingHom.mem_ker, C.ker_residue, ← ValuationSubring.coe_mem_nonunits_iff,
      ← ValuationSubring.coe_mem_nonunits_iff]
    exact (hσnu C.integers hintC f).symm

  have key : (C.residue ⟨f, hf⟩ = 0 ∨ 0 < Q.ord (C.residue ⟨f, hf⟩)) ↔
      (C.residue ⟨σ f, hσf⟩ = 0 ∨ 0 < Q.ord (C.residue ⟨σ f, hσf⟩)) := by
    rw [hQ.2 f hf hbd, hQ.2 (σ f) hσf hbdσ, hmax, hmax, hσnu O hfix]
  by_cases h0 : C.residue ⟨f, hf⟩ = 0
  · have h0' : C.residue ⟨σ f, hσf⟩ = 0 := hz.mp h0
    rw [h0, h0', Place.ord_zero]
  · have h0' : ¬ C.residue ⟨σ f, hσf⟩ = 0 := fun h => h0 (hz.mpr h)
    constructor
    · intro h; exact ((key.mp (Or.inr h)).resolve_left h0')
    · intro h; exact ((key.mpr (Or.inr h)).resolve_left h0)
