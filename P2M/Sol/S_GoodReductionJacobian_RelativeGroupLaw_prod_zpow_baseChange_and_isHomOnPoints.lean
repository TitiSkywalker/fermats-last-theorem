import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Data.FinEnum
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib
import Definitions.Def_AlgebraicGeometry_RelativeGroupLawEndDegree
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
namespace P2MW.S_GoodReductionJacobian_RelativeGroupLaw_prod_zpow_baseChange_and_isHomOnPoints

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra GoodReductionJacobian

universe u

namespace HomPts
variable {R : Type u} [CommRing R] {A : Scheme.{u}} {f : A ⟶ Spec (CommRingCat.of R)} (L : RelativeGroupLaw R f)

theorem inv_natural {T T' : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R)) (t' : T' ⟶ Spec (CommRingCat.of R))
    (g : T' ⟶ T) (hg : g ≫ t = t') (x : SchemeHomOver t f) :
    schemeHomOverComp g hg (L.inv t x) = L.inv t' (schemeHomOverComp g hg x) := by
  letI := L.pointGroup t'
  have h : L.mul t' (schemeHomOverComp g hg (L.inv t x)) (schemeHomOverComp g hg x) = L.one t' := by
    rw [← L.mul_natural t t' g hg, L.inv_mul_cancel, L.one_natural]

  have h' : (schemeHomOverComp g hg (L.inv t x) : SchemeHomOver t' f) * schemeHomOverComp g hg x = 1 := h
  exact eq_inv_of_mul_eq_one_left h'

noncomputable def transHom (hc : L.IsCommutative) {T T' : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R))
    (t' : T' ⟶ Spec (CommRingCat.of R)) (g : T' ⟶ T) (hg : g ≫ t = t') :
    letI := L.pointCommGroup hc t
    letI := L.pointCommGroup hc t'
    SchemeHomOver t f →* SchemeHomOver t' f :=
  letI := L.pointCommGroup hc t
  letI := L.pointCommGroup hc t'
  { toFun := schemeHomOverComp g hg
    map_one' := L.one_natural t t' g hg
    map_mul' := fun x y => L.mul_natural t t' g hg x y }

end HomPts

theorem solution
    {R : Type u} [CommRing R] {A : Scheme.{u}} {f : A ⟶ Spec (CommRingCat.of R)}
    (L : RelativeGroupLaw R f) (hc : L.IsCommutative) (n : ℕ) (e : Fin n → ℤ) :
    (∀ (S' S'' : Type u) [CommRing S'] [CommRing S''] (ψ : S' →+* S'')
        (s : Spec (CommRingCat.of S') ⟶ Spec (CommRingCat.of R)) (s'' : Spec (CommRingCat.of S'') ⟶ Spec (CommRingCat.of R))
        (hs : Spec.map (CommRingCat.ofHom ψ) ≫ s = s'')
        (φ : Fin n → (pullback f s ⟶ A)) (hφ : ∀ l, φ l ≫ f = pullback.snd f s ≫ s),
      (letI := L.pointCommGroup hc (pullback.snd f s'' ≫ s'');
          (∏ l, (⟨pullback.lift (pullback.fst f s'') (pullback.snd f s'' ≫ Spec.map (CommRingCat.ofHom ψ)) (by rw [Category.assoc, hs]; exact pullback.condition) ≫ φ l, by rw [Category.assoc, hφ l, ← Category.assoc, pullback.lift_snd, Category.assoc, hs]⟩ : SchemeHomOver (pullback.snd f s'' ≫ s'') f) ^ (e l))).1 =
        pullback.lift (pullback.fst f s'') (pullback.snd f s'' ≫ Spec.map (CommRingCat.ofHom ψ)) (by rw [Category.assoc, hs]; exact pullback.condition) ≫
          (letI := L.pointCommGroup hc (pullback.snd f s ≫ s);
          (∏ l, (⟨φ l, hφ l⟩ : SchemeHomOver (pullback.snd f s ≫ s) f) ^ (e l))).1) ∧
    (∀ (S' : Type u) [CommRing S'] (s : Spec (CommRingCat.of S') ⟶ Spec (CommRingCat.of R))
        (φ : Fin n → (pullback f s ⟶ A)) (hφ : ∀ l, φ l ≫ f = pullback.snd f s ≫ s),
      (∀ l, (∀ (T : Scheme.{u}) (t' : T ⟶ Spec (CommRingCat.of S')) (P Q : SchemeHomOver (t' ≫ s) f),
          pullback.lift (L.mul (t' ≫ s) P Q).1 t' (L.mul (t' ≫ s) P Q).2 ≫ φ l =
            (L.mul (t' ≫ s)
              ⟨pullback.lift P.1 t' P.2 ≫ φ l, by rw [Category.assoc, hφ l, ← Category.assoc, pullback.lift_snd]⟩
              ⟨pullback.lift Q.1 t' Q.2 ≫ φ l, by rw [Category.assoc, hφ l, ← Category.assoc, pullback.lift_snd]⟩).1)) →
      ∀ (ω : pullback f s ⟶ A) (hω : ω ≫ f = pullback.snd f s ≫ s),
        ω = (letI := L.pointCommGroup hc (pullback.snd f s ≫ s);
          (∏ l, (⟨φ l, hφ l⟩ : SchemeHomOver (pullback.snd f s ≫ s) f) ^ (e l))).1 →
        (∀ (T : Scheme.{u}) (t' : T ⟶ Spec (CommRingCat.of S')) (P Q : SchemeHomOver (t' ≫ s) f),
          pullback.lift (L.mul (t' ≫ s) P Q).1 t' (L.mul (t' ≫ s) P Q).2 ≫ ω =
            (L.mul (t' ≫ s)
              ⟨pullback.lift P.1 t' P.2 ≫ ω, by rw [Category.assoc, hω, ← Category.assoc, pullback.lift_snd]⟩
              ⟨pullback.lift Q.1 t' Q.2 ≫ ω, by rw [Category.assoc, hω, ← Category.assoc, pullback.lift_snd]⟩).1)) := by
  refine ⟨?_, ?_⟩
  · intro S' S'' _ _ ψ s s'' hs φ hφ
    letI i1 : CommGroup (SchemeHomOver (pullback.snd f s ≫ s) f) := L.pointCommGroup hc _
    letI i2 : CommGroup (SchemeHomOver (pullback.snd f s'' ≫ s'') f) := L.pointCommGroup hc _
    have hG : pullback.lift (pullback.fst f s'') (pullback.snd f s'' ≫ Spec.map (CommRingCat.ofHom ψ))
        (by rw [Category.assoc, hs]; exact pullback.condition) ≫ pullback.snd f s ≫ s = pullback.snd f s'' ≫ s'' := by
      rw [← Category.assoc, pullback.lift_snd, Category.assoc, hs]
    have key : ∀ x : SchemeHomOver (pullback.snd f s ≫ s) f,
        pullback.lift (pullback.fst f s'') (pullback.snd f s'' ≫ Spec.map (CommRingCat.ofHom ψ))
          (by rw [Category.assoc, hs]; exact pullback.condition) ≫ x.1 =
        (HomPts.transHom L hc _ _ _ hG x).1 := fun x => rfl
    rw [key, map_prod]
    congr 1
    apply Finset.prod_congr rfl
    intro l _
    rw [map_zpow]
    congr 1
  · intro S' _ s φ hφ hl ω hω hωeq T₀ t₀ P₀ Q₀
    subst hωeq
    letI i1 : CommGroup (SchemeHomOver (pullback.snd f s ≫ s) f) := L.pointCommGroup hc _

    let Hs : Subgroup (SchemeHomOver (pullback.snd f s ≫ s) f) :=
      { carrier := {x | ∀ (T : Scheme.{u}) (t' : T ⟶ Spec (CommRingCat.of S')) (P Q : SchemeHomOver (t' ≫ s) f),
          schemeHomOverComp (pullback.lift (L.mul (t' ≫ s) P Q).1 t' (L.mul (t' ≫ s) P Q).2)
              (by rw [← Category.assoc, pullback.lift_snd]) x =
            L.mul (t' ≫ s)
              (schemeHomOverComp (pullback.lift P.1 t' P.2) (by rw [← Category.assoc, pullback.lift_snd]) x)
              (schemeHomOverComp (pullback.lift Q.1 t' Q.2) (by rw [← Category.assoc, pullback.lift_snd]) x)}
        one_mem' := by
          intro T t' P Q
          change schemeHomOverComp _ _ (L.one _) = L.mul (t' ≫ s) (schemeHomOverComp _ _ (L.one _)) (schemeHomOverComp _ _ (L.one _))
          rw [L.one_natural, L.one_natural, L.one_natural, L.one_mul]
        mul_mem' := by
          intro x y hx hy T t' P Q
          change schemeHomOverComp _ _ (L.mul _ x y) =
            L.mul (t' ≫ s) (schemeHomOverComp _ _ (L.mul _ x y)) (schemeHomOverComp _ _ (L.mul _ x y))
          rw [L.mul_natural, L.mul_natural, L.mul_natural, hx T t' P Q, hy T t' P Q]
          letI := L.pointCommGroup hc (t' ≫ s)
          exact mul_mul_mul_comm _ _ _ _
        inv_mem' := by
          intro x hx T t' P Q
          change schemeHomOverComp _ _ (L.inv _ x) =
            L.mul (t' ≫ s) (schemeHomOverComp _ _ (L.inv _ x)) (schemeHomOverComp _ _ (L.inv _ x))
          rw [HomPts.inv_natural, HomPts.inv_natural, HomPts.inv_natural, hx T t' P Q]
          letI := L.pointCommGroup hc (t' ≫ s)
          exact mul_inv _ _ }
    have hmem : ∀ l, (⟨φ l, hφ l⟩ : SchemeHomOver (pullback.snd f s ≫ s) f) ∈ Hs := by
      intro l T t' P Q
      exact Subtype.ext (hl l T t' P Q)
    have hω' : (∏ l, (⟨φ l, hφ l⟩ : SchemeHomOver (pullback.snd f s ≫ s) f) ^ (e l)) ∈ Hs :=
      Subgroup.prod_mem Hs (fun l _ => Subgroup.zpow_mem Hs (hmem l) (e l))
    exact congrArg Subtype.val (hω' T₀ t₀ P₀ Q₀)
