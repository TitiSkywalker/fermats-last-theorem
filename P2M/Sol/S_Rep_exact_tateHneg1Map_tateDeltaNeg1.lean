import Mathlib.LinearAlgebra.RootSystem.Defs
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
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
namespace P2MW.S_Rep_exact_tateHneg1Map_tateDeltaNeg1

universe u v w

set_option autoImplicit false
open CategoryTheory Rep

set_option maxHeartbeats 1600000
set_option synthInstance.maxHeartbeats 1600000

theorem solution {k : Type u} {G : Type v} [CommRing k] [Group G] [Fintype G]
    {X : ShortComplex (Rep.{w} k G)} (hX : X.ShortExact) :
    Function.Exact (Rep.tateHneg1Map X.g) (Rep.tateδneg1 hX) := by
  intro x
  obtain ⟨t, rfl⟩ := Rep.seamθ_surjective hX x
  have ht : Rep.tateδneg1 hX (Rep.seamθ X t) =
      Submodule.Quotient.mk ⟨Rep.seamψ hX t, Rep.seamψ_mem_invariants hX t⟩ :=
    Rep.tateδneg1_mk hX t.1 t.2 ⟨Rep.seamψ hX t, Rep.seamψ_mem_invariants hX t⟩ (Rep.f_seamψ hX t)
  rw [ht, Submodule.Quotient.mk_eq_zero]
  constructor
  ·
    rintro ⟨α, hα⟩
    obtain ⟨a₀, rfl⟩ := Submodule.Quotient.mk_surjective _ α
    have hα' : X.X₁.ρ.norm a₀ = Rep.seamψ hX t := congrArg Subtype.val hα
    have hb' : X.X₂.ρ.norm ((t : X.X₂) - X.f.hom a₀) = 0 := by
      rw [map_sub, ← Rep.hom_norm_apply, hα', Rep.f_seamψ, sub_self]
    refine ⟨⟨Representation.Coinvariants.mk _ ((t : X.X₂) - X.f.hom a₀), LinearMap.mem_ker.2 (Subtype.ext hb')⟩,
      Subtype.ext ?_⟩
    rw [Rep.coe_tateHneg1Map_apply, Rep.coe_seamθ_apply]
    change Rep.coinvariantsMap X.g (Representation.Coinvariants.mk _ ((t : X.X₂) - X.f.hom a₀)) = _
    rw [Rep.coinvariantsMap_mk, map_sub, Rep.seam_g_f_apply, sub_zero]
  ·
    rintro ⟨x', hx'⟩
    obtain ⟨b', hb'⟩ := Submodule.Quotient.mk_surjective _ (x' : X.X₂.ρ.Coinvariants)
    have hb'' : Representation.Coinvariants.mk X.X₂.ρ b' = (x' : X.X₂.ρ.Coinvariants) := hb'
    have hNb' : X.X₂.ρ.norm b' = 0 := by
      have := congrArg Subtype.val (LinearMap.mem_ker.1 x'.2)
      rw [← hb''] at this
      exact this
    have hgt : Representation.Coinvariants.mk X.X₃.ρ (X.g.hom b') =
        Representation.Coinvariants.mk X.X₃.ρ (X.g.hom t) := by
      have := congrArg Subtype.val hx'
      rw [Rep.coe_tateHneg1Map_apply, Rep.coe_seamθ_apply, ← hb'', Rep.coinvariantsMap_mk] at this
      exact this
    have hdiff : X.g.hom (b' - t) ∈ Representation.Coinvariants.ker X.X₃.ρ := by
      rw [map_sub]; exact (Submodule.Quotient.eq _).1 hgt
    obtain ⟨i, hi, hgi⟩ := Rep.coinvariantsKer_le_map hX hdiff
    have hrange : b' - (t : X.X₂) - i ∈ LinearMap.range X.f.hom.toLinearMap := by
      rw [Rep.seam_range_eq_ker hX, LinearMap.mem_ker, map_sub, sub_eq_zero]
      exact hgi.symm
    obtain ⟨a₁, ha₁⟩ := hrange
    refine ⟨Representation.Coinvariants.mk _ (-a₁), Subtype.ext (Rep.seam_f_injective hX ?_)⟩
    change X.f.hom (X.X₁.ρ.norm (-a₁)) = X.f.hom (Rep.seamψ hX t)
    rw [Rep.hom_norm_apply, map_neg, show X.f.hom a₁ = b' - t - i from ha₁, Rep.f_seamψ, map_neg, map_sub, map_sub,
      hNb', Rep.norm_eq_zero_of_mem_coinvariantsKer _ hi]
    simp
