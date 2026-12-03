import Mathlib.Algebra.Ring.IsFormallyReal
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.Topology.Category.Compactum
import Mathlib
import Definitions.Def_AlgebraicGeometry_FormalGroupAlongSection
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
namespace P2MW.S_GoodReductionJacobian_RelativeGroupLaw_isInfinitesimal_nilradical_iff_forall_field_schemeHomOverComp_eq_one

set_option autoImplicit false

open CategoryTheory AlgebraicGeometry NeronModelInfra GoodReductionJacobian

namespace R4InfNil

variable {B : Type} [CommRing B] {A : Scheme.{0}} {f : A ⟶ Spec (CommRingCat.of B)}

theorem isInfinitesimal_iff_val (L : RelativeGroupLaw B f) {R : Type} [CommRing R] [Algebra B R]
    (J : Ideal R) (Q : SchemeHomOver (Scheme.specOver (𝒪 := B) R) f) :
    L.IsInfinitesimal J Q ↔
      Spec.map (CommRingCat.ofHom (Ideal.Quotient.mkₐ B J).toRingHom) ≫ Q.1 =
        (L.one (Scheme.specOver (𝒪 := B) (R ⧸ J))).1 := by
  unfold RelativeGroupLaw.IsInfinitesimal
  exact ⟨fun h => congrArg Subtype.val h, fun h => Subtype.ext h⟩

theorem specMap_comp_one_val (L : RelativeGroupLaw B f) {R : Type} [CommRing R] [Algebra B R]
    {R' : Type} [CommRing R'] [Algebra B R'] (g : R →ₐ[B] R') :
    Spec.map (CommRingCat.ofHom g.toRingHom) ≫ (L.one (Scheme.specOver (𝒪 := B) R)).1 =
      (L.one (Scheme.specOver (𝒪 := B) R')).1 := by
  have h := L.one_natural (Scheme.specOver (𝒪 := B) R) (Scheme.specOver (𝒪 := B) R')
    (Spec.map (CommRingCat.ofHom g.toRingHom)) (Scheme.specMap_algHom_comp_specOver g)
  exact congrArg Subtype.val h

theorem forall_field_of_isInfinitesimal (L : RelativeGroupLaw B f) {R : Type} [CommRing R] [Algebra B R]
    (Q : SchemeHomOver (Scheme.specOver (𝒪 := B) R) f)
    (h : L.IsInfinitesimal (nilradical R) Q)
    (κ : Type) [Field κ] [Algebra B κ] (φ : R →ₐ[B] κ) :
    schemeHomOverComp (Spec.map (CommRingCat.ofHom φ.toRingHom))
      (Scheme.specMap_algHom_comp_specOver φ) Q = L.one (Scheme.specOver (𝒪 := B) κ) := by
  apply Subtype.ext
  rw [schemeHomOverComp_coe]

  have hker : ∀ a ∈ nilradical R, φ a = 0 := by
    intro a ha
    exact ((mem_nilradical.mp ha).map φ).eq_zero
  let φbar : (R ⧸ nilradical R) →ₐ[B] κ := Ideal.Quotient.liftₐ (nilradical R) φ hker
  have hring : CommRingCat.ofHom φ.toRingHom =
      CommRingCat.ofHom (Ideal.Quotient.mkₐ B (nilradical R)).toRingHom ≫ CommRingCat.ofHom φbar.toRingHom := by
    apply CommRingCat.hom_ext
    apply RingHom.ext
    intro r
    rfl
  rw [hring, Spec.map_comp, Category.assoc, (isInfinitesimal_iff_val L (nilradical R) Q).mp h]
  exact specMap_comp_one_val L φbar

theorem isInfinitesimal_of_forall_field (L : RelativeGroupLaw B f) [IsSeparated f]
    {R : Type} [CommRing R] [Algebra B R]
    (Q : SchemeHomOver (Scheme.specOver (𝒪 := B) R) f)
    (hall : ∀ (κ : Type) [Field κ] [Algebra B κ] (φ : R →ₐ[B] κ),
      schemeHomOverComp (Spec.map (CommRingCat.ofHom φ.toRingHom))
        (Scheme.specMap_algHom_comp_specOver φ) Q = L.one (Scheme.specOver (𝒪 := B) κ)) :
    L.IsInfinitesimal (nilradical R) Q := by
  rw [isInfinitesimal_iff_val]

  haveI hred : _root_.IsReduced (R ⧸ nilradical R) :=
    (Ideal.isRadical_iff_quotient_reduced _).mp (Ideal.radical_isRadical (⊥ : Ideal R))
  haveI : IsReduced (Spec (CommRingCat.of (R ⧸ nilradical R))) := inferInstance
  refine ext_of_fromSpecResidueField_eq _ _ f Set.univ dense_univ ?_ ?_
  · intro x _
    obtain ⟨ψ, hψ⟩ := Spec.map_surjective ((Spec (CommRingCat.of (R ⧸ nilradical R))).fromSpecResidueField x)
    rw [← hψ]

    let κ : Type := (Spec (CommRingCat.of (R ⧸ nilradical R))).residueField x
    let φ' : R →+* κ := ψ.hom.comp (Ideal.Quotient.mk (nilradical R))
    letI : Algebra B κ := (φ'.comp (algebraMap B R)).toAlgebra
    let φ : R →ₐ[B] κ :=
      { φ' with
        commutes' := fun b => rfl }
    have key := congrArg Subtype.val (hall κ φ)
    rw [schemeHomOverComp_coe] at key
    have hring : CommRingCat.ofHom φ.toRingHom =
        CommRingCat.ofHom (Ideal.Quotient.mkₐ B (nilradical R)).toRingHom ≫ ψ := by
      apply CommRingCat.hom_ext
      apply RingHom.ext
      intro r
      rfl
    rw [hring, Spec.map_comp, Category.assoc] at key
    rw [key]

    have hover : Spec.map ψ ≫ Scheme.specOver (𝒪 := B) (R ⧸ nilradical R) = Scheme.specOver (𝒪 := B) κ := by
      change Spec.map ψ ≫ Spec.map (CommRingCat.ofHom (algebraMap B (R ⧸ nilradical R))) =
        Spec.map (CommRingCat.ofHom (algebraMap B κ))
      rw [← Spec.map_comp]
      rfl
    have hone := L.one_natural (Scheme.specOver (𝒪 := B) (R ⧸ nilradical R)) (Scheme.specOver (𝒪 := B) κ)
      (Spec.map ψ) hover
    exact (congrArg Subtype.val hone).symm
  · rw [Category.assoc, Q.2, (L.one (Scheme.specOver (𝒪 := B) (R ⧸ nilradical R))).2]
    exact Scheme.specMap_algHom_comp_specOver (Ideal.Quotient.mkₐ B (nilradical R))

end R4InfNil

open R4InfNil in
theorem solution
    {B : Type} [CommRing B] {A : Scheme.{0}} {f : A ⟶ Spec (CommRingCat.of B)}
    (L : RelativeGroupLaw B f) [IsSeparated f]
    (R : Type) [CommRing R] [Algebra B R] (Q : SchemeHomOver (Scheme.specOver (𝒪 := B) R) f) :
    L.IsInfinitesimal (nilradical R) Q ↔
      ∀ (κ : Type) [Field κ] [Algebra B κ] (φ : R →ₐ[B] κ),
        schemeHomOverComp (Spec.map (CommRingCat.ofHom φ.toRingHom))
          (Scheme.specMap_algHom_comp_specOver φ) Q = L.one (Scheme.specOver (𝒪 := B) κ) :=
  ⟨fun h κ _ _ φ => forall_field_of_isInfinitesimal L Q h κ φ,
    fun h => isInfinitesimal_of_forall_field L Q h⟩
