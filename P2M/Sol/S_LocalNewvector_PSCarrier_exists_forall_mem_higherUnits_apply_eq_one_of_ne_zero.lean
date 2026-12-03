import Mathlib.Analysis.LocallyConvex.WeakOperatorTopology
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.Topology.Category.UniformSpace
import Mathlib
import Definitions.Def_LocalNewvector_CharConductor
import Definitions.Def_LocalNewvector_PrincipalSeriesCarrier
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
namespace P2MW.S_LocalNewvector_PSCarrier_exists_forall_mem_higherUnits_apply_eq_one_of_ne_zero

set_option autoImplicit false

open LocalNewvector Topology

namespace PSCharCont

variable (p : ℕ) [Fact p.Prime]

theorem continuous_borelElem_left (g₀ : GL (Fin 2) ℚ_[p]) :
    Continuous fun u : ℚ_[p]ˣ => borelElem p u 1 0 * g₀ := by
  refine Continuous.mul ?_ continuous_const
  rw [Units.continuous_iff]
  constructor
  ·
    refine continuous_matrix fun i j => ?_
    fin_cases i <;> fin_cases j <;>
      simp [coe_borelElem] <;> fun_prop
  · have hinv : Continuous fun u : ℚ_[p]ˣ => ((u⁻¹ : ℚ_[p]ˣ) : ℚ_[p]) := Units.continuous_coe_inv
    have hinv' : Continuous fun u : ℚ_[p]ˣ => ((u : ℚ_[p]ˣ) : ℚ_[p])⁻¹ := by
      simpa only [Units.val_inv_eq_inv_val] using hinv
    refine continuous_matrix fun i j => ?_
    simp only [borelElem_inv, coe_borelElem]
    fin_cases i <;> fin_cases j <;> simp <;> fun_prop

theorem continuous_borelElem_right (g₀ : GL (Fin 2) ℚ_[p]) :
    Continuous fun u : ℚ_[p]ˣ => borelElem p 1 u 0 * g₀ := by
  refine Continuous.mul ?_ continuous_const
  rw [Units.continuous_iff]
  constructor
  · refine continuous_matrix fun i j => ?_
    fin_cases i <;> fin_cases j <;>
      simp [coe_borelElem] <;> fun_prop
  · have hinv : Continuous fun u : ℚ_[p]ˣ => ((u⁻¹ : ℚ_[p]ˣ) : ℚ_[p]) := Units.continuous_coe_inv
    have hinv' : Continuous fun u : ℚ_[p]ˣ => ((u : ℚ_[p]ˣ) : ℚ_[p])⁻¹ := by
      simpa only [Units.val_inv_eq_inv_val] using hinv
    refine continuous_matrix fun i j => ?_
    simp only [borelElem_inv, coe_borelElem]
    fin_cases i <;> fin_cases j <;> simp <;> fun_prop

theorem exists_higherUnits_subset {V : Set ℚ_[p]ˣ} (hV : V ∈ 𝓝 (1 : ℚ_[p]ˣ)) :
    ∃ c : ℕ, higherUnits p c ⊆ V := by
  rw [Units.isEmbedding_val₀.nhds_eq_comap, Filter.mem_comap] at hV
  obtain ⟨W, hW, hWV⟩ := hV
  rw [Units.val_one, Metric.mem_nhds_iff] at hW
  obtain ⟨ε, hε, hball⟩ := hW
  obtain ⟨k, hk⟩ := PadicInt.exists_pow_neg_lt p hε
  refine ⟨k + 1, fun u hu => hWV ?_⟩
  obtain ⟨-, hu2⟩ := (mem_higherUnits_iff p).mp hu
  rcases hu2 with h0 | hle
  · omega
  · apply hball
    rw [Metric.mem_ball, dist_eq_norm]
    have hp1 : (1 : ℝ) ≤ p := Nat.one_le_cast.mpr (Fact.out : p.Prime).one_lt.le
    calc ‖(u : ℚ_[p]) - 1‖ ≤ (p : ℝ) ^ (-((k + 1 : ℕ) : ℤ)) := hle
      _ ≤ (p : ℝ) ^ (-(k : ℤ)) := zpow_le_zpow_right₀ hp1 (by push_cast; omega)
      _ < ε := hk

end PSCharCont

open PSCharCont in
theorem solution
    (p : ℕ) [Fact p.Prime] (μ₁ μ₂ : ℚ_[p]ˣ →* ℂˣ) (F : LocalNewvector.PSCarrier p μ₁ μ₂)
    (hF : F ≠ 0) :
    ∃ c : ℕ, ∀ u ∈ LocalNewvector.higherUnits p c, μ₁ u = 1 ∧ μ₂ u = 1 := by
  classical
  set F₀ : GL (Fin 2) ℚ_[p] → ℂ := PSCarrier.toFn p μ₁ μ₂ F with hF₀
  have hmem : F₀ ∈ principalSeries p μ₁ μ₂ := PSCarrier.toFn_mem p μ₁ μ₂ F
  have hlc : IsLocallyConstant F₀ := isLocallyConstant_of_mem_principalSeries p hmem

  obtain ⟨g₀, hg₀⟩ : ∃ g₀, F₀ g₀ ≠ 0 := by
    by_contra h
    push Not at h
    exact hF (PSCarrier.ext p μ₁ μ₂ (fun y => by rw [← hF₀, h y]; rfl))

  set U : Set (GL (Fin 2) ℚ_[p]) := F₀ ⁻¹' {F₀ g₀} with hU
  have hUopen : IsOpen U := hlc.isOpen_fiber _
  have hg₀U : g₀ ∈ U := rfl

  have hV₁ : (fun u : ℚ_[p]ˣ => borelElem p u 1 0 * g₀) ⁻¹' U ∈ 𝓝 (1 : ℚ_[p]ˣ) := by
    refine (hUopen.preimage (continuous_borelElem_left p g₀)).mem_nhds ?_
    show borelElem p 1 1 0 * g₀ ∈ U
    rw [borelElem_one, one_mul]
    exact hg₀U
  have hV₂ : (fun u : ℚ_[p]ˣ => borelElem p 1 u 0 * g₀) ⁻¹' U ∈ 𝓝 (1 : ℚ_[p]ˣ) := by
    refine (hUopen.preimage (continuous_borelElem_right p g₀)).mem_nhds ?_
    show borelElem p 1 1 0 * g₀ ∈ U
    rw [borelElem_one, one_mul]
    exact hg₀U
  obtain ⟨c₁, hc₁⟩ := exists_higherUnits_subset p hV₁
  obtain ⟨c₂, hc₂⟩ := exists_higherUnits_subset p hV₂
  refine ⟨max c₁ c₂, fun u hu => ?_⟩
  have hu1 : u ∈ higherUnits p c₁ := higherUnits_antitone p (le_max_left _ _) hu
  have hu2 : u ∈ higherUnits p c₂ := higherUnits_antitone p (le_max_right _ _) hu
  have hunorm : ‖(u : ℚ_[p])‖ = 1 := ((mem_higherUnits_iff p).mp hu).1
  have hhalf₁ : halfModulus p u 1 = 1 := halfModulus_eq_one_of_norm_eq_one p hunorm (by simp)
  have hhalf₂ : halfModulus p 1 u = 1 := halfModulus_eq_one_of_norm_eq_one p (by simp) hunorm
  constructor
  · have h1 : F₀ (borelElem p u 1 0 * g₀) = F₀ g₀ := hc₁ hu1
    rw [apply_borelElem_mul_of_mem_principalSeries p hmem, hhalf₁, map_one, Units.val_one, mul_one,
      mul_one] at h1

    have h2 : ((μ₁ u : ℂˣ) : ℂ) = 1 := by
      have := mul_right_cancel₀ hg₀ (h1.trans (one_mul _).symm)
      exact this
    exact Units.ext h2
  · have h1 : F₀ (borelElem p 1 u 0 * g₀) = F₀ g₀ := hc₂ hu2
    rw [apply_borelElem_mul_of_mem_principalSeries p hmem, hhalf₂, map_one, Units.val_one, one_mul,
      mul_one] at h1
    have h2 : ((μ₂ u : ℂˣ) : ℂ) = 1 := by
      have := mul_right_cancel₀ hg₀ (h1.trans (one_mul _).symm)
      exact this
    exact Units.ext h2
