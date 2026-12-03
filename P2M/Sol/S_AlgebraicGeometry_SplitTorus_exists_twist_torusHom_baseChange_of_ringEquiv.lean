import Mathlib.Algebra.Category.CoalgCat.Basic
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.AlgebraicGeometry.Group.Affine
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.ModelTheory.Graph
import Mathlib.RingTheory.Bialgebra.MonoidAlgebra
import Mathlib.RingTheory.SimpleRing.Principal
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
namespace P2MW.S_AlgebraicGeometry_SplitTorus_exists_twist_torusHom_baseChange_of_ringEquiv

set_option autoImplicit false

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra GoodReductionJacobian AlgebraicGeometry.SplitTorus

theorem solution
    {R₀ : Type u} [CommRing R₀] {κ : Type u} [Field κ]
    (r : Spec (CommRingCat.of κ) ⟶ Spec (CommRingCat.of R₀))
    (sbar : κ ≃+* κ) (hs : Spec.map (CommRingCat.ofHom sbar.toRingHom) ≫ r = r)
    {G : Scheme.{u}} (g : G ⟶ Spec (CommRingCat.of R₀)) (L : RelativeGroupLaw R₀ g) (t : ℕ)
    (τ : SchemeHomOver (torusStr κ t) (RelativeGroupLaw.baseChangeStr r g)) :
    ∃ (Tw : pullback g r ≅ pullback g r) (τ' : SchemeHomOver (torusStr κ t) (RelativeGroupLaw.baseChangeStr r g)),

      Tw.hom ≫ pullback.fst g r = pullback.fst g r ∧
      Tw.hom ≫ pullback.snd g r = pullback.snd g r ≫ Spec.map (CommRingCat.ofHom sbar.symm.toRingHom) ∧

      τ'.1 = Spec.map (CommRingCat.ofHom (AddMonoidAlgebra.mapRingHom (Fin t → ℤ) sbar.toRingHom)) ≫ τ.1 ≫ Tw.hom ∧

      ((∀ χ χ' : WithConv (torusCoord κ t →ₐ[κ] κ),
          NeronModelInfra.schemeHomOverComp (torusPtId κ t (χ * χ').ofConv) τ =
            (L.baseChange r).mul _ (NeronModelInfra.schemeHomOverComp (torusPtId κ t χ.ofConv) τ)
              (NeronModelInfra.schemeHomOverComp (torusPtId κ t χ'.ofConv) τ)) →
        ∀ χ χ' : WithConv (torusCoord κ t →ₐ[κ] κ),
          NeronModelInfra.schemeHomOverComp (torusPtId κ t (χ * χ').ofConv) τ' =
            (L.baseChange r).mul _ (NeronModelInfra.schemeHomOverComp (torusPtId κ t χ.ofConv) τ')
              (NeronModelInfra.schemeHomOverComp (torusPtId κ t χ'.ofConv) τ')) ∧

      (IsClosedImmersion τ.1 → IsClosedImmersion τ'.1) := by
  classical

  let σp : Spec (CommRingCat.of κ) ⟶ Spec (CommRingCat.of κ) := Spec.map (CommRingCat.ofHom sbar.toRingHom)
  let σm : Spec (CommRingCat.of κ) ⟶ Spec (CommRingCat.of κ) := Spec.map (CommRingCat.ofHom sbar.symm.toRingHom)
  have hpm : σp ≫ σm = 𝟙 _ := by
    change Spec.map _ ≫ Spec.map _ = 𝟙 _
    rw [← Spec.map_comp, ← CommRingCat.ofHom_comp, RingEquiv.toRingHom_comp_symm_toRingHom, CommRingCat.ofHom_id,
      Spec.map_id]
  have hmp : σm ≫ σp = 𝟙 _ := by
    change Spec.map _ ≫ Spec.map _ = 𝟙 _
    rw [← Spec.map_comp, ← CommRingCat.ofHom_comp, RingEquiv.symm_toRingHom_comp_toRingHom, CommRingCat.ofHom_id,
      Spec.map_id]
  have hsp : σp ≫ r = r := hs
  have hsm : σm ≫ r = r := by
    calc σm ≫ r = σm ≫ σp ≫ r := by rw [hsp]
      _ = r := by rw [← Category.assoc, hmp, Category.id_comp]
  haveI : IsIso σm := ⟨⟨σp, hmp, hpm⟩⟩

  let Twh : pullback g r ⟶ pullback g r :=
    pullback.map g r g r (𝟙 G) σm (𝟙 _) (by rw [Category.comp_id, Category.id_comp]) (by rw [Category.comp_id, hsm])
  haveI : IsIso Twh := inferInstance
  let Tw : pullback g r ≅ pullback g r := asIso Twh
  have hTw1 : Tw.hom ≫ pullback.fst g r = pullback.fst g r := by
    simp only [Tw, Twh, asIso_hom, pullback.map, pullback.lift_fst, Category.comp_id]
  have hTw2 : Tw.hom ≫ pullback.snd g r = pullback.snd g r ≫ σm := by
    simp only [Tw, Twh, asIso_hom, pullback.map, pullback.lift_snd]

  let mσ : torusScheme κ t ⟶ torusScheme κ t :=
    Spec.map (CommRingCat.ofHom (AddMonoidAlgebra.mapRingHom (Fin t → ℤ) sbar.toRingHom))
  have hmσ : mσ ≫ torusStr κ t = torusStr κ t ≫ σp := by
    change Spec.map _ ≫ Spec.map _ = Spec.map _ ≫ Spec.map _
    rw [← Spec.map_comp, ← Spec.map_comp, ← CommRingCat.ofHom_comp, ← CommRingCat.ofHom_comp]
    congr 2
    refine RingHom.ext fun a => ?_
    simp only [RingHom.comp_apply, AddMonoidAlgebra.coe_algebraMap, Function.comp_apply, Algebra.algebraMap_self,
      RingHom.id_apply, AddMonoidAlgebra.mapRingHom_single]
  let τ' : SchemeHomOver (torusStr κ t) (RelativeGroupLaw.baseChangeStr r g) := ⟨mσ ≫ τ.1 ≫ Tw.hom, by
    change (mσ ≫ τ.1 ≫ Tw.hom) ≫ pullback.snd g r = torusStr κ t
    have h2 : τ.1 ≫ pullback.snd g r = torusStr κ t := τ.2
    rw [Category.assoc, Category.assoc, hTw2, ← Category.assoc τ.1, h2, ← Category.assoc, hmσ, Category.assoc, hpm,
      Category.comp_id]⟩
  refine ⟨Tw, τ', hTw1, hTw2, rfl, ?_, ?_⟩
  ·
    intro hτmul

    have htwist_over : ∀ x : SchemeHomOver (𝟙 (Spec (CommRingCat.of κ))) (RelativeGroupLaw.baseChangeStr r g),
        (σp ≫ x.1 ≫ Tw.hom) ≫ RelativeGroupLaw.baseChangeStr r g = 𝟙 _ := by
      intro x
      change (σp ≫ x.1 ≫ Tw.hom) ≫ pullback.snd g r = 𝟙 _
      have hx : x.1 ≫ pullback.snd g r = 𝟙 _ := x.2
      rw [Category.assoc, Category.assoc, hTw2, ← Category.assoc x.1, hx, Category.id_comp, hpm]
    let twist : SchemeHomOver (𝟙 (Spec (CommRingCat.of κ))) (RelativeGroupLaw.baseChangeStr r g) →
        SchemeHomOver (𝟙 (Spec (CommRingCat.of κ))) (RelativeGroupLaw.baseChangeStr r g) :=
      fun x => ⟨σp ≫ x.1 ≫ Tw.hom, htwist_over x⟩
    have twist_coe : ∀ x, (twist x).1 = σp ≫ x.1 ≫ Tw.hom := fun x => rfl

    have hψ : σp ≫ (𝟙 (Spec (CommRingCat.of κ)) ≫ r) = 𝟙 (Spec (CommRingCat.of κ)) ≫ r := by
      rw [Category.id_comp, hsp]
    have htoBase : ∀ x, RelativeGroupLaw.baseChangePointToBase r (twist x) =
        GoodReductionJacobian.schemeHomOverComp σp hψ (RelativeGroupLaw.baseChangePointToBase r x) := by
      intro x
      apply Subtype.ext
      rw [RelativeGroupLaw.baseChangePointToBase_coe, GoodReductionJacobian.schemeHomOverComp_coe,
        RelativeGroupLaw.baseChangePointToBase_coe, twist_coe, Category.assoc, Category.assoc, hTw1]
    have twist_mul : ∀ x y, twist ((L.baseChange r).mul _ x y) = (L.baseChange r).mul _ (twist x) (twist y) := by
      intro x y
      have hinj : Function.Injective (RelativeGroupLaw.baseChangePointToBase (f := g) r
          (t' := 𝟙 (Spec (CommRingCat.of κ)))) := fun a b hab => by
        rw [← RelativeGroupLaw.baseChangePointOfBase_toBase r a, hab, RelativeGroupLaw.baseChangePointOfBase_toBase]
      apply hinj
      rw [htoBase, RelativeGroupLaw.baseChangePointToBase_mul, RelativeGroupLaw.baseChangePointToBase_mul,
        L.mul_natural _ _ σp hψ, htoBase, htoBase]

    let cs : (torusCoord κ t →ₐ[κ] κ) → (torusCoord κ t →ₐ[κ] κ) := fun η =>
      { toRingHom := sbar.symm.toRingHom.comp (η.toRingHom.comp (AddMonoidAlgebra.mapRingHom (Fin t → ℤ) sbar.toRingHom))
        commutes' := fun c => by
          simp only [RingHom.toMonoidHom_eq_coe, OneHom.toFun_eq_coe, MonoidHom.toOneHom_coe, MonoidHom.coe_coe,
            RingHom.comp_apply, AddMonoidAlgebra.coe_algebraMap, Function.comp_apply, Algebra.algebraMap_self,
            RingHom.id_apply, AddMonoidAlgebra.mapRingHom_single]
          change sbar.symm (η (algebraMap κ (torusCoord κ t) (sbar c))) = c
          rw [AlgHom.commutes, Algebra.algebraMap_self, RingHom.id_apply, RingEquiv.symm_apply_apply] }
    have cs_single : ∀ η v, cs η (AddMonoidAlgebra.single v 1) = sbar.symm (η (AddMonoidAlgebra.single v 1)) := by
      intro η v
      change sbar.symm (η (AddMonoidAlgebra.mapRingHom (Fin t → ℤ) sbar.toRingHom (AddMonoidAlgebra.single v 1))) = _
      rw [AddMonoidAlgebra.mapRingHom_single, RingEquiv.toRingHom_eq_coe, RingEquiv.coe_toRingHom, map_one]

    have hK : ∀ η, NeronModelInfra.schemeHomOverComp (torusPtId κ t η) τ' =
        twist (NeronModelInfra.schemeHomOverComp (torusPtId κ t (cs η)) τ) := by
      intro η
      apply Subtype.ext
      rw [NeronModelInfra.schemeHomOverComp_coe, twist_coe, NeronModelInfra.schemeHomOverComp_coe]
      change Spec.map (CommRingCat.ofHom η.toRingHom) ≫ mσ ≫ τ.1 ≫ Tw.hom =
        σp ≫ (Spec.map (CommRingCat.ofHom (cs η).toRingHom) ≫ τ.1) ≫ Tw.hom
      simp only [← Category.assoc]
      congr 2
      change Spec.map _ ≫ Spec.map _ = Spec.map _ ≫ Spec.map _
      rw [← Spec.map_comp, ← Spec.map_comp, ← CommRingCat.ofHom_comp, ← CommRingCat.ofHom_comp]
      congr 2
      refine RingHom.ext fun a => ?_
      change η (AddMonoidAlgebra.mapRingHom (Fin t → ℤ) sbar.toRingHom a) =
        sbar (sbar.symm (η (AddMonoidAlgebra.mapRingHom (Fin t → ℤ) sbar.toRingHom a)))
      rw [RingEquiv.apply_symm_apply]

    have conv_single : ∀ (c c' : WithConv (torusCoord κ t →ₐ[κ] κ)) (v : Fin t → ℤ),
        (c * c') (AddMonoidAlgebra.single v 1) = c (AddMonoidAlgebra.single v 1) * c' (AddMonoidAlgebra.single v 1) := by
      intro c c' v
      rw [AlgHom.convMul_apply, AddMonoidAlgebra.comul_single, CommSemiring.comul_apply, TensorProduct.map_tmul,
        Algebra.TensorProduct.lift_tmul]
      simp
    have hC : ∀ χ χ' : WithConv (torusCoord κ t →ₐ[κ] κ),
        cs (χ * χ').ofConv = (WithConv.toConv (cs χ.ofConv) * WithConv.toConv (cs χ'.ofConv)).ofConv := by
      intro χ χ'
      refine AddMonoidAlgebra.algHom_ext (fun v => ?_) (Subsingleton.elim _ _)
      rw [cs_single]
      change sbar.symm ((χ * χ') (AddMonoidAlgebra.single v 1)) =
        (WithConv.toConv (cs χ.ofConv) * WithConv.toConv (cs χ'.ofConv)) (AddMonoidAlgebra.single v 1)
      rw [conv_single, conv_single, map_mul]
      change _ = cs χ.ofConv (AddMonoidAlgebra.single v 1) * cs χ'.ofConv (AddMonoidAlgebra.single v 1)
      rw [cs_single, cs_single]

    intro χ χ'
    rw [hK, hK, hK, hC, hτmul, twist_mul]
  ·
    intro hci
    change IsClosedImmersion (mσ ≫ τ.1 ≫ Tw.hom)
    haveI := hci
    haveI : IsIso mσ := by
      refine ⟨⟨Spec.map (CommRingCat.ofHom (AddMonoidAlgebra.mapRingHom (Fin t → ℤ) sbar.symm.toRingHom)), ?_, ?_⟩⟩
      · change Spec.map _ ≫ Spec.map _ = 𝟙 _
        rw [← Spec.map_comp, ← CommRingCat.ofHom_comp, ← AddMonoidAlgebra.mapRingHom_comp,
          RingEquiv.toRingHom_comp_symm_toRingHom, AddMonoidAlgebra.mapRingHom_id, CommRingCat.ofHom_id, Spec.map_id]
      · change Spec.map _ ≫ Spec.map _ = 𝟙 _
        rw [← Spec.map_comp, ← CommRingCat.ofHom_comp, ← AddMonoidAlgebra.mapRingHom_comp,
          RingEquiv.symm_toRingHom_comp_toRingHom, AddMonoidAlgebra.mapRingHom_id, CommRingCat.ofHom_id, Spec.map_id]
    infer_instance
