import Mathlib.AlgebraicGeometry.Morphisms.WeaklyEtale
import Mathlib.CategoryTheory.Groupoid.Discrete
import Mathlib.RingTheory.PicardGroup
import Mathlib
import Definitions.Def_AlgebraicCurve_SemistableModel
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
namespace P2MW.S_AlgebraicCurve_exists_subring_ringEquiv_stalk_of_iso_pullback

set_option autoImplicit false

open AlgebraicCurve IsLocalRing CategoryTheory AlgebraicGeometry

theorem solution
    {L : Type} [Field L] [IsAlgClosed L] (A : ValuationSubring L)
    {F : Type} [Field F] [Algebra L F]
    (X : Scheme.{0}) (toBase : X ⟶ Spec (CommRingCat.of ↥A)) [IsIntegral X]
    (φ : F ≃+* X.functionField)
    (hφ : ∀ a : ↥A, φ (algebraMap L F (a : L)) = SemistableModel.baseToFunctionField toBase a)
    (A₀ : Type) [CommRing A₀] [IsDomain A₀] [IsDiscreteValuationRing A₀]
    (ι₀ : A₀ →+* ↥A) [IsLocalHom ι₀] (hι₀ : Function.Injective ι₀)
    (X₀ : Scheme.{0}) (toBase₀ : X₀ ⟶ Spec (CommRingCat.of A₀))
    [IsIntegral X₀] [LocallyOfFinitePresentation toBase₀]
    (iso : X ≅ Limits.pullback toBase₀ (Spec.map (CommRingCat.ofHom ι₀)))
    (hiso : iso.hom ≫ Limits.pullback.snd toBase₀ (Spec.map (CommRingCat.ofHom ι₀)) = toBase)
    (x : X) :
    let 𝒩 : Subring F := SemistableModel.localRing X φ x
    let pr := iso.hom ≫ Limits.pullback.fst toBase₀ (Spec.map (CommRingCat.ofHom ι₀))
    ∃ (𝒩₀ : Subring F) (θ : X₀.presheaf.stalk (pr.base x) ≃+* ↥𝒩₀),
      (∀ g : X₀.presheaf.stalk (pr.base x),
        ((θ g : ↥𝒩₀) : F) = φ.symm (algebraMap (X.presheaf.stalk x) X.functionField ((pr.stalkMap x).hom g))) ∧
      (∀ f : F, f ∈ 𝒩₀ ↔ ∃ g : X₀.presheaf.stalk (pr.base x),
        φ f = algebraMap (X.presheaf.stalk x) X.functionField ((pr.stalkMap x).hom g)) ∧
      𝒩₀ ≤ 𝒩 ∧ IsLocalRing ↥𝒩₀ ∧ IsNoetherianRing ↥𝒩₀ ∧
      (∀ a : A₀, algebraMap L F ((ι₀ a : ↥A) : L) ∈ 𝒩₀) ∧
      (∀ a : A₀, ((θ ((X₀.presheaf.germ ⊤ (pr.base x) trivial).hom
          (toBase₀.appTop.hom ((Scheme.ΓSpecIso (CommRingCat.of A₀)).inv.hom a))) : ↥𝒩₀) : F) =
        algebraMap L F ((ι₀ a : ↥A) : L)) := by
  intro 𝒩 pr
  classical

  have hw : pr ≫ toBase₀ = toBase ≫ Spec.map (CommRingCat.ofHom ι₀) := by
    show (iso.hom ≫ Limits.pullback.fst toBase₀ (Spec.map (CommRingCat.ofHom ι₀))) ≫ toBase₀ = _
    rw [Category.assoc, Limits.pullback.condition, ← Category.assoc, hiso]

  haveI hflatb : Flat (Spec.map (CommRingCat.ofHom ι₀)) := by
    rw [Flat.SpecMap_iff]
    show ι₀.Flat
    letI : Algebra A₀ ↥A := ι₀.toAlgebra
    show Module.Flat A₀ ↥A
    rw [Module.Flat.flat_iff_torsion_eq_bot_of_isBezout, Submodule.eq_bot_iff]
    intro m hm
    obtain ⟨a, ha⟩ := (Submodule.mem_torsion_iff _).mp hm
    have hne : ι₀ (a : A₀) ≠ 0 := by
      intro h0
      exact nonZeroDivisors.ne_zero a.2 (hι₀ (by rw [h0, map_zero]))
    have : ι₀ (a : A₀) * m = 0 := ha
    exact (mul_eq_zero.mp this).resolve_left hne
  haveI : Flat pr := by
    show Flat (iso.hom ≫ Limits.pullback.fst toBase₀ (Spec.map (CommRingCat.ofHom ι₀)))
    infer_instance

  have hinj1 : Function.Injective (pr.stalkMap x).hom := by
    letI alg : Algebra (X₀.presheaf.stalk (pr.base x)) (X.presheaf.stalk x) := (pr.stalkMap x).hom.toAlgebra
    haveI : Module.Flat (X₀.presheaf.stalk (pr.base x)) (X.presheaf.stalk x) := Flat.stalkMap pr x
    haveI : IsLocalHom (algebraMap (X₀.presheaf.stalk (pr.base x)) (X.presheaf.stalk x)) :=
      inferInstanceAs (IsLocalHom (pr.stalkMap x).hom)
    haveI := Module.FaithfullyFlat.of_flat_of_isLocalHom (A := X₀.presheaf.stalk (pr.base x))
      (B := X.presheaf.stalk x)
    exact FaithfulSMul.algebraMap_injective (X₀.presheaf.stalk (pr.base x)) (X.presheaf.stalk x)
  have hinj2 : Function.Injective (algebraMap (X.presheaf.stalk x) X.functionField) :=
    IsFractionRing.injective _ _

  let ψ : X₀.presheaf.stalk (pr.base x) →+* F :=
    φ.symm.toRingHom.comp ((algebraMap (X.presheaf.stalk x) X.functionField).comp (pr.stalkMap x).hom)
  have hψ : ∀ g, ψ g = φ.symm (algebraMap (X.presheaf.stalk x) X.functionField ((pr.stalkMap x).hom g)) :=
    fun g => rfl
  have hψinj : Function.Injective ψ := φ.symm.injective.comp (hinj2.comp hinj1)
  have hrr : Function.Bijective ψ.rangeRestrict :=
    ⟨fun a b h => hψinj (congrArg Subtype.val h), ψ.rangeRestrict_surjective⟩

  have hbase : ∀ a : A₀, (pr.stalkMap x).hom ((X₀.presheaf.germ ⊤ (pr.base x) trivial).hom
      (toBase₀.appTop.hom ((Scheme.ΓSpecIso (CommRingCat.of A₀)).inv.hom a))) =
      X.presheaf.germ ⊤ x trivial (toBase.appTop ((Scheme.ΓSpecIso (CommRingCat.of ↥A)).inv (ι₀ a))) := by
    intro a
    have h2 := congrArg (fun ψ => ψ.appTop ((Scheme.ΓSpecIso (CommRingCat.of A₀)).inv a)) hw
    have h3 := congrArg (fun ψ => ψ.hom a) (Scheme.ΓSpecIso_inv_naturality (CommRingCat.ofHom ι₀))
    simp only [Scheme.Hom.comp_appTop, CommRingCat.hom_comp, RingHom.coe_comp, Function.comp_apply,
      CommRingCat.hom_ofHom] at h2 h3
    erw [Scheme.Hom.germ_stalkMap_apply, h2, ← h3]
    rfl
  have hconst : ∀ a : A₀, ψ ((X₀.presheaf.germ ⊤ (pr.base x) trivial).hom
      (toBase₀.appTop.hom ((Scheme.ΓSpecIso (CommRingCat.of A₀)).inv.hom a))) = algebraMap L F ((ι₀ a : ↥A) : L) := by
    intro a
    rw [hψ, hbase, RingEquiv.symm_apply_eq, hφ]
    change (X.presheaf.stalkSpecializes ((genericPoint_spec X).specializes trivial))
        (X.presheaf.germ ⊤ x trivial _) = X.presheaf.germ ⊤ (genericPoint X) trivial _
    exact TopCat.Presheaf.germ_stalkSpecializes_apply _ _ _ _
  refine ⟨ψ.range, RingEquiv.ofBijective ψ.rangeRestrict hrr, fun g => rfl, fun f => ?_, ?_, ?_, ?_, fun a => ?_,
    fun a => ?_⟩
  ·
    rw [RingHom.mem_range]
    constructor
    · rintro ⟨g, rfl⟩; exact ⟨g, by rw [hψ, RingEquiv.apply_symm_apply]⟩
    · rintro ⟨g, hg⟩; exact ⟨g, by rw [hψ, ← hg, RingEquiv.symm_apply_apply]⟩
  ·
    rintro f ⟨g, rfl⟩
    exact ⟨(pr.stalkMap x).hom g, rfl⟩
  ·
    exact IsLocalRing.of_surjective' ψ.rangeRestrict ψ.rangeRestrict_surjective
  ·
    haveI : IsLocallyNoetherian X₀ := LocallyOfFiniteType.isLocallyNoetherian toBase₀
    exact isNoetherianRing_of_ringEquiv _ (RingEquiv.ofBijective ψ.rangeRestrict hrr)
  · exact ⟨_, hconst a⟩
  · exact hconst a
