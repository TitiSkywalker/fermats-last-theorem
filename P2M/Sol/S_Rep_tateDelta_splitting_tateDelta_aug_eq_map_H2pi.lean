import Mathlib
import Definitions.Def_GroupCohomology_TateCohomology
import Definitions.Def_GroupCohomology_TateSeam
import Definitions.Def_GroupCohomology_TateShiftMaps
import Definitions.Def_GroupCohomology_SplittingModule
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
namespace P2MW.S_Rep_tateDelta_splitting_tateDelta_aug_eq_map_H2pi

set_option autoImplicit false
universe u
open CategoryTheory Rep

namespace P2mS26D1

variable {k G : Type u} [CommRing k] [Group G]

theorem single_sub_single_mem (s : G) :
    Finsupp.single s (1 : k) - Finsupp.single 1 1 ∈ LinearMap.ker (Rep.augε k G).hom.toLinearMap := by
  rw [Rep.mem_augIdeal_iff, map_sub, Finsupp.linearCombination_single, Finsupp.linearCombination_single, sub_self]

noncomputable def augCochain (S : Subgroup G) (s : S) : Rep.augIdeal k G :=
  ⟨Finsupp.single (s : G) (1 : k) - Finsupp.single 1 1, single_sub_single_mem (s : G)⟩

theorem coe_augCochain (S : Subgroup G) (s : S) :
    ((augCochain (k := k) S s : Rep.augIdeal k G) : G →₀ k) = Finsupp.single (s : G) (1 : k) - Finsupp.single 1 1 := rfl

theorem cocycles₂_one_right (C : Rep.{u} k G) (φ : groupCohomology.cocycles₂ C) (σ : G) :
    (φ : G × G → C) (σ, 1) = C.ρ σ ((φ : G × G → C) (1, 1)) := by
  have h := (groupCohomology.mem_cocycles₂_iff (φ : G × G → C)).1 φ.2 σ 1 1
  rw [mul_one, mul_one] at h
  exact add_right_cancel h

end P2mS26D1

open P2mS26D1 groupCohomology in
theorem solution {k G : Type u} [CommRing k] [Group G]
    (C : Rep.{u} k G) (φ : groupCohomology.cocycles₂ C) (S : Subgroup G) [Fintype S]
    (hE : ((Rep.augShortComplex k G).map (Rep.resFunctor S.subtype)).ShortExact)
    (hF : ((Rep.splittingShortComplex C φ).map (Rep.resFunctor S.subtype)).ShortExact)
    (e : (Rep.res S.subtype (Rep.trivial k G k)).ρ.invariants) (he : (e : k) = 1) :
    (Rep.tateδ hF 1).hom ((Rep.tateδ hE 0).hom
        (Submodule.Quotient.mk e : (Rep.res S.subtype (Rep.trivial k G k)).tateH0))
      = (groupCohomology.map S.subtype (𝟙 (Rep.res S.subtype C)) 2).hom (groupCohomology.H2π C φ) := by

  set ES := (Rep.augShortComplex k G).map (Rep.resFunctor S.subtype) with hES
  set FS := (Rep.splittingShortComplex C φ).map (Rep.resFunctor S.subtype) with hFS

  have hy : ES.g.hom (Finsupp.single (1 : G) (1 : k) : ES.X₂) = e.1 := by
    rw [he]
    change (Rep.augε k G).hom (Finsupp.single 1 1) = 1
    rw [Rep.leftRegularHomFinsupp_hom_single, one_smul]
    rfl
  have hx : ES.f.hom ∘ (augCochain (k := k) S) = d₀₁ ES.X₂ (Finsupp.single (1 : G) (1 : k)) := by
    funext s
    change ((augCochain (k := k) S s : Rep.augIdeal k G) : G →₀ k)
      = Representation.ofMulActionFinsupp k G G (S.subtype s) (Finsupp.single 1 1) - Finsupp.single 1 1
    rw [Representation.ofMulActionFinsupp_single, smul_eq_mul, mul_one, coe_augCochain]
    rfl
  have s1 := groupCohomology.δ₀_apply hE e _ hy (augCochain (k := k) S) hx

  let z₁ : cocycles₁ FS.X₃ := ⟨augCochain (k := k) S, mem_cocycles₁_of_comp_eq_d₀₁ hE hx⟩
  let y₂ : S → FS.X₂ := fun s => ((0 : C), augCochain (k := k) S s)
  have hy₂ : FS.g.hom ∘ y₂ = z₁ := funext fun _ => rfl
  let x₂ : S × S → FS.X₁ := fun p =>
    Rep.cocycleTwist C φ (p.1 : G) ((augCochain (k := k) S p.2 : Rep.augIdeal k G) : G →₀ k)
  have hx₂ : FS.f.hom ∘ x₂ = d₁₂ FS.X₂ y₂ := by
    funext p
    obtain ⟨s, t⟩ := p
    rw [Function.comp_apply, d₁₂_hom_apply]
    refine Prod.ext ?_ ?_
    · change (Rep.cocycleTwist C φ (s : G) ((augCochain (k := k) S t : Rep.augIdeal k G) : G →₀ k) : C)
        = (C.ρ (s : G) (0 : C) + Rep.cocycleTwist C φ (s : G) ((augCochain (k := k) S t : Rep.augIdeal k G) : G →₀ k))
          - 0 + 0
      rw [map_zero, zero_add, sub_zero, add_zero]
    · apply Subtype.ext
      change (0 : G →₀ k) = Finsupp.lmapDomain k k ((s : G) * ·) (Finsupp.single (t : G) (1 : k) - Finsupp.single 1 1)
        - (Finsupp.single ((s * t : S) : G) (1 : k) - Finsupp.single 1 1)
        + (Finsupp.single (s : G) (1 : k) - Finsupp.single 1 1)
      rw [map_sub, Finsupp.lmapDomain_apply, Finsupp.lmapDomain_apply, Finsupp.mapDomain_single,
        Finsupp.mapDomain_single, mul_one, Subgroup.coe_mul]
      abel
  have s2 := groupCohomology.δ₁_apply hF z₁ y₂ hy₂ x₂ hx₂

  have s3 : H2π FS.X₁ ⟨x₂, mem_cocycles₂_of_comp_eq_d₁₂ hF hx₂⟩
      = (groupCohomology.map S.subtype (𝟙 (Rep.res S.subtype C)) 2).hom (groupCohomology.H2π C φ) := by
    rw [groupCohomology.H2π_comp_map_apply]
    refine (groupCohomology.H2π_eq_iff _ _).2 ⟨fun _ => -((φ : G × G → C) (1, 1)), ?_⟩
    funext p
    obtain ⟨s, t⟩ := p
    rw [d₁₂_hom_apply, Pi.sub_apply]
    change C.ρ (s : G) (-((φ : G × G → C) (1, 1))) - -((φ : G × G → C) (1, 1)) + -((φ : G × G → C) (1, 1))
      = Rep.cocycleTwist C φ (s : G) (Finsupp.single (t : G) (1 : k) - Finsupp.single 1 1)
        - (φ : G × G → C) ((s : G), (t : G))
    rw [map_sub, Rep.cocycleTwist_single, Rep.cocycleTwist_single, one_smul, one_smul,
      cocycles₂_one_right C φ (s : G), map_neg]
    abel

  exact (congrArg (Rep.tateδ hF 1).hom s1).trans (s2.trans s3)
