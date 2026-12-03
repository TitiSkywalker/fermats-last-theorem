import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.Quaternion
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.ModelTheory.Basic
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.Tactic.Monotonicity.Lemmas
import Mathlib
import Definitions.Def_HahnSeries_RamificationBound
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
namespace P2MW.S_HahnSeries_mem_puiseuxRamSubfield_iff

set_option autoImplicit false

open HahnSeries

namespace P2MWs13
namespace Puiseux

variable {K : Type*} [Field K]

theorem hasRamBound_puiseuxRamEmb {e : ℕ} (he : 0 < e) (x : HahnSeries ℤ K) :
    HasRamBound e (puiseuxRamEmb he x) := by
  intro q hq
  have hsub : (puiseuxRamEmb he x).support ⊆ (ramScale e) '' x.support := by
    unfold puiseuxRamEmb
    rw [embDomainRingHom_apply]
    exact HahnSeries.support_embDomain_subset
  obtain ⟨k, _, rfl⟩ := hsub hq
  exact ⟨k, rfl⟩

theorem isPWO_ramScale_preimage_support {e : ℕ} (he : 0 < e) (y : HahnSeries ℚ K) :
    {k : ℤ | y.coeff ((k : ℚ) / e) ≠ 0}.IsPWO := by
  have hmono : StrictMono (fun k : ℤ => (k : ℚ) / e) :=
    fun a b hab => div_lt_div_of_pos_right (Int.cast_lt.mpr hab) (Nat.cast_pos.mpr he)
  have hmap : Set.MapsTo (fun k : ℤ => (k : ℚ) / e)
      {k : ℤ | y.coeff ((k : ℚ) / e) ≠ 0} y.support := fun k hk => hk
  rw [Set.isPWO_iff_isWF]
  refine Set.WellFoundedOn.mono
    (r' := (fun a b : ℤ => ((a : ℚ) / e : ℚ) < ((b : ℚ) / e : ℚ)))
    (Set.WellFoundedOn.mapsTo _ hmap y.isPWO_support.isWF)
    (fun a b hab => hmono hab) (le_refl _)

def puiseuxRamSection {e : ℕ} (he : 0 < e) (y : HahnSeries ℚ K) : HahnSeries ℤ K where
  coeff k := y.coeff ((k : ℚ) / e)
  isPWO_support' := isPWO_ramScale_preimage_support he y

theorem puiseuxRamEmb_section {e : ℕ} (he : 0 < e) {y : HahnSeries ℚ K}
    (hy : HasRamBound e y) : puiseuxRamEmb he (puiseuxRamSection he y) = y := by
  ext q
  by_cases hq : q ∈ Set.range (ramScale e)
  · obtain ⟨k, rfl⟩ := hq
    simp only [ramScale_apply, puiseuxRamEmb, embDomainRingHom_apply]
    erw [embDomain_mk_coeff (ramScale_injective he) (fun a b => ramScale_le_iff he a b)]
    rfl
  · have hL : (puiseuxRamEmb he (puiseuxRamSection he y)).coeff q = 0 := by
      simp only [puiseuxRamEmb, embDomainRingHom_apply]
      exact embDomain_notin_range (by simpa [Set.range, ramScale_apply] using hq)
    have hR : y.coeff q = 0 := by
      by_contra hne
      exact hq (hy hne)
    rw [hL, hR]

theorem mem_range_puiseuxRamEmb_iff {e : ℕ} (he : 0 < e) {y : HahnSeries ℚ K} :
    y ∈ Set.range (puiseuxRamEmb (K := K) he) ↔ HasRamBound e y :=
  ⟨fun ⟨x, hx⟩ => hx ▸ hasRamBound_puiseuxRamEmb he x,
    fun hy => ⟨puiseuxRamSection he y, puiseuxRamEmb_section he hy⟩⟩

end P2MWs13.Puiseux

open P2MWs13.Puiseux in
theorem solution {K : Type*} [Field K] {e : ℕ} (he : 0 < e)
    {y : HahnSeries ℚ K} :
    y ∈ HahnSeries.puiseuxRamSubfield K he ↔ HahnSeries.HasRamBound e y := by
  rw [HahnSeries.puiseuxRamSubfield, RingHom.mem_fieldRange]
  exact mem_range_puiseuxRamEmb_iff he
