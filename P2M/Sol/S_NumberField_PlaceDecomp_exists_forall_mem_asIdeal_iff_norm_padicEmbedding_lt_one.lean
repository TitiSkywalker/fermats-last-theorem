import Mathlib.Algebra.Order.Quantale
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
import Mathlib.RingTheory.Valuation.Integral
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
namespace P2MW.S_NumberField_PlaceDecomp_exists_forall_mem_asIdeal_iff_norm_padicEmbedding_lt_one
set_option autoImplicit false
set_option synthInstance.maxHeartbeats 1600000
open CategoryTheory NumberField IsDedekindDomain ExtCitation
open scoped NumberField.PlaceDecomp NumberField.InfPlaceDecomp

namespace PBCutout

variable (q : ℕ) [Fact q.Prime] (F : IntermediateField ℚ (AlgebraicClosure ℚ)) [NumberField ↥F]
  (σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)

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

def cutIdeal : Ideal (𝓞 ↥F) where
  carrier := {x | ‖padicEmbedding q (σ ((x : ↥F) : AlgebraicClosure ℚ))‖ < 1}
  add_mem' {a b} ha hb := by
    simp only [Set.mem_setOf_eq] at ha hb ⊢
    push_cast
    rw [map_add, map_add]
    exact (IsUltrametricDist.norm_add_le_max _ _).trans_lt (max_lt ha hb)
  zero_mem' := by simp
  smul_mem' c x hx := by
    simp only [Set.mem_setOf_eq, smul_eq_mul] at hx ⊢
    push_cast
    rw [map_mul, map_mul, norm_mul]
    calc ‖padicEmbedding q (σ ((c : ↥F) : AlgebraicClosure ℚ))‖ * ‖padicEmbedding q (σ ((x : ↥F) : AlgebraicClosure ℚ))‖
        ≤ 1 * ‖padicEmbedding q (σ ((x : ↥F) : AlgebraicClosure ℚ))‖ := by gcongr; exact norm_le_one q F σ c
      _ < 1 := by rw [one_mul]; exact hx

theorem mem_cutIdeal_iff (x : 𝓞 ↥F) : x ∈ cutIdeal q F σ ↔ ‖padicEmbedding q (σ ((x : ↥F) : AlgebraicClosure ℚ))‖ < 1 := Iff.rfl

theorem one_not_mem : (1 : 𝓞 ↥F) ∉ cutIdeal q F σ := by
  rw [mem_cutIdeal_iff]
  push_cast
  rw [map_one, map_one, norm_one]
  exact lt_irrefl 1

theorem cutIdeal_isPrime : (cutIdeal q F σ).IsPrime := by
  refine ⟨(Ideal.ne_top_iff_one _).2 (one_not_mem q F σ), fun {x y} hxy => ?_⟩
  rw [mem_cutIdeal_iff] at hxy
  push_cast at hxy
  rw [map_mul, map_mul, norm_mul] at hxy
  by_contra h
  rw [not_or, mem_cutIdeal_iff, mem_cutIdeal_iff, not_lt, not_lt] at h
  have h1 : (1 : ℝ) * 1 ≤ ‖padicEmbedding q (σ ((x : ↥F) : AlgebraicClosure ℚ))‖ * ‖padicEmbedding q (σ ((y : ↥F) : AlgebraicClosure ℚ))‖ :=
    mul_le_mul h.1 h.2 zero_le_one (norm_nonneg _)
  rw [one_mul] at h1
  exact lt_irrefl _ (h1.trans_lt hxy)

theorem natCast_mem : ((q : ℕ) : 𝓞 ↥F) ∈ cutIdeal q F σ := by
  rw [mem_cutIdeal_iff]
  push_cast
  rw [map_natCast, map_natCast]
  have : ((q : ℕ) : PadicAlgCl q) = algebraMap ℚ_[q] (PadicAlgCl q) (q : ℚ_[q]) := by rw [map_natCast]
  rw [this, norm_algebraMap']
  rw [Padic.norm_p]
  exact inv_lt_one_of_one_lt₀ (by exact_mod_cast (Fact.out : q.Prime).one_lt)

theorem cutIdeal_ne_bot : cutIdeal q F σ ≠ ⊥ := fun h => by
  have h1 := natCast_mem q F σ
  rw [h, Ideal.mem_bot] at h1
  exact (Nat.cast_ne_zero.2 (Fact.out : q.Prime).ne_zero) h1

def cutPlace : HeightOneSpectrum (𝓞 ↥F) := ⟨cutIdeal q F σ, cutIdeal_isPrime q F σ, cutIdeal_ne_bot q F σ⟩

end PBCutout

theorem solution
    (q : ℕ) [Fact q.Prime]
    (F : IntermediateField ℚ (AlgebraicClosure ℚ)) [NumberField ↥F] [IsGalois ℚ ↥F]
    (σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ) :
    ∃ w : HeightOneSpectrum (𝓞 ↥F),
      (∀ x : 𝓞 ↥F, x ∈ w.asIdeal ↔ ‖padicEmbedding q (σ ((x : ↥F) : AlgebraicClosure ℚ))‖ < 1) ∧ ((q : ℕ) : 𝓞 ↥F) ∈ w.asIdeal :=
  ⟨PBCutout.cutPlace q F σ, fun _ => Iff.rfl, PBCutout.natCast_mem q F σ⟩
