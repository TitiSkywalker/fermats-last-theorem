import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.AlgebraicGeometry.Scheme
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.GroupTheory.SpecificGroups.ZGroup
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.Topology.Algebra.Order.ArchimedeanDiscrete
import Mathlib
import Definitions.Def_ValuationSubring_CompletionDecompositionAction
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
namespace P2MW.S_ValuationSubring_valuation_completion_smul_sub_self_lt_one_of_mem_inertiaSubgroup

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 1600000

open scoped Classical
open MonoidWithZeroHom ValuationSubring

namespace P2mR1W0inertia

variable {F K : Type*} [Field F] [Field K] [Algebra F K] (A : ValuationSubring K)

theorem valuation_smul_sub_lt_one_of_mem_inertiaSubgroup {σ : A.decompositionSubgroup F}
    (hσ : σ ∈ A.inertiaSubgroup F) (a : A) :
    A.valuation (((σ • a : A) : K) - (a : K)) < 1 := by
  have h1 : σ • IsLocalRing.residue A a = IsLocalRing.residue A a := by
    have := MonoidHom.mem_ker.mp hσ
    have h := RingEquiv.congr_fun this (IsLocalRing.residue A a)
    simpa using h
  rw [← IsLocalRing.ResidueField.residue_smul] at h1
  rw [← sub_eq_zero, ← map_sub, IsLocalRing.residue_eq_zero_iff] at h1
  have h2 := (ValuationSubring.valuation_lt_one_iff A (σ • a - a)).mp h1
  simpa using h2

theorem exists_valuation_sub_coe_lt_one (x : A.valuation.Completion) (hx : Valued.v x ≤ 1) :
    ∃ a : A, Valued.v (x - ((a : K) : A.valuation.Completion)) < 1 := by
  have hnhds : {z : A.valuation.Completion | Valued.v (z - x) < 1} ∈ nhds x := by
    rw [Valued.mem_nhds]
    refine ⟨1, fun z hz => ?_⟩
    simp only [Set.mem_setOf_eq, Units.val_one] at hz
    exact (Valuation.restrict_lt_one_iff _).mp hz
  obtain ⟨y, hy⟩ :=
    (UniformSpace.Completion.denseRange_coe (α := WithVal A.valuation)).mem_nhds hnhds
  simp only [Set.mem_setOf_eq] at hy
  set a : K := WithVal.equiv A.valuation y with ha
  have hya : (y : A.valuation.Completion) = ((a : K) : A.valuation.Completion) := by
    simp [ha]
  rw [hya] at hy
  have haA : a ∈ A := by
    rw [← A.valuation_le_one_iff]
    have hv : Valued.v ((a : K) : A.valuation.Completion) = A.valuation a :=
      Valued.valuedCompletion_apply (K := WithVal A.valuation) _
    rw [← hv]
    have : ((a : K) : A.valuation.Completion) = (((a : K) : A.valuation.Completion) - x) + x := by
      ring
    rw [this]
    exact (Valued.v.map_add _ _).trans (max_le hy.le hx)
  refine ⟨⟨a, haA⟩, ?_⟩
  rw [← Valuation.map_neg, neg_sub]
  exact hy

theorem valuation_smul_sub_lt_one [Fact (A.DecompositionIsometric F)]
    {σ : A.decompositionSubgroup F} (hσ : σ ∈ A.inertiaSubgroup F)
    (x : A.valuation.Completion) (hx : Valued.v x ≤ 1) :
    Valued.v (σ • x - x) < 1 := by
  obtain ⟨a, ha⟩ := exists_valuation_sub_coe_lt_one A x hx
  set y : A.valuation.Completion := x - ((a : K) : A.valuation.Completion) with hy
  have hxy : x = y + ((a : K) : A.valuation.Completion) := by rw [hy]; ring
  have hσa : σ • (((a : A) : K) : A.valuation.Completion) =
      (((σ • a : A) : K) : A.valuation.Completion) := by
    rw [smul_completion_coe]; rfl
  have hdecomp : σ • x - x =
      (σ • y - y) + ((((σ • a : A) : K) : A.valuation.Completion) -
        (((a : A) : K) : A.valuation.Completion)) := by
    rw [hxy, smul_add, hσa]; ring
  rw [hdecomp]
  have h1 : Valued.v (σ • y - y) < 1 := by
    refine lt_of_le_of_lt (Valued.v.map_sub _ _) (max_lt ?_ ha)
    rw [valuation_smul_completion]; exact ha
  have h2 : Valued.v ((((σ • a : A) : K) : A.valuation.Completion) -
      (((a : A) : K) : A.valuation.Completion)) < 1 := by
    rw [← UniformSpace.Completion.coe_sub]
    change Valued.v ((WithVal.toVal A.valuation (((σ • a : A) : K) - ((a : A) : K)) :
      WithVal A.valuation) : A.valuation.Completion) < 1
    rw [Valued.valuedCompletion_apply]
    exact valuation_smul_sub_lt_one_of_mem_inertiaSubgroup A hσ a
  exact lt_of_le_of_lt (Valued.v.map_add _ _) (max_lt h1 h2)

end P2mR1W0inertia

theorem solution
    {F K : Type*} [Field F] [Field K] [Algebra F K] (A : ValuationSubring K)
    [Fact (A.DecompositionIsometric F)]
    {σ : A.decompositionSubgroup F} (hσ : σ ∈ A.inertiaSubgroup F)
    (x : A.valuation.Completion) (hx : Valued.v x ≤ 1) :
    Valued.v (σ • x - x) < 1 :=
  P2mR1W0inertia.valuation_smul_sub_lt_one A hσ x hx
