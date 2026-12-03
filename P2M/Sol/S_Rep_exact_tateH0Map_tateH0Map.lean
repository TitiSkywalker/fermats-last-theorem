import Mathlib.CategoryTheory.Triangulated.HomologicalFunctor
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib
import Definitions.Def_GroupCohomology_TateCohomology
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
namespace P2MW.S_Rep_exact_tateH0Map_tateH0Map

set_option autoImplicit false
universe u v w
open CategoryTheory Rep
set_option maxHeartbeats 1600000

theorem solution {k G : Type*} [CommRing k] [Group G] [Fintype G]
    {X : ShortComplex (Rep k G)} (hX : X.ShortExact) :
    Function.Exact (Rep.tateH0Map X.f) (Rep.tateH0Map X.g) := by
  classical
  have hfinj : Function.Injective X.f.hom := (Rep.mono_iff_injective X.f).1 hX.mono_f
  have hgsurj : Function.Surjective X.g.hom := (Rep.epi_iff_surjective X.g).1 hX.epi_g
  have hker : LinearMap.range X.f.hom.toLinearMap = LinearMap.ker X.g.hom.toLinearMap :=
    (hX.exact.map (forget₂ (Rep k G) (ModuleCat k))).moduleCat_range_eq_ker
  have hgf : ∀ a : X.X₁, X.g.hom (X.f.hom a) = 0 := fun a => by
    rw [← Rep.comp_apply, X.zero]; rfl
  have hnorminv : ∀ (g : G) (v : X.X₂), X.X₂.ρ g (X.X₂.ρ.norm v) = X.X₂.ρ.norm v := fun g v =>
    (Representation.mem_invariants X.X₂.ρ _).1 (X.X₂.ρ.norm_apply_mem_invariants v) g
  intro z
  constructor
  · intro hz
    obtain ⟨x₂, rfl⟩ := Submodule.Quotient.mk_surjective _ z
    rw [Rep.tateH0Map_mk, Submodule.Quotient.mk_eq_zero] at hz
    obtain ⟨c, hc⟩ := hz
    obtain ⟨x₃, rfl⟩ := Representation.Coinvariants.mk_surjective _ c
    obtain ⟨b, hb⟩ := hgsurj x₃

    have hc' : X.X₃.ρ.norm x₃ = X.g.hom x₂ := by
      have h := congrArg Subtype.val hc
      rw [Representation.normBar_mk] at h
      exact h

    have hk : ((x₂ : X.X₂) - X.X₂.ρ.norm b) ∈ LinearMap.ker X.g.hom.toLinearMap := by
      show X.g.hom ((x₂ : X.X₂) - X.X₂.ρ.norm b) = 0
      rw [map_sub, Rep.hom_norm_apply, hb, hc', sub_self]
    rw [← hker] at hk
    obtain ⟨a, ha⟩ := hk
    have ha' : X.f.hom a = (x₂ : X.X₂) - X.X₂.ρ.norm b := ha

    have hainv : a ∈ X.X₁.ρ.invariants := by
      rw [Representation.mem_invariants]
      intro g
      apply hfinj
      rw [Rep.hom_comm_apply, ha', map_sub, hnorminv, x₂.2 g]
    refine ⟨Submodule.Quotient.mk ⟨a, hainv⟩, ?_⟩
    rw [Rep.tateH0Map_mk]

    rw [Submodule.Quotient.eq]
    refine ⟨Representation.Coinvariants.mk _ (-b), ?_⟩
    apply Subtype.ext
    rw [Representation.normBar_mk, Representation.coe_normToInvariants_apply, map_neg]
    show -X.X₂.ρ.norm b = X.f.hom a - (x₂ : X.X₂)
    rw [ha']
    abel
  · rintro ⟨w, rfl⟩
    obtain ⟨x₁, rfl⟩ := Submodule.Quotient.mk_surjective _ w
    rw [Rep.tateH0Map_mk, Rep.tateH0Map_mk, Submodule.Quotient.mk_eq_zero]
    refine ⟨0, ?_⟩
    apply Subtype.ext
    rw [map_zero]
    show (0 : X.X₃) = X.g.hom (X.f.hom x₁)
    rw [hgf]
