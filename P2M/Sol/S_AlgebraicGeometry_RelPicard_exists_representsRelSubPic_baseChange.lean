import Mathlib
import Definitions.Def_AlgebraicGeometry_NeronModelPropertyBundleCarrier
import Definitions.Def_AlgebraicGeometry_RelativePicardFunctor
import Definitions.Def_AlgebraicGeometry_RepresentsRelSubPic
import Definitions.Def_AlgebraicGeometry_RelPicardAlgEquivZeroCut
import Definitions.Def_AlgebraicGeometry_SmoothProperCurveBase
import Definitions.Def_AlgebraicGeometry_RelSubPicBaseChange
import Definitions.Def_AlgebraicGeometry_RelativePic0DesignationBaseChange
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
namespace P2MW.S_AlgebraicGeometry_RelPicard_exists_representsRelSubPic_baseChange

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry AlgebraicGeometry.RelPicard NeronModelInfra AlgebraicGeometry.SmoothProperCurve GoodReductionJacobian AlgebraicGeometry.RelPicard.BaseChange

namespace RepBCSketch

variable {R : Type u} [CommRing R] {C : Scheme.{u}} {c : C ⟶ Spec (CommRingCat.of R)}
  {ε : SchemeHomOver (𝟙 (Spec (CommRingCat.of R))) c}

noncomputable def pullbackAlongComp {T T' T'' : Scheme.{u}} {t : T ⟶ Spec (CommRingCat.of R)}
    {t' : T' ⟶ Spec (CommRingCat.of R)} {t'' : T'' ⟶ Spec (CommRingCat.of R)}
    (M : RigidifiedLineBundle c ε t) (φ : SchemeHomOver t' t) (ψ : SchemeHomOver t'' t') :
    ((M.pullbackAlong φ).pullbackAlong ψ).L ≅ (M.pullbackAlong (postComp φ ψ)).L :=
  (Scheme.Modules.pullbackComp (baseChangeSnd c ψ) (baseChangeSnd c φ)).app M.L ≪≫
    (Scheme.Modules.pullbackCongr (baseChangeSnd_comp c φ ψ)).app M.L

noncomputable def pullbackAlongCongr {T T' : Scheme.{u}} {t : T ⟶ Spec (CommRingCat.of R)}
    {t' : T' ⟶ Spec (CommRingCat.of R)} (M : RigidifiedLineBundle c ε t) {φ ψ : SchemeHomOver t' t}
    (e : φ.1 = ψ.1) : (M.pullbackAlong φ).L ≅ (M.pullbackAlong ψ).L :=
  eqToIso (by cases φ; cases ψ; cases e; rfl)

noncomputable def unitPullbackAlong {T T' : Scheme.{u}} {t : T ⟶ Spec (CommRingCat.of R)}
    {t' : T' ⟶ Spec (CommRingCat.of R)} (ψ : SchemeHomOver t' t) :
    ((RigidifiedLineBundle.unit (c := c) (ε := ε) t).pullbackAlong ψ).L ≅
      (RigidifiedLineBundle.unit (c := c) (ε := ε) t').L :=
  Scheme.Modules.pullbackUnitIso (baseChangeSnd c ψ)

variable (R' : Type u) [CommRing R'] [Algebra R R']

noncomputable def isoOfToRIso {T : Scheme.{u}} {t : T ⟶ Spec (CommRingCat.of R')}
    (X M : RigidifiedLineBundle (baseChange R c R') (sectionBaseChange R' ε) t)
    (i : (toR c ε R' X).L ≅ (toR c ε R' M).L) : X.L ≅ M.L :=
  (ofR_toR_iso c ε R' X).symm ≪≫ (Scheme.Modules.pullback (κ c R' t).hom).mapIso i ≪≫ ofR_toR_iso c ε R' M

theorem mem_iff {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R'))
    (M : RigidifiedLineBundle (baseChange R c R') (sectionBaseChange R' ε) t) :
    (algEquivZeroCut (baseChange R c R') (sectionBaseChange R' ε)).P t M ↔
      (algEquivZeroCut c ε).P (t ≫ specMap R R') (toR c ε R' M) := by
  rw [← restrict_algEquivZeroCut]
  rfl

end RepBCSketch

open RepBCSketch in
theorem solution
    (R : Type u) [CommRing R] {C : Scheme.{u}} (c : C ⟶ Spec (CommRingCat.of R))
    (ε : SchemeHomOver (𝟙 (Spec (CommRingCat.of R))) c)
    (D : RelativePic0Designation R c) (h : RepresentsRelSubPic c ε (algEquivZeroCut c ε) D)
    (R' : Type u) [CommRing R'] [Algebra R R'] :
    ∃ h' : RepresentsRelSubPic (baseChange R c R') (sectionBaseChange R' ε)
        (algEquivZeroCut (baseChange R c R') (sectionBaseChange R' ε)) (D.baseChange R'),
      Nonempty (h'.poincare.L ≅ (BaseChange.ofR c ε R'
        (h.poincare.pullbackAlong ⟨pullback.fst D.toBase (specMap R R'), pullback.condition⟩)).L) := by
  classical

  let ψ₀ : SchemeHomOver ((D.baseChange R').toBase ≫ specMap R R') D.toBase :=
    ⟨pullback.fst D.toBase (specMap R R'), pullback.condition⟩
  let P' : RigidifiedLineBundle (baseChange R c R') (sectionBaseChange R' ε) (D.baseChange R').toBase :=
    ofR c ε R' (h.poincare.pullbackAlong ψ₀)

  have chain : ∀ {T : Scheme.{u}} {t : T ⟶ Spec (CommRingCat.of R')}
      (γ : SchemeHomOver t (D.baseChange R').toBase),
      (toR c ε R' (P'.pullbackAlong γ)).L ≅ (h.poincare.pullbackAlong (postComp ψ₀ (overR R' γ))).L :=
    fun γ => (toR_pullbackAlong_iso c ε R' γ P').symm ≪≫
      (Scheme.Modules.pullback (baseChangeSnd c (overR R' γ))).mapIso (toR_ofR_iso c ε R' _) ≪≫
      pullbackAlongComp h.poincare ψ₀ (overR R' γ)
  refine ⟨{ poincare := P', poincare_mem := ?_, univ := ?_, zero := ?_ }, ⟨Iso.refl _⟩⟩
  ·
    have hmem : (algEquivZeroCut c ε).P _ (h.poincare.pullbackAlong ψ₀) :=
      (algEquivZeroCut c ε).pullback_mem _ _ ψ₀ _ h.poincare_mem
    exact (mem_iff R' _ P').2 ((algEquivZeroCut c ε).congr _ _ _ ⟨(toR_ofR_iso c ε R' _).symm⟩ hmem)
  ·
    intro T t M hM
    have hN : (algEquivZeroCut c ε).P (t ≫ specMap R R') (toR c ε R' M) := (mem_iff R' t M).1 hM
    obtain ⟨g, ⟨eg⟩, guniq⟩ := h.univ (t ≫ specMap R R') (toR c ε R' M) hN
    let g' : SchemeHomOver t (D.baseChange R').toBase := ⟨pullback.lift g.1 t g.2, pullback.lift_snd _ _ _⟩
    have hg' : (postComp ψ₀ (overR R' g')).1 = g.1 := pullback.lift_fst _ _ _
    refine ⟨g', ⟨?_⟩, ?_⟩
    · exact isoOfToRIso R' _ _ (chain g' ≪≫ pullbackAlongCongr h.poincare hg' ≪≫ eg)
    · rintro γ ⟨eγ⟩
      let i := chain γ
      have hG : postComp ψ₀ (overR R' γ) = g :=
        guniq _ ⟨i.symm ≪≫ (Scheme.Modules.pullback (κ c R' t).inv).mapIso eγ⟩
      apply Subtype.ext
      apply pullback.hom_ext
      · rw [pullback.lift_fst]
        exact congrArg Subtype.val hG
      · rw [pullback.lift_snd]
        exact γ.2
  ·
    let z' : SchemeHomOver (𝟙 _) (D.baseChange R').toBase :=
      ⟨(D.baseChange R').zeroSection, (D.baseChange R').zeroSection_toBase⟩
    let s : SchemeHomOver (𝟙 (Spec (CommRingCat.of R')) ≫ specMap R R') (𝟙 (Spec (CommRingCat.of R))) :=
      ⟨specMap R R', by rw [Category.comp_id, Category.id_comp]⟩
    have hz : (postComp ψ₀ (overR R' z')).1 = (postComp ⟨D.zeroSection, D.zeroSection_toBase⟩ s).1 :=
      pullback.lift_fst _ _ _
    obtain ⟨e0⟩ := h.zero
    exact ⟨isoOfToRIso R' _ _ (chain z' ≪≫ pullbackAlongCongr h.poincare hz ≪≫
      (pullbackAlongComp h.poincare ⟨D.zeroSection, D.zeroSection_toBase⟩ s).symm ≪≫
      (Scheme.Modules.pullback (baseChangeSnd c s)).mapIso e0 ≪≫
      unitPullbackAlong s ≪≫ (toR_unit_iso c ε R' (𝟙 _)).symm)⟩
