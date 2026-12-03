import Mathlib
import Definitions.Def_AlgebraicGeometry_RelativeGroupLaw
import Definitions.Def_AlgebraicGeometry_SquareZeroDeformation
import Definitions.Def_AlgebraicGeometry_SquareZeroRelTangent
import Definitions.Def_AlgebraicGeometry_TangentCoordsOfPair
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
namespace P2MW.S_AlgebraicGeometry_RelTangentPoints_comp_translate_eq_translate_comp

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry GoodReductionJacobian NeronModelInfra

universe u

namespace TNAux

theorem inv_natural {R : Type u} [CommRing R] {A : Scheme.{u}} {f : A ⟶ Spec (CommRingCat.of R)} (G : RelativeGroupLaw R f)
    {T T' : Scheme.{u}} (t : T ⟶ Spec (CommRingCat.of R)) (t' : T' ⟶ Spec (CommRingCat.of R)) (ψ : T' ⟶ T) (hψ : ψ ≫ t = t')
    (a : SchemeHomOver t f) :
    schemeHomOverComp ψ hψ (G.inv t a) = G.inv t' (schemeHomOverComp ψ hψ a) := by
  have hprod : G.mul t' (schemeHomOverComp ψ hψ (G.inv t a)) (schemeHomOverComp ψ hψ a) = G.one t' := by
    rw [← G.mul_natural, G.inv_mul_cancel, G.one_natural]
  calc schemeHomOverComp ψ hψ (G.inv t a)
      = G.mul t' (schemeHomOverComp ψ hψ (G.inv t a)) (G.one t') := (G.mul_one t' _).symm
    _ = G.mul t' (schemeHomOverComp ψ hψ (G.inv t a))
          (G.mul t' (schemeHomOverComp ψ hψ a) (G.inv t' (schemeHomOverComp ψ hψ a))) := by rw [G.mul_inv_cancel]
    _ = G.mul t' (G.one t') (G.inv t' (schemeHomOverComp ψ hψ a)) := by rw [← G.mul_assoc, hprod]
    _ = G.inv t' (schemeHomOverComp ψ hψ a) := G.one_mul t' _

end TNAux

theorem solution
    {k : Type u} [Field k] {X : Scheme.{u}} (x : X ⟶ Spec (CommRingCat.of k)) (L : RelativeGroupLaw k x)
    (V : Type u) [AddCommGroup V] [Module k V] [Module kᵐᵒᵖ V] [IsCentralScalar k V]
    (V' : Type u) [AddCommGroup V'] [Module k V'] [Module kᵐᵒᵖ V'] [IsCentralScalar k V']
    {Z₀ Z Z₀' Z' : Scheme.{u}} (f₀ : Z₀ ⟶ Spec (CommRingCat.of k)) (f₀' : Z₀' ⟶ Spec (CommRingCat.of k))
    (q₁ : Z ⟶ Z₀) (q₂ : Z ⟶ SquareZero.spec k V) (hZ : IsPullback q₁ q₂ f₀ (SquareZero.toBase k V))
    (q₁' : Z' ⟶ Z₀') (q₂' : Z' ⟶ SquareZero.spec k V') (hZ' : IsPullback q₁' q₂' f₀' (SquareZero.toBase k V'))
    (g₀ : Z₀ ⟶ Z₀') (hg₀f : g₀ ≫ f₀' = f₀)
    (g : Z ⟶ Z') (hg₁ : g ≫ q₁' = q₁ ≫ g₀)
    (hg₀ : SquareZero.zeroSection V f₀ q₁ q₂ hZ ≫ g = g₀ ≫ SquareZero.zeroSection V' f₀' q₁' q₂' hZ')
    (w' : Z' ⟶ X) (hw' : w' ≫ x = RelTangentPoints.base V' q₂')
    (w : Z ⟶ X) (hw : w ≫ x = RelTangentPoints.base V q₂) (hgw : g ≫ w' = w) :
    g ≫ (RelTangentPoints.translate x L V' f₀' q₁' q₂' hZ' w' hw').1 =
      (RelTangentPoints.translate x L V f₀ q₁ q₂ hZ w hw).1 := by

  have hgb : g ≫ RelTangentPoints.base V' q₂' = RelTangentPoints.base V q₂ := by
    rw [← hw', ← Category.assoc, hgw, hw]
  show g ≫ (L.mul (RelTangentPoints.base V' q₂') (L.inv (RelTangentPoints.base V' q₂') _) ⟨w', hw'⟩).1 =
    (L.mul (RelTangentPoints.base V q₂) (L.inv (RelTangentPoints.base V q₂) _) ⟨w, hw⟩).1
  rw [← schemeHomOverComp_coe g hgb, L.mul_natural, TNAux.inv_natural]
  congr 2
  · congr 1
    apply Subtype.ext
    rw [schemeHomOverComp_coe, ← Category.assoc, hg₁, Category.assoc, ← Category.assoc g₀, ← hg₀, Category.assoc, hgw]
  · apply Subtype.ext
    rw [schemeHomOverComp_coe, hgw]
