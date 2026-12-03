import Definitions.Def_AutomorphicForm_WhittakerCoefficient
import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Order.Quantale
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.CategoryTheory.Countable
import Mathlib.Computability.Primrec.Basic
import Mathlib.Data.FinEnum
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.Grade
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.ProperAction.Basic
import Mathlib.Topology.Category.TopCommRingCat
import Mathlib.Topology.Order.UpperLowerSetTopology
import Mathlib.Topology.Separation.AlexandrovDiscrete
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
namespace P2MW.S_AutomorphicForm_continuous_whittakerCoefficient

set_option autoImplicit false

open MeasureTheory Filter Topology NumberField NumberField.AdelicBox NumberField.AdelicHaar AutomorphicForm
open scoped ProbabilityTheory

namespace Ws37ContW

theorem continuous_unipotentGL2 (A : Type*) [CommRing A] [TopologicalSpace A] [IsTopologicalRing A] :
    Continuous (fun x : A => (unipotentGL2 x : GL (Fin 2) A)) := by
  have hmat : ∀ s : A → A, Continuous s → Continuous (fun x : A => (!![1, s x; 0, 1] : Matrix (Fin 2) (Fin 2) A)) := by
    intro s hs
    refine continuous_pi fun i => continuous_pi fun j => ?_
    fin_cases i <;> fin_cases j <;> simp [hs, continuous_const]
  rw [Units.continuous_iff]
  constructor
  · have h__af := hmat id continuous_id
    simp [unipotentGL2_coe] at h__af
    exact h__af
  · have hinv : ∀ x : A, ((unipotentGL2 x : GL (Fin 2) A)⁻¹ : GL (Fin 2) A) = unipotentGL2 (-x) := by
      intro x
      rw [eq_comm, ← mul_eq_one_iff_eq_inv, ← unipotentGL2_add, neg_add_cancel, unipotentGL2_zero]
    simp only [hinv]
    simpa [unipotentGL2_coe] using hmat Neg.neg continuous_neg

end Ws37ContW

open Ws37ContW

theorem solution
    (F : Type) [Field F] [NumberField F]
    (D : Set (AdelicGL2 (𝓞 F) F))
    (U : Ideal (𝓞 F) → Subgroup (AdelicGL2 (𝓞 F) F))
    (gen : IsDedekindDomain.HeightOneSpectrum (𝓞 F) → AdelicGL2 (𝓞 F) F)
    (ψ : AddChar (AdeleRing (𝓞 F) F) ℂ) (hψ : Continuous ψ)
    (φ : AdelicGL2 (𝓞 F) F → ℂ) (hφ : Continuous φ) (α : F) :
    Continuous (fun g : AdelicGL2 (𝓞 F) F =>
      whittakerCoefficient F (productionPinsOf F D U gen (adelicBox F)) ψ φ α g) := by
  letI := adeleBorel (𝓞 F) F
  haveI := borelSpace_adeleBorel (𝓞 F) F
  set G : AdelicGL2 (𝓞 F) F → AdeleRing (𝓞 F) F → ℂ := fun g x =>
    φ (unipotentGL2 x * g) * ψ (-(algebraMap F (AdeleRing (𝓞 F) F) α * x)) with hG
  have hW : (fun g : AdelicGL2 (𝓞 F) F => whittakerCoefficient F (productionPinsOf F D U gen (adelicBox F)) ψ φ α g)
      = fun g => (((adelicAddHaar (𝓞 F) F) (adelicBox F))⁻¹).toReal • ∫ x in adelicBox F, G g x ∂(adelicAddHaar (𝓞 F) F) := by
    funext g
    unfold whittakerCoefficient
    dsimp only [productionPinsOf]
    exact integral_smul_measure _ _
  rw [hW]
  refine Continuous.fun_smul continuous_const ?_
  set μ : Measure (AdeleRing (𝓞 F) F) := adelicAddHaar (𝓞 F) F with hμ
  set B : Set (AdeleRing (𝓞 F) F) := adelicBox F with hB

  have hGc : Continuous (fun p : AdeleRing (𝓞 F) F × AdelicGL2 (𝓞 F) F => G p.2 p.1) := by
    have h1 : Continuous (fun p : AdeleRing (𝓞 F) F × AdelicGL2 (𝓞 F) F => (unipotentGL2 p.1 : AdelicGL2 (𝓞 F) F) * p.2) :=
      ((continuous_unipotentGL2 _).comp continuous_fst).mul continuous_snd
    have h2 : Continuous (fun p : AdeleRing (𝓞 F) F × AdelicGL2 (𝓞 F) F =>
        ψ (-(algebraMap F (AdeleRing (𝓞 F) F) α * p.1))) :=
      hψ.comp ((continuous_const.mul continuous_fst).neg)
    exact (hφ.comp h1).mul h2
  obtain ⟨C, hCc, hBC⟩ := exists_isCompact_adelicBox_subset F
  have hBfin : μ B < ⊤ := adelicAddHaar_adelicBox_lt_top F
  have hBmeas : MeasurableSet B := measurableSet_adelicBox F

  have hint : ∀ g, IntegrableOn (G g) B μ := by
    intro g
    have hc : Continuous (fun x => G g x) := by
      rw [hG]
      exact (hφ.comp (((continuous_unipotentGL2 (AdeleRing (𝓞 F) F))).mul continuous_const)).mul
        (hψ.comp ((continuous_const.mul continuous_id).neg))
    obtain ⟨M, hM⟩ := hCc.exists_bound_of_continuousOn (f := fun x => G g x) hc.continuousOn
    exact Measure.integrableOn_of_bounded hBfin.ne hc.aestronglyMeasurable
      (ae_restrict_of_forall_mem hBmeas fun x hx => hM x (hBC hx))
  rw [continuous_iff_continuousAt]
  intro g₀
  rw [ContinuousAt, Metric.tendsto_nhds]
  intro ε hε
  set ε' : ℝ := ε / (μ.real B + 1) with hε'
  have hm0 : 0 ≤ μ.real B := measureReal_nonneg
  have hε'0 : 0 < ε' := div_pos hε (by linarith)

  set O : Set (AdeleRing (𝓞 F) F × AdelicGL2 (𝓞 F) F) := {p | dist (G p.2 p.1) (G g₀ p.1) < ε'} with hO
  have hOopen : IsOpen O :=
    isOpen_lt (continuous_dist.comp (hGc.prodMk (hGc.comp (continuous_fst.prodMk continuous_const)))) continuous_const
  have hsub : C ×ˢ ({g₀} : Set (AdelicGL2 (𝓞 F) F)) ⊆ O := by
    rintro ⟨x, g⟩ ⟨-, hg⟩
    rw [Set.mem_singleton_iff] at hg
    subst hg
    show dist (G g x) (G g x) < ε'
    rw [dist_self]; exact hε'0
  obtain ⟨u, v, hu, hv, hCu, hg₀v, huv⟩ := generalized_tube_lemma hCc isCompact_singleton hOopen hsub
  have hg₀ : g₀ ∈ v := hg₀v (Set.mem_singleton g₀)
  filter_upwards [hv.mem_nhds hg₀] with g hg
  rw [dist_eq_norm, ← integral_sub (hint g) (hint g₀)]
  have hpt : ∀ x ∈ B, ‖G g x - G g₀ x‖ ≤ ε' := by
    intro x hx
    have hxO : (x, g) ∈ O := huv ⟨hCu (hBC hx), hg⟩
    have : dist (G g x) (G g₀ x) < ε' := hxO
    rw [dist_eq_norm] at this
    exact this.le
  calc ‖∫ x in B, G g x - G g₀ x ∂μ‖ ≤ ε' * μ.real B := norm_setIntegral_le_of_norm_le_const hBfin hpt
    _ < ε := by
      rw [hε', div_mul_eq_mul_div, div_lt_iff₀ (by linarith)]
      nlinarith
