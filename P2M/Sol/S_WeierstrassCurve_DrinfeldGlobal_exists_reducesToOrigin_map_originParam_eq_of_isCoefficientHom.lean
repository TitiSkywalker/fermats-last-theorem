import Mathlib.AlgebraicGeometry.ProjectiveSpectrum.Functor
import Mathlib.RingTheory.FormalGroup.Basic
import Mathlib
import Definitions.Def_WeierstrassCurve_ProjModel
import Definitions.Def_WeierstrassCurve_DrinfeldBasisGlobal
import Definitions.Def_WeierstrassCurve_SectionAtOrigin
import Definitions.Def_WeierstrassCurve_DrinfeldTransportPin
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
namespace P2MW.S_WeierstrassCurve_DrinfeldGlobal_exists_reducesToOrigin_map_originParam_eq_of_isCoefficientHom

set_option autoImplicit false

universe u

open AlgebraicGeometry CategoryTheory WeierstrassProjModel WeierstrassCurve.DrinfeldGlobal IsLocalRing FormalGroup

attribute [local instance] MvPolynomial.gradedAlgebra

namespace BCOAux
open HomogeneousLocalization

section AwayCongr

variable {A : Type u} {σ : Type*} [CommRing A] [SetLike σ A] [AddSubgroupClass σ A]
  (𝒜 : ℕ → σ) [GradedRing 𝒜]

noncomputable def awayCongr {s s' : A} (e : s = s') : Away 𝒜 s ≃+* Away 𝒜 s' := by
  subst e; exact RingEquiv.refl _

lemma awayCongr_mk {s s' : A} (e : s = s') {d : ℕ} (hs : s ∈ 𝒜 d) (hs' : s' ∈ 𝒜 d) (n : ℕ) (x : A)
    (hx : x ∈ 𝒜 (n • d)) :
    awayCongr 𝒜 e (Away.mk 𝒜 hs n x hx) = Away.mk 𝒜 hs' n x hx := by
  subst e; rfl

lemma awayι_eq_specMap_awayCongr_comp {s s' : A} (e : s = s') {i : ℕ} (hs : s ∈ 𝒜 i) (hs' : s' ∈ 𝒜 i)
    (hi : 0 < i) :
    Proj.awayι 𝒜 s' hs' hi =
      Spec.map (CommRingCat.ofHom (awayCongr 𝒜 e).toRingHom) ≫ Proj.awayι 𝒜 s hs hi := by
  subst e
  have : (awayCongr 𝒜 (rfl : s = s)).toRingHom = RingHom.id _ := rfl
  rw [this, CommRingCat.ofHom_id, Spec.map_id, Category.id_comp]

end AwayCongr

end BCOAux

open BCOAux HomogeneousLocalization in
set_option maxHeartbeats 3200000 in
theorem solution
    {T T' : Type u} [CommRing T] [CommRing T'] (W : WeierstrassCurve T) (f : T →+* T')
    (φ : projModelGradingCR W →+*ᵍ projModelGradingCR (W.map f))
    (hφ : HomogeneousIdeal.irrelevant (projModelGradingCR (W.map f)) ≤
      (HomogeneousIdeal.irrelevant (projModelGradingCR W)).map φ)
    (hcoef : IsCoefficientHom W f φ)
    (P : Section W) (χ : OriginChartRing W →+* T) (I : Ideal T) (hP : ReducesToOrigin P χ I)
    (P' : Section (W.map f))
    (hP' : P'.1 ≫ Proj.map φ hφ = Spec.map (CommRingCat.ofHom f) ≫ P.1) :
    ∃ χ' : OriginChartRing (W.map f) →+* T',
      ReducesToOrigin P' χ' (I.map f) ∧ originParam χ' = f (originParam χ) ∧ originW χ' = f (originW χ) := by
  classical
  obtain ⟨hsec, hzI, hwI⟩ := hP

  have hY : coord W 1 ∈ projModelGradingCR W 1 := coord_mem W 1
  have hY' : coord (W.map f) 1 ∈ projModelGradingCR (W.map f) 1 := coord_mem (W.map f) 1
  have e : φ (coord W 1) = coord (W.map f) 1 := hcoef.2 1
  have hφY : φ (coord W 1) ∈ projModelGradingCR (W.map f) 1 := φ.2 hY

  have hrange : Set.range P'.1.base ⊆ Set.range (originChartι (W.map f)).base := by
    rintro _ ⟨x, rfl⟩
    have hopen : Set.range (originChartι (W.map f)).base =
        ((Proj.basicOpen (projModelGradingCR (W.map f)) (coord (W.map f) 1)) : Set _) := by
      rw [← Scheme.Hom.coe_opensRange, Proj.opensRange_awayι]
    rw [hopen]

    have h1 : (Proj.map φ hφ).base (P'.1.base x) ∈ (Proj.basicOpen (projModelGradingCR W) (coord W 1) : Set _) := by
      have h2 : (Proj.map φ hφ).base (P'.1.base x) = P.1.base ((Spec.map (CommRingCat.ofHom f)).base x) := by
        change (P'.1 ≫ Proj.map φ hφ).base x = (Spec.map (CommRingCat.ofHom f) ≫ P.1).base x
        rw [hP']
      rw [h2, hsec]
      change ((Spec.map (CommRingCat.ofHom χ) ≫ originChartι W).base ((Spec.map (CommRingCat.ofHom f)).base x)) ∈ _
      have : Set.range (originChartι W).base = ((Proj.basicOpen (projModelGradingCR W) (coord W 1)) : Set _) := by
        rw [← Scheme.Hom.coe_opensRange, Proj.opensRange_awayι]
      rw [← this]
      exact ⟨(Spec.map (CommRingCat.ofHom χ)).base ((Spec.map (CommRingCat.ofHom f)).base x), rfl⟩
    have h3 : P'.1.base x ∈ (Proj.map φ hφ ⁻¹ᵁ Proj.basicOpen (projModelGradingCR W) (coord W 1) : Set _) := h1
    rw [Proj.map_preimage_basicOpen, e] at h3
    exact h3
  let g : Spec (CommRingCat.of T') ⟶ Spec (CommRingCat.of (OriginChartRing (W.map f))) :=
    IsOpenImmersion.lift (originChartι (W.map f)) P'.1 hrange
  have hg : g ≫ originChartι (W.map f) = P'.1 := IsOpenImmersion.lift_fac _ _ hrange

  let χ' : OriginChartRing (W.map f) →+* T' :=
    ((Scheme.ΓSpecIso (CommRingCat.of T')).hom.hom.comp g.appTop.hom).comp
      (Scheme.ΓSpecIso (CommRingCat.of (OriginChartRing (W.map f)))).inv.hom
  have hχ' : Spec.map (CommRingCat.ofHom χ') = g := by
    change Spec.map ((Scheme.ΓSpecIso (CommRingCat.of (OriginChartRing (W.map f)))).inv ≫ g.appTop ≫
      (Scheme.ΓSpecIso (CommRingCat.of T')).hom) = g
    rw [Spec.map_comp, Spec.map_comp, ← Scheme.isoSpec_Spec_inv, ← Scheme.isoSpec_Spec_hom,
      Category.assoc, Scheme.isoSpec_inv_naturality, Iso.hom_inv_id_assoc]
  have hsec' : IsOriginChartSection P' χ' := by
    unfold IsOriginChartSection; rw [hχ', hg]

  have key : χ'.comp ((awayCongr (projModelGradingCR (W.map f)) e).toRingHom.comp
      (Away.map φ (coord W 1))) = f.comp χ := by
    have h1 : Spec.map (CommRingCat.ofHom (χ'.comp ((awayCongr (projModelGradingCR (W.map f)) e).toRingHom.comp
        (Away.map φ (coord W 1))))) ≫ originChartι W =
        Spec.map (CommRingCat.ofHom (f.comp χ)) ≫ originChartι W := by
      simp only [CommRingCat.ofHom_comp, Spec.map_comp, Category.assoc]
      change Spec.map (CommRingCat.ofHom χ') ≫
          (Spec.map (CommRingCat.ofHom (awayCongr (projModelGradingCR (W.map f)) e).toRingHom) ≫
          (Spec.map (CommRingCat.ofHom (Away.map φ (coord W 1))) ≫
            Proj.awayι (projModelGradingCR W) (coord W 1) hY one_pos)) =
        Spec.map (CommRingCat.ofHom f) ≫ (Spec.map (CommRingCat.ofHom χ) ≫ originChartι W)
      rw [← Proj.awayι_comp_map φ hφ one_pos (coord W 1) hY, ← Category.assoc (Spec.map _) (Proj.awayι _ _ _ _),
        ← awayι_eq_specMap_awayCongr_comp (projModelGradingCR (W.map f)) e hφY hY' one_pos]
      change Spec.map (CommRingCat.ofHom χ') ≫ (originChartι (W.map f) ≫ Proj.map φ hφ) =
        Spec.map (CommRingCat.ofHom f) ≫ (Spec.map (CommRingCat.ofHom χ) ≫ originChartι W)
      rw [← Category.assoc]
      have hs' : P'.1 = Spec.map (CommRingCat.ofHom χ') ≫ originChartι (W.map f) := hsec'
      rw [← hs', ← hsec, hP']
    have h2 := (cancel_mono (originChartι W)).mp h1
    have h3 := Spec.map_injective h2
    exact congrArg CommRingCat.Hom.hom h3

  have hmapi : ∀ (i : Fin 3) (hi : coord W i ∈ projModelGradingCR W (1 • 1))
      (hi' : coord (W.map f) i ∈ projModelGradingCR (W.map f) (1 • 1)),
      ((awayCongr (projModelGradingCR (W.map f)) e).toRingHom.comp (Away.map φ (coord W 1)))
        (Away.mk (projModelGradingCR W) hY 1 (coord W i) hi) =
      Away.mk (projModelGradingCR (W.map f)) hY' 1 (coord (W.map f) i) hi' := by
    intro i hi hi'
    rw [RingHom.comp_apply, Away.map_mk, RingEquiv.toRingHom_eq_coe, RingEquiv.coe_toRingHom,
      awayCongr_mk _ e (φ.2 hY) hY']
    apply val_injective
    rw [Away.val_mk, Away.val_mk]
    congr 1
    exact hcoef.2 i
  have hmapx : ((awayCongr (projModelGradingCR (W.map f)) e).toRingHom.comp (Away.map φ (coord W 1))) (xOverY W) =
      xOverY (W.map f) := hmapi 0 _ _
  have hmapz : ((awayCongr (projModelGradingCR (W.map f)) e).toRingHom.comp (Away.map φ (coord W 1))) (zOverY W) =
      zOverY (W.map f) := hmapi 2 _ _
  have hx : χ' (xOverY (W.map f)) = f (χ (xOverY W)) := by
    have := RingHom.congr_fun key (xOverY W)
    rw [RingHom.comp_apply, hmapx, RingHom.comp_apply] at this
    exact this
  have hz : χ' (zOverY (W.map f)) = f (χ (zOverY W)) := by
    have := RingHom.congr_fun key (zOverY W)
    rw [RingHom.comp_apply, hmapz, RingHom.comp_apply] at this
    exact this
  have hparam : originParam χ' = f (originParam χ) := by
    simp only [originParam, hx, map_neg]
  have hw : originW χ' = f (originW χ) := by
    simp only [originW, hz, map_neg]
  exact ⟨χ', ⟨hsec', hparam ▸ Ideal.mem_map_of_mem f hzI, hw ▸ Ideal.mem_map_of_mem f hwI⟩, hparam, hw⟩
