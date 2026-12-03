import Mathlib.Algebra.Order.Quantale
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Valuation.Integral
import Mathlib.Topology.Algebra.Valued.WithZeroMulInt
import Mathlib.Topology.MetricSpace.Ultra.Pi
import Mathlib
import Definitions.Def_GaloisRep_CompletionBridge
import Definitions.Def_GaloisRep_ComplexConjugation
import Definitions.Def_NumberField_PlaceDecompositionAction
import Definitions.Def_NumberField_ArchimedeanIdeleModule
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
namespace P2MW.S_NumberField_PlaceDecomp_mem_asIdeal_iff_norm_padicEmbedding_lt_one_of_continuous
set_option autoImplicit false
set_option synthInstance.maxHeartbeats 1600000
open CategoryTheory NumberField IsDedekindDomain ExtCitation
open scoped NumberField.PlaceDecomp NumberField.InfPlaceDecomp

namespace PBCut

variable (q : ℕ) [Fact q.Prime] (F : IntermediateField ℚ (AlgebraicClosure ℚ)) [NumberField ↥F]
  (w : HeightOneSpectrum (𝓞 ↥F)) (σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)
  (Φ : w.adicCompletion ↥F →+* PadicAlgCl q)
  (hΦF : ∀ x : ↥F, Φ (algebraMap ↥F (w.adicCompletion ↥F) x) = padicEmbedding q (σ (x : AlgebraicClosure ℚ)))
  (hcont : Continuous Φ)

theorem norm_le_one (x : 𝓞 ↥F) : ‖padicEmbedding q (σ ((x : ↥F) : AlgebraicClosure ℚ))‖ ≤ 1 := by
  have hint : IsIntegral ℤ (σ ((x : ↥F) : AlgebraicClosure ℚ)) :=
    map_isIntegral_int σ (map_isIntegral_int (algebraMap ↥F (AlgebraicClosure ℚ)) x.isIntegral_coe)
  let A : ValuationSubring (AlgebraicClosure ℚ) := padicPlace q
  have hO : IsIntegral ↥(A.valuation.integer) (σ ((x : ↥F) : AlgebraicClosure ℚ)) := by
    obtain ⟨p, hp, hpx⟩ := hint
    refine ⟨p.map (algebraMap ℤ ↥(A.valuation.integer)), hp.map _, ?_⟩
    rw [Polynomial.eval₂_map, Subsingleton.elim ((algebraMap ↥(A.valuation.integer) (AlgebraicClosure ℚ)).comp (algebraMap ℤ ↥(A.valuation.integer))) (algebraMap ℤ (AlgebraicClosure ℚ))]
    exact hpx
  have hmemI : σ ((x : ↥F) : AlgebraicClosure ℚ) ∈ A.valuation.integer :=
    Valuation.Integers.mem_of_integral (Valuation.integer.integers A.valuation) hO
  have hmem : σ ((x : ↥F) : AlgebraicClosure ℚ) ∈ A := (A.valuation_le_one_iff _).1 ((Valuation.mem_integer_iff _ _).1 hmemI)
  have h := (mem_padicPlace_iff q).1 hmem
  exact_mod_cast h

include hΦF hcont

theorem norm_lt_one_of_mem (x : 𝓞 ↥F) (hx : x ∈ w.asIdeal) :
    ‖padicEmbedding q (σ ((x : ↥F) : AlgebraicClosure ℚ))‖ < 1 := by
  have hv : Valued.v ((((WithVal.equiv (w.valuation ↥F)).symm (x : ↥F)) : w.adicCompletion ↥F)) < 1 := by
    rw [IsDedekindDomain.HeightOneSpectrum.valuedAdicCompletion_eq_valuation']
    exact (IsDedekindDomain.HeightOneSpectrum.valuation_lt_one_iff_mem w x).2 hx
  have ht := Valued.tendsto_zero_pow_of_v_lt_one hv
  have ht' : Filter.Tendsto (fun n : ℕ => (padicEmbedding q (σ ((x : ↥F) : AlgebraicClosure ℚ))) ^ n) Filter.atTop (nhds 0) := by
    have h2 := (hcont.tendsto 0).comp ht
    rw [map_zero] at h2
    refine h2.congr (fun n => ?_)
    change Φ ((algebraMap ↥F (w.adicCompletion ↥F) (x : ↥F)) ^ n) = _
    rw [map_pow, hΦF]
  exact tendsto_pow_atTop_nhds_zero_iff_norm_lt_one.1 ht'

theorem mem_asIdeal_iff (x : 𝓞 ↥F) : x ∈ w.asIdeal ↔ ‖padicEmbedding q (σ ((x : ↥F) : AlgebraicClosure ℚ))‖ < 1 := by
  refine ⟨norm_lt_one_of_mem q F w σ Φ hΦF hcont x, fun h => ?_⟩
  by_contra hx
  obtain ⟨y, i, hi, hyxi⟩ := w.isMaximal.exists_inv hx
  let f : 𝓞 ↥F → PadicAlgCl q := fun z => padicEmbedding q (σ ((z : ↥F) : AlgebraicClosure ℚ))
  have hf1 : f y * f x + f i = 1 := by
    have := congrArg f hyxi
    simp only [f] at this ⊢
    push_cast at this
    rw [map_add, map_mul, map_add, map_mul] at this
    simpa using this
  have hlt : ‖f y * f x + f i‖ < 1 := by
    refine (IsUltrametricDist.norm_add_le_max _ _).trans_lt (max_lt ?_ (norm_lt_one_of_mem q F w σ Φ hΦF hcont i hi))
    rw [norm_mul]
    calc ‖f y‖ * ‖f x‖ ≤ 1 * ‖f x‖ := by gcongr; exact norm_le_one q F σ y
      _ < 1 := by rw [one_mul]; exact h
  rw [hf1, norm_one] at hlt
  exact lt_irrefl _ hlt

end PBCut

theorem solution
    (q : ℕ) [Fact q.Prime]
    (F : IntermediateField ℚ (AlgebraicClosure ℚ)) [NumberField ↥F] [IsGalois ℚ ↥F]
    (w : HeightOneSpectrum (𝓞 ↥F)) (σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)
    (Φ : w.adicCompletion ↥F →+* PadicAlgCl q)
    (hΦF : ∀ x : ↥F, Φ (algebraMap ↥F (w.adicCompletion ↥F) x) = padicEmbedding q (σ (x : AlgebraicClosure ℚ)))
    (hcont : Continuous Φ) :
    ∀ x : 𝓞 ↥F, x ∈ w.asIdeal ↔ ‖padicEmbedding q (σ ((x : ↥F) : AlgebraicClosure ℚ))‖ < 1 :=
  fun x => PBCut.mem_asIdeal_iff q F w σ Φ hΦF hcont x
