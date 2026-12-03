import Definitions.Def_AlgebraicGeometry_RelativeGroupLaw
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.AlgebraicGeometry.Morphisms.Proper
import Mathlib.AlgebraicTopology.ModelCategory.Basic
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.Normed.Group.SemiNormedGrp.Kernels
import Mathlib.CategoryTheory.Abelian.GrothendieckCategory.Basic
import Mathlib.CategoryTheory.Enriched.Limits.HasConicalTerminal
import Mathlib.CategoryTheory.Galois.Basic
import Mathlib.CategoryTheory.Groupoid.Discrete
import Mathlib.CategoryTheory.Limits.Shapes.Preorder.HasIterationOfShape
import Mathlib.CategoryTheory.Pi.Monoidal
import Mathlib.CategoryTheory.Presentable.LocallyPresentable
import Mathlib.CategoryTheory.RegularCategory.Basic
import Mathlib.CategoryTheory.Sites.LocalSite
import Mathlib.CategoryTheory.Triangulated.Pretriangulated
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.WittVector.IsPoly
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
namespace P2MW.S_GoodReductionJacobian_RelativeGroupLaw_exists_relativeGroupLaw_image_of_idempotent

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra GoodReductionJacobian

theorem RelativeGroupLaw.eq_one_of_mul_self'' {R : Type u} [CommRing R]
    {A : Scheme.{u}} {f : A ⟶ Spec (CommRingCat.of R)}
    (L : RelativeGroupLaw R f)
    {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R))
    (x : SchemeHomOver t f) (h : L.mul t x x = x) : x = L.one t := by
  calc x = L.mul t (L.one t) x := (L.one_mul t x).symm
    _ = L.mul t (L.mul t (L.inv t x) x) x := by rw [L.inv_mul_cancel t x]
    _ = L.mul t (L.inv t x) (L.mul t x x) := L.mul_assoc t _ _ _
    _ = L.mul t (L.inv t x) x := by rw [h]
    _ = L.one t := L.inv_mul_cancel t x

theorem solution
    {R : Type u} [CommRing R] {A : Scheme.{u}} {g : A ⟶ Spec (CommRingCat.of R)}
    (L : RelativeGroupLaw R g)
    (hcomm : ∀ {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R)) (x y : SchemeHomOver t g),
      L.mul t x y = L.mul t y x)
    [IsSeparated g] [IsAffineHom g] [Flat g] [LocallyOfFiniteType g]
    (e : SchemeHomOver g g)
    (he_hom : ∀ {T : Scheme.{u}} (s : T ⟶ Spec (CommRingCat.of R)) (x y : SchemeHomOver s g),
      NeronModelInfra.schemeHomOverComp (L.mul s x y) e =
        L.mul s (NeronModelInfra.schemeHomOverComp x e) (NeronModelInfra.schemeHomOverComp y e))
    (he_idem : e.1 ≫ e.1 = e.1) :
    ∃ (E : Scheme.{u}) (i : E ⟶ A) (LE : RelativeGroupLaw R (i ≫ g)),
      IsClosedImmersion i ∧ IsAffineHom (i ≫ g) ∧ Flat (i ≫ g) ∧ LocallyOfFiniteType (i ≫ g) ∧
      (∀ {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R)) (x y : SchemeHomOver t (i ≫ g)),
        LE.mul t x y = LE.mul t y x) ∧
      (∀ {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R)) (x y : SchemeHomOver t (i ≫ g)),
        NeronModelInfra.schemeHomOverComp (LE.mul t x y) (⟨i, rfl⟩ : SchemeHomOver (i ≫ g) g) =
          L.mul t (NeronModelInfra.schemeHomOverComp x ⟨i, rfl⟩)
            (NeronModelInfra.schemeHomOverComp y ⟨i, rfl⟩)) ∧
      (∀ {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R)) (x : SchemeHomOver t g),
        NeronModelInfra.schemeHomOverComp x e = x ↔
          ∃ y : SchemeHomOver t (i ≫ g), NeronModelInfra.schemeHomOverComp y ⟨i, rfl⟩ = x) := by
  classical

  let eO : Over.mk g ⟶ Over.mk g := schemeHomOverToOverHom e
  let EO : Over (Spec (CommRingCat.of R)) := equalizer eO (𝟙 (Over.mk g))
  let ιO : EO ⟶ Over.mk g := equalizer.ι eO (𝟙 (Over.mk g))
  let E : Scheme.{u} := EO.left
  let i : E ⟶ A := ιO.left
  have hEO : EO.hom = i ≫ g := (Over.w ιO).symm
  have hie : i ≫ e.1 = i := by
    have h0 := equalizer.condition eO (𝟙 (Over.mk g))
    rw [Category.comp_id] at h0
    exact congrArg CommaMorphism.left h0
  haveI hsep : IsSeparated (Over.mk g).hom := ‹IsSeparated g›
  haveI hci : IsClosedImmersion i := isClosedImmersion_equalizer_ι_left eO (𝟙 (Over.mk g))

  let incl : ∀ {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R)),
      SchemeHomOver t (i ≫ g) → SchemeHomOver t g :=
    fun t y => NeronModelInfra.schemeHomOverComp y ⟨i, rfl⟩
  have incl_coe : ∀ {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R)) (y : SchemeHomOver t (i ≫ g)),
      (incl t y).1 = y.1 ≫ i := fun _ _ => rfl
  have incl_inj : ∀ {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R)),
      Function.Injective (incl t) := by
    intro T t y₁ y₂ h
    apply Subtype.ext
    have h' := congrArg Subtype.val h
    rw [incl_coe, incl_coe] at h'
    exact (cancel_mono i).mp h'
  have incl_fixed : ∀ {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R)) (y : SchemeHomOver t (i ≫ g)),
      NeronModelInfra.schemeHomOverComp (incl t y) e = incl t y := by
    intro T t y
    apply Subtype.ext
    change (y.1 ≫ i) ≫ e.1 = y.1 ≫ i
    rw [Category.assoc, hie]

  have lift_cond : ∀ {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R)) (x : SchemeHomOver t g),
      NeronModelInfra.schemeHomOverComp x e = x →
        schemeHomOverToOverHom x ≫ eO = schemeHomOverToOverHom x ≫ 𝟙 (Over.mk g) := by
    intro T t x hx
    rw [Category.comp_id]
    apply Over.OverMorphism.ext
    simp only [Over.comp_left, schemeHomOverToOverHom_left, eO]
    exact congrArg Subtype.val hx
  let liftPt : ∀ {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R)) (x : SchemeHomOver t g),
      NeronModelInfra.schemeHomOverComp x e = x → SchemeHomOver t (i ≫ g) :=
    fun t x hx => ⟨(equalizer.lift (schemeHomOverToOverHom x) (lift_cond t x hx)).left, by
      rw [← hEO]; exact Over.w (equalizer.lift (schemeHomOverToOverHom x) (lift_cond t x hx))⟩
  have incl_lift : ∀ {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R)) (x : SchemeHomOver t g)
      (hx : NeronModelInfra.schemeHomOverComp x e = x), incl t (liftPt t x hx) = x := by
    intro T t x hx
    apply Subtype.ext
    rw [incl_coe]
    exact congrArg CommaMorphism.left (equalizer.lift_ι (schemeHomOverToOverHom x) (lift_cond t x hx))

  have he_one : ∀ {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R)),
      NeronModelInfra.schemeHomOverComp (L.one t) e = L.one t := by
    intro T t
    have h := he_hom t (L.one t) (L.one t)
    rw [L.one_mul] at h

    exact RelativeGroupLaw.eq_one_of_mul_self'' L t _ h.symm
  have he_inv : ∀ {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R)) (x : SchemeHomOver t g),
      NeronModelInfra.schemeHomOverComp x e = x →
      NeronModelInfra.schemeHomOverComp (L.inv t x) e = L.inv t x := by
    intro T t x hx

    have h := he_hom t (L.inv t x) x
    rw [L.inv_mul_cancel, he_one, hx] at h
    set c := NeronModelInfra.schemeHomOverComp (L.inv t x) e
    calc c = L.mul t c (L.one t) := (L.mul_one t c).symm
      _ = L.mul t c (L.mul t x (L.inv t x)) := by rw [RelativeGroupLaw.mul_inv_cancel]
      _ = L.mul t (L.mul t c x) (L.inv t x) := (L.mul_assoc t _ _ _).symm
      _ = L.mul t (L.one t) (L.inv t x) := by rw [← h]
      _ = L.inv t x := L.one_mul t _
  have he_mul : ∀ {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R)) (x y : SchemeHomOver t g),
      NeronModelInfra.schemeHomOverComp x e = x → NeronModelInfra.schemeHomOverComp y e = y →
      NeronModelInfra.schemeHomOverComp (L.mul t x y) e = L.mul t x y := by
    intro T t x y hx hy
    rw [he_hom, hx, hy]

  let LE : RelativeGroupLaw R (i ≫ g) :=
    { mul := fun t y₁ y₂ => liftPt t (L.mul t (incl t y₁) (incl t y₂))
        (he_mul t _ _ (incl_fixed t y₁) (incl_fixed t y₂))
      one := fun t => liftPt t (L.one t) (he_one t)
      inv := fun t y => liftPt t (L.inv t (incl t y)) (he_inv t _ (incl_fixed t y))
      mul_assoc := fun t x y z => incl_inj t (by simp only [incl_lift]; exact L.mul_assoc t _ _ _)
      one_mul := fun t x => incl_inj t (by simp only [incl_lift]; exact L.one_mul t _)
      mul_one := fun t x => incl_inj t (by simp only [incl_lift]; exact L.mul_one t _)
      inv_mul_cancel := fun t x => incl_inj t (by simp only [incl_lift]; exact L.inv_mul_cancel t _)
      mul_natural := fun t t' ψ hψ x y => incl_inj t' (by
        have hnat : ∀ (z : SchemeHomOver t (i ≫ g)),
            incl t' (GoodReductionJacobian.schemeHomOverComp ψ hψ z) =
              GoodReductionJacobian.schemeHomOverComp ψ hψ (incl t z) :=
          fun z => Subtype.ext (Category.assoc _ _ _)
        simp only [incl_lift, hnat]
        exact L.mul_natural t t' ψ hψ _ _) }
  have LE_mul_incl : ∀ {T : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R)) (x y : SchemeHomOver t (i ≫ g)),
      incl t (LE.mul t x y) = L.mul t (incl t x) (incl t y) :=
    fun t x y => incl_lift t _ (he_mul t _ _ (incl_fixed t x) (incl_fixed t y))

  haveI : IsAffineHom (i ≫ g) := inferInstance
  haveI : LocallyOfFiniteType (i ≫ g) := inferInstance
  have hflat : Flat (i ≫ g) := by

    have heO : eO ≫ eO = eO ≫ 𝟙 (Over.mk g) := by
      rw [Category.comp_id]
      apply Over.OverMorphism.ext
      exact he_idem
    let rO : Over.mk g ⟶ EO := equalizer.lift eO heO
    let r : A ⟶ E := rO.left
    have hir : i ≫ r = 𝟙 E := by
      have h1 : ιO ≫ rO = 𝟙 EO := by
        apply equalizer.hom_ext
        rw [Category.assoc, equalizer.lift_ι, Category.id_comp]
        have h0 := equalizer.condition eO (𝟙 (Over.mk g))
        rw [Category.comp_id] at h0
        exact h0
      exact congrArg CommaMorphism.left h1
    have hrg : r ≫ (i ≫ g) = g := by rw [← hEO]; exact Over.w rO

    haveI : IsAffine A := isAffine_of_isAffineHom g
    haveI : IsAffine E := isAffine_of_isAffineHom i

    have hgflat : ((g.appTop).hom).Flat := (HasRingHomProperty.iff_of_isAffine (P := @Flat)).mp inferInstance
    apply (HasRingHomProperty.iff_of_isAffine (P := @Flat)).mpr
    let φA := (g.appTop).hom
    let φE := ((i ≫ g).appTop).hom
    have hφE : φE = (i.appTop).hom.comp φA := by
      change ((i ≫ g).appTop).hom = _
      rw [Scheme.Hom.comp_appTop]; rfl
    have hrφ : (r.appTop).hom.comp φE = φA := by
      change ((r.appTop).hom.comp ((i ≫ g).appTop).hom) = (g.appTop).hom
      rw [← CommRingCat.hom_comp, ← Scheme.Hom.comp_appTop, hrg]
    have hri : (i.appTop).hom.comp (r.appTop).hom = RingHom.id _ := by
      rw [← CommRingCat.hom_comp, ← Scheme.Hom.comp_appTop, hir, Scheme.Hom.id_appTop]; rfl
    letI algA : Algebra (Γ(Spec (CommRingCat.of R), ⊤)) (Γ(A, ⊤)) := φA.toAlgebra
    letI algE : Algebra (Γ(Spec (CommRingCat.of R), ⊤)) (Γ(E, ⊤)) := φE.toAlgebra
    have hflatA : Module.Flat (Γ(Spec (CommRingCat.of R), ⊤)) (Γ(A, ⊤)) := hgflat
    let sE : Γ(E, ⊤) →ₗ[Γ(Spec (CommRingCat.of R), ⊤)] Γ(A, ⊤) :=
      { toFun := (r.appTop).hom
        map_add' := map_add _
        map_smul' := fun a x => by
          change (r.appTop).hom (φE a * x) = φA a * (r.appTop).hom x
          rw [map_mul, ← hrφ]; rfl }
    let rE : Γ(A, ⊤) →ₗ[Γ(Spec (CommRingCat.of R), ⊤)] Γ(E, ⊤) :=
      { toFun := (i.appTop).hom
        map_add' := map_add _
        map_smul' := fun a x => by
          change (i.appTop).hom (φA a * x) = φE a * (i.appTop).hom x
          rw [map_mul, hφE]; rfl }
    have hcomp : rE.comp sE = LinearMap.id := by
      apply LinearMap.ext
      intro x
      change (i.appTop).hom ((r.appTop).hom x) = x
      rw [← RingHom.comp_apply, hri, RingHom.id_apply]
    exact Module.Flat.of_retract sE rE hcomp
  refine ⟨E, i, LE, hci, inferInstance, hflat, inferInstance, ?_, ?_, ?_⟩
  · intro T t x y
    exact incl_inj t (by rw [LE_mul_incl, LE_mul_incl]; exact hcomm t _ _)
  · intro T t x y
    exact LE_mul_incl t x y
  · intro T t x
    constructor
    · intro hx; exact ⟨liftPt t x hx, incl_lift t x hx⟩
    · rintro ⟨y, rfl⟩; exact incl_fixed t y
