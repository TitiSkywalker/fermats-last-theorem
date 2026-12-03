import Definitions.Def_LanglandsTunnell_CubicInduction_Carrier
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.Computability.Primrec.Basic
import Mathlib.Order.Grade
import Mathlib.Topology.Algebra.Nonarchimedean.TotallyDisconnected
import Mathlib.Topology.Category.LightProfinite.Basic
import Mathlib.Topology.EMetricSpace.Paracompact
import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Topology.MetricSpace.Ultra.TotallySeparated
import Mathlib.Topology.Order.Priestley
import Mathlib.Topology.Order.ScottTopology
import Mathlib.Topology.Separation.AlexandrovDiscrete
import Mathlib.Topology.Separation.Lemmas
import Mathlib.Topology.Separation.LinearUpperLowerSetTopology
import Mathlib.Topology.UniformSpace.Uniformizable
import Definitions.Def_NumberField_AdelicBox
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
namespace P2MW.S_LanglandsTunnell_CubicInduction_discreteTopology_range_globalPointsGL_three_rat

set_option autoImplicit false

open scoped NumberField

namespace DiscreteRationalPoints

open MeasureTheory NumberField IsDedekindDomain LanglandsTunnell.CubicInduction

section Generic

variable {G : Type*} [Group G] [TopologicalSpace G]

private theorem discreteTopology_of_exists_isOpen [IsTopologicalGroup G] (S : Subgroup G)
    (h : ∃ U : Set G, IsOpen U ∧ ∀ x ∈ S, x ∈ U ↔ x = 1) :
    DiscreteTopology S := by
  obtain ⟨U, hUo, hU⟩ := h
  rw [discreteTopology_iff_isOpen_singleton_one]
  refine isOpen_induced_iff.mpr ⟨U, hUo, ?_⟩
  ext ⟨x, hx⟩
  exact ⟨fun h => Set.mem_singleton_iff.mpr (Subtype.ext ((hU x hx).mp h)),
    fun h => (hU x hx).mpr (congrArg Subtype.val (Set.mem_singleton_iff.mp h))⟩

end Generic

private theorem exists_mem_nhds_zero_forall_eq_zero :
    ∃ B ∈ nhds (0 : AdeleRing (𝓞 ℚ) ℚ), ∀ k : ℚ, algebraMap ℚ (AdeleRing (𝓞 ℚ) ℚ) k ∈ B → k = 0 := by
  obtain ⟨V, hVo, ⟨v, hv⟩, hVsub⟩ := AdelicBox.exists_isOpen_subset_adelicBox ℚ
  refine ⟨(fun y => y + v) ⁻¹' V, (hVo.preimage (continuous_id.add continuous_const)).mem_nhds ?_, fun k hk => ?_⟩
  · show (0 : AdeleRing (𝓞 ℚ) ℚ) + v ∈ V
    rwa [zero_add]
  · obtain ⟨k₀, -, huniq⟩ := AdelicBox.existsUnique_algebraMap_add_mem_adelicBox ℚ v
    have h0 : algebraMap ℚ (AdeleRing (𝓞 ℚ) ℚ) (0 : ℚ) + v ∈ AdelicBox.adelicBox ℚ := by
      rw [map_zero, zero_add]
      exact hVsub hv
    exact (huniq k (hVsub (show algebraMap ℚ (AdeleRing (𝓞 ℚ) ℚ) k + v ∈ V from hk))).trans (huniq 0 h0).symm

private theorem coe_globalPointsGL_apply (γ : Matrix.GeneralLinearGroup (Fin 3) ℚ) (i j : Fin 3) :
    (globalPointsGL 3 (𝓞 ℚ) ℚ γ : Matrix (Fin 3) (Fin 3) (AdeleRing (𝓞 ℚ) ℚ)) i j = algebraMap ℚ _ (γ i j) :=
  Matrix.GeneralLinearGroup.map_apply (algebraMap ℚ (AdeleRing (𝓞 ℚ) ℚ)) i j γ

private theorem discreteTopology_range_globalPointsGL : DiscreteTopology (globalPointsGL 3 (𝓞 ℚ) ℚ).range := by
  obtain ⟨B, hB, hBdisc⟩ := exists_mem_nhds_zero_forall_eq_zero
  refine discreteTopology_of_exists_isOpen _
    ⟨⋂ i : Fin 3, ⋂ j : Fin 3, (fun g : AdelicGL 3 (𝓞 ℚ) ℚ =>
      (g : Matrix (Fin 3) (Fin 3) (AdeleRing (𝓞 ℚ) ℚ)) i j - (1 : Matrix (Fin 3) (Fin 3) (AdeleRing (𝓞 ℚ) ℚ)) i j)
        ⁻¹' interior B, ?_, ?_⟩
  · refine isOpen_iInter_of_finite fun i => isOpen_iInter_of_finite fun j => isOpen_interior.preimage ?_
    exact (Units.continuous_val.matrix_elem i j).sub continuous_const
  · rintro x ⟨γ, rfl⟩
    constructor
    · intro hx
      suffices hγ : γ = 1 by rw [hγ, map_one]
      refine Units.ext (Matrix.ext fun i j => ?_)
      have h := Set.mem_iInter.mp (Set.mem_iInter.mp hx i) j
      rw [Set.mem_preimage, coe_globalPointsGL_apply] at h
      have h' : algebraMap ℚ (AdeleRing (𝓞 ℚ) ℚ) (γ i j - (1 : Matrix (Fin 3) (Fin 3) ℚ) i j) ∈ B := by
        rw [map_sub]
        refine interior_subset ?_
        convert h using 3
        simp only [Matrix.one_apply, apply_ite (algebraMap ℚ (AdeleRing (𝓞 ℚ) ℚ)), map_one, map_zero]
      exact sub_eq_zero.mp (hBdisc _ h')
    · intro hx
      rw [hx]
      refine Set.mem_iInter.mpr fun i => Set.mem_iInter.mpr fun j => ?_
      rw [Set.mem_preimage, Units.val_one, sub_self]
      exact mem_interior_iff_mem_nhds.mpr hB

end DiscreteRationalPoints

open LanglandsTunnell.CubicInduction in

theorem solution :
    DiscreteTopology (globalPointsGL 3 (𝓞 ℚ) ℚ).range :=
  DiscreteRationalPoints.discreteTopology_range_globalPointsGL
