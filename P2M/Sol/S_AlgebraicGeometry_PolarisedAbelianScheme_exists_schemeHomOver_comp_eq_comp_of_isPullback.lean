import Definitions.Def_AlgebraicGeometry_PolarisedAbelianScheme
import Definitions.Def_AlgebraicGeometry_NeronModelEndomorphismExtension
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
namespace P2MW.S_AlgebraicGeometry_PolarisedAbelianScheme_exists_schemeHomOver_comp_eq_comp_of_isPullback

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra GoodReductionJacobian AlgebraicGeometry.PolarisedAbelianScheme

theorem main
    {g d n : ℕ} {S S' : Type} [CommRing S] [CommRing S'] (φ : S →+* S')
    (u : PolarisedAbelianScheme g d n S) (u' : PolarisedAbelianScheme g d n S')
    (gA : u'.A ⟶ u.A) (hg : CategoryTheory.IsPullback gA u'.f u.f (Spec.map (CommRingCat.ofHom φ)))
    (hgmul : ∀ {T : Scheme.{0}} (t' : T ⟶ Spec (CommRingCat.of S')) (x y : SchemeHomOver t' u'.f),
      (u'.L.mul t' x y).1 ≫ gA =
        (u.L.mul (t' ≫ Spec.map (CommRingCat.ofHom φ))
          ⟨x.1 ≫ gA, by rw [Category.assoc, hg.w, ← Category.assoc, x.2]⟩
          ⟨y.1 ≫ gA, by rw [Category.assoc, hg.w, ← Category.assoc, y.2]⟩).1)
    (hgpol : Nonempty ((Scheme.Modules.pullback gA).obj u.pol ≅ u'.pol))
    (σ : SchemeHomOver u.f u.f) (hσiso : IsIso σ.1)
    (hσ : ∀ {T : Scheme.{0}} (t : T ⟶ Spec (CommRingCat.of S)) (x y : SchemeHomOver t u.f),
      NeronModelInfra.schemeHomOverComp (u.L.mul t x y) σ =
        u.L.mul t (NeronModelInfra.schemeHomOverComp x σ) (NeronModelInfra.schemeHomOverComp y σ))
    (hpol : ∀ s : ↥(Spec (CommRingCat.of S)), ∃ U : (Spec (CommRingCat.of S)).Opens, s ∈ U ∧
      Nonempty ((Scheme.Modules.pullback (u.f ⁻¹ᵁ U).ι).obj ((Scheme.Modules.pullback σ.1).obj u.pol) ≅
        (Scheme.Modules.pullback (u.f ⁻¹ᵁ U).ι).obj u.pol)) :
    ∃ σ' : SchemeHomOver u'.f u'.f, IsIso σ'.1 ∧
      (∀ {T : Scheme.{0}} (t : T ⟶ Spec (CommRingCat.of S')) (x y : SchemeHomOver t u'.f),
        NeronModelInfra.schemeHomOverComp (u'.L.mul t x y) σ' =
          u'.L.mul t (NeronModelInfra.schemeHomOverComp x σ') (NeronModelInfra.schemeHomOverComp y σ')) ∧
      (∀ s : ↥(Spec (CommRingCat.of S')), ∃ U : (Spec (CommRingCat.of S')).Opens, s ∈ U ∧
        Nonempty ((Scheme.Modules.pullback (u'.f ⁻¹ᵁ U).ι).obj ((Scheme.Modules.pullback σ'.1).obj u'.pol) ≅
          (Scheme.Modules.pullback (u'.f ⁻¹ᵁ U).ι).obj u'.pol)) ∧
      σ'.1 ≫ gA = gA ≫ σ.1 := by
  haveI := hσiso

  have w : (gA ≫ σ.1) ≫ u.f = u'.f ≫ Spec.map (CommRingCat.ofHom φ) := by rw [Category.assoc, σ.2, hg.w]
  set ε : u'.A ⟶ u'.A := hg.lift (gA ≫ σ.1) u'.f w with hεdef
  have hε₁ : ε ≫ gA = gA ≫ σ.1 := hg.lift_fst _ _ _
  have hεf : ε ≫ u'.f = u'.f := hg.lift_snd _ _ _
  clear_value ε

  have winv : (gA ≫ inv σ.1) ≫ u.f = u'.f ≫ Spec.map (CommRingCat.ofHom φ) := by
    rw [Category.assoc, ← hg.w]
    congr 1
    rw [IsIso.inv_comp_eq, σ.2]
  have hiso : IsIso ε := by
    refine ⟨⟨hg.lift (gA ≫ inv σ.1) u'.f winv, ?_, ?_⟩⟩
    · refine hg.hom_ext ?_ ?_
      · rw [Category.assoc, hg.lift_fst, ← Category.assoc, hε₁, Category.assoc, IsIso.hom_inv_id,
          Category.comp_id, Category.id_comp]
      · rw [Category.assoc, hg.lift_snd, hεf, Category.id_comp]
    · refine hg.hom_ext ?_ ?_
      · rw [Category.assoc, hε₁, ← Category.assoc, hg.lift_fst, Category.assoc, IsIso.inv_hom_id,
          Category.comp_id, Category.id_comp]
      · rw [Category.assoc, hεf, hg.lift_snd, Category.id_comp]
  let σ' : SchemeHomOver u'.f u'.f := ⟨ε, hεf⟩
  refine ⟨σ', hiso, ?_, ?_, hε₁⟩
  ·
    intro T t x y
    apply Subtype.ext
    change (u'.L.mul t x y).1 ≫ ε = (u'.L.mul t ⟨x.1 ≫ ε, _⟩ ⟨y.1 ≫ ε, _⟩).1
    refine hg.hom_ext ?_ ?_
    · rw [Category.assoc, hε₁, ← Category.assoc, hgmul, hgmul]
      have := congrArg Subtype.val (hσ (t ≫ Spec.map (CommRingCat.ofHom φ))
        ⟨x.1 ≫ gA, by rw [Category.assoc, hg.w, ← Category.assoc, x.2]⟩
        ⟨y.1 ≫ gA, by rw [Category.assoc, hg.w, ← Category.assoc, y.2]⟩)
      simp only [NeronModelInfra.schemeHomOverComp_coe] at this
      rw [this]
      congr 2 <;> apply Subtype.ext <;>
        simp only [NeronModelInfra.schemeHomOverComp_coe, Category.assoc, hε₁]
    · rw [Category.assoc, hεf, (u'.L.mul t x y).2, (u'.L.mul t _ _).2]
  ·
    intro s'
    obtain ⟨U, hsU, ⟨i⟩⟩ := hpol ((Spec.map (CommRingCat.ofHom φ)).base s')
    obtain ⟨e⟩ := hgpol
    refine ⟨Spec.map (CommRingCat.ofHom φ) ⁻¹ᵁ U, hsU, ⟨?_⟩⟩

    let W : u.A.Opens := u.f ⁻¹ᵁ U
    let W' : u'.A.Opens := u'.f ⁻¹ᵁ (Spec.map (CommRingCat.ofHom φ) ⁻¹ᵁ U)
    have hW' : W' ≤ gA ⁻¹ᵁ W := by
      intro x hx
      change (gA ≫ u.f).base x ∈ U
      rw [hg.w]; exact hx
    let gW := Scheme.Hom.resLE gA W W' hW'
    have hgWι : gW ≫ W.ι = W'.ι ≫ gA := Scheme.Hom.resLE_comp_ι gA hW'
    have swap : ∀ M : u.A.Modules, (Scheme.Modules.pullback W'.ι).obj ((Scheme.Modules.pullback gA).obj M) ≅
        (Scheme.Modules.pullback gW).obj ((Scheme.Modules.pullback W.ι).obj M) := fun M =>
      (Scheme.Modules.pullbackComp W'.ι gA).app M ≪≫ ((Scheme.Modules.pullbackCongr hgWι).app M).symm ≪≫
        ((Scheme.Modules.pullbackComp gW W.ι).app M).symm

    refine (Scheme.Modules.pullback W'.ι).mapIso ((Scheme.Modules.pullback ε).mapIso e.symm ≪≫
        (Scheme.Modules.pullbackComp ε gA).app u.pol ≪≫ (Scheme.Modules.pullbackCongr hε₁).app u.pol ≪≫
        ((Scheme.Modules.pullbackComp gA σ.1).app u.pol).symm) ≪≫ ?_

    exact swap _ ≪≫ (Scheme.Modules.pullback gW).mapIso i ≪≫ (swap _).symm ≪≫
      (Scheme.Modules.pullback W'.ι).mapIso e

theorem solution
    {g d n : ℕ} {S S' : Type} [CommRing S] [CommRing S'] (φ : S →+* S')
    (u : PolarisedAbelianScheme g d n S) (u' : PolarisedAbelianScheme g d n S')
    (gA : u'.A ⟶ u.A) (hg : CategoryTheory.IsPullback gA u'.f u.f (Spec.map (CommRingCat.ofHom φ)))
    (hgmul : ∀ {T : Scheme.{0}} (t' : T ⟶ Spec (CommRingCat.of S')) (x y : SchemeHomOver t' u'.f),
      (u'.L.mul t' x y).1 ≫ gA =
        (u.L.mul (t' ≫ Spec.map (CommRingCat.ofHom φ))
          ⟨x.1 ≫ gA, by rw [Category.assoc, hg.w, ← Category.assoc, x.2]⟩
          ⟨y.1 ≫ gA, by rw [Category.assoc, hg.w, ← Category.assoc, y.2]⟩).1)
    (hgpol : Nonempty ((Scheme.Modules.pullback gA).obj u.pol ≅ u'.pol))
    (σ : SchemeHomOver u.f u.f) (hσiso : IsIso σ.1)
    (hσ : ∀ {T : Scheme.{0}} (t : T ⟶ Spec (CommRingCat.of S)) (x y : SchemeHomOver t u.f),
      NeronModelInfra.schemeHomOverComp (u.L.mul t x y) σ =
        u.L.mul t (NeronModelInfra.schemeHomOverComp x σ) (NeronModelInfra.schemeHomOverComp y σ))
    (hpol : ∀ s : ↥(Spec (CommRingCat.of S)), ∃ U : (Spec (CommRingCat.of S)).Opens, s ∈ U ∧
      Nonempty ((Scheme.Modules.pullback (u.f ⁻¹ᵁ U).ι).obj ((Scheme.Modules.pullback σ.1).obj u.pol) ≅
        (Scheme.Modules.pullback (u.f ⁻¹ᵁ U).ι).obj u.pol)) :
    ∃ σ' : SchemeHomOver u'.f u'.f, IsIso σ'.1 ∧
      (∀ {T : Scheme.{0}} (t : T ⟶ Spec (CommRingCat.of S')) (x y : SchemeHomOver t u'.f),
        NeronModelInfra.schemeHomOverComp (u'.L.mul t x y) σ' =
          u'.L.mul t (NeronModelInfra.schemeHomOverComp x σ') (NeronModelInfra.schemeHomOverComp y σ')) ∧
      (∀ s : ↥(Spec (CommRingCat.of S')), ∃ U : (Spec (CommRingCat.of S')).Opens, s ∈ U ∧
        Nonempty ((Scheme.Modules.pullback (u'.f ⁻¹ᵁ U).ι).obj ((Scheme.Modules.pullback σ'.1).obj u'.pol) ≅
          (Scheme.Modules.pullback (u'.f ⁻¹ᵁ U).ι).obj u'.pol)) ∧
      σ'.1 ≫ gA = gA ≫ σ.1 :=
  main φ u u' gA hg hgmul hgpol σ hσiso hσ hpol
