import Mathlib.CategoryTheory.Triangulated.HomologicalFunctor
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
namespace P2MW.S_Rep_exact_tateHneg1Map_tateHneg1Map

set_option autoImplicit false
universe u v w
open CategoryTheory Rep
set_option maxHeartbeats 1600000

theorem solution {k G : Type*} [CommRing k] [Group G] [Fintype G]
    {X : ShortComplex (Rep k G)} (hX : X.ShortExact) :
    Function.Exact (Rep.tateHneg1Map X.f) (Rep.tateHneg1Map X.g) := by
  classical
  have hfinj : Function.Injective X.f.hom := (Rep.mono_iff_injective X.f).1 hX.mono_f
  have hgsurj : Function.Surjective X.g.hom := (Rep.epi_iff_surjective X.g).1 hX.epi_g
  have hker : LinearMap.range X.f.hom.toLinearMap = LinearMap.ker X.g.hom.toLinearMap :=
    (hX.exact.map (forget₂ (Rep k G) (ModuleCat k))).moduleCat_range_eq_ker
  have hgf : ∀ a : X.X₁, X.g.hom (X.f.hom a) = 0 := fun a => by
    rw [← Rep.comp_apply, X.zero]; rfl

  have hKer : Representation.Coinvariants.ker X.X₃.ρ ≤ (Representation.Coinvariants.ker X.X₂.ρ).map X.g.hom.toLinearMap := by
    refine Submodule.span_le.2 ?_
    rintro _ ⟨⟨h, c⟩, rfl⟩
    obtain ⟨b, rfl⟩ := hgsurj c
    refine ⟨X.X₂.ρ h b - b, Representation.Coinvariants.sub_mem_ker h b, ?_⟩
    show X.g.hom (X.X₂.ρ h b - b) = X.X₃.ρ h (X.g.hom b) - X.g.hom b
    rw [map_sub, Rep.hom_comm_apply]

  have hNker : ∀ (x : X.X₂), x ∈ Representation.Coinvariants.ker X.X₂.ρ → X.X₂.ρ.norm x = 0 := by
    intro x hx
    have h := X.X₂.ρ.normBar_mk x
    rw [(Representation.Coinvariants.mk_eq_zero (ρ := X.X₂.ρ)).2 hx, map_zero] at h
    exact (congrArg Subtype.val h).symm
  intro y
  constructor
  · intro hy

    have hy' : coinvariantsMap X.g (y : X.X₂.ρ.Coinvariants) = 0 := by
      have := congrArg Subtype.val hy
      rwa [Rep.coe_tateHneg1Map_apply] at this
    obtain ⟨x₂, hx₂⟩ := Representation.Coinvariants.mk_surjective _ (y : X.X₂.ρ.Coinvariants)
    rw [← hx₂, Rep.coinvariantsMap_mk, Representation.Coinvariants.mk_eq_zero] at hy'

    obtain ⟨w, hw, hgw⟩ := hKer hy'
    have hgw' : X.g.hom w = X.g.hom x₂ := hgw

    have hk : (x₂ - w) ∈ LinearMap.ker X.g.hom.toLinearMap := by
      show X.g.hom (x₂ - w) = 0
      rw [map_sub, hgw', sub_self]
    rw [← hker] at hk
    obtain ⟨a, ha⟩ := hk
    have ha' : X.f.hom a = x₂ - w := ha

    have hNy : X.X₂.ρ.norm x₂ = 0 := by
      have h := congrArg Subtype.val y.2
      rw [← hx₂, Representation.normBar_mk] at h
      exact h
    have hNa : Representation.Coinvariants.mk X.X₁.ρ a ∈ LinearMap.ker X.X₁.ρ.normBar := by
      rw [LinearMap.mem_ker, Representation.normBar_mk]
      apply Subtype.ext
      apply hfinj
      rw [Representation.coe_normToInvariants_apply, Rep.hom_norm_apply, ha', map_sub, hNy, hNker w hw, sub_self]
      show 0 = X.f.hom ((0 : X.X₁.ρ.invariants) : X.X₁)
      rw [Submodule.coe_zero, map_zero]
    refine ⟨⟨Representation.Coinvariants.mk X.X₁.ρ a, hNa⟩, ?_⟩
    apply Subtype.ext
    rw [Rep.coe_tateHneg1Map_apply]
    show coinvariantsMap X.f (Representation.Coinvariants.mk X.X₁.ρ a) = (y : X.X₂.ρ.Coinvariants)
    rw [Rep.coinvariantsMap_mk, ha', ← hx₂, map_sub, sub_eq_self]
    exact (Representation.Coinvariants.mk_eq_zero (ρ := X.X₂.ρ)).2 hw
  · rintro ⟨w, rfl⟩
    apply Subtype.ext
    rw [Rep.coe_tateHneg1Map_apply, Rep.coe_tateHneg1Map_apply]
    obtain ⟨x₁, hx₁⟩ := Representation.Coinvariants.mk_surjective _ (w : X.X₁.ρ.Coinvariants)
    show coinvariantsMap X.g (coinvariantsMap X.f (w : X.X₁.ρ.Coinvariants)) = 0
    rw [← hx₁, Rep.coinvariantsMap_mk, Rep.coinvariantsMap_mk, hgf, map_zero]
