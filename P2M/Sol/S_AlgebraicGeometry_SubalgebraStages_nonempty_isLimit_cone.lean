import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.CategoryTheory.IsoCat
import Mathlib.CategoryTheory.Limits.Shapes.Preorder.HasIterationOfShape
import Mathlib.CategoryTheory.Presentable.LocallyPresentable
import Mathlib.Computability.Reduce
import Mathlib.Geometry.Manifold.Sheaf.Smooth
import Mathlib.Order.Category.PartOrdEmb
import Mathlib
import Definitions.Def_AlgebraicGeometry_SubalgebraStages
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
namespace P2MW.S_AlgebraicGeometry_SubalgebraStages_nonempty_isLimit_cone

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry Opposite

universe u

namespace LimBC

variable {A₀ : Type u} [CommRing A₀] {A : Type u} [CommRing A] [Algebra A₀ A]
variable {ι : Type u} [Preorder ι] (S : ι →o Subalgebra A₀ A)

noncomputable def ringDiagram : ι ⥤ CommRingCat.{u} where
  obj i := CommRingCat.of ↥(S i)
  map {i j} h := CommRingCat.ofHom (Subalgebra.inclusion (S.mono h.le)).toRingHom
  map_id _ := by ext; rfl
  map_comp _ _ := by ext; rfl

noncomputable def ringCocone : Cocone (ringDiagram S) where
  pt := CommRingCat.of A
  ι := { app i := CommRingCat.ofHom (S i).val.toRingHom
         naturality _ _ _ := by ext; rfl }

theorem nonempty_isColimit_ringCocone [IsDirected ι (· ≤ ·)] [Nonempty ι] (hS : ∀ a : A, ∃ i, a ∈ S i) :
    Nonempty (IsColimit (ringCocone S)) := by
  have : ReflectsColimit (ringDiagram S) (CategoryTheory.forget CommRingCat.{u}) :=
    reflectsColimit_of_reflectsIsomorphisms _ _
  refine ⟨isColimitOfReflects (CategoryTheory.forget CommRingCat.{u}) ?_⟩
  refine Types.FilteredColimit.isColimitOf _ _ ?_ ?_
  · rintro (x : A)
    obtain ⟨i, hi⟩ := hS x
    exact ⟨i, (⟨x, hi⟩ : ↥(S i)), rfl⟩
  · rintro i j (x : ↥(S i)) (y : ↥(S j)) (h : (x : A) = y)
    obtain ⟨k, hik, hjk⟩ := directed_of (· ≤ ·) i j
    refine ⟨k, homOfLE hik, homOfLE hjk, ?_⟩
    change (Subalgebra.inclusion (S.mono hik) x : ↥(S k)) = Subalgebra.inclusion (S.mono hjk) y
    exact Subtype.ext h

theorem specCone_eq : SubalgebraStages.specCone S = Scheme.Spec.mapCone (ringCocone S).op := rfl

theorem nonempty_isLimit_specCone [IsDirected ι (· ≤ ·)] [Nonempty ι] (hS : ∀ a : A, ∃ i, a ∈ S i) :
    Nonempty (IsLimit (SubalgebraStages.specCone S)) :=
  ⟨by rw [specCone_eq]; exact isLimitOfPreserves Scheme.Spec (nonempty_isColimit_ringCocone S hS).some.op⟩

end LimBC

open LimBC _root_.AlgebraicGeometry.SubalgebraStages in
theorem solution
    {A₀ : Type u} [CommRing A₀] {A : Type u} [CommRing A] [Algebra A₀ A]
    {ι : Type u} [Preorder ι] [IsDirected ι (· ≤ ·)] [Nonempty ι]
    (S : ι →o Subalgebra A₀ A) (hS : ∀ a : A, ∃ i, a ∈ S i)
    {X : Scheme.{u}} (f : X ⟶ Spec (CommRingCat.of A₀)) :
    Nonempty (IsLimit (SubalgebraStages.cone S f)) := by
  classical
  obtain ⟨hL⟩ := nonempty_isLimit_specCone S hS
  obtain ⟨i₀⟩ := (inferInstance : Nonempty ι)

  let τ : ∀ (t : Cone (diagram S f)) (i : ι), t.pt ⟶ pullback f (specHom S i) := fun t i => t.π.app (op i)
  have hτ : ∀ (t : Cone (diagram S f)) {i j : ι} (h : i ≤ j), τ t j ≫ trans S f h = τ t i :=
    fun t i j h => t.w ((homOfLE h).op : op j ⟶ op i)

  have hfst : ∀ (t : Cone (diagram S f)) (i j : ι),
      τ t i ≫ pullback.fst f (specHom S i) = τ t j ≫ pullback.fst f (specHom S j) := by
    intro t i j
    obtain ⟨k, hik, hjk⟩ := directed_of (· ≤ ·) i j
    rw [← hτ t hik, ← hτ t hjk, Category.assoc, Category.assoc, trans_fst, trans_fst]

  let sc : ∀ t : Cone (diagram S f), Cone (specDiagram S) := fun t =>
    { pt := t.pt
      π := { app i := τ t i.unop ≫ pullback.snd f (specHom S i.unop)
             naturality {i j} h := by
               simp only [Functor.const_obj_obj, Functor.const_obj_map, Category.id_comp]
               show τ t j.unop ≫ pullback.snd f (specHom S j.unop) =
                 (τ t i.unop ≫ pullback.snd f (specHom S i.unop)) ≫ specTrans S h.unop.le
               rw [← hτ t h.unop.le, Category.assoc, Category.assoc, trans_snd] } }
  have h1 : ∀ (t : Cone (diagram S f)) (i : ι),
      hL.lift (sc t) ≫ specLeg S i = τ t i ≫ pullback.snd f (specHom S i) := fun t i => hL.fac (sc t) (op i)

  have hw : ∀ t : Cone (diagram S f),
      (τ t i₀ ≫ pullback.fst f (specHom S i₀)) ≫ f = hL.lift (sc t) ≫ specHomTop := by
    intro t
    rw [Category.assoc, pullback.condition, ← specLeg_specHom S i₀, reassoc_of% (h1 t i₀)]
  refine ⟨{ lift := fun t => pullback.lift (τ t i₀ ≫ pullback.fst f (specHom S i₀)) (hL.lift (sc t)) (hw t),
            fac := ?_, uniq := ?_ }⟩
  · intro t i
    change pullback.lift (τ t i₀ ≫ pullback.fst f (specHom S i₀)) (hL.lift (sc t)) (hw t) ≫ leg S f i.unop = τ t i.unop
    apply pullback.hom_ext
    · rw [Category.assoc, leg_fst, pullback.lift_fst]
      exact hfst t i₀ i.unop
    · rw [Category.assoc, leg_snd, pullback.lift_snd_assoc, h1]
  · intro t m hm
    have hm' : ∀ i : ι, m ≫ leg S f i = τ t i := fun i => hm (op i)
    change m = pullback.lift (τ t i₀ ≫ pullback.fst f (specHom S i₀)) (hL.lift (sc t)) (hw t)
    apply pullback.hom_ext
    · rw [pullback.lift_fst, ← hm' i₀, Category.assoc, leg_fst]
    · rw [pullback.lift_snd]
      apply hL.uniq (sc t) (m ≫ pullback.snd f specHomTop)
      intro i
      change (m ≫ pullback.snd f specHomTop) ≫ specLeg S i.unop = τ t i.unop ≫ pullback.snd f (specHom S i.unop)
      rw [← hm' i.unop, Category.assoc, Category.assoc, leg_snd]
