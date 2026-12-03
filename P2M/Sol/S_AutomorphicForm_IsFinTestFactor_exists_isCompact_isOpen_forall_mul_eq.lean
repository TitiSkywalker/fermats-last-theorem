import Definitions.Def_AutomorphicForm_FactorizableTestFn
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
namespace P2MW.S_AutomorphicForm_IsFinTestFactor_exists_isCompact_isOpen_forall_mul_eq

set_option autoImplicit false

open NumberField AutomorphicForm IsDedekindDomain
open scoped Topology Pointwise

namespace RightInvariance

section Algebraic

variable {G : Type*} [Group G]

private def rightStab (ff : G → ℂ) : Subgroup G where
  carrier := {u | ∀ x, ff (x * u) = ff x}
  one_mem' := by
    show ∀ x, ff (x * 1) = ff x
    intro x
    rw [mul_one]
  mul_mem' := by
    intro u v hu hv
    have hu' : ∀ x, ff (x * u) = ff x := hu
    have hv' : ∀ x, ff (x * v) = ff x := hv
    show ∀ x, ff (x * (u * v)) = ff x
    intro x
    rw [← mul_assoc, hv' (x * u), hu' x]
  inv_mem' := by
    intro u hu
    have hu' : ∀ x, ff (x * u) = ff x := hu
    show ∀ x, ff (x * u⁻¹) = ff x
    intro x
    have := hu' (x * u⁻¹)
    rw [inv_mul_cancel_right] at this
    exact this.symm

private theorem mem_rightStab {ff : G → ℂ} {u : G} : u ∈ rightStab ff ↔ ∀ x, ff (x * u) = ff x := Iff.rfl

end Algebraic

section Generic

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

private theorem exists_nhds_one_forall_mul_eq {ff : G → ℂ} (hlc : IsLocallyConstant ff) (hcs : HasCompactSupport ff)
    (U₀ : Subgroup G) (hU₀c : IsCompact (U₀ : Set G)) (hU₀o : IsOpen (U₀ : Set G)) :
    ∃ W ∈ 𝓝 (1 : G), W ⊆ (U₀ : Set G) ∧ ∀ x : G, ∀ w ∈ W, ff (x * w) = ff x := by

  have hpt : ∀ c : G, ∃ P ∈ 𝓝 c, ∃ V ∈ 𝓝 (1 : G), ∀ x ∈ P, ∀ w ∈ V, ff (x * w) = ff c := by
    intro c
    have h1 : ∀ᶠ y in 𝓝 c, ff y = ff c := hlc.eventually_eq c
    have hm : Filter.Tendsto (fun p : G × G => p.1 * p.2) (𝓝 (c, (1 : G))) (𝓝 c) := by
      simpa using continuous_mul.tendsto (c, (1 : G))
    have h2 : {p : G × G | ff (p.1 * p.2) = ff c} ∈ 𝓝 (c, (1 : G)) := hm.eventually h1
    obtain ⟨P, hP, V, hV, hPV⟩ := mem_nhds_prod_iff.mp h2
    exact ⟨P, hP, V, hV, fun x hx w hw => hPV (Set.mk_mem_prod hx hw)⟩
  choose P hP V hV hPV using hpt

  have hCc : IsCompact (tsupport ff * (U₀ : Set G)) := IsCompact.mul hcs hU₀c
  obtain ⟨t, -, ht⟩ := hCc.elim_nhds_subcover P (fun c _ => hP c)
  refine ⟨(U₀ : Set G) ∩ ⋂ c ∈ t, V c, ?_, Set.inter_subset_left, ?_⟩
  · exact Filter.inter_mem (hU₀o.mem_nhds U₀.one_mem) ((Filter.biInter_finset_mem t).mpr fun c _ => hV c)
  intro x w hw
  obtain ⟨hwU₀, hwV⟩ := hw
  rw [Set.mem_iInter₂] at hwV
  by_cases hx : x ∈ tsupport ff * (U₀ : Set G)
  · obtain ⟨c, hct, hxc⟩ := Set.mem_iUnion₂.mp (ht hx)
    have h1 : ff (x * w) = ff c := hPV c x hxc w (hwV c hct)
    have h2 : ff x = ff c := by
      have := hPV c x hxc 1 (mem_of_mem_nhds (hV c))
      rwa [mul_one] at this
    rw [h1, h2]
  ·
    have hx0 : ff x = 0 := by
      apply image_eq_zero_of_notMem_tsupport
      intro hxs
      apply hx
      have : x * 1 ∈ tsupport ff * (U₀ : Set G) := Set.mul_mem_mul hxs U₀.one_mem
      rwa [mul_one] at this
    have hxw0 : ff (x * w) = 0 := by
      apply image_eq_zero_of_notMem_tsupport
      intro hxws
      apply hx
      have : x * w * w⁻¹ ∈ tsupport ff * (U₀ : Set G) := Set.mul_mem_mul hxws (U₀.inv_mem hwU₀)
      rwa [mul_inv_cancel_right] at this
    rw [hx0, hxw0]

private theorem exists_compact_open_subgroup_forall_mul_eq {ff : G → ℂ} (hlc : IsLocallyConstant ff)
    (hcs : HasCompactSupport ff) (U₀ : Subgroup G) (hU₀c : IsCompact (U₀ : Set G)) (hU₀o : IsOpen (U₀ : Set G)) :
    ∃ U : Subgroup G, IsCompact (U : Set G) ∧ IsOpen (U : Set G) ∧ ∀ x : G, ∀ u ∈ U, ff (x * u) = ff x := by
  obtain ⟨W, hW, -, hWinv⟩ := exists_nhds_one_forall_mul_eq hlc hcs U₀ hU₀c hU₀o
  have hS_nhds : ((rightStab ff : Subgroup G) : Set G) ∈ 𝓝 (1 : G) :=
    Filter.mem_of_superset hW fun w hw => mem_rightStab.mpr fun x => hWinv x w hw
  have hSo : IsOpen ((rightStab ff : Subgroup G) : Set G) := Subgroup.isOpen_of_mem_nhds _ hS_nhds
  have hScl : IsClosed ((rightStab ff : Subgroup G) : Set G) := Subgroup.isClosed_of_isOpen _ hSo
  refine ⟨U₀ ⊓ rightStab ff, ?_, ?_, fun x u hu => ?_⟩
  · rw [Subgroup.coe_inf]
    exact hU₀c.inter_right hScl
  · rw [Subgroup.coe_inf]
    exact hU₀o.inter hSo
  · exact mem_rightStab.mp (Subgroup.mem_inf.mp hu).2 x

end Generic

private theorem exists_compact_open_subgroup_of_isFinTestFactor (K : Type) [Field K] [NumberField K]
    (ff : GL (Fin 2) (FiniteAdeleRing (𝓞 K) K) → ℂ) (hff : IsFinTestFactor K ff) :
    ∃ U : Subgroup (GL (Fin 2) (FiniteAdeleRing (𝓞 K) K)),
      IsCompact (U : Set (GL (Fin 2) (FiniteAdeleRing (𝓞 K) K))) ∧
        IsOpen (U : Set (GL (Fin 2) (FiniteAdeleRing (𝓞 K) K))) ∧
          ∀ x, ∀ u ∈ U, ff (x * u) = ff x := by
  obtain ⟨hlc, hcs⟩ := hff
  exact exists_compact_open_subgroup_forall_mul_eq hlc hcs (AdelicLevel.finiteLevelZero (𝓞 K) K ⊤)
    (AdelicLevel.isCompact_finiteLevelZero (𝓞 K) K ⊤) (AdelicLevel.isOpen_finiteLevelZero (𝓞 K) K top_ne_bot)

end RightInvariance

theorem solution (K : Type) [Field K]
    [NumberField K] (ff : GL (Fin 2) (FiniteAdeleRing (𝓞 K) K) → ℂ) (hff : IsFinTestFactor K ff) :
    ∃ U : Subgroup (GL (Fin 2) (FiniteAdeleRing (𝓞 K) K)),
      IsCompact (U : Set (GL (Fin 2) (FiniteAdeleRing (𝓞 K) K))) ∧
        IsOpen (U : Set (GL (Fin 2) (FiniteAdeleRing (𝓞 K) K))) ∧
          ∀ x, ∀ u ∈ U, ff (x * u) = ff x := by
  exact RightInvariance.exists_compact_open_subgroup_of_isFinTestFactor K ff hff

