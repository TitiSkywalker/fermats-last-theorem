import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib
import Definitions.Def_GroupCohomology_TateCohomology
import Definitions.Def_GroupCohomology_TateSeam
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
namespace P2MW.S_Rep_exact_tateH0Map_tateDelta0

universe u

set_option autoImplicit false
open CategoryTheory Rep

set_option maxHeartbeats 1600000
set_option synthInstance.maxHeartbeats 1600000

theorem solution {k G : Type u} [CommRing k] [Group G] [Fintype G]
    {X : ShortComplex (Rep.{u} k G)} (hX : X.ShortExact) :
    Function.Exact (Rep.tateH0Map X.g) (Rep.tateδ₀ hX) := by
  have h3 : LinearMap.range (groupCohomology.map (MonoidHom.id G) X.g 0).hom =
      LinearMap.ker (groupCohomology.δ hX 0 1 rfl).hom :=
    (groupCohomology.mapShortComplex₃_exact hX (rfl : 0 + 1 = 1)).moduleCat_range_eq_ker
  have hnat : ∀ u, (groupCohomology.H0Iso X.X₃).hom ((groupCohomology.map (MonoidHom.id G) X.g 0) u) =
      Rep.invariantsMap X.g ((groupCohomology.H0Iso X.X₂).hom u) :=
    fun u => groupCohomology.map_id_comp_H0Iso_hom_apply X.g u
  intro y
  obtain ⟨z, rfl⟩ := Submodule.Quotient.mk_surjective _ y
  rw [Rep.tateδ₀_mk]
  constructor
  · intro hz
    have hz' : (groupCohomology.H0Iso X.X₃).inv z ∈
        LinearMap.range (groupCohomology.map (MonoidHom.id G) X.g 0).hom := by
      rw [h3]; exact hz
    obtain ⟨u, hu⟩ := hz'
    refine ⟨Submodule.Quotient.mk ((groupCohomology.H0Iso X.X₂).hom u), ?_⟩
    rw [Rep.tateH0Map_mk, ← hnat u]
    congr 1
    change (groupCohomology.H0Iso X.X₃).hom ((groupCohomology.map (MonoidHom.id G) X.g 0).hom u) = z
    rw [hu]
    exact CategoryTheory.Iso.inv_hom_id_apply _ _
  · rintro ⟨w, hw⟩
    obtain ⟨v, rfl⟩ := Submodule.Quotient.mk_surjective _ w
    rw [Rep.tateH0Map_mk] at hw

    have key : ∀ z' : X.X₃.ρ.invariants, Submodule.Quotient.mk z' = (Submodule.Quotient.mk (Rep.invariantsMap X.g v) : X.X₃.tateH0) →
        groupCohomology.δ hX 0 1 rfl ((groupCohomology.H0Iso X.X₃).inv z') = 0 := by
      intro z' hz'
      rw [← Rep.tateδ₀_mk hX, hz', Rep.tateδ₀_mk]
      have hv : Rep.invariantsMap X.g v = (groupCohomology.H0Iso X.X₃).hom
          ((groupCohomology.map (MonoidHom.id G) X.g 0) ((groupCohomology.H0Iso X.X₂).inv v)) := by
        rw [hnat]
        congr 1
        exact (CategoryTheory.Iso.inv_hom_id_apply (groupCohomology.H0Iso X.X₂) v).symm
      rw [hv, CategoryTheory.Iso.hom_inv_id_apply]
      have : (groupCohomology.map (MonoidHom.id G) X.g 0) ((groupCohomology.H0Iso X.X₂).inv v) ∈
          LinearMap.ker (groupCohomology.δ hX 0 1 rfl).hom := by
        rw [← h3]; exact LinearMap.mem_range_self _ _
      exact this
    exact key z hw.symm
