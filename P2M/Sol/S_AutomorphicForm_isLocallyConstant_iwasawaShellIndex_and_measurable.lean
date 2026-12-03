import Definitions.Def_AutomorphicForm_IwasawaShellIndex
import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Data.FinEnum
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.Tactic.ENatToNat
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.Separation.AlexandrovDiscrete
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
namespace P2MW.S_AutomorphicForm_isLocallyConstant_iwasawaShellIndex_and_measurable

set_option autoImplicit false

open NumberField NumberField.AdelicLevel IsDedekindDomain AutomorphicForm Filter Topology

attribute [local instance] NumberField.AdelicHaar.glBorel NumberField.AdelicHaar.borelSpace_glBorel

theorem solution
    (K : Type) [Field K] [NumberField K] (v : HeightOneSpectrum (𝓞 K)) :
    IsLocallyConstant (iwasawaShellIndex K v) ∧ Measurable (iwasawaShellIndex K v) := by

  have hent : ∀ i j : Fin 2, Continuous fun g : AdelicGL2 (𝓞 K) K => localMatrix v g i j := by
    intro i j
    have h1 : Continuous fun g : AdelicGL2 (𝓞 K) K => ((g : Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 K) K)) i j) :=
      (Units.continuous_val (M := Matrix (Fin 2) (Fin 2) (AdeleRing (𝓞 K) K))).matrix_elem i j
    exact ((continuous_finAdeleEval (𝓞 K) K v).comp (continuous_adeleFin (𝓞 K) K)).comp h1
  have hdet : Continuous fun g : AdelicGL2 (𝓞 K) K => (localMatrix v g).det := by
    simp_rw [Matrix.det_fin_two]
    exact ((hent 0 0).mul (hent 1 1)).sub ((hent 0 1).mul (hent 1 0))

  have key : ∀ {f : AdelicGL2 (𝓞 K) K → v.adicCompletion K}, Continuous f → ∀ g, f g ≠ 0 →
      ∀ᶠ g' in 𝓝 g, Valued.v (f g') = Valued.v (f g) := by
    intro f hf g hg
    exact hf.continuousAt.preimage_mem_nhds (Valued.locally_const ((Valuation.ne_zero_iff _).mpr hg))

  have small : ∀ {f : AdelicGL2 (𝓞 K) K → v.adicCompletion K}, Continuous f → ∀ g, f g = 0 →
      ∀ (y₀ : v.adicCompletion K), y₀ ≠ 0 → ∀ᶠ g' in 𝓝 g, Valued.v (f g') < Valued.v y₀ := by
    intro f hf g hg y₀ hy₀
    have hr : (Valued.v.restrict y₀ : MonoidWithZeroHom.ValueGroup₀
        (MonoidWithZeroHom.ofClass (Valued.v : Valuation (v.adicCompletion K) (WithZero (Multiplicative ℤ))))) ≠ 0 := by
      rw [ne_eq, Valuation.restrict_eq_zero_iff _, Valuation.zero_iff]; exact hy₀
    have hmem : {y : v.adicCompletion K | Valued.v y < Valued.v y₀} ∈ 𝓝 (f g) := by
      rw [hg, Valued.mem_nhds_zero]
      exact ⟨Units.mk0 _ hr, fun y hy => (Valuation.restrict_lt_iff _).mp hy⟩
    exact hf.continuousAt.preimage_mem_nhds hmem
  have hlc : IsLocallyConstant (iwasawaShellIndex K v) := by
    refine (IsLocallyConstant.iff_eventually_eq _).2 fun g => ?_
    have hD := key hdet g (det_localMatrix_ne_zero v g)

    have hM : ∀ᶠ g' in 𝓝 g, max (Valued.v (localMatrix v g' 1 0)) (Valued.v (localMatrix v g' 1 1)) =
        max (Valued.v (localMatrix v g 1 0)) (Valued.v (localMatrix v g 1 1)) := by
      have hne : max (Valued.v (localMatrix v g 1 0)) (Valued.v (localMatrix v g 1 1)) ≠ 0 :=
        max_finEntryValuation_ne_zero v g
      by_cases h0 : localMatrix v g 1 0 = 0
      · have h1 : localMatrix v g 1 1 ≠ 0 := by
          intro h1; apply hne; simp [h0, h1]
        have hv1 : Valued.v (localMatrix v g 1 1) ≠ 0 := (Valuation.ne_zero_iff _).mpr h1
        filter_upwards [key (hent 1 1) g h1, small (hent 1 0) g h0 _ h1] with g' ha hb
        rw [ha, h0, Valuation.map_zero, max_eq_right hb.le, max_eq_right zero_le']
      · by_cases h1 : localMatrix v g 1 1 = 0
        · have hv0 : Valued.v (localMatrix v g 1 0) ≠ 0 := (Valuation.ne_zero_iff _).mpr h0
          filter_upwards [key (hent 1 0) g h0, small (hent 1 1) g h1 _ h0] with g' ha hb
          rw [ha, h1, Valuation.map_zero, max_eq_left hb.le, max_eq_left zero_le']
        · filter_upwards [key (hent 1 0) g h0, key (hent 1 1) g h1] with g' ha hb
          rw [ha, hb]
    filter_upwards [hD, hM] with g' hD' hM'
    rw [iwasawaShellIndex_eq, iwasawaShellIndex_eq, hD', hM']
  exact ⟨hlc, hlc.continuous.measurable⟩
