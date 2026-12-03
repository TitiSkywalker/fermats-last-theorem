import Mathlib.AlgebraicGeometry.Modules.Sheaf
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.CategoryTheory.Bicategory.Span.Basic
import Mathlib.CategoryTheory.Groupoid.Discrete
import Mathlib.GroupTheory.IsPerfect
import Mathlib
import Definitions.Def_GoodReductionJacobian_RelativeGroupLawKernel
import Definitions.Def_JacJ1Iface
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
namespace P2MW.S_GoodReductionJacobian_RelativeGroupLaw_exists_ideal_nsmul_eq_one_iff_le_ker

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra GoodReductionJacobian

attribute [local instance] MvPolynomial.gradedAlgebra

theorem solution
    {S : Type} [CommRing S] {A : Scheme} {f : A ⟶ Spec (CommRingCat.of S)}
    (L : RelativeGroupLaw S f) (hA : AbelianSchemePropertyBundle S f) (n : ℕ)
    (P : SchemeHomOver (𝟙 (Spec (CommRingCat.of S))) f) :
    ∃ I : Ideal S, ∀ (S' : Type) [CommRing S'] (φ : S →+* S'),
      L.nsmul (Spec.map (CommRingCat.ofHom φ)) n
          (schemeHomOverComp (Spec.map (CommRingCat.ofHom φ)) (Category.comp_id _) P) =
        L.one (Spec.map (CommRingCat.ofHom φ)) ↔ I ≤ RingHom.ker φ := by
  classical
  haveI : IsProper f := hA.proper
  set Q : SchemeHomOver (𝟙 (Spec (CommRingCat.of S))) f := L.nsmul (𝟙 _) n P with hQ
  set E : SchemeHomOver (𝟙 (Spec (CommRingCat.of S))) f := L.one (𝟙 _) with hE

  have hnat : ∀ {T T' : Scheme} (t : T ⟶ Spec (CommRingCat.of S)) (t' : T' ⟶ Spec (CommRingCat.of S))
      (ψ : T' ⟶ T) (hψ : ψ ≫ t = t') (m : ℕ) (x : SchemeHomOver t f),
      schemeHomOverComp ψ hψ (L.nsmul t m x) = L.nsmul t' m (schemeHomOverComp ψ hψ x) := by
    intro T T' t t' ψ hψ m x
    induction m with
    | zero => simp only [RelativeGroupLaw.nsmul_zero]; exact L.one_natural t t' ψ hψ
    | succ m ih => simp only [RelativeGroupLaw.nsmul_succ]; rw [L.mul_natural, ih]

  have hiff : ∀ (S' : Type) [CommRing S'] (φ : S →+* S'),
      (L.nsmul (Spec.map (CommRingCat.ofHom φ)) n
          (schemeHomOverComp (Spec.map (CommRingCat.ofHom φ)) (Category.comp_id _) P) =
        L.one (Spec.map (CommRingCat.ofHom φ))) ↔
      Spec.map (CommRingCat.ofHom φ) ≫ Q.1 = Spec.map (CommRingCat.ofHom φ) ≫ E.1 := by
    intro S' _ φ
    rw [← hnat (𝟙 _) (Spec.map (CommRingCat.ofHom φ)) (Spec.map (CommRingCat.ofHom φ)) (Category.comp_id _) n P,
      ← L.one_natural (𝟙 _) (Spec.map (CommRingCat.ofHom φ)) (Spec.map (CommRingCat.ofHom φ)) (Category.comp_id _)]
    exact ⟨fun h => congrArg Subtype.val h, fun h => Subtype.ext h⟩

  haveI hEci : IsClosedImmersion E.1 := by
    haveI : IsIso (E.1 ≫ f) := by rw [E.2]; infer_instance
    have hfac : E.1 = pullback.lift (𝟙 _) E.1 (Category.id_comp (E.1 ≫ f)) ≫ pullback.snd (E.1 ≫ f) f :=
      (pullback.lift_snd _ _ _).symm
    rw [hfac]; infer_instance

  haveI hp₁ : IsClosedImmersion (pullback.fst Q.1 E.1) := inferInstance
  have hp12 : pullback.fst Q.1 E.1 = pullback.snd Q.1 E.1 := by
    have h1 := congrArg (fun k => k ≫ f) (pullback.condition (f := Q.1) (g := E.1))
    simp only [Category.assoc] at h1
    rw [Q.2, E.2, Category.comp_id, Category.comp_id] at h1
    exact h1
  obtain ⟨hZaff, hsurj⟩ := IsClosedImmersion.isAffine_surjective_of_isAffine (pullback.fst Q.1 E.1)
  haveI := hZaff
  let θ : S →+* Γ(pullback Q.1 E.1, ⊤) :=
    (pullback.fst Q.1 E.1).appTop.hom.comp (Scheme.ΓSpecIso (CommRingCat.of S)).inv.hom
  have hθsurj : Function.Surjective θ :=
    hsurj.comp (ConcreteCategory.bijective_of_isIso (Scheme.ΓSpecIso (CommRingCat.of S)).inv).surjective
  refine ⟨RingHom.ker θ, fun S' _ φ => ?_⟩
  rw [hiff]

  have hφ : ∀ x : S, φ x = (Scheme.ΓSpecIso (CommRingCat.of S')).hom
      ((Spec.map (CommRingCat.ofHom φ)).appTop ((Scheme.ΓSpecIso (CommRingCat.of S)).inv x)) := by
    intro x
    have h := Scheme.ΓSpecIso_naturality (CommRingCat.ofHom φ)
    have h' := congrArg (fun k => k.hom ((Scheme.ΓSpecIso (CommRingCat.of S)).inv x)) h
    simp only [CommRingCat.hom_comp, RingHom.comp_apply] at h'
    rw [h']
    change φ x = φ (((Scheme.ΓSpecIso (CommRingCat.of S)).inv ≫ (Scheme.ΓSpecIso (CommRingCat.of S)).hom).hom x)
    rw [Iso.inv_hom_id]; rfl
  constructor
  · intro h
    set l := pullback.lift (Spec.map (CommRingCat.ofHom φ)) (Spec.map (CommRingCat.ofHom φ)) h with hl
    have hlp : l ≫ pullback.fst Q.1 E.1 = Spec.map (CommRingCat.ofHom φ) := pullback.lift_fst _ _ _
    intro x hx
    rw [RingHom.mem_ker] at hx ⊢
    rw [hφ x, ← hlp, Scheme.Hom.comp_appTop]
    change (Scheme.ΓSpecIso (CommRingCat.of S')).hom (l.appTop (θ x)) = 0
    rw [hx, map_zero, map_zero]
  · intro hI
    have hI' : ∀ a ∈ RingHom.ker θ, φ a = 0 := fun a ha => hI ha
    let e := RingHom.quotientKerEquivOfSurjective hθsurj
    let ψ : Γ(pullback Q.1 E.1, ⊤) →+* S' := (Ideal.Quotient.lift (RingHom.ker θ) φ hI').comp e.symm.toRingHom
    have hψθ : ∀ x, ψ (θ x) = φ x := by
      intro x
      show Ideal.Quotient.lift (RingHom.ker θ) φ hI' (e.symm (θ x)) = φ x
      rw [RingHom.quotientKerEquivOfSurjective_symm_apply, Ideal.Quotient.lift_mk]
    let l : Spec (CommRingCat.of S') ⟶ pullback Q.1 E.1 :=
      Spec.map (CommRingCat.ofHom ψ) ≫ (pullback Q.1 E.1).isoSpec.inv
    have hlp : l ≫ pullback.fst Q.1 E.1 = Spec.map (CommRingCat.ofHom φ) := by
      have hn := Scheme.isoSpec_hom_naturality (pullback.fst Q.1 E.1)
      have h2 : (pullback Q.1 E.1).isoSpec.inv ≫ pullback.fst Q.1 E.1 =
          Spec.map (pullback.fst Q.1 E.1).appTop ≫ Spec.map (Scheme.ΓSpecIso (CommRingCat.of S)).inv := by
        rw [← Scheme.isoSpec_Spec_inv, Iso.inv_comp_eq, ← Category.assoc, hn, Category.assoc, Iso.hom_inv_id,
          Category.comp_id]
      show (Spec.map (CommRingCat.ofHom ψ) ≫ (pullback Q.1 E.1).isoSpec.inv) ≫ pullback.fst Q.1 E.1 = _
      rw [Category.assoc, h2, ← Spec.map_comp, ← Spec.map_comp]
      congr 1
      apply CommRingCat.hom_ext
      ext x
      exact hψθ x
    calc Spec.map (CommRingCat.ofHom φ) ≫ Q.1 = l ≫ pullback.fst Q.1 E.1 ≫ Q.1 := by rw [← hlp, Category.assoc]
      _ = l ≫ pullback.snd Q.1 E.1 ≫ E.1 := by rw [pullback.condition]
      _ = l ≫ pullback.fst Q.1 E.1 ≫ E.1 := by rw [← hp12]
      _ = Spec.map (CommRingCat.ofHom φ) ≫ E.1 := by rw [← Category.assoc, hlp]
