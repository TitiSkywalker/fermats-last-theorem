import Mathlib.Algebra.Category.GrpWithZero
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.NumberTheory.LocalField.Basic
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.Tactic.Monotonicity.Lemmas
import Mathlib.Topology.Category.Compactum
import Mathlib
import Definitions.Def_AlgebraicGeometry_RelativeGroupLaw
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
namespace P2MW.S_GoodReductionJacobian_RelativeGroupLaw_exists_differentiableOn_appLE_one_of_analyticChart

set_option autoImplicit false

open CategoryTheory AlgebraicGeometry NeronModelInfra GoodReductionJacobian Topology
open Filter Set

namespace UnitHol16

theorem top_le_iff {X : Scheme.{0}} (p : Spec (CommRingCat.of ℂ) ⟶ X) (U : X.Opens) :
    ⊤ ≤ p ⁻¹ᵁ U ↔ p.base (IsLocalRing.closedPoint ℂ) ∈ U := by
  constructor
  · intro h
    exact h (Set.mem_univ _)
  · intro h
    rw [Scheme.preimage_eq_top_of_closedPoint_mem p h]

theorem preimage_comp' {X Y Z : Scheme.{0}} (p : X ⟶ Y) (q : Y ⟶ Z) (U : Z.Opens) :
    (p ≫ q) ⁻¹ᵁ U = p ⁻¹ᵁ (q ⁻¹ᵁ U) := rfl

theorem appLE_congr_pt {X Y : Scheme.{0}} {p q : X ⟶ Y} (hpq : p = q) (U : Y.Opens)
    (hp : ⊤ ≤ p ⁻¹ᵁ U) (hq : ⊤ ≤ q ⁻¹ᵁ U) (φ : Γ(Y, U)) :
    p.appLE U ⊤ hp φ = q.appLE U ⊤ hq φ := by
  subst hpq; rfl

theorem appLE_app {X Y Z : Scheme.{0}} (p : X ⟶ Y) (μ : Y ⟶ Z) (U : Z.Opens)
    (h : ⊤ ≤ p ⁻¹ᵁ (μ ⁻¹ᵁ U)) (h' : ⊤ ≤ (p ≫ μ) ⁻¹ᵁ U) (φ : Γ(Z, U)) :
    p.appLE (μ ⁻¹ᵁ U) ⊤ h (μ.app U φ) = (p ≫ μ).appLE U ⊤ h' φ := by
  rw [Scheme.Hom.app_eq_appLE]
  rw [← Scheme.Hom.appLE_comp_appLE p μ U (μ ⁻¹ᵁ U) ⊤ le_rfl h]
  rfl

theorem eval_eq_appLE {X : Scheme.{0}} (p : Spec (CommRingCat.of ℂ) ⟶ X) (U : X.Opens)
    (h : ⊤ ≤ p ⁻¹ᵁ U) (b : Γ(X, U)) :
    (Scheme.stalkClosedPointTo p).hom ((X.presheaf.germ U _ ((top_le_iff p U).1 h)).hom b) =
      (Scheme.ΓSpecIso (CommRingCat.of ℂ)).hom ((p.appLE U ⊤ h) b) := by
  have key := Scheme.germ_stalkClosedPointTo p U ((top_le_iff p U).1 h)
  have hk := congrArg (fun φ => φ.hom b) key
  simp only [CommRingCat.hom_comp, RingHom.coe_comp, Function.comp_apply] at hk
  rw [hk]
  simp only [Iso.trans_hom, Functor.mapIso_hom, Iso.op_hom, eqToIso.hom, CommRingCat.hom_comp,
    RingHom.coe_comp, Function.comp_apply, Scheme.Hom.appLE]
  rfl

theorem eval_global {Sc : Type} [CommRing Sc] (σ : Sc →+* ℂ) (b : Γ(Spec (CommRingCat.of Sc), ⊤)) :
    (Scheme.stalkClosedPointTo (Spec.map (CommRingCat.ofHom σ))).hom
        (((Spec (CommRingCat.of Sc)).presheaf.germ ⊤ _ trivial).hom b) =
      σ ((Scheme.ΓSpecIso (CommRingCat.of Sc)).hom b) := by
  have := congrArg (fun k => k.hom b) (Scheme.germ_stalkClosedPointTo_Spec (CommRingCat.ofHom σ))
  simp only [CommRingCat.hom_comp, RingHom.coe_comp, Function.comp_apply, CommRingCat.hom_ofHom] at this
  exact this

end UnitHol16

open UnitHol16 in
theorem solution
    (Sc : Type) [CommRing Sc] [IsDomain Sc] [Algebra ℂ Sc] [Algebra.FiniteType ℂ Sc]
    (hSc : Algebra.Smooth ℂ Sc) (hΩ : Module.rank Sc (KaehlerDifferential ℂ Sc) = 1)
    (t : Sc) (σ₀ : Sc →ₐ[ℂ] ℂ) (r : ℝ) (𝒰 : Set (Sc →ₐ[ℂ] ℂ)) (hr : 0 < r) (hσ₀ : σ₀ ∈ 𝒰)
    (hbij : Set.BijOn (fun σ : Sc →ₐ[ℂ] ℂ => σ t) 𝒰 (Metric.ball (σ₀ t) r))
    (hhol : ∀ s : Sc, ∃ F : ℂ → ℂ, DifferentiableOn ℂ F (Metric.ball (σ₀ t) r) ∧ ∀ σ ∈ 𝒰, σ s = F (σ t))
    {G : Scheme.{0}} {f : G ⟶ Spec (CommRingCat.of Sc)} (L : RelativeGroupLaw Sc f)
    (σ₁ : Sc →ₐ[ℂ] ℂ) (hσ₁ : σ₁ ∈ 𝒰)
    (V : G.Opens) (h1V : ⊤ ≤ (L.one (Spec.map (CommRingCat.ofHom σ₁.toRingHom))).1 ⁻¹ᵁ V) (φ : Γ(G, V)) :
    ∃ (ε : ℝ) (F : ℂ → ℂ), 0 < ε ∧ Metric.ball (σ₁ t) ε ⊆ Metric.ball (σ₀ t) r ∧
      DifferentiableOn ℂ F (Metric.ball (σ₁ t) ε) ∧
      ∀ σ ∈ 𝒰, σ t ∈ Metric.ball (σ₁ t) ε →
        ∃ h : ⊤ ≤ (L.one (Spec.map (CommRingCat.ofHom σ.toRingHom))).1 ⁻¹ᵁ V,
          F (σ t) = (Scheme.ΓSpecIso (CommRingCat.of ℂ)).hom
            (((L.one (Spec.map (CommRingCat.ofHom σ.toRingHom))).1.appLE V ⊤ h) φ) := by
  classical

  let e : (Spec (CommRingCat.of Sc)) ⟶ G := (L.one (𝟙 (Spec (CommRingCat.of Sc)))).1
  have he1 : ∀ σ : Sc →ₐ[ℂ] ℂ,
      (L.one (Spec.map (CommRingCat.ofHom σ.toRingHom))).1 = (Spec.map (CommRingCat.ofHom σ.toRingHom)) ≫ e := by
    intro σ
    have := congrArg Subtype.val
      (L.one_natural (𝟙 (Spec (CommRingCat.of Sc))) (Spec.map (CommRingCat.ofHom σ.toRingHom)) (Spec.map (CommRingCat.ofHom σ.toRingHom)) (Category.comp_id _))
    rw [GoodReductionJacobian.schemeHomOverComp_coe] at this
    exact this.symm

  let pt : (Sc →ₐ[ℂ] ℂ) → ↥(Spec (CommRingCat.of Sc)) := fun σ => (Spec.map (CommRingCat.ofHom σ.toRingHom)).base (IsLocalRing.closedPoint ℂ)
  have hx₁ : pt σ₁ ∈ e ⁻¹ᵁ V := by
    have h1 := (top_le_iff _ _).1 h1V
    rw [he1 σ₁] at h1
    exact h1

  obtain ⟨h, hle, hx₁h⟩ := (isAffineOpen_top (Spec (CommRingCat.of Sc))).exists_basicOpen_le ⟨pt σ₁, hx₁⟩ (Set.mem_univ _)

  haveI := (isAffineOpen_top (Spec (CommRingCat.of Sc))).isLocalization_basicOpen h
  let ψ : Γ((Spec (CommRingCat.of Sc)), (Spec (CommRingCat.of Sc)).basicOpen h) :=
    (((Spec (CommRingCat.of Sc))).presheaf.map (homOfLE hle).op).hom (e.app V φ)
  obtain ⟨⟨a, ⟨hn, n, rfl⟩⟩, hψ⟩ := IsLocalization.surj (Submonoid.powers h) ψ
  have halg : ∀ b : Γ((Spec (CommRingCat.of Sc)), ⊤),
      algebraMap Γ((Spec (CommRingCat.of Sc)), ⊤) Γ((Spec (CommRingCat.of Sc)), (Spec (CommRingCat.of Sc)).basicOpen h) b =
        (((Spec (CommRingCat.of Sc))).presheaf.map (homOfLE ((Spec (CommRingCat.of Sc)).basicOpen_le h)).op).hom b := fun b => rfl

  obtain ⟨Fh, hFh, hFhσ⟩ := hhol ((Scheme.ΓSpecIso (CommRingCat.of Sc)).hom h)
  obtain ⟨Fa, hFa, hFaσ⟩ := hhol ((Scheme.ΓSpecIso (CommRingCat.of Sc)).hom a)

  have hmemD : ∀ σ : Sc →ₐ[ℂ] ℂ, pt σ ∈ (Spec (CommRingCat.of Sc)).basicOpen h ↔
      σ ((Scheme.ΓSpecIso (CommRingCat.of Sc)).hom h) ≠ 0 := by
    intro σ
    rw [Scheme.mem_basicOpen_top]
    rw [← isUnit_map_iff (Scheme.stalkClosedPointTo (Spec.map (CommRingCat.ofHom σ.toRingHom))).hom, ← isUnit_iff_ne_zero]
    have := eval_global σ.toRingHom h
    rw [this]
    rfl

  have hz₁ : σ₁ t ∈ Metric.ball (σ₀ t) r := hbij.mapsTo hσ₁
  have hh₁ : Fh (σ₁ t) ≠ 0 := by
    rw [← hFhσ σ₁ hσ₁]; exact (hmemD σ₁).1 hx₁h
  have hcont : ContinuousAt Fh (σ₁ t) :=
    (hFh.continuousOn.continuousWithinAt hz₁).continuousAt (Metric.isOpen_ball.mem_nhds hz₁)
  have hev : ∀ᶠ z in 𝓝 (σ₁ t), z ∈ Metric.ball (σ₀ t) r ∧ Fh z ≠ 0 :=
    Filter.Eventually.and (Metric.isOpen_ball.mem_nhds hz₁) (hcont.eventually_ne hh₁)
  obtain ⟨ε, hε, hεsub⟩ := Metric.eventually_nhds_iff_ball.1 hev
  refine ⟨ε, fun z => Fa z / Fh z ^ n, hε, fun z hz => (hεsub z hz).1, ?_, ?_⟩
  · exact (hFa.mono fun z hz => (hεsub z hz).1).div ((hFh.mono fun z hz => (hεsub z hz).1).pow n)
      (fun z hz => pow_ne_zero _ (hεsub z hz).2)
  · intro σ hσ hz
    have hσh : σ ((Scheme.ΓSpecIso (CommRingCat.of Sc)).hom h) ≠ 0 := by
      rw [hFhσ σ hσ]; exact (hεsub _ hz).2
    have hxD : pt σ ∈ (Spec (CommRingCat.of Sc)).basicOpen h := (hmemD σ).2 hσh
    have hxW : pt σ ∈ e ⁻¹ᵁ V := hle hxD
    have hW : ⊤ ≤ (Spec.map (CommRingCat.ofHom σ.toRingHom)) ⁻¹ᵁ (e ⁻¹ᵁ V) := (top_le_iff _ _).2 hxW
    have hD : ⊤ ≤ (Spec.map (CommRingCat.ofHom σ.toRingHom)) ⁻¹ᵁ ((Spec (CommRingCat.of Sc)).basicOpen h) := (top_le_iff _ _).2 hxD
    have hmem' : ⊤ ≤ ((Spec.map (CommRingCat.ofHom σ.toRingHom)) ≫ e) ⁻¹ᵁ V := by rw [preimage_comp']; exact hW
    have hmem : ⊤ ≤ (L.one (Spec.map (CommRingCat.ofHom σ.toRingHom))).1 ⁻¹ᵁ V := by rw [he1 σ]; exact hmem'
    refine ⟨hmem, ?_⟩

    set ev := (Scheme.stalkClosedPointTo (Spec.map (CommRingCat.ofHom σ.toRingHom))).hom with hev_def

    have step1 : (Scheme.ΓSpecIso (CommRingCat.of ℂ)).hom (((L.one (Spec.map (CommRingCat.ofHom σ.toRingHom))).1.appLE V ⊤ hmem) φ) =
        ev ((((Spec (CommRingCat.of Sc))).presheaf.germ (e ⁻¹ᵁ V) _ ((top_le_iff _ _).1 hW)).hom (e.app V φ)) := by
      rw [hev_def, eval_eq_appLE (Spec.map (CommRingCat.ofHom σ.toRingHom)) (e ⁻¹ᵁ V) hW (e.app V φ), appLE_app _ e V hW hmem' φ]
      congr 1
      exact appLE_congr_pt (he1 σ) V hmem hmem' φ

    have step2 : (((Spec (CommRingCat.of Sc))).presheaf.germ (e ⁻¹ᵁ V) _ ((top_le_iff _ _).1 hW)).hom (e.app V φ) =
        (((Spec (CommRingCat.of Sc))).presheaf.germ ((Spec (CommRingCat.of Sc)).basicOpen h) _ hxD).hom ψ :=
      (TopCat.Presheaf.germ_res_apply (Spec (CommRingCat.of Sc)).presheaf (homOfLE hle) (pt σ) hxD (e.app V φ)).symm

    have hres : ∀ b : Γ((Spec (CommRingCat.of Sc)), ⊤),
        ev ((((Spec (CommRingCat.of Sc))).presheaf.germ ((Spec (CommRingCat.of Sc)).basicOpen h) _ hxD).hom
          (algebraMap Γ((Spec (CommRingCat.of Sc)), ⊤) Γ((Spec (CommRingCat.of Sc)), (Spec (CommRingCat.of Sc)).basicOpen h) b)) =
        σ ((Scheme.ΓSpecIso (CommRingCat.of Sc)).hom b) := by
      intro b
      rw [halg b, hev_def]
      exact (congrArg (Scheme.stalkClosedPointTo (Spec.map (CommRingCat.ofHom σ.toRingHom))).hom
        (TopCat.Presheaf.germ_res_apply (Spec (CommRingCat.of Sc)).presheaf
          (homOfLE ((Spec (CommRingCat.of Sc)).basicOpen_le h)) (pt σ) hxD b)).trans (eval_global σ.toRingHom b)
    have step3 : ev ((((Spec (CommRingCat.of Sc))).presheaf.germ ((Spec (CommRingCat.of Sc)).basicOpen h) _ hxD).hom ψ) *
        σ ((Scheme.ΓSpecIso (CommRingCat.of Sc)).hom h) ^ n = σ ((Scheme.ΓSpecIso (CommRingCat.of Sc)).hom a) := by
      have := congrArg (fun q => ev ((((Spec (CommRingCat.of Sc))).presheaf.germ ((Spec (CommRingCat.of Sc)).basicOpen h) _ hxD).hom q)) hψ
      simp only [map_mul, map_pow] at this
      rw [hres, hres] at this
      exact this

    rw [step1, step2]
    show Fa (σ t) / Fh (σ t) ^ n = _
    rw [← hFaσ σ hσ, ← hFhσ σ hσ, div_eq_iff (pow_ne_zero _ hσh)]
    exact step3.symm
