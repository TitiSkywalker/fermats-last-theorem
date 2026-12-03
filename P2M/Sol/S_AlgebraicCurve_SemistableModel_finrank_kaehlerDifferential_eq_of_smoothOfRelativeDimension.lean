import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Finiteness.ModuleFinitePresentation
import Mathlib.RingTheory.TotallySplit
import Mathlib
import Definitions.Def_AlgebraicCurve_SemistableModel
import Definitions.Def_AlgebraicGeometry_KwSmoothIrredRelDimConstantEngine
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
namespace P2MW.S_AlgebraicCurve_SemistableModel_finrank_kaehlerDifferential_eq_of_smoothOfRelativeDimension

set_option autoImplicit false

open AlgebraicCurve CategoryTheory AlgebraicGeometry TensorProduct

namespace RD

theorem finrank_kaehler_fractionRing_eq
    {A : Type} [CommRing A] [IsDomain A] {L : Type} [Field L] [Algebra A L] [IsFractionRing A L]
    {C : Type} [CommRing C] [IsDomain C] [Algebra A C] (n : ℕ) [Algebra.IsStandardSmoothOfRelativeDimension n A C]
    {F : Type} [Field F] [Algebra C F] [IsFractionRing C F] [Algebra A F] [IsScalarTower A C F]
    [Algebra L F] [IsScalarTower A L F] :
    Module.Finite F (KaehlerDifferential L F) ∧ Module.finrank F (KaehlerDifferential L F) = n := by
  haveI : Algebra.IsStandardSmooth A C := Algebra.IsStandardSmoothOfRelativeDimension.isStandardSmooth n
  haveI : Algebra.FormallyEtale C F := Algebra.FormallyEtale.of_isLocalization (nonZeroDivisors C)
  have hrk : Module.rank C (Ω[C⁄A]) = n := Algebra.IsStandardSmoothOfRelativeDimension.rank_kaehlerDifferential n
  have hfr : Module.finrank C (Ω[C⁄A]) = n := Module.finrank_eq_of_rank_eq hrk

  let e1 : F ⊗[C] Ω[C⁄A] ≃ₗ[F] Ω[F⁄A] := KaehlerDifferential.tensorKaehlerEquivOfFormallyEtale A C F

  haveI : Algebra.FormallyUnramified A L := Algebra.FormallyUnramified.of_isLocalization (nonZeroDivisors A)
  have hz0 : ∀ z : F ⊗[L] Ω[L⁄A], z = 0 := fun z => by
    induction z using TensorProduct.induction_on with
    | zero => rfl
    | tmul f w => rw [Subsingleton.elim w 0, TensorProduct.tmul_zero]
    | add a b ha hb => rw [ha, hb, add_zero]
  have hinj : Function.Injective (KaehlerDifferential.map A L F F) := by
    intro y₁ y₂ h
    have h0 : KaehlerDifferential.map A L F F (y₁ - y₂) = 0 := by rw [map_sub, h, sub_self]
    obtain ⟨z, hz⟩ := (KaehlerDifferential.exact_mapBaseChange_map A L F (y₁ - y₂)).mp h0
    rw [hz0 z, map_zero] at hz
    exact sub_eq_zero.mp hz.symm
  let e2 : Ω[F⁄A] ≃ₗ[F] Ω[F⁄L] :=
    LinearEquiv.ofBijective (KaehlerDifferential.map A L F F) ⟨hinj, KaehlerDifferential.map_surjective A L F⟩
  let e : F ⊗[C] Ω[C⁄A] ≃ₗ[F] Ω[F⁄L] := e1.trans e2
  haveI : Module.Finite F (F ⊗[C] Ω[C⁄A]) := inferInstance
  refine ⟨Module.Finite.equiv e, ?_⟩
  rw [← e.finrank_eq, Module.finrank_baseChange, hfr]

end RD

theorem solution
    {A : Type} [CommRing A] [IsDomain A] {L : Type} [Field L] [Algebra A L] [IsFractionRing A L]
    {F : Type} [Field F] [Algebra L F]
    (X : Scheme.{0}) (toBase : X ⟶ Spec (CommRingCat.of A)) [IsIntegral X]
    (φ : F ≃+* X.functionField)
    (hφ : ∀ a : A, φ (algebraMap L F (algebraMap A L a)) = SemistableModel.baseToFunctionField toBase a)
    (W : X.Opens) (hW : (W : Set X).Nonempty) (n : ℕ) [SmoothOfRelativeDimension n (W.ι ≫ toBase)] :
    Module.Finite F (KaehlerDifferential L F) ∧ Module.finrank F (KaehlerDifferential L F) = n := by
  classical
  obtain ⟨x, hxW⟩ := hW
  obtain ⟨V, hV, hxV, hVn⟩ :=
    KwSmoothIrredRelDimConstantEngine.kw_exists_relDim_appLE_top_of_relDim (W.ι ≫ toBase) n ⟨x, hxW⟩
  have hV'n := KwSmoothIrredRelDimConstantEngine.kw_appLE_top_opensImage hVn
  have hV' : IsAffineOpen (W.ι ''ᵁ V) := hV.image_of_isOpenImmersion W.ι
  have hxV' : x ∈ W.ι ''ᵁ V := ⟨⟨x, hxW⟩, hxV, rfl⟩
  haveI : Nonempty ↥(W.ι ''ᵁ V) := ⟨⟨x, hxV'⟩⟩
  haveI : Nonempty ((W.ι ''ᵁ V : X.Opens) : Scheme.{0}) := ⟨⟨x, hxV'⟩⟩
  let C : Type := Γ(X, W.ι ''ᵁ V)
  letI algAC : Algebra A C :=
    ((toBase.appLE ⊤ (W.ι ''ᵁ V) le_top).hom.comp (Scheme.ΓSpecIso (CommRingCat.of A)).inv.hom).toAlgebra
  haveI : Algebra.IsStandardSmoothOfRelativeDimension n A C :=
    (RingHom.isStandardSmoothOfRelativeDimension_respectsIso (n := n)).2 (toBase.appLE ⊤ (W.ι ''ᵁ V) le_top).hom
      (Scheme.ΓSpecIso (CommRingCat.of A)).symm.commRingCatIsoToRingEquiv hV'n
  letI algCK : Algebra C X.functionField := (X.germToFunctionField (W.ι ''ᵁ V)).hom.toAlgebra
  haveI : IsFractionRing C X.functionField := functionField_isFractionRing_of_isAffineOpen X (W.ι ''ᵁ V) hV'
  letI algCF : Algebra C F :=
    ((φ.symm : X.functionField ≃+* F).toRingHom.comp (algebraMap C X.functionField)).toAlgebra
  haveI : IsFractionRing C F :=
    IsLocalization.isLocalization_of_algEquiv (nonZeroDivisors C)
      (AlgEquiv.ofRingEquiv (f := (φ.symm : X.functionField ≃+* F)) (fun _ => rfl))
  letI algAF : Algebra A F := ((algebraMap L F).comp (algebraMap A L)).toAlgebra
  haveI : IsScalarTower A L F := IsScalarTower.of_algebraMap_eq (fun _ => rfl)
  haveI : IsScalarTower A C F := by
    refine IsScalarTower.of_algebraMap_eq (fun a => ?_)
    apply φ.injective
    change φ (algebraMap L F (algebraMap A L a)) =
      φ ((φ.symm : X.functionField ≃+* F) ((X.germToFunctionField (W.ι ''ᵁ V)).hom
        ((toBase.appLE ⊤ (W.ι ''ᵁ V) le_top).hom ((Scheme.ΓSpecIso (CommRingCat.of A)).inv.hom a))))
    rw [hφ]
    erw [RingEquiv.apply_symm_apply]
    change (X.presheaf.germ ⊤ (genericPoint X) trivial).hom (toBase.appTop.hom _) =
      (X.presheaf.germ (W.ι ''ᵁ V) (genericPoint X) _).hom ((toBase.appLE ⊤ (W.ι ''ᵁ V) le_top).hom _)
    rw [Scheme.Hom.appLE, CommRingCat.comp_apply]
    exact (TopCat.Presheaf.germ_res_apply X.presheaf (homOfLE le_top) _ _ _).symm
  exact RD.finrank_kaehler_fractionRing_eq (A := A) (L := L) (C := C) (F := F) n
