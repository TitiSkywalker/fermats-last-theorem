import Mathlib.AlgebraicGeometry.Group.Affine
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.RingTheory.Bialgebra.MonoidAlgebra
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib
import Definitions.Def_AlgebraicGeometry_SplitTorusMu
import Definitions.Def_GoodReductionJacobian_RelativeGroupLawBaseChange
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
namespace P2MW.S_AlgebraicGeometry_SplitTorus_exists_conj_muHom_baseChange

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra GoodReductionJacobian AlgebraicGeometry.SplitTorus IsLocalRing

set_option maxHeartbeats 3200000 in
theorem solution
    {R₀ : Type u} [CommRing R₀] {A : Type u} [CommRing A] [IsLocalRing A]
    (σ : Spec (CommRingCat.of A) ⟶ Spec (CommRingCat.of R₀))
    (s : A ≃+* A) (hs : Spec.map (CommRingCat.ofHom s.toRingHom) ≫ σ = σ)
    (sbar : ResidueField A →+* ResidueField A) (hsbar : sbar.comp (residue A) = (residue A).comp s.toRingHom)
    {G : Scheme.{u}} (g : G ⟶ Spec (CommRingCat.of R₀)) (L : RelativeGroupLaw R₀ g)
    (t m : ℕ) (ι : SchemeHomOver (muStr A t m) (RelativeGroupLaw.baseChangeStr σ g)) :
    ∃ ι' : SchemeHomOver (muStr A t m) (RelativeGroupLaw.baseChangeStr σ g),
      ι'.1 ≫ pullback.fst g σ = muBaseChange s.toRingHom t m ≫ ι.1 ≫ pullback.fst g σ ∧
      ((∀ (S : Type u) [CommRing S] [Algebra A S] (χ χ' : WithConv (muCoord A t m →ₐ[A] S)),
          NeronModelInfra.schemeHomOverComp (muPt A S t m (χ * χ').ofConv) ι =
            (L.baseChange σ).mul _ (NeronModelInfra.schemeHomOverComp (muPt A S t m χ.ofConv) ι)
              (NeronModelInfra.schemeHomOverComp (muPt A S t m χ'.ofConv) ι)) →
        ∀ (S : Type u) [CommRing S] [Algebra A S] (χ χ' : WithConv (muCoord A t m →ₐ[A] S)),
          NeronModelInfra.schemeHomOverComp (muPt A S t m (χ * χ').ofConv) ι' =
            (L.baseChange σ).mul _ (NeronModelInfra.schemeHomOverComp (muPt A S t m χ.ofConv) ι')
              (NeronModelInfra.schemeHomOverComp (muPt A S t m χ'.ofConv) ι')) ∧
      (IsClosedImmersion ι.1 → IsClosedImmersion ι'.1) ∧
      muBaseChange (residue A) t m ≫ ι'.1 ≫ pullback.fst g σ =
        muBaseChange sbar t m ≫ muBaseChange (residue A) t m ≫ ι.1 ≫ pullback.fst g σ := by
  classical

  have hmu : ∀ {B C D : Type u} [CommRing B] [CommRing C] [CommRing D] (e₁ : B →+* C) (e₂ : C →+* D),
      muBaseChange e₂ t m ≫ muBaseChange e₁ t m = muBaseChange (e₂.comp e₁) t m := by
    intro B C D _ _ _ e₁ e₂
    simp only [muBaseChange, ← Spec.map_comp, ← CommRingCat.ofHom_comp]
    congr 2
    refine AddMonoidAlgebra.ringHom_ext (fun b => ?_) (fun v => ?_) <;> simp [AddMonoidAlgebra.mapRingHom]
  have hmu_id : ∀ {B : Type u} [CommRing B], muBaseChange (RingHom.id B) t m = 𝟙 _ := by
    intro B _
    simp only [muBaseChange, ← Spec.map_id, ← CommRingCat.ofHom_id]
    congr 2
    refine AddMonoidAlgebra.ringHom_ext (fun b => ?_) (fun v => ?_) <;> simp [AddMonoidAlgebra.mapRingHom]
  have hss : s.toRingHom.comp s.symm.toRingHom = RingHom.id A := by ext a; simp
  have hss' : s.symm.toRingHom.comp s.toRingHom = RingHom.id A := by ext a; simp

  have hTstr : muBaseChange s.toRingHom t m ≫ muStr A t m =
      muStr A t m ≫ Spec.map (CommRingCat.ofHom s.toRingHom) := by
    simp only [muBaseChange, muStr, ← Spec.map_comp, ← CommRingCat.ofHom_comp]
    congr 2
    refine RingHom.ext fun a => ?_
    simp [AddMonoidAlgebra.mapRingHom]

  have hcompat : (muBaseChange s.toRingHom t m ≫ ι.1 ≫ pullback.fst g σ) ≫ g = muStr A t m ≫ σ := by
    rw [Category.assoc, Category.assoc, pullback.condition, ← Category.assoc ι.1, ι.2, ← Category.assoc, hTstr,
      Category.assoc, hs]
  let ι'₁ : muScheme A t m ⟶ pullback g σ :=
    pullback.lift (muBaseChange s.toRingHom t m ≫ ι.1 ≫ pullback.fst g σ) (muStr A t m) hcompat
  have hι'fst : ι'₁ ≫ pullback.fst g σ = muBaseChange s.toRingHom t m ≫ ι.1 ≫ pullback.fst g σ := pullback.lift_fst _ _ _
  have hι'snd : ι'₁ ≫ pullback.snd g σ = muStr A t m := pullback.lift_snd _ _ _
  refine ⟨⟨ι'₁, hι'snd⟩, hι'fst, ?_, ?_, ?_⟩
  ·
    intro hι S _ instS χ χ'

    have hgl : ∀ (S₁ : Type u) [CommRing S₁] [Algebra A S₁] (φ ψ : WithConv (muCoord A t m →ₐ[A] S₁)) (v : Fin t → ZMod m),
        (φ * ψ).ofConv (AddMonoidAlgebra.single v 1) =
          φ.ofConv (AddMonoidAlgebra.single v 1) * ψ.ofConv (AddMonoidAlgebra.single v 1) := by
      intro S₁ _ _ φ ψ v
      rw [AlgHom.convMul_def]
      simp [AddMonoidAlgebra.comul_single, Algebra.TensorProduct.lmul'_apply_tmul]

    have mul_cast : ∀ {T : Scheme.{u}} {t₁ t₂ : T ⟶ Spec (CommRingCat.of R₀)} (h : t₁ = t₂)
        (x y : SchemeHomOver t₁ g),
        (L.mul t₁ x y).1 = (L.mul t₂ ⟨x.1, x.2.trans h⟩ ⟨y.1, y.2.trans h⟩).1 := by
      intro T t₁ t₂ h x y; subst h; rfl

    set MR : muCoord A t m →+* muCoord A t m := AddMonoidAlgebra.mapRingHom (Fin t → ZMod m) s.toRingHom with hMR
    set a₀ : A →+* S := algebraMap A S with ha₀
    set ρ₁ : muCoord A t m →+* S := χ.ofConv.toRingHom with hρ₁
    set ρ₂ : muCoord A t m →+* S := χ'.ofConv.toRingHom with hρ₂
    set ρ₁₂ : muCoord A t m →+* S := (χ * χ').ofConv.toRingHom with hρ₁₂
    have hc₁ : ρ₁.comp (algebraMap A (muCoord A t m)) = a₀ := χ.ofConv.comp_algebraMap
    have hc₂ : ρ₂.comp (algebraMap A (muCoord A t m)) = a₀ := χ'.ofConv.comp_algebraMap
    have hc₁₂ : ρ₁₂.comp (algebraMap A (muCoord A t m)) = a₀ := (χ * χ').ofConv.comp_algebraMap
    have hv : ∀ v : Fin t → ZMod m,
        ρ₁₂ (AddMonoidAlgebra.single v 1) = ρ₁ (AddMonoidAlgebra.single v 1) * ρ₂ (AddMonoidAlgebra.single v 1) :=
      fun v => hgl S χ χ' v
    have hMRalg : ∀ a : A, MR (algebraMap A (muCoord A t m) a) = algebraMap A (muCoord A t m) (s a) := by
      intro a; simp [hMR, AddMonoidAlgebra.mapRingHom, AddMonoidAlgebra.coe_algebraMap]
    have hMRv : ∀ v : Fin t → ZMod m, MR (AddMonoidAlgebra.single v 1) = AddMonoidAlgebra.single v 1 := by
      intro v; simp [hMR, AddMonoidAlgebra.mapRingHom]
    have hTpt : ∀ (φ : muCoord A t m →+* S),
        Spec.map (CommRingCat.ofHom φ) ≫ muBaseChange s.toRingHom t m = Spec.map (CommRingCat.ofHom (φ.comp MR)) := by
      intro φ
      simp only [hMR, muBaseChange, ← Spec.map_comp, ← CommRingCat.ofHom_comp]
    have htS : Spec.map (CommRingCat.ofHom (a₀.comp s.toRingHom)) ≫ σ = Spec.map (CommRingCat.ofHom a₀) ≫ σ := by
      rw [CommRingCat.ofHom_comp, Spec.map_comp, Category.assoc, hs]

    apply Subtype.ext
    apply pullback.hom_ext
    swap
    · rw [NeronModelInfra.schemeHomOverComp_coe, Category.assoc]
      erw [hι'snd]
      rw [RelativeGroupLaw.baseChange_mul, RelativeGroupLaw.baseChangePointOfBase_coe, pullback.lift_snd]
      exact (muPt A S t m (χ * χ').ofConv).2
    rw [NeronModelInfra.schemeHomOverComp_coe, Category.assoc]
    erw [hι'fst]
    rw [RelativeGroupLaw.baseChange_mul, RelativeGroupLaw.baseChangePointOfBase_coe, pullback.lift_fst]

    have hpt : ∀ (φ : WithConv (muCoord A t m →ₐ[A] S)),
        (RelativeGroupLaw.baseChangePointToBase σ
            (NeronModelInfra.schemeHomOverComp (muPt A S t m φ.ofConv) ⟨ι'₁, hι'snd⟩)).1 =
          Spec.map (CommRingCat.ofHom (φ.ofConv.toRingHom.comp MR)) ≫ ι.1 ≫ pullback.fst g σ := by
      intro φ
      rw [RelativeGroupLaw.baseChangePointToBase_coe, NeronModelInfra.schemeHomOverComp_coe, Category.assoc]
      erw [hι'fst]
      rw [← Category.assoc, ← hTpt]
      rfl
    have hlhs : (muPt A S t m (χ * χ').ofConv).1 ≫ muBaseChange s.toRingHom t m ≫ ι.1 ≫ pullback.fst g σ =
        Spec.map (CommRingCat.ofHom (ρ₁₂.comp MR)) ≫ ι.1 ≫ pullback.fst g σ := by
      rw [← Category.assoc, ← hTpt]
      rfl
    rw [hlhs,
      show RelativeGroupLaw.baseChangePointToBase σ
          (NeronModelInfra.schemeHomOverComp (muPt A S t m χ.ofConv) ⟨ι'₁, hι'snd⟩) =
        ⟨Spec.map (CommRingCat.ofHom (ρ₁.comp MR)) ≫ ι.1 ≫ pullback.fst g σ,
          (hpt χ) ▸ (RelativeGroupLaw.baseChangePointToBase σ
            (NeronModelInfra.schemeHomOverComp (muPt A S t m χ.ofConv) ⟨ι'₁, hι'snd⟩)).2⟩
        from Subtype.ext (hpt χ),
      show RelativeGroupLaw.baseChangePointToBase σ
          (NeronModelInfra.schemeHomOverComp (muPt A S t m χ'.ofConv) ⟨ι'₁, hι'snd⟩) =
        ⟨Spec.map (CommRingCat.ofHom (ρ₂.comp MR)) ≫ ι.1 ≫ pullback.fst g σ,
          (hpt χ') ▸ (RelativeGroupLaw.baseChangePointToBase σ
            (NeronModelInfra.schemeHomOverComp (muPt A S t m χ'.ofConv) ⟨ι'₁, hι'snd⟩)).2⟩
        from Subtype.ext (hpt χ')]

    suffices key : ∀ (p₁ : (Spec.map (CommRingCat.ofHom (ρ₁.comp MR)) ≫ ι.1 ≫ pullback.fst g σ) ≫ g =
          Spec.map (CommRingCat.ofHom a₀) ≫ σ)
        (p₂ : (Spec.map (CommRingCat.ofHom (ρ₂.comp MR)) ≫ ι.1 ≫ pullback.fst g σ) ≫ g =
          Spec.map (CommRingCat.ofHom a₀) ≫ σ),
        Spec.map (CommRingCat.ofHom (ρ₁₂.comp MR)) ≫ ι.1 ≫ pullback.fst g σ =
          (L.mul (Spec.map (CommRingCat.ofHom a₀) ≫ σ)
            ⟨Spec.map (CommRingCat.ofHom (ρ₁.comp MR)) ≫ ι.1 ≫ pullback.fst g σ, p₁⟩
            ⟨Spec.map (CommRingCat.ofHom (ρ₂.comp MR)) ≫ ι.1 ≫ pullback.fst g σ, p₂⟩).1 from key _ _
    intro p₁ p₂
    letI instS' : Algebra A S := (a₀.comp s.toRingHom).toAlgebra
    have hgl' : ∀ (φ ψ : WithConv (muCoord A t m →ₐ[A] S)) (v : Fin t → ZMod m),
        (φ * ψ).ofConv (AddMonoidAlgebra.single v 1) =
          φ.ofConv (AddMonoidAlgebra.single v 1) * ψ.ofConv (AddMonoidAlgebra.single v 1) := by
      intro φ ψ v
      rw [AlgHom.convMul_def]
      simp [AddMonoidAlgebra.comul_single, Algebra.TensorProduct.lmul'_apply_tmul]

    let mk : ∀ (ρ : muCoord A t m →+* S), ρ.comp (algebraMap A (muCoord A t m)) = a₀ →
        WithConv (muCoord A t m →ₐ[A] S) := fun ρ h =>
      WithConv.toConv
        { toRingHom := ρ.comp MR
          commutes' := by
            intro a
            show ρ (MR (algebraMap A (muCoord A t m) a)) = a₀ (s a)
            rw [hMRalg, ← RingHom.comp_apply, h] }
    have hmkv : ∀ ρ h (x : muCoord A t m), (mk ρ h).ofConv x = ρ (MR x) := fun ρ h x => rfl
    have e₁₂ : (mk ρ₁ hc₁ * mk ρ₂ hc₂).ofConv.toRingHom = ρ₁₂.comp MR := by
      refine AddMonoidAlgebra.ringHom_ext (fun b => ?_) (fun v => ?_)
      · have hb : AddMonoidAlgebra.single (0 : Fin t → ZMod m) b = algebraMap A (muCoord A t m) b := by
          simp [AddMonoidAlgebra.coe_algebraMap]
        show (mk ρ₁ hc₁ * mk ρ₂ hc₂).ofConv (AddMonoidAlgebra.single 0 b) = ρ₁₂ (MR (AddMonoidAlgebra.single 0 b))
        rw [hb, AlgHom.commutes, hMRalg, ← RingHom.comp_apply, hc₁₂]
        rfl
      · show (mk ρ₁ hc₁ * mk ρ₂ hc₂).ofConv (AddMonoidAlgebra.single v 1) = ρ₁₂ (MR (AddMonoidAlgebra.single v 1))
        rw [hgl', hmkv ρ₁ hc₁, hmkv ρ₂ hc₂, hMRv, hv]
    have h' := congrArg (fun z => z.1 ≫ pullback.fst g σ) (hι S (mk ρ₁ hc₁) (mk ρ₂ hc₂))
    simp only [NeronModelInfra.schemeHomOverComp_coe, Category.assoc, RelativeGroupLaw.baseChange_mul,
      RelativeGroupLaw.baseChangePointOfBase_coe, pullback.lift_fst] at h'
    have h'' : Spec.map (CommRingCat.ofHom ((mk ρ₁ hc₁ * mk ρ₂ hc₂).ofConv.toRingHom)) ≫ ι.1 ≫ pullback.fst g σ =
        (L.mul (Spec.map (CommRingCat.ofHom (a₀.comp s.toRingHom)) ≫ σ)
          ⟨Spec.map (CommRingCat.ofHom (ρ₁.comp MR)) ≫ ι.1 ≫ pullback.fst g σ, by
            rw [Category.assoc, Category.assoc, pullback.condition, ← Category.assoc ι.1, ι.2, ← Category.assoc]
            exact congrArg (· ≫ σ) (muPt A S t m (mk ρ₁ hc₁).ofConv).2⟩
          ⟨Spec.map (CommRingCat.ofHom (ρ₂.comp MR)) ≫ ι.1 ≫ pullback.fst g σ, by
            rw [Category.assoc, Category.assoc, pullback.condition, ← Category.assoc ι.1, ι.2, ← Category.assoc]
            exact congrArg (· ≫ σ) (muPt A S t m (mk ρ₂ hc₂).ofConv).2⟩).1 := h'
    rw [e₁₂, mul_cast htS] at h''
    exact h''
  ·
    intro hci
    have hs' : Spec.map (CommRingCat.ofHom s.symm.toRingHom) ≫ σ = σ := by
      conv_lhs => rw [← hs]
      rw [← Category.assoc, ← Spec.map_comp, ← CommRingCat.ofHom_comp, hss', CommRingCat.ofHom_id, Spec.map_id,
        Category.id_comp]
    let Sinv : pullback g σ ⟶ pullback g σ :=
      pullback.map g σ g σ (𝟙 G) (Spec.map (CommRingCat.ofHom s.symm.toRingHom)) (𝟙 _)
        (by rw [Category.comp_id, Category.id_comp]) (by rw [Category.comp_id, hs'])
    have hfac : ι'₁ = muBaseChange s.toRingHom t m ≫ ι.1 ≫ Sinv := by
      apply pullback.hom_ext
      · rw [hι'fst, Category.assoc, Category.assoc, pullback.lift_fst, Category.comp_id]
      · rw [hι'snd, Category.assoc, Category.assoc, pullback.lift_snd, ← Category.assoc ι.1, ι.2, ← Category.assoc, hTstr,
          Category.assoc, ← Spec.map_comp, ← CommRingCat.ofHom_comp, hss, CommRingCat.ofHom_id, Spec.map_id, Category.comp_id]
    haveI : IsIso (muBaseChange s.toRingHom t m) :=
      ⟨⟨muBaseChange s.symm.toRingHom t m, by rw [hmu, hss, hmu_id], by rw [hmu, hss', hmu_id]⟩⟩
    haveI : IsIso (CommRingCat.ofHom s.symm.toRingHom) := (inferInstance : IsIso s.symm.toCommRingCatIso.hom)
    haveI : IsIso Sinv := by dsimp only [Sinv]; infer_instance
    haveI := hci
    show IsClosedImmersion ι'₁
    rw [hfac]
    infer_instance
  ·
    show muBaseChange (residue A) t m ≫ ι'₁ ≫ pullback.fst g σ = _
    rw [hι'fst, ← Category.assoc, hmu, ← hsbar, ← hmu, Category.assoc]
