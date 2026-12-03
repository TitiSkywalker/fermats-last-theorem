import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib
import Definitions.Def_GroupCohomology_ContinuousH2
import Definitions.Def_GroupCohomology_ContinuousH1
import Definitions.Def_GroupCohomology_CupProduct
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
namespace P2MW.S_groupCohomology_cup_deltaCochain0_add_cup02_deltaCochain1_mem_levelCoboundaries2

set_option autoImplicit false
set_option maxHeartbeats 1600000

universe u

open CategoryTheory
open groupCohomology

theorem solution
    {k G : Type u} [CommRing k] [Group G]
    (r : G →* (AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ))
    {M' M M'' D'' D D' N : Rep.{u} k G}
    (i : M' ⟶ M) (π : M ⟶ M'') (hπ : Function.Surjective π.hom)
    (hex : ∀ m : M, π.hom m = 0 ↔ ∃ m' : M', i.hom m' = m)
    (πD : D'' ⟶ D) (iD : D ⟶ D') (hiD : Function.Surjective iD.hom)
    (hexD : ∀ x : D, iD.hom x = 0 ↔ ∃ y : D'', πD.hom y = x)
    (φ' : M' →ₗ[k] D' →ₗ[k] N)
    (φ : M →ₗ[k] D →ₗ[k] N) (hφ : Rep.IsEquivariantBilinear M D N φ)
    (φ'' : M'' →ₗ[k] D'' →ₗ[k] N)
    (hcompat_i : ∀ (m' : M') (x : D), φ (i.hom m') x = φ' m' (iD.hom x))
    (hcompat_π : ∀ (m : M) (y : D''), φ m (πD.hom y) = φ'' (π.hom m) y)
    (c : M'') (hc : ∀ s, M''.ρ s c = c)
    (y : cocycles₁ D') (hy : IsLevelConstant₁ r (⇑y)) :
    (cupCochain φ' (deltaCochain₀ i π hπ c) (⇑y)
        + fun st => φ'' c (deltaCochain₁ πD iD hiD (⇑y) st))
      ∈ levelCoboundaries₂ r N := by

  set mt : M := Function.surjInv hπ c with hmt
  set yt : G → D := Function.surjInv hiD ∘ (⇑y) with hyt
  have hπmt : π.hom mt = c := Function.surjInv_eq hπ c
  have hiDyt : ∀ g, iD.hom (yt g) = y g := fun g => Function.surjInv_eq hiD (y g)

  have hδ0 : ∀ s, i.hom (deltaCochain₀ i π hπ c s) = M.ρ s mt - mt := by
    intro s
    rw [deltaCochain₀_apply]
    refine apply_preimageFun i ((hex _).1 ?_)
    rw [map_sub, Rep.hom_comm_apply, hπmt, hc s, sub_self]

  have hδ1 : ∀ s t, πD.hom (deltaCochain₁ πD iD hiD (⇑y) (s, t)) = D.ρ s (yt t) - yt (s * t) + yt s := by
    intro s t
    rw [deltaCochain₁_apply]
    refine apply_preimageFun πD ((hexD _).1 ?_)
    rw [map_add, map_sub, Rep.hom_comm_apply]
    change D'.ρ s (iD.hom (yt t)) - iD.hom (yt (s * t)) + iD.hom (yt s) = 0
    rw [hiDyt, hiDyt, hiDyt, (mem_cocycles₁_iff (⇑y)).1 y.2 s t]
    abel

  refine (mem_levelCoboundaries₂_iff r N _).2 ⟨fun s => φ mt (yt s), ?_, ?_⟩
  · obtain ⟨F, hF, hF'⟩ := hy
    refine ⟨F, hF, fun g s hs => ?_⟩
    show φ mt (yt (g * s)) = φ mt (yt g)
    rw [hyt, Function.comp_apply, Function.comp_apply, hF' g s hs]
  · funext ⟨s, t⟩
    rw [d₁₂_hom_apply, Pi.add_apply, cupCochain_apply]
    change N.ρ s (φ mt (yt t)) - φ mt (yt (s * t)) + φ mt (yt s)
      = φ' (deltaCochain₀ i π hπ c s) (D'.ρ s (y t)) + φ'' c (deltaCochain₁ πD iD hiD (⇑y) (s, t))

    have h1 : φ' (deltaCochain₀ i π hπ c s) (D'.ρ s (y t)) = φ (M.ρ s mt - mt) (D.ρ s (yt t)) := by
      rw [← hδ0, hcompat_i, Rep.hom_comm_apply, hiDyt]
    have h2 : φ'' c (deltaCochain₁ πD iD hiD (⇑y) (s, t)) = φ mt (D.ρ s (yt t) - yt (s * t) + yt s) := by
      rw [← hδ1, hcompat_π, hπmt]
    rw [h1, h2, map_sub, LinearMap.sub_apply, hφ, map_add, map_sub]
    abel
