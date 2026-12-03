import Definitions.Def_AutomorphicForm_ArchDerivCasimirComplex
import Mathlib.Analysis.Quaternion
import Definitions.Def_NumberField_PrincipalLevel
import Definitions.Def_AutomorphicForm_SmoothAutomorphicFnAt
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
namespace P2MW.S_AutomorphicForm_foldr_archDeriv_mul_eq_of_forall_mul_eq

set_option autoImplicit false

open MeasureTheory NumberField NumberField.AdelicLevel NumberField.AdelicHaar NumberField.InfinitePlace
open AutomorphicForm
open IsDedekindDomain

attribute [local instance] NumberField.AdelicHaar.glBorel

open NumberField.InfinitePlace.Completion
open scoped Classical

namespace C1Proof

variable (K : Type) [Field K] [NumberField K]

theorem eq_of_forall_archComponent_eq {g h : GL (Fin 2) (InfiniteAdeleRing K)}
    (hc : ∀ w : InfinitePlace K, archComponent K w g = archComponent K w h) : g = h := by
  apply Units.ext
  ext i j
  funext w
  have := congrArg (fun m : GL (Fin 2) w.Completion => (m : Matrix (Fin 2) (Fin 2) w.Completion) i j) (hc w)
  simp only [archComponent_apply] at this
  exact this

theorem placed_comm_of_ne {w w' : InfinitePlace K} (hww : w ≠ w') (a : GL (Fin 2) w.Completion) (b : GL (Fin 2) w'.Completion) :
    adelicArchGLInclAt K w a * adelicArchGLInclAt K w' b = adelicArchGLInclAt K w' b * adelicArchGLInclAt K w a := by
  refine eq_of_glArch_eq_of_glFin_eq ?_ ?_
  · rw [map_mul, map_mul]
    refine eq_of_forall_archComponent_eq K fun v => ?_
    rw [map_mul, map_mul]
    show archComponent K v (glArch (𝓞 K) K (adelicArchGLIncl K (archGLIncl K w a))) *
        archComponent K v (glArch (𝓞 K) K (adelicArchGLIncl K (archGLIncl K w' b))) =
      archComponent K v (glArch (𝓞 K) K (adelicArchGLIncl K (archGLIncl K w' b))) *
        archComponent K v (glArch (𝓞 K) K (adelicArchGLIncl K (archGLIncl K w a)))
    rw [glArch_adelicArchGLIncl, glArch_adelicArchGLIncl]
    by_cases hv : v = w
    · subst hv
      rw [archComponent_archGLIncl_of_ne K hww, mul_one, one_mul]
    · rw [archComponent_archGLIncl_of_ne K hv, one_mul, mul_one]
  · rw [map_mul, map_mul]
    show glFin (𝓞 K) K (adelicArchGLIncl K (archGLIncl K w a)) * glFin (𝓞 K) K (adelicArchGLIncl K (archGLIncl K w' b)) =
      glFin (𝓞 K) K (adelicArchGLIncl K (archGLIncl K w' b)) * glFin (𝓞 K) K (adelicArchGLIncl K (archGLIncl K w a))
    rw [glFin_adelicArchGLIncl, glFin_adelicArchGLIncl]

theorem placed_comm_of_commute {w : InfinitePlace K} (a b : GL (Fin 2) w.Completion) (h : a * b = b * a) :
    adelicArchGLInclAt K w a * adelicArchGLInclAt K w b = adelicArchGLInclAt K w b * adelicArchGLInclAt K w a := by
  rw [← map_mul, ← map_mul, h]

theorem scalar_comm_real (t : ℝˣ) (m : GL (Fin 2) ℝ) :
    Units.map (Matrix.scalar (Fin 2) : ℝ →+* Matrix (Fin 2) (Fin 2) ℝ).toMonoidHom t * m =
      m * Units.map (Matrix.scalar (Fin 2) : ℝ →+* Matrix (Fin 2) (Fin 2) ℝ).toMonoidHom t := by
  apply Units.ext
  simp only [Units.val_mul, Units.coe_map, RingHom.toMonoidHom_eq_coe, MonoidHom.coe_coe]
  exact (Matrix.scalar_commute (t : ℝ) (fun r => mul_comm _ r) _).eq

theorem scalar_comm_complex (z : ℂˣ) (m : GL (Fin 2) ℂ) :
    Units.map (Matrix.scalar (Fin 2) : ℂ →+* Matrix (Fin 2) (Fin 2) ℂ).toMonoidHom z * m =
      m * Units.map (Matrix.scalar (Fin 2) : ℂ →+* Matrix (Fin 2) (Fin 2) ℂ).toMonoidHom z := by
  apply Units.ext
  simp only [Units.val_mul, Units.coe_map, RingHom.toMonoidHom_eq_coe, MonoidHom.coe_coe]
  exact (Matrix.scalar_commute (z : ℂ) (fun r => mul_comm _ r) _).eq

theorem flowR_comm_of_glArch_eq_one {w : InfinitePlace K} (hw : w.IsReal) (d : ArchDir) (t : ℝ)
    {u : AdelicGL2 (𝓞 K) K} (hu : glArch (𝓞 K) K u = 1) : u * archFlowAt hw d t = archFlowAt hw d t * u :=
  (archFlowAt_mul_comm_of_glArch_eq_one hw d t hu).symm

theorem flowC_comm_of_glArch_eq_one {w : InfinitePlace K} (hw : w.IsComplex) (d : ArchDirComplex) (t : ℝ)
    {u : AdelicGL2 (𝓞 K) K} (hu : glArch (𝓞 K) K u = 1) : u * archFlowAtComplex hw d t = archFlowAtComplex hw d t * u := by
  have hfin : glFin (𝓞 K) K (archFlowAtComplex hw d t) = 1 := glFin_adelicArchGLIncl K _
  refine eq_of_glArch_eq_of_glFin_eq ?_ ?_
  · rw [map_mul, map_mul, hu, mul_one, one_mul]
  · rw [map_mul, map_mul, hfin, mul_one, one_mul]

theorem scalarR_comm_flowR {w w' : InfinitePlace K} (hw : w.IsReal) (hw' : w'.IsReal) (d : ArchDir) (s : ℝ) (t : ℝˣ) :
    archRealGLAt hw' (Units.map (Matrix.scalar (Fin 2) : ℝ →+* Matrix (Fin 2) (Fin 2) ℝ).toMonoidHom t) * archFlowAt hw d s =
      archFlowAt hw d s * archRealGLAt hw' (Units.map (Matrix.scalar (Fin 2) : ℝ →+* Matrix (Fin 2) (Fin 2) ℝ).toMonoidHom t) := by
  by_cases hww : w' = w
  · subst hww
    show adelicArchGLInclAt K w' _ * adelicArchGLInclAt K w' _ = adelicArchGLInclAt K w' _ * adelicArchGLInclAt K w' _
    refine placed_comm_of_commute K _ _ ?_
    rw [← map_mul, ← map_mul, scalar_comm_real]
  · exact placed_comm_of_ne K hww _ _

theorem scalarC_comm_flowR {w w' : InfinitePlace K} (hw : w.IsReal) (hw' : w'.IsComplex) (d : ArchDir) (s : ℝ) (z : ℂˣ) :
    archComplexGLAt hw' (Units.map (Matrix.scalar (Fin 2) : ℂ →+* Matrix (Fin 2) (Fin 2) ℂ).toMonoidHom z) * archFlowAt hw d s =
      archFlowAt hw d s * archComplexGLAt hw' (Units.map (Matrix.scalar (Fin 2) : ℂ →+* Matrix (Fin 2) (Fin 2) ℂ).toMonoidHom z) := by
  have hww : w' ≠ w := fun h => by subst h; exact (not_isReal_iff_isComplex.mpr hw') hw
  exact placed_comm_of_ne K hww _ _

theorem scalarR_comm_flowC {w w' : InfinitePlace K} (hw : w.IsComplex) (hw' : w'.IsReal) (d : ArchDirComplex) (s : ℝ) (t : ℝˣ) :
    archRealGLAt hw' (Units.map (Matrix.scalar (Fin 2) : ℝ →+* Matrix (Fin 2) (Fin 2) ℝ).toMonoidHom t) * archFlowAtComplex hw d s =
      archFlowAtComplex hw d s * archRealGLAt hw' (Units.map (Matrix.scalar (Fin 2) : ℝ →+* Matrix (Fin 2) (Fin 2) ℝ).toMonoidHom t) := by
  have hww : w' ≠ w := fun h => by subst h; exact (not_isReal_iff_isComplex.mpr hw) hw'
  exact placed_comm_of_ne K hww _ _

theorem scalarC_comm_flowC {w w' : InfinitePlace K} (hw : w.IsComplex) (hw' : w'.IsComplex) (d : ArchDirComplex) (s : ℝ) (z : ℂˣ) :
    archComplexGLAt hw' (Units.map (Matrix.scalar (Fin 2) : ℂ →+* Matrix (Fin 2) (Fin 2) ℂ).toMonoidHom z) * archFlowAtComplex hw d s =
      archFlowAtComplex hw d s * archComplexGLAt hw' (Units.map (Matrix.scalar (Fin 2) : ℂ →+* Matrix (Fin 2) (Fin 2) ℂ).toMonoidHom z) := by
  by_cases hww : w' = w
  · subst hww
    show adelicArchGLInclAt K w' _ * adelicArchGLInclAt K w' _ = adelicArchGLInclAt K w' _ * adelicArchGLInclAt K w' _
    refine placed_comm_of_commute K _ _ ?_
    rw [← map_mul, ← map_mul, scalar_comm_complex]
  · exact placed_comm_of_ne K hww _ _

theorem archDerivAt_apply_mul_of_comm {w : InfinitePlace K} (hw : w.IsReal) (d : ArchDir) (ψ : AdelicGL2 (𝓞 K) K → ℂ)
    (k : AdelicGL2 (𝓞 K) K) (hk : ∀ t : ℝ, k * archFlowAt hw d t = archFlowAt hw d t * k) (c : ℂ)
    (hψ : ∀ y, ψ (y * k) = c * ψ y) (g : AdelicGL2 (𝓞 K) K) :
    archDerivAt hw d ψ (g * k) = c * archDerivAt hw d ψ g := by
  show deriv (fun t : ℝ => ψ (g * k * archFlowAt hw d t)) 0 = c * deriv (fun t : ℝ => ψ (g * archFlowAt hw d t)) 0
  have : (fun t : ℝ => ψ (g * k * archFlowAt hw d t)) = fun t : ℝ => c * ψ (g * archFlowAt hw d t) := by
    funext t; rw [mul_assoc, hk t, ← mul_assoc, hψ]
  rw [this, deriv_const_mul_field]

theorem archDerivAtComplex_apply_mul_of_comm {w : InfinitePlace K} (hw : w.IsComplex) (d : ArchDirComplex)
    (ψ : AdelicGL2 (𝓞 K) K → ℂ) (k : AdelicGL2 (𝓞 K) K)
    (hk : ∀ t : ℝ, k * archFlowAtComplex hw d t = archFlowAtComplex hw d t * k) (c : ℂ)
    (hψ : ∀ y, ψ (y * k) = c * ψ y) (g : AdelicGL2 (𝓞 K) K) :
    archDerivAtComplex hw d ψ (g * k) = c * archDerivAtComplex hw d ψ g := by
  show deriv (fun t : ℝ => ψ (g * k * archFlowAtComplex hw d t)) 0 = c * deriv (fun t : ℝ => ψ (g * archFlowAtComplex hw d t)) 0
  have : (fun t : ℝ => ψ (g * k * archFlowAtComplex hw d t)) = fun t : ℝ => c * ψ (g * archFlowAtComplex hw d t) := by
    funext t; rw [mul_assoc, hk t, ← mul_assoc, hψ]
  rw [this, deriv_const_mul_field]

end C1Proof

open C1Proof in
theorem solution
    (K : Type) [Field K] [NumberField K]
    (N : Ideal (𝓞 K))
    (ωR : ∀ w : InfinitePlace K, w.IsReal → (ℝˣ →* ℂˣ))
    (ωC : ∀ w : InfinitePlace K, w.IsComplex → (ℂˣ →* ℂˣ))
    (b : AdelicGL2 (𝓞 K) K → ℂ)
    (hbU : ∀ g : AdelicGL2 (𝓞 K) K, ∀ u ∈ principalLevel (𝓞 K) K N ⊓ finiteAdelicGL2Subgroup K, b (g * u) = b g)
    (hbR : ∀ (w : InfinitePlace K) (hw : w.IsReal) (t : ℝˣ) (g : AdelicGL2 (𝓞 K) K),
        b (g * archRealGLAt hw (Units.map (Matrix.scalar (Fin 2) : ℝ →+* Matrix (Fin 2) (Fin 2) ℝ).toMonoidHom t)) =
          ((ωR w hw t : ℂˣ) : ℂ) * b g)
    (hbC : ∀ (w : InfinitePlace K) (hw : w.IsComplex) (z : ℂˣ) (g : AdelicGL2 (𝓞 K) K),
        b (g * archComplexGLAt hw (Units.map (Matrix.scalar (Fin 2) : ℂ →+* Matrix (Fin 2) (Fin 2) ℂ).toMonoidHom z)) =
          ((ωC w hw z : ℂˣ) : ℂ) * b g) :
    let W : List ((Σ' w : InfinitePlace K, Σ' _ : w.IsReal, ArchDir) ⊕
          (Σ' w : InfinitePlace K, Σ' _ : w.IsComplex, ArchDirComplex)) →
        (AdelicGL2 (𝓞 K) K → ℂ) → (AdelicGL2 (𝓞 K) K → ℂ) :=
      fun l b => l.foldr (fun d φ => Sum.elim (fun d => archDerivAt d.2.1 d.2.2 φ)
        (fun d => archDerivAtComplex d.2.1 d.2.2 φ) d) b
    ∀ l, (∀ g : AdelicGL2 (𝓞 K) K, ∀ u ∈ principalLevel (𝓞 K) K N ⊓ finiteAdelicGL2Subgroup K, W l b (g * u) = W l b g) ∧
      (∀ (w : InfinitePlace K) (hw : w.IsReal) (t : ℝˣ) (g : AdelicGL2 (𝓞 K) K),
        W l b (g * archRealGLAt hw (Units.map (Matrix.scalar (Fin 2) : ℝ →+* Matrix (Fin 2) (Fin 2) ℝ).toMonoidHom t)) =
          ((ωR w hw t : ℂˣ) : ℂ) * W l b g) ∧
      (∀ (w : InfinitePlace K) (hw : w.IsComplex) (z : ℂˣ) (g : AdelicGL2 (𝓞 K) K),
        W l b (g * archComplexGLAt hw (Units.map (Matrix.scalar (Fin 2) : ℂ →+* Matrix (Fin 2) (Fin 2) ℂ).toMonoidHom z)) =
          ((ωC w hw z : ℂˣ) : ℂ) * W l b g) := by
  intro W l
  induction l with
  | nil => exact ⟨hbU, hbR, hbC⟩
  | cons d l ih =>
    obtain ⟨ihU, ihR, ihC⟩ := ih

    have hcons : W (d :: l) b = Sum.elim (fun d => archDerivAt d.2.1 d.2.2 (W l b)) (fun d => archDerivAtComplex d.2.1 d.2.2 (W l b)) d :=
      rfl
    rw [hcons]
    rcases d with ⟨w, hw, dir⟩ | ⟨w, hw, dir⟩
    · refine ⟨fun g u hu => ?_, fun w' hw' t g => ?_, fun w' hw' z g => ?_⟩
      · have hu1 : glArch (𝓞 K) K u = 1 := (mem_finiteAdelicGL2Subgroup_iff K u).mp (Subgroup.mem_inf.mp hu).2
        have := archDerivAt_apply_mul_of_comm K hw dir (W l b) u (fun t => flowR_comm_of_glArch_eq_one K hw dir t hu1) 1
          (fun y => by rw [ihU y u hu, one_mul]) g
        simpa using this
      · exact archDerivAt_apply_mul_of_comm K hw dir (W l b) _ (fun s => scalarR_comm_flowR K hw hw' dir s t) _
          (fun y => ihR w' hw' t y) g
      · exact archDerivAt_apply_mul_of_comm K hw dir (W l b) _ (fun s => scalarC_comm_flowR K hw hw' dir s z) _
          (fun y => ihC w' hw' z y) g
    · refine ⟨fun g u hu => ?_, fun w' hw' t g => ?_, fun w' hw' z g => ?_⟩
      · have hu1 : glArch (𝓞 K) K u = 1 := (mem_finiteAdelicGL2Subgroup_iff K u).mp (Subgroup.mem_inf.mp hu).2
        have := archDerivAtComplex_apply_mul_of_comm K hw dir (W l b) u (fun t => flowC_comm_of_glArch_eq_one K hw dir t hu1) 1
          (fun y => by rw [ihU y u hu, one_mul]) g
        simpa using this
      · exact archDerivAtComplex_apply_mul_of_comm K hw dir (W l b) _ (fun s => scalarR_comm_flowC K hw hw' dir s t) _
          (fun y => ihR w' hw' t y) g
      · exact archDerivAtComplex_apply_mul_of_comm K hw dir (W l b) _ (fun s => scalarC_comm_flowC K hw hw' dir s z) _
          (fun y => ihC w' hw' z y) g
