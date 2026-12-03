import Mathlib.Tactic.Monotonicity.Lemmas
import Mathlib
import Definitions.Def_AlgebraicGeometry_PolarisedAbelianScheme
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
namespace P2MW.S_AlgebraicGeometry_PolarisedAbelianScheme_iso_of_isPullback_of_isPullback_of_iso

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra GoodReductionJacobian

universe u

noncomputable section

namespace PasIsoBc

variable {g d n : ℕ}

theorem mul_val_congr {R : Type u} [CommRing R] {A : Scheme.{u}} {f : A ⟶ Spec (CommRingCat.of R)} (L : RelativeGroupLaw R f)
    {T : Scheme.{u}} {t₁ t₂ : T ⟶ Spec (CommRingCat.of R)} (ht : t₁ = t₂) (P₁ Q₁ : SchemeHomOver t₁ f)
    (P₂ Q₂ : SchemeHomOver t₂ f) (hP : P₁.1 = P₂.1) (hQ : Q₁.1 = Q₂.1) :
    (L.mul t₁ P₁ Q₁).1 = (L.mul t₂ P₂ Q₂).1 := by
  subst ht
  cases Subtype.ext hP
  cases Subtype.ext hQ
  rfl

noncomputable def restrictPolIso' {B B' A A' : Scheme.{u}} {f : A ⟶ B} {f' : A' ⟶ B'} (k : A' ⟶ A) (bb : B' ⟶ B)
    (hk : k ≫ f = f' ≫ bb) (U : B.Opens) (M M' : A.Modules)
    (e : (Scheme.Modules.pullback (f ⁻¹ᵁ U).ι).obj M ≅ (Scheme.Modules.pullback (f ⁻¹ᵁ U).ι).obj M') :
    (Scheme.Modules.pullback (f' ⁻¹ᵁ (bb ⁻¹ᵁ U)).ι).obj ((Scheme.Modules.pullback k).obj M) ≅
      (Scheme.Modules.pullback (f' ⁻¹ᵁ (bb ⁻¹ᵁ U)).ι).obj ((Scheme.Modules.pullback k).obj M') := by
  have hle : f' ⁻¹ᵁ (bb ⁻¹ᵁ U) ≤ k ⁻¹ᵁ (f ⁻¹ᵁ U) := by
    rw [← Scheme.Hom.comp_preimage, ← Scheme.Hom.comp_preimage, hk]
  let r := k.resLE (f ⁻¹ᵁ U) (f' ⁻¹ᵁ (bb ⁻¹ᵁ U)) hle
  have hr : r ≫ (f ⁻¹ᵁ U).ι = (f' ⁻¹ᵁ (bb ⁻¹ᵁ U)).ι ≫ k := Scheme.Hom.resLE_comp_ι _ _
  refine ((Scheme.Modules.pullbackComp (f' ⁻¹ᵁ (bb ⁻¹ᵁ U)).ι k).app M) ≪≫
    (Scheme.Modules.pullbackCongr hr.symm).app M ≪≫ ((Scheme.Modules.pullbackComp r (f ⁻¹ᵁ U).ι).app M).symm ≪≫
    (Scheme.Modules.pullback r).mapIso e ≪≫ ((Scheme.Modules.pullbackComp r (f ⁻¹ᵁ U).ι).app M') ≪≫
    (Scheme.Modules.pullbackCongr hr).app M' ≪≫ ((Scheme.Modules.pullbackComp (f' ⁻¹ᵁ (bb ⁻¹ᵁ U)).ι k).app M').symm

theorem iso_bc {S S' : Type u} [CommRing S] [CommRing S'] (φ : S →+* S')
    {u₁ u₂ : PolarisedAbelianScheme g d n S} {u₁' u₂' : PolarisedAbelianScheme g d n S'}
    (h₁ : PolarisedAbelianScheme.IsPullback φ u₁ u₁') (h₂ : PolarisedAbelianScheme.IsPullback φ u₂ u₂')
    (h : PolarisedAbelianScheme.Iso u₁ u₂) : PolarisedAbelianScheme.Iso u₁' u₂' := by
  obtain ⟨e, he, hmul, hP, hpol⟩ := h
  obtain ⟨g₁, sq₁, hmul₁, hP₁, ⟨ι₁⟩⟩ := h₁
  obtain ⟨g₂, sq₂, hmul₂, hP₂, ⟨ι₂⟩⟩ := h₂
  have he' : e.inv ≫ u₁.f = u₂.f := by rw [Iso.inv_comp_eq, he]

  have c12 : (g₁ ≫ e.hom) ≫ u₂.f = u₁'.f ≫ Spec.map (CommRingCat.ofHom φ) := by
    rw [Category.assoc, he, sq₁.w]
  have c21 : (g₂ ≫ e.inv) ≫ u₁.f = u₂'.f ≫ Spec.map (CommRingCat.ofHom φ) := by
    rw [Category.assoc, he', sq₂.w]
  let E : u₁'.A ⟶ u₂'.A := sq₂.lift (g₁ ≫ e.hom) u₁'.f c12
  let E' : u₂'.A ⟶ u₁'.A := sq₁.lift (g₂ ≫ e.inv) u₂'.f c21
  have hE₁ : E ≫ g₂ = g₁ ≫ e.hom := sq₂.lift_fst _ _ _
  have hE₂ : E ≫ u₂'.f = u₁'.f := sq₂.lift_snd _ _ _
  have hE'₁ : E' ≫ g₁ = g₂ ≫ e.inv := sq₁.lift_fst _ _ _
  have hE'₂ : E' ≫ u₁'.f = u₂'.f := sq₁.lift_snd _ _ _
  have hEE' : E ≫ E' = 𝟙 _ := by
    apply sq₁.hom_ext
    · rw [Category.assoc, hE'₁, ← Category.assoc, hE₁, Category.assoc, e.hom_inv_id, Category.comp_id,
        Category.id_comp]
    · rw [Category.assoc, hE'₂, hE₂, Category.id_comp]
  have hE'E : E' ≫ E = 𝟙 _ := by
    apply sq₂.hom_ext
    · rw [Category.assoc, hE₁, ← Category.assoc, hE'₁, Category.assoc, e.inv_hom_id, Category.comp_id,
        Category.id_comp]
    · rw [Category.assoc, hE₂, hE'₂, Category.id_comp]
  let eI : u₁'.A ≅ u₂'.A := ⟨E, E', hEE', hE'E⟩
  refine ⟨eI, hE₂, ?_, ?_, ?_⟩
  ·
    intro T t x y
    apply sq₂.hom_ext
    · change ((u₁'.L.mul t x y).1 ≫ E) ≫ g₂ = (u₂'.L.mul t _ _).1 ≫ g₂
      rw [Category.assoc, hE₁, ← Category.assoc, hmul₁ t x y, hmul, hmul₂]
      apply mul_val_congr u₂.L rfl
      · change (x.1 ≫ g₁) ≫ e.hom = (x.1 ≫ E) ≫ g₂
        rw [Category.assoc, Category.assoc, hE₁]
      · change (y.1 ≫ g₁) ≫ e.hom = (y.1 ≫ E) ≫ g₂
        rw [Category.assoc, Category.assoc, hE₁]
    · change ((u₁'.L.mul t x y).1 ≫ E) ≫ u₂'.f = (u₂'.L.mul t _ _).1 ≫ u₂'.f
      rw [Category.assoc, hE₂, (u₁'.L.mul t x y).2, (u₂'.L.mul t _ _).2]
  ·
    intro i
    apply sq₂.hom_ext
    · change ((u₁'.P i).1 ≫ E) ≫ g₂ = (u₂'.P i).1 ≫ g₂
      rw [Category.assoc, hE₁, ← Category.assoc, hP₁ i, Category.assoc, hP i, hP₂ i]
    · change ((u₁'.P i).1 ≫ E) ≫ u₂'.f = (u₂'.P i).1 ≫ u₂'.f
      rw [Category.assoc, hE₂, (u₁'.P i).2, (u₂'.P i).2]
  ·
    intro p'
    obtain ⟨U, hpU, ⟨ε⟩⟩ := hpol ((Spec.map (CommRingCat.ofHom φ)).base p')
    refine ⟨Spec.map (CommRingCat.ofHom φ) ⁻¹ᵁ U, hpU, ⟨?_⟩⟩

    have step1 : (Scheme.Modules.pullback E).obj u₂'.pol ≅
        (Scheme.Modules.pullback g₁).obj ((Scheme.Modules.pullback e.hom).obj u₂.pol) :=
      (Scheme.Modules.pullback E).mapIso ι₂.symm ≪≫ (Scheme.Modules.pullbackComp E g₂).app u₂.pol ≪≫
        (Scheme.Modules.pullbackCongr hE₁).app u₂.pol ≪≫ ((Scheme.Modules.pullbackComp g₁ e.hom).app u₂.pol).symm
    have step2 := restrictPolIso' g₁ (Spec.map (CommRingCat.ofHom φ)) sq₁.w U _ _ ε
    exact (Scheme.Modules.pullback _).mapIso step1 ≪≫ step2 ≪≫ (Scheme.Modules.pullback _).mapIso ι₁

end PasIsoBc

end

open PasIsoBc in
theorem solution {g d n : ℕ}
    {S S' : Type u} [CommRing S] [CommRing S'] (φ : S →+* S')
    {u₁ u₂ : PolarisedAbelianScheme g d n S} {u₁' u₂' : PolarisedAbelianScheme g d n S'}
    (h₁ : PolarisedAbelianScheme.IsPullback φ u₁ u₁') (h₂ : PolarisedAbelianScheme.IsPullback φ u₂ u₂')
    (h : PolarisedAbelianScheme.Iso u₁ u₂) : PolarisedAbelianScheme.Iso u₁' u₂' :=
  iso_bc φ h₁ h₂ h
