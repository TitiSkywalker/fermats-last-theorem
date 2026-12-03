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
namespace P2MW.S_GoodReductionJacobian_RelativeGroupLaw_isPullback_mul_fst

set_option autoImplicit false
set_option backward.isDefEq.respectTransparency false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra GoodReductionJacobian

universe u

namespace ShearB6

variable {R : Type u} [CommRing R] {G : Scheme.{u}} {g : G ⟶ Spec (CommRingCat.of R)}
  (LG : RelativeGroupLaw R g)

lemma inv_natural {T T' : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R))
    (t' : T' ⟶ Spec (CommRingCat.of R)) (ψ : T' ⟶ T) (hψ : ψ ≫ t = t') (x : SchemeHomOver t g) :
    GoodReductionJacobian.schemeHomOverComp ψ hψ (LG.inv t x) =
      LG.inv t' (GoodReductionJacobian.schemeHomOverComp ψ hψ x) := by
  have hyz : LG.mul t' (GoodReductionJacobian.schemeHomOverComp ψ hψ (LG.inv t x))
      (GoodReductionJacobian.schemeHomOverComp ψ hψ x) = LG.one t' := by
    rw [← LG.mul_natural t t' ψ hψ, LG.inv_mul_cancel, LG.one_natural]
  calc GoodReductionJacobian.schemeHomOverComp ψ hψ (LG.inv t x)
      = LG.mul t' (GoodReductionJacobian.schemeHomOverComp ψ hψ (LG.inv t x)) (LG.one t') :=
        (LG.mul_one t' _).symm
    _ = LG.mul t' (GoodReductionJacobian.schemeHomOverComp ψ hψ (LG.inv t x))
          (LG.mul t' (GoodReductionJacobian.schemeHomOverComp ψ hψ x)
            (LG.inv t' (GoodReductionJacobian.schemeHomOverComp ψ hψ x))) := by rw [LG.mul_inv_cancel]
    _ = LG.mul t' (LG.mul t' (GoodReductionJacobian.schemeHomOverComp ψ hψ (LG.inv t x))
          (GoodReductionJacobian.schemeHomOverComp ψ hψ x))
          (LG.inv t' (GoodReductionJacobian.schemeHomOverComp ψ hψ x)) := by rw [LG.mul_assoc]
    _ = LG.inv t' (GoodReductionJacobian.schemeHomOverComp ψ hψ x) := by rw [hyz, LG.one_mul]

end ShearB6

open ShearB6 in
theorem solution
    {R : Type u} [CommRing R] {G : Scheme.{u}} {g : G ⟶ Spec (CommRingCat.of R)} (LG : RelativeGroupLaw R g) :
    IsPullback
      (LG.mul (pullback.fst g g ≫ g) ⟨pullback.fst g g, rfl⟩ ⟨pullback.snd g g, pullback.condition.symm⟩).1
      (pullback.fst g g) g g := by

  set A : SchemeHomOver (pullback.fst g g ≫ g) g := ⟨pullback.fst g g, rfl⟩ with hA
  set B : SchemeHomOver (pullback.fst g g ≫ g) g := ⟨pullback.snd g g, pullback.condition.symm⟩ with hB

  have wφ : pullback.fst g g ≫ g = (LG.mul _ A B).1 ≫ g := (LG.mul _ A B).2.symm
  have wψ : pullback.fst g g ≫ g = (LG.mul _ (LG.inv _ A) B).1 ≫ g := (LG.mul _ (LG.inv _ A) B).2.symm
  let φ : pullback g g ⟶ pullback g g := pullback.lift (pullback.fst g g) (LG.mul _ A B).1 wφ
  let ψ : pullback g g ⟶ pullback g g := pullback.lift (pullback.fst g g) (LG.mul _ (LG.inv _ A) B).1 wψ
  have hφ₁ : φ ≫ pullback.fst g g = pullback.fst g g := pullback.lift_fst _ _ _
  have hφ₂ : φ ≫ pullback.snd g g = (LG.mul _ A B).1 := pullback.lift_snd _ _ _
  have hψ₁ : ψ ≫ pullback.fst g g = pullback.fst g g := pullback.lift_fst _ _ _
  have hψ₂ : ψ ≫ pullback.snd g g = (LG.mul _ (LG.inv _ A) B).1 := pullback.lift_snd _ _ _
  have hφt : φ ≫ pullback.fst g g ≫ g = pullback.fst g g ≫ g := by rw [← Category.assoc, hφ₁]
  have hψt : ψ ≫ pullback.fst g g ≫ g = pullback.fst g g ≫ g := by rw [← Category.assoc, hψ₁]

  have hφA : GoodReductionJacobian.schemeHomOverComp φ hφt A = A := Subtype.ext hφ₁
  have hφB : GoodReductionJacobian.schemeHomOverComp φ hφt B = LG.mul _ A B := Subtype.ext hφ₂
  have hψA : GoodReductionJacobian.schemeHomOverComp ψ hψt A = A := Subtype.ext hψ₁
  have hψB : GoodReductionJacobian.schemeHomOverComp ψ hψt B = LG.mul _ (LG.inv _ A) B := Subtype.ext hψ₂

  have h1 : φ ≫ (LG.mul _ (LG.inv _ A) B).1 = pullback.snd g g := by
    change (GoodReductionJacobian.schemeHomOverComp φ hφt (LG.mul _ (LG.inv _ A) B)).1 = B.1
    rw [LG.mul_natural _ _ φ hφt, inv_natural LG _ _ φ hφt, hφA, hφB, ← LG.mul_assoc,
      LG.inv_mul_cancel, LG.one_mul]
  have h2 : ψ ≫ (LG.mul _ A B).1 = pullback.snd g g := by
    change (GoodReductionJacobian.schemeHomOverComp ψ hψt (LG.mul _ A B)).1 = B.1
    rw [LG.mul_natural _ _ ψ hψt, hψA, hψB, ← LG.mul_assoc, LG.mul_inv_cancel, LG.one_mul]
  have hφψ : φ ≫ ψ = 𝟙 _ := by
    apply pullback.hom_ext
    · rw [Category.id_comp, Category.assoc, hψ₁, hφ₁]
    · rw [Category.id_comp, Category.assoc, hψ₂, h1]
  have hψφ : ψ ≫ φ = 𝟙 _ := by
    apply pullback.hom_ext
    · rw [Category.id_comp, Category.assoc, hφ₁, hψ₁]
    · rw [Category.id_comp, Category.assoc, hφ₂, h2]

  exact (IsPullback.of_hasPullback g g).flip.of_iso ⟨ψ, φ, hψφ, hφψ⟩ (Iso.refl _) (Iso.refl _) (Iso.refl _)
    (by rw [Iso.refl_hom, Category.comp_id]; exact h2.symm)
    (by rw [Iso.refl_hom, Category.comp_id]; exact hψ₁.symm) (by simp) (by simp)
