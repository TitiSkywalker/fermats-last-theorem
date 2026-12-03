import Mathlib
import Definitions.Def_WeierstrassCurve_ProjModel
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
namespace P2MW.S_WeierstrassProjModel_RelativeGroupLaw_exists_iso_comp_eq_and_comp_hom_eq_mul

set_option autoImplicit false

universe u

open AlgebraicGeometry CategoryTheory CategoryTheory.Limits NeronModelInfra WeierstrassProjModel

namespace A1Body

open AlgebraicGeometry CategoryTheory CategoryTheory.Limits NeronModelInfra WeierstrassProjModel

universe v

variable {R : Type v} [CommRing R] {A : Scheme.{v}} {f : A ⟶ Spec (CommRingCat.of R)}

noncomputable def transl (G : RelativeGroupLaw R f) (P : SchemeHomOver (𝟙 (Spec (CommRingCat.of R))) f) : A ⟶ A :=
  (G.mul f RelativeGroupLaw.idPoint (schemeHomOverComp f (Category.comp_id f) P)).1

theorem transl_over (G : RelativeGroupLaw R f) (P : SchemeHomOver (𝟙 (Spec (CommRingCat.of R))) f) :
    transl G P ≫ f = f :=
  (G.mul f RelativeGroupLaw.idPoint (schemeHomOverComp f (Category.comp_id f) P)).2

theorem comp_transl (G : RelativeGroupLaw R f) (P : SchemeHomOver (𝟙 (Spec (CommRingCat.of R))) f)
    {X : Scheme.{v}} (t : X ⟶ Spec (CommRingCat.of R)) (x : SchemeHomOver t f) :
    x.1 ≫ transl G P = (G.mul t x (schemeHomOverComp t (Category.comp_id t) P)).1 := by
  have hx : x.1 ≫ f = t := x.2
  have key := G.mul_natural f t x.1 hx RelativeGroupLaw.idPoint (schemeHomOverComp f (Category.comp_id f) P)
  have lhs : (schemeHomOverComp x.1 hx (G.mul f RelativeGroupLaw.idPoint (schemeHomOverComp f (Category.comp_id f) P))).1
      = x.1 ≫ transl G P := rfl
  have h1 : schemeHomOverComp x.1 hx (RelativeGroupLaw.idPoint (f := f)) = x := by
    apply Subtype.ext
    simp [schemeHomOverComp_coe]
  have h2 : schemeHomOverComp x.1 hx (schemeHomOverComp f (Category.comp_id f) P)
      = schemeHomOverComp t (Category.comp_id t) P := by
    apply Subtype.ext
    simp only [schemeHomOverComp_coe]
    rw [← Category.assoc, hx]
  rw [← lhs, key, h1, h2]

theorem transl_comp_transl (G : RelativeGroupLaw R f) (P Q : SchemeHomOver (𝟙 (Spec (CommRingCat.of R))) f) :
    transl G P ≫ transl G Q =
      (G.mul f RelativeGroupLaw.idPoint
        (G.mul f (schemeHomOverComp f (Category.comp_id f) P) (schemeHomOverComp f (Category.comp_id f) Q))).1 := by
  have h := comp_transl G Q f (G.mul f RelativeGroupLaw.idPoint (schemeHomOverComp f (Category.comp_id f) P))
  change transl G P ≫ transl G Q = _ at h
  rw [h, G.mul_assoc]

theorem comp_inv (G : RelativeGroupLaw R f) (P : SchemeHomOver (𝟙 (Spec (CommRingCat.of R))) f) :
    schemeHomOverComp f (Category.comp_id f) (G.inv _ P) = G.inv f (schemeHomOverComp f (Category.comp_id f) P) := by
  letI : Group (SchemeHomOver f f) := G.pointGroup f
  have hm := G.mul_natural (𝟙 _) f f (Category.comp_id f) (G.inv _ P) P
  rw [G.inv_mul_cancel, G.one_natural] at hm
  have h1 : schemeHomOverComp f (Category.comp_id f) (G.inv _ P) * schemeHomOverComp f (Category.comp_id f) P = 1 :=
    hm.symm
  exact eq_inv_of_mul_eq_one_left h1

theorem transl_mul_inv (G : RelativeGroupLaw R f) (P : SchemeHomOver (𝟙 (Spec (CommRingCat.of R))) f) :
    transl G P ≫ transl G (G.inv _ P) = 𝟙 A := by
  rw [transl_comp_transl, comp_inv]
  letI : Group (SchemeHomOver f f) := G.pointGroup f
  have h : G.mul f (schemeHomOverComp f (Category.comp_id f) P) (G.inv f (schemeHomOverComp f (Category.comp_id f) P))
      = G.one f := mul_inv_cancel (schemeHomOverComp f (Category.comp_id f) P)
  rw [h, G.mul_one]

theorem transl_inv_mul (G : RelativeGroupLaw R f) (P : SchemeHomOver (𝟙 (Spec (CommRingCat.of R))) f) :
    transl G (G.inv _ P) ≫ transl G P = 𝟙 A := by
  rw [transl_comp_transl, comp_inv, G.inv_mul_cancel, G.mul_one]

end A1Body

open AlgebraicGeometry CategoryTheory CategoryTheory.Limits NeronModelInfra WeierstrassProjModel in
theorem solution
    {R : Type u} [CommRing R] {A : Scheme.{u}} {f : A ⟶ Spec (CommRingCat.of R)}
    (G : RelativeGroupLaw R f) (P : SchemeHomOver (𝟙 (Spec (CommRingCat.of R))) f) :
    ∃ τ : A ≅ A,
      τ.hom ≫ f = f ∧
      ∀ {X : Scheme.{u}} (t : X ⟶ Spec (CommRingCat.of R)) (x : SchemeHomOver t f),
        x.1 ≫ τ.hom = (G.mul t x (schemeHomOverComp t (Category.comp_id t) P)).1 := by
  refine ⟨⟨A1Body.transl G P, A1Body.transl G (G.inv _ P), A1Body.transl_mul_inv G P, A1Body.transl_inv_mul G P⟩,
    A1Body.transl_over G P, ?_⟩
  intro X t x
  exact A1Body.comp_transl G P t x
