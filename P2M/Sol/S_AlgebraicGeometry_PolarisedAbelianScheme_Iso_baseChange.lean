import Definitions.Def_AlgebraicGeometry_PolarisedAbelianScheme
import Mathlib.Tactic.Monotonicity.Lemmas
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
namespace P2MW.S_AlgebraicGeometry_PolarisedAbelianScheme_Iso_baseChange

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra GoodReductionJacobian
open scoped TensorProduct

namespace BenchR_ED9

universe u

open _root_.AlgebraicGeometry.Scheme.Modules in

noncomputable def pbCompObj {X Y Z : Scheme.{u}} (f : X ⟶ Y) (g : Y ⟶ Z) (M : Z.Modules) :
    (Scheme.Modules.pullback (f ≫ g)).obj M ≅ (Scheme.Modules.pullback f).obj ((Scheme.Modules.pullback g).obj M) :=
  ((pullbackComp f g).symm).app M

open _root_.AlgebraicGeometry.Scheme.Modules in

noncomputable def transportIso {X Y Z : Scheme.{u}} (a : X ⟶ Z) (b : Y ⟶ Z) (ε : X ⟶ Y) (h : ε ≫ b = a)
    {M N : Z.Modules} (φ : (Scheme.Modules.pullback b).obj M ≅ (Scheme.Modules.pullback b).obj N) :
    (Scheme.Modules.pullback a).obj M ≅ (Scheme.Modules.pullback a).obj N :=
  (pullbackCongr h.symm).app M ≪≫ ((pullbackComp ε b).symm).app M ≪≫ (Scheme.Modules.pullback ε).mapIso φ ≪≫
    (pullbackComp ε b).app N ≪≫ (pullbackCongr h).app N

theorem mul_fst_congr' {S : Type u} [CommRing S] {A : Scheme.{u}} {f : A ⟶ Spec (CommRingCat.of S)}
    (L : RelativeGroupLaw S f) {T : Scheme.{u}} {t₁ t₂ : T ⟶ Spec (CommRingCat.of S)} (ht : t₁ = t₂)
    {x₁ y₁ : SchemeHomOver t₁ f} {x₂ y₂ : SchemeHomOver t₂ f} (hx : x₁.1 = x₂.1) (hy : y₁.1 = y₂.1) :
    (L.mul t₁ x₁ y₁).1 = (L.mul t₂ x₂ y₂).1 := by
  subst ht
  rw [Subtype.ext hx, Subtype.ext hy]

end BenchR_ED9

open BenchR_ED9 in
theorem solution
    {g d n : ℕ} {S S' : Type} [CommRing S] [CommRing S'] (φ : S →+* S')
    (u₁ u₂ : PolarisedAbelianScheme g d n S) (v₁ v₂ : PolarisedAbelianScheme g d n S')
    (h : PolarisedAbelianScheme.Iso u₁ u₂)
    (h₁ : PolarisedAbelianScheme.IsPullback φ u₁ v₁) (h₂ : PolarisedAbelianScheme.IsPullback φ u₂ v₂) :
    PolarisedAbelianScheme.Iso v₁ v₂ := by
  obtain ⟨e, he, hmul, hP, hpol⟩ := h
  obtain ⟨g₁, hg₁, hmul₁, hP₁, ⟨φ₁⟩⟩ := h₁
  obtain ⟨g₂, hg₂, hmul₂, hP₂, ⟨φ₂⟩⟩ := h₂
  have he' : e.inv ≫ u₁.f = u₂.f := by rw [Iso.inv_comp_eq, he]

  have w₁₂ : (g₁ ≫ e.hom) ≫ u₂.f = v₁.f ≫ Spec.map (CommRingCat.ofHom φ) := by
    rw [Category.assoc, he, hg₁.w]
  have w₂₁ : (g₂ ≫ e.inv) ≫ u₁.f = v₂.f ≫ Spec.map (CommRingCat.ofHom φ) := by
    rw [Category.assoc, he', hg₂.w]
  let a : v₁.A ⟶ v₂.A := hg₂.lift (g₁ ≫ e.hom) v₁.f w₁₂
  let b : v₂.A ⟶ v₁.A := hg₁.lift (g₂ ≫ e.inv) v₂.f w₂₁
  have ha₁ : a ≫ g₂ = g₁ ≫ e.hom := hg₂.lift_fst _ _ _
  have ha₂ : a ≫ v₂.f = v₁.f := hg₂.lift_snd _ _ _
  have hb₁ : b ≫ g₁ = g₂ ≫ e.inv := hg₁.lift_fst _ _ _
  have hb₂ : b ≫ v₁.f = v₂.f := hg₁.lift_snd _ _ _
  have hab : a ≫ b = 𝟙 _ := by
    apply hg₁.hom_ext
    · rw [Category.assoc, hb₁, ← Category.assoc, ha₁]; simp
    · rw [Category.assoc, hb₂, ha₂]; simp
  have hba : b ≫ a = 𝟙 _ := by
    apply hg₂.hom_ext
    · rw [Category.assoc, ha₁, ← Category.assoc, hb₁]; simp
    · rw [Category.assoc, ha₂, hb₂]; simp
  let E : v₁.A ≅ v₂.A := ⟨a, b, hab, hba⟩
  refine ⟨E, ha₂, ?_, ?_, ?_⟩
  · intro T t x y
    show (v₁.L.mul t x y).1 ≫ a = _
    apply hg₂.hom_ext
    · rw [Category.assoc, ha₁, ← Category.assoc, hmul₁, hmul, hmul₂]
      exact mul_fst_congr' _ rfl (by simp [E, ha₁]) (by simp [E, ha₁])
    · rw [Category.assoc, ha₂, (v₁.L.mul t x y).2, (v₂.L.mul t _ _).2]
  · intro i
    show (v₁.P i).1 ≫ a = (v₂.P i).1
    apply hg₂.hom_ext
    · rw [Category.assoc, ha₁, ← Category.assoc, hP₁, Category.assoc, hP, hP₂]
    · rw [Category.assoc, ha₂, (v₁.P i).2, (v₂.P i).2]
  · intro s'
    obtain ⟨U, hsU, ⟨φU⟩⟩ := hpol ((Spec.map (CommRingCat.ofHom φ)).base s')
    refine ⟨Spec.map (CommRingCat.ofHom φ) ⁻¹ᵁ U, hsU, ?_⟩
    set V' := v₁.f ⁻¹ᵁ (Spec.map (CommRingCat.ofHom φ) ⁻¹ᵁ U) with hV'
    have hle : V' ≤ g₁ ⁻¹ᵁ (u₁.f ⁻¹ᵁ U) := by
      rw [hV', ← Scheme.Hom.comp_preimage, ← Scheme.Hom.comp_preimage, hg₁.w]
    let ε := g₁.resLE (u₁.f ⁻¹ᵁ U) V' hle
    have hε : ε ≫ (u₁.f ⁻¹ᵁ U).ι = V'.ι ≫ g₁ := Scheme.Hom.resLE_comp_ι _ _
    show Nonempty ((Scheme.Modules.pullback V'.ι).obj ((Scheme.Modules.pullback a).obj v₂.pol) ≅
      (Scheme.Modules.pullback V'.ι).obj v₁.pol)
    exact ⟨(Scheme.Modules.pullback V'.ι).mapIso
        ((Scheme.Modules.pullback a).mapIso φ₂.symm ≪≫ (pbCompObj a g₂ u₂.pol).symm ≪≫
          (Scheme.Modules.pullbackCongr ha₁).app u₂.pol ≪≫ pbCompObj g₁ e.hom u₂.pol) ≪≫
      (pbCompObj V'.ι g₁ _).symm ≪≫ transportIso _ _ ε hε φU ≪≫ pbCompObj V'.ι g₁ _ ≪≫
      (Scheme.Modules.pullback V'.ι).mapIso φ₁⟩
