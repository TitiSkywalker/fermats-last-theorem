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
namespace P2MW.S_groupCohomology_cup20_deltaCochain1_sub_cup_deltaCochain0_mem_levelCoboundaries2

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
    (hsmD : ∀ x : D, ∃ F : IntermediateField ℚ (AlgebraicClosure ℚ), FiniteDimensional ℚ F ∧
      ∀ s, r s ∈ F.fixingSubgroup → D.ρ s x = x)
    (c : cocycles₁ M'') (hc : IsLevelConstant₁ r (⇑c))
    (y : D') (hy : ∀ s, D'.ρ s y = y) :
    ((fun st : G × G => φ' (deltaCochain₁ i π hπ (⇑c) st) (D'.ρ (st.1 * st.2) y))
        - cupCochain φ'' (⇑c) (deltaCochain₀ πD iD hiD y))
      ∈ levelCoboundaries₂ r N := by

  set ct : G → M := Function.surjInv hπ ∘ (⇑c) with hct
  set yt : D := Function.surjInv hiD y with hyt
  have hπct : ∀ g, π.hom (ct g) = c g := fun g => Function.surjInv_eq hπ (c g)
  have hiDyt : iD.hom yt = y := Function.surjInv_eq hiD y

  have hδ1 : ∀ s t, i.hom (deltaCochain₁ i π hπ (⇑c) (s, t)) = M.ρ s (ct t) - ct (s * t) + ct s := by
    intro s t
    rw [deltaCochain₁_apply]
    refine apply_preimageFun i ((hex _).1 ?_)
    rw [map_add, map_sub, Rep.hom_comm_apply]
    change M''.ρ s (π.hom (ct t)) - π.hom (ct (s * t)) + π.hom (ct s) = 0
    rw [hπct, hπct, hπct, (mem_cocycles₁_iff (⇑c)).1 c.2 s t]
    abel

  have hδ0 : ∀ t, πD.hom (deltaCochain₀ πD iD hiD y t) = D.ρ t yt - yt := by
    intro t
    rw [deltaCochain₀_apply]
    refine apply_preimageFun πD ((hexD _).1 ?_)
    rw [map_sub, Rep.hom_comm_apply, hiDyt, hy t, sub_self]

  refine (mem_levelCoboundaries₂_iff r N _).2 ⟨fun s => φ (ct s) (D.ρ s yt), ?_, ?_⟩
  · obtain ⟨F₁, hF₁, h₁⟩ := hc
    obtain ⟨F₂, hF₂, h₂⟩ := hsmD yt
    haveI := hF₁; haveI := hF₂
    refine ⟨F₁ ⊔ F₂, inferInstance, fun g s hs => ?_⟩
    show φ (ct (g * s)) (D.ρ (g * s) yt) = φ (ct g) (D.ρ g yt)
    rw [hct, Function.comp_apply, Function.comp_apply,
      h₁ g s (IntermediateField.fixingSubgroup_antitone le_sup_left hs), map_mul, Module.End.mul_apply,
      h₂ s (IntermediateField.fixingSubgroup_antitone le_sup_right hs)]
  · funext ⟨s, t⟩
    rw [d₁₂_hom_apply, Pi.sub_apply, cupCochain_apply]
    change N.ρ s (φ (ct t) (D.ρ t yt)) - φ (ct (s * t)) (D.ρ (s * t) yt) + φ (ct s) (D.ρ s yt)
      = φ' (deltaCochain₁ i π hπ (⇑c) (s, t)) (D'.ρ (s * t) y) - φ'' (c s) (D''.ρ s (deltaCochain₀ πD iD hiD y t))
    have h1 : φ' (deltaCochain₁ i π hπ (⇑c) (s, t)) (D'.ρ (s * t) y)
        = φ (M.ρ s (ct t) - ct (s * t) + ct s) (D.ρ (s * t) yt) := by
      rw [← hδ1, hcompat_i, Rep.hom_comm_apply, hiDyt]
    have h2 : φ'' (c s) (D''.ρ s (deltaCochain₀ πD iD hiD y t)) = φ (ct s) (D.ρ s (D.ρ t yt - yt)) := by
      rw [← hπct s, ← hcompat_π, Rep.hom_comm_apply, hδ0]
    rw [h1, h2]
    simp only [map_add, map_sub, LinearMap.add_apply, LinearMap.sub_apply, map_mul, Module.End.mul_apply]
    rw [hφ]
    abel
