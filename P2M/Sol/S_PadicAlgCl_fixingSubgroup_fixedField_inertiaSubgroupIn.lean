import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Category.Compactum
import Mathlib
import Definitions.Def_GaloisRep_CompletionBridge
import Definitions.Def_FLTPrelim_Ramification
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
namespace P2MW.S_PadicAlgCl_fixingSubgroup_fixedField_inertiaSubgroupIn

set_option autoImplicit false
set_option maxHeartbeats 800000

open scoped Pointwise
open IntermediateField

theorem solution (p : ℕ) [Fact p.Prime] :
    (IntermediateField.fixedField ((padicIntegers p).inertiaSubgroupIn ℚ_[p])).fixingSubgroup
      = (padicIntegers p).inertiaSubgroupIn ℚ_[p] := by
  classical
  set A : ValuationSubring (PadicAlgCl p) := padicIntegers p with hAdef
  set I : Subgroup (PadicAlgCl p ≃ₐ[ℚ_[p]] PadicAlgCl p) := A.inertiaSubgroupIn ℚ_[p] with hIdef

  have hD : ∀ σ : PadicAlgCl p ≃ₐ[ℚ_[p]] PadicAlgCl p, σ ∈ A.decompositionSubgroup ℚ_[p] := by
    intro σ
    rw [MulAction.mem_stabilizer_iff]
    apply SetLike.ext
    intro x
    rw [ValuationSubring.mem_pointwise_smul_iff_inv_smul_mem, AlgEquiv.smul_def, hAdef,
      mem_padicIntegers_iff, mem_padicIntegers_iff, nnnorm_padicAlgCl_algEquiv]

  have hmem : ∀ σ : PadicAlgCl p ≃ₐ[ℚ_[p]] PadicAlgCl p,
      σ ∈ I ↔ ∀ a : A, ‖σ (a : PadicAlgCl p) - a‖₊ < 1 := by
    intro σ
    constructor
    · rintro ⟨d, hd, rfl⟩ a
      rw [SetLike.mem_coe, ValuationSubring.inertiaSubgroup, MonoidHom.mem_ker] at hd
      have h1 : d • IsLocalRing.residue A a = IsLocalRing.residue A a := by
        have := RingEquiv.congr_fun hd (IsLocalRing.residue A a)
        exact this
      rw [← IsLocalRing.ResidueField.residue_smul, IsLocalRing.residue] at h1
      have h2 : d • a - a ∈ IsLocalRing.maximalIdeal A := Ideal.Quotient.eq.mp h1
      rw [ValuationSubring.valuation_lt_one_iff,
        ← (Valuation.isEquiv_valuation_valuationSubring
          (Valued.v : Valuation (PadicAlgCl p) NNReal)).lt_one_iff_lt_one] at h2
      exact h2
    · intro h
      refine ⟨⟨σ, hD σ⟩, ?_, rfl⟩
      rw [SetLike.mem_coe, ValuationSubring.inertiaSubgroup, MonoidHom.mem_ker]
      apply RingEquiv.ext
      intro r
      obtain ⟨a, rfl⟩ := IsLocalRing.residue_surjective r
      show (⟨σ, hD σ⟩ : A.decompositionSubgroup ℚ_[p]) • IsLocalRing.residue A a = IsLocalRing.residue A a
      rw [← IsLocalRing.ResidueField.residue_smul, IsLocalRing.residue]
      refine Ideal.Quotient.eq.mpr ?_
      rw [ValuationSubring.valuation_lt_one_iff,
        ← (Valuation.isEquiv_valuation_valuationSubring
          (Valued.v : Valuation (PadicAlgCl p) NNReal)).lt_one_iff_lt_one]
      exact h a

  have hclopen : ∀ a : A, IsClopen {σ : PadicAlgCl p ≃ₐ[ℚ_[p]] PadicAlgCl p | ‖σ (a : PadicAlgCl p) - a‖₊ < 1} := by
    intro a
    have hint : IsIntegral ℚ_[p] (a : PadicAlgCl p) := (Algebra.IsAlgebraic.isAlgebraic (a : PadicAlgCl p)).isIntegral
    haveI : FiniteDimensional ℚ_[p] ℚ_[p]⟮(a : PadicAlgCl p)⟯ := IntermediateField.adjoin.finiteDimensional hint
    have hU : IsOpen ((ℚ_[p]⟮(a : PadicAlgCl p)⟯).fixingSubgroup : Set (PadicAlgCl p ≃ₐ[ℚ_[p]] PadicAlgCl p)) :=
      IntermediateField.fixingSubgroup_isOpen _

    have hS : ∀ s ∈ {σ : PadicAlgCl p ≃ₐ[ℚ_[p]] PadicAlgCl p | ‖σ (a : PadicAlgCl p) - a‖₊ < 1},
        ∀ u ∈ (ℚ_[p]⟮(a : PadicAlgCl p)⟯).fixingSubgroup, s * u ∈ {σ : PadicAlgCl p ≃ₐ[ℚ_[p]] PadicAlgCl p | ‖σ (a : PadicAlgCl p) - a‖₊ < 1} := by
      intro s hs u hu
      simp only [IntermediateField.mem_fixingSubgroup_iff] at hu
      simp only [Set.mem_setOf_eq, AlgEquiv.mul_apply] at hs ⊢
      rw [hu _ (IntermediateField.mem_adjoin_simple_self ℚ_[p] (a : PadicAlgCl p))]
      exact hs

    have hSc : ∀ s ∉ {σ : PadicAlgCl p ≃ₐ[ℚ_[p]] PadicAlgCl p | ‖σ (a : PadicAlgCl p) - a‖₊ < 1},
        ∀ u ∈ (ℚ_[p]⟮(a : PadicAlgCl p)⟯).fixingSubgroup, s * u ∉ {σ : PadicAlgCl p ≃ₐ[ℚ_[p]] PadicAlgCl p | ‖σ (a : PadicAlgCl p) - a‖₊ < 1} :=
      fun s hs u hu hsu => hs (by simpa using hS (s * u) hsu u⁻¹ (Subgroup.inv_mem _ hu))
    have hopen : ∀ T : Set (PadicAlgCl p ≃ₐ[ℚ_[p]] PadicAlgCl p),
        (∀ s ∈ T, ∀ u ∈ (ℚ_[p]⟮(a : PadicAlgCl p)⟯).fixingSubgroup, s * u ∈ T) → IsOpen T := fun T hT => by
      refine isOpen_iff_forall_mem_open.mpr fun s hs =>
        ⟨s • ((ℚ_[p]⟮(a : PadicAlgCl p)⟯).fixingSubgroup : Set (PadicAlgCl p ≃ₐ[ℚ_[p]] PadicAlgCl p)),
          ?_, hU.smul s, ?_⟩
      · rintro _ ⟨u, hu, rfl⟩
        exact hT s hs u hu
      · exact ⟨1, Subgroup.one_mem _, mul_one s⟩
    exact ⟨compl_compl {σ : PadicAlgCl p ≃ₐ[ℚ_[p]] PadicAlgCl p | ‖σ (a : PadicAlgCl p) - a‖₊ < 1} ▸ (hopen _ hSc).isClosed_compl, hopen _ hS⟩
  have hclosed : IsClosed (I : Set (PadicAlgCl p ≃ₐ[ℚ_[p]] PadicAlgCl p)) := by
    have heq : (I : Set (PadicAlgCl p ≃ₐ[ℚ_[p]] PadicAlgCl p)) =
        ⋂ a : A, {σ : PadicAlgCl p ≃ₐ[ℚ_[p]] PadicAlgCl p | ‖σ (a : PadicAlgCl p) - a‖₊ < 1} := by
      ext σ
      simp only [SetLike.mem_coe, Set.mem_iInter, Set.mem_setOf_eq]
      exact hmem σ
    rw [heq]
    exact isClosed_iInter fun a => (hclopen a).isClosed

  exact InfiniteGalois.fixingSubgroup_fixedField ⟨I, hclosed⟩
