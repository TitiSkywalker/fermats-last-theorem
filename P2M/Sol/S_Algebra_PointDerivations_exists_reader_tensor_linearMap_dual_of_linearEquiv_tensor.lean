import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.ModelTheory.Basic
import Mathlib.RingTheory.Coalgebra.CoassocSimps
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib
import Definitions.Def_Algebra_PointDerivations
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
namespace P2MW.S_Algebra_PointDerivations_exists_reader_tensor_linearMap_dual_of_linearEquiv_tensor

set_option autoImplicit false

open scoped TensorProduct

set_option maxHeartbeats 4000000 in

theorem solution
    (κ : Type) [Field κ] (R : Type) [CommRing R] [Algebra κ R] (ev : R →+* κ)
    (W : Type) [AddCommGroup W] [Module κ W]
    (Φ : ∀ (M : Type) [AddCommGroup M] [Module κ M], ↥(Algebra.PointDerivations κ R ev M) ≃ₗ[κ] (W ⊗[κ] M))
    (hΦnat : ∀ (M M' : Type) [AddCommGroup M] [Module κ M] [AddCommGroup M'] [Module κ M'] (g : M →ₗ[κ] M')
        (δ : ↥(Algebra.PointDerivations κ R ev M)),
      Φ M' (Algebra.PointDerivations.map ev g δ) = _root_.TensorProduct.map (LinearMap.id : W →ₗ[κ] W) g (Φ M δ))
    {C₀ C₁ C₂ : Type} [AddCommGroup C₀] [Module κ C₀] [AddCommGroup C₁] [Module κ C₁] [AddCommGroup C₂] [Module κ C₂]
    (d₀ : C₀ →ₗ[κ] C₁) (d₁ : C₁ →ₗ[κ] C₂)
    (H₁ : Type) [AddCommGroup H₁] [Module κ H₁]
    (cls₁ : ↥(LinearMap.ker d₁) →ₗ[κ] H₁) (hcls₁ : Function.Surjective cls₁)
    (hcls₁0 : ∀ z : ↥(LinearMap.ker d₁), cls₁ z = 0 ↔ (z : C₁) ∈ LinearMap.range d₀)
    (V : Type) [AddCommGroup V] [Module κ V] [Module.Finite κ V] :
    ∃ Ψ : ↥(Algebra.PointDerivations κ R ev (Module.Dual κ V →ₗ[κ] C₁)) → W ⊗[κ] (Module.Dual κ V →ₗ[κ] H₁),

      (∀ c : ↥(Algebra.PointDerivations κ R ev (Module.Dual κ V →ₗ[κ] C₁)),
        (∀ (a : R) (ξ : Module.Dual κ V), (c : R →ₗ[κ] (Module.Dual κ V →ₗ[κ] C₁)) a ξ ∈ LinearMap.ker d₁) →
        ∃ ĉ : ↥(Algebra.PointDerivations κ R ev (Module.Dual κ V →ₗ[κ] ↥(LinearMap.ker d₁))),
          ∀ (a : R) (ξ : Module.Dual κ V),
            (((ĉ : R →ₗ[κ] (Module.Dual κ V →ₗ[κ] ↥(LinearMap.ker d₁))) a ξ : ↥(LinearMap.ker d₁)) : C₁) =
              (c : R →ₗ[κ] (Module.Dual κ V →ₗ[κ] C₁)) a ξ) ∧

      (∀ (c : ↥(Algebra.PointDerivations κ R ev (Module.Dual κ V →ₗ[κ] C₁)))
          (ĉ : ↥(Algebra.PointDerivations κ R ev (Module.Dual κ V →ₗ[κ] ↥(LinearMap.ker d₁)))),
        (∀ (a : R) (ξ : Module.Dual κ V),
            (((ĉ : R →ₗ[κ] (Module.Dual κ V →ₗ[κ] ↥(LinearMap.ker d₁))) a ξ : ↥(LinearMap.ker d₁)) : C₁) =
              (c : R →ₗ[κ] (Module.Dual κ V →ₗ[κ] C₁)) a ξ) →
        Ψ c = Φ (Module.Dual κ V →ₗ[κ] H₁)
          (Algebra.PointDerivations.map (M := (Module.Dual κ V →ₗ[κ] ↥(LinearMap.ker d₁)))
            (M' := (Module.Dual κ V →ₗ[κ] H₁)) ev (LinearMap.llcomp κ (Module.Dual κ V) ↥(LinearMap.ker d₁) H₁ cls₁) ĉ)) ∧

      (∀ c c' : ↥(Algebra.PointDerivations κ R ev (Module.Dual κ V →ₗ[κ] C₁)),
        (∀ (a : R) (ξ : Module.Dual κ V), (c : R →ₗ[κ] (Module.Dual κ V →ₗ[κ] C₁)) a ξ ∈ LinearMap.ker d₁) →
        (∀ (a : R) (ξ : Module.Dual κ V), (c' : R →ₗ[κ] (Module.Dual κ V →ₗ[κ] C₁)) a ξ ∈ LinearMap.ker d₁) →
        (Ψ c = Ψ c' ↔
          ∀ (a : R) (ξ : Module.Dual κ V), ∃ b : C₀,
            d₀ b = (c : R →ₗ[κ] (Module.Dual κ V →ₗ[κ] C₁)) a ξ - (c' : R →ₗ[κ] (Module.Dual κ V →ₗ[κ] C₁)) a ξ)) ∧

      (∀ w : W ⊗[κ] (Module.Dual κ V →ₗ[κ] H₁),
        ∃ c : ↥(Algebra.PointDerivations κ R ev (Module.Dual κ V →ₗ[κ] C₁)),
          (∀ (a : R) (ξ : Module.Dual κ V), (c : R →ₗ[κ] (Module.Dual κ V →ₗ[κ] C₁)) a ξ ∈ LinearMap.ker d₁) ∧ Ψ c = w) ∧

      (∀ (c c' : ↥(Algebra.PointDerivations κ R ev (Module.Dual κ V →ₗ[κ] C₁))) (φ : V →ₗ[κ] V)
          (T : (Module.Dual κ V →ₗ[κ] H₁) →ₗ[κ] (Module.Dual κ V →ₗ[κ] H₁)),
        (∀ (F : Module.Dual κ V →ₗ[κ] H₁) (ξ : Module.Dual κ V), T F ξ = F (ξ ∘ₗ φ)) →
        (∀ (a : R) (ξ : Module.Dual κ V), (c : R →ₗ[κ] (Module.Dual κ V →ₗ[κ] C₁)) a ξ ∈ LinearMap.ker d₁) →
        (∀ (a : R) (ξ : Module.Dual κ V),
            (c' : R →ₗ[κ] (Module.Dual κ V →ₗ[κ] C₁)) a ξ = (c : R →ₗ[κ] (Module.Dual κ V →ₗ[κ] C₁)) a (ξ ∘ₗ φ)) →
        Ψ c' = _root_.TensorProduct.map (LinearMap.id : W →ₗ[κ] W) T (Ψ c)) := by
  classical
  haveI hproj : Module.Projective κ H₁ := Module.Projective.of_free

  let L : (Module.Dual κ V →ₗ[κ] ↥(LinearMap.ker d₁)) →ₗ[κ] (Module.Dual κ V →ₗ[κ] H₁) :=
    LinearMap.llcomp κ (Module.Dual κ V) ↥(LinearMap.ker d₁) H₁ cls₁
  have hL : ∀ (F : Module.Dual κ V →ₗ[κ] ↥(LinearMap.ker d₁)) (ξ : Module.Dual κ V), L F ξ = cls₁ (F ξ) :=
    fun F ξ => rfl
  let I : (Module.Dual κ V →ₗ[κ] ↥(LinearMap.ker d₁)) →ₗ[κ] (Module.Dual κ V →ₗ[κ] C₁) :=
    LinearMap.llcomp κ (Module.Dual κ V) ↥(LinearMap.ker d₁) C₁ (LinearMap.ker d₁).subtype
  have hI : ∀ (F : Module.Dual κ V →ₗ[κ] ↥(LinearMap.ker d₁)) (ξ : Module.Dual κ V), I F ξ = (F ξ : C₁) :=
    fun F ξ => rfl

  let HasLift : ↥(Algebra.PointDerivations κ R ev (Module.Dual κ V →ₗ[κ] C₁)) → ↥(Algebra.PointDerivations κ R ev (Module.Dual κ V →ₗ[κ] ↥(LinearMap.ker d₁))) → Prop :=
    fun c ĉ => ∀ (a : R) (ξ : Module.Dual κ V),
      (((ĉ : (R →ₗ[κ] (Module.Dual κ V →ₗ[κ] ↥(LinearMap.ker d₁)))) a ξ : ↥(LinearMap.ker d₁)) : C₁) = (c : (R →ₗ[κ] (Module.Dual κ V →ₗ[κ] C₁))) a ξ
  have huniq : ∀ (c : ↥(Algebra.PointDerivations κ R ev (Module.Dual κ V →ₗ[κ] C₁))) (ĉ ĉ' : ↥(Algebra.PointDerivations κ R ev (Module.Dual κ V →ₗ[κ] ↥(LinearMap.ker d₁)))), HasLift c ĉ → HasLift c ĉ' → ĉ = ĉ' := by
    intro c ĉ ĉ' h h'
    apply Subtype.ext
    refine LinearMap.ext fun a => LinearMap.ext fun ξ => Subtype.ext ?_
    rw [h a ξ, h' a ξ]

  have hlift : ∀ c : ↥(Algebra.PointDerivations κ R ev (Module.Dual κ V →ₗ[κ] C₁)),
      (∀ (a : R) (ξ : Module.Dual κ V), (c : (R →ₗ[κ] (Module.Dual κ V →ₗ[κ] C₁))) a ξ ∈ LinearMap.ker d₁) →
      ∃ ĉ : ↥(Algebra.PointDerivations κ R ev (Module.Dual κ V →ₗ[κ] ↥(LinearMap.ker d₁))), HasLift c ĉ := by
    intro c hc
    let D : (R →ₗ[κ] (Module.Dual κ V →ₗ[κ] ↥(LinearMap.ker d₁))) :=
      { toFun := fun a => LinearMap.codRestrict (LinearMap.ker d₁) ((c : (R →ₗ[κ] (Module.Dual κ V →ₗ[κ] C₁))) a) (hc a)
        map_add' := fun a b => by
          refine LinearMap.ext fun ξ => Subtype.ext ?_
          simp only [LinearMap.codRestrict_apply, map_add, LinearMap.add_apply, Submodule.coe_add]
        map_smul' := fun r a => by
          refine LinearMap.ext fun ξ => Subtype.ext ?_
          simp only [LinearMap.codRestrict_apply, map_smul, LinearMap.smul_apply, Submodule.coe_smul,
            RingHom.id_apply] }
    have hD : ∀ (a : R) (ξ : Module.Dual κ V), ((D a ξ : ↥(LinearMap.ker d₁)) : C₁) = (c : (R →ₗ[κ] (Module.Dual κ V →ₗ[κ] C₁))) a ξ :=
      fun a ξ => rfl
    have hDmem : D ∈ Algebra.PointDerivations κ R ev (Module.Dual κ V →ₗ[κ] ↥(LinearMap.ker d₁)) := by
      intro a b
      refine LinearMap.ext fun ξ => Subtype.ext ?_
      rw [hD, c.2 a b]
      simp only [LinearMap.add_apply, LinearMap.smul_apply, Submodule.coe_add, Submodule.coe_smul, hD]
    exact ⟨⟨D, hDmem⟩, fun a ξ => hD a ξ⟩

  let Ψ : ↥(Algebra.PointDerivations κ R ev (Module.Dual κ V →ₗ[κ] C₁)) → W ⊗[κ] (Module.Dual κ V →ₗ[κ] H₁) :=
    fun c => if h : ∃ ĉ : ↥(Algebra.PointDerivations κ R ev (Module.Dual κ V →ₗ[κ] ↥(LinearMap.ker d₁))), HasLift c ĉ then
      Φ (Module.Dual κ V →ₗ[κ] H₁) (Algebra.PointDerivations.map ev L (Classical.choose h)) else 0
  have hpin : ∀ (c : ↥(Algebra.PointDerivations κ R ev (Module.Dual κ V →ₗ[κ] C₁))) (ĉ : ↥(Algebra.PointDerivations κ R ev (Module.Dual κ V →ₗ[κ] ↥(LinearMap.ker d₁)))), HasLift c ĉ →
      Ψ c = Φ (Module.Dual κ V →ₗ[κ] H₁) (Algebra.PointDerivations.map ev L ĉ) := by
    intro c ĉ hĉ
    have hex : ∃ ĉ : ↥(Algebra.PointDerivations κ R ev (Module.Dual κ V →ₗ[κ] ↥(LinearMap.ker d₁))), HasLift c ĉ := ⟨ĉ, hĉ⟩
    show (if h : ∃ ĉ : ↥(Algebra.PointDerivations κ R ev (Module.Dual κ V →ₗ[κ] ↥(LinearMap.ker d₁))), HasLift c ĉ then
      Φ (Module.Dual κ V →ₗ[κ] H₁) (Algebra.PointDerivations.map ev L (Classical.choose h)) else 0) = _
    rw [dif_pos hex, huniq c _ _ (Classical.choose_spec hex) hĉ]
  have hmapL : ∀ (ĉ : ↥(Algebra.PointDerivations κ R ev (Module.Dual κ V →ₗ[κ] ↥(LinearMap.ker d₁)))) (a : R) (ξ : Module.Dual κ V),
      (Algebra.PointDerivations.map ev L ĉ : R →ₗ[κ] (Module.Dual κ V →ₗ[κ] H₁)) a ξ = cls₁ ((ĉ : (R →ₗ[κ] (Module.Dual κ V →ₗ[κ] ↥(LinearMap.ker d₁)))) a ξ) :=
    fun _ _ _ => rfl
  refine ⟨Ψ, hlift, fun c ĉ hĉ => hpin c ĉ hĉ, ?_, ?_, ?_⟩
  ·
    intro c c' hc hc'
    obtain ⟨ĉ, hĉ⟩ := hlift c hc
    obtain ⟨ĉ', hĉ'⟩ := hlift c' hc'
    rw [hpin c ĉ hĉ, hpin c' ĉ' hĉ']
    constructor
    · intro hΦ a ξ
      have h1 := (Φ (Module.Dual κ V →ₗ[κ] H₁)).injective hΦ
      have h2 : cls₁ ((ĉ : (R →ₗ[κ] (Module.Dual κ V →ₗ[κ] ↥(LinearMap.ker d₁)))) a ξ) = cls₁ ((ĉ' : (R →ₗ[κ] (Module.Dual κ V →ₗ[κ] ↥(LinearMap.ker d₁)))) a ξ) := by
        rw [← hmapL, ← hmapL, h1]
      have h3 : cls₁ ((ĉ : (R →ₗ[κ] (Module.Dual κ V →ₗ[κ] ↥(LinearMap.ker d₁)))) a ξ - (ĉ' : (R →ₗ[κ] (Module.Dual κ V →ₗ[κ] ↥(LinearMap.ker d₁)))) a ξ) = 0 := by
        rw [map_sub, h2, sub_self]
      rw [hcls₁0, Submodule.coe_sub, hĉ, hĉ', LinearMap.mem_range] at h3
      exact h3
    · intro h
      congr 1
      apply Subtype.ext
      refine LinearMap.ext fun a => LinearMap.ext fun ξ => ?_
      rw [hmapL, hmapL, ← sub_eq_zero, ← map_sub, hcls₁0, Submodule.coe_sub, hĉ, hĉ', LinearMap.mem_range]
      exact h a ξ
  ·
    intro w
    obtain ⟨s, hs⟩ := LinearMap.exists_rightInverse_of_surjective cls₁ (LinearMap.range_eq_top.2 hcls₁)
    have hs' : ∀ y : H₁, cls₁ (s y) = y := fun y => by
      have := LinearMap.congr_fun hs y; simpa using this
    let S : (Module.Dual κ V →ₗ[κ] H₁) →ₗ[κ] (Module.Dual κ V →ₗ[κ] ↥(LinearMap.ker d₁)) :=
      LinearMap.llcomp κ (Module.Dual κ V) H₁ ↥(LinearMap.ker d₁) s
    have hLS : L ∘ₗ S = LinearMap.id := by
      refine LinearMap.ext fun F => LinearMap.ext fun ξ => ?_
      show cls₁ (s (F ξ)) = F ξ
      exact hs' (F ξ)
    let δ : ↥(Algebra.PointDerivations κ R ev (Module.Dual κ V →ₗ[κ] ↥(LinearMap.ker d₁))) :=
      (Φ (Module.Dual κ V →ₗ[κ] ↥(LinearMap.ker d₁))).symm (_root_.TensorProduct.map (LinearMap.id : W →ₗ[κ] W) S w)
    refine ⟨Algebra.PointDerivations.map ev I δ, fun a ξ => ((δ : (R →ₗ[κ] (Module.Dual κ V →ₗ[κ] ↥(LinearMap.ker d₁)))) a ξ).2, ?_⟩
    have hδ : HasLift (Algebra.PointDerivations.map ev I δ) δ := fun a ξ => rfl
    rw [hpin _ δ hδ, hΦnat, LinearEquiv.apply_symm_apply, ← LinearMap.comp_apply, ← _root_.TensorProduct.map_comp,
      LinearMap.id_comp, hLS, _root_.TensorProduct.map_id, LinearMap.id_apply]
  ·
    intro c c' φ T hT hc hc'
    obtain ⟨ĉ, hĉ⟩ := hlift c hc
    let P : (Module.Dual κ V →ₗ[κ] ↥(LinearMap.ker d₁)) →ₗ[κ] (Module.Dual κ V →ₗ[κ] ↥(LinearMap.ker d₁)) :=
      LinearMap.lcomp κ ↥(LinearMap.ker d₁) φ.dualMap
    have hP : ∀ (F : Module.Dual κ V →ₗ[κ] ↥(LinearMap.ker d₁)) (ξ : Module.Dual κ V), P F ξ = F (ξ ∘ₗ φ) := by
      intro F ξ
      show F (φ.dualMap ξ) = F (ξ ∘ₗ φ)
      rw [LinearMap.dualMap_apply']
    have hĉ' : HasLift c' (Algebra.PointDerivations.map ev P ĉ) := by
      intro a ξ
      show ((P ((ĉ : (R →ₗ[κ] (Module.Dual κ V →ₗ[κ] ↥(LinearMap.ker d₁)))) a) ξ : ↥(LinearMap.ker d₁)) : C₁) = (c' : (R →ₗ[κ] (Module.Dual κ V →ₗ[κ] C₁))) a ξ
      rw [hP, hĉ, hc']
    have hLP : L ∘ₗ P = T ∘ₗ L := by
      refine LinearMap.ext fun F => LinearMap.ext fun ξ => ?_
      show L (P F) ξ = T (L F) ξ
      rw [hT, hL, hP, hL]
    rw [hpin c ĉ hĉ, hpin c' _ hĉ', ← Algebra.PointDerivations.map_comp, hLP, Algebra.PointDerivations.map_comp, hΦnat]
