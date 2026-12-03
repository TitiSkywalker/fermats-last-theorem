import Mathlib.CategoryTheory.MarkovCategory.Positive
import Mathlib
import Definitions.Def_AlgebraicGeometry_RiemannForm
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
namespace P2MW.S_AlgebraicGeometry_RiemannForm_schemeNsmul_mul_and_translation_comp_schemeNsmul

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry NeronModelInfra GoodReductionJacobian AlgebraicGeometry.RiemannForm

namespace Law4YN

variable {k : Type} [Field k] {A : Scheme.{0}} (f : A ⟶ Spec (CommRingCat.of k)) (L : RelativeGroupLaw k f)

theorem comp_base_eq : f ≫ Spec.map (CommRingCat.ofHom (algebraMap k k)) = f := by
  rw [specMap_algebraMap_self, Category.comp_id]

theorem constPt_eq (x : Pt f) : constPt f x = GoodReductionJacobian.schemeHomOverComp f (comp_base_eq f) x :=
  Subtype.ext rfl

theorem nsmul_eq_pow {T : Scheme.{0}} (t : T ⟶ Spec (CommRingCat.of k)) (n : ℕ) (x : SchemeHomOver t f) :
    L.nsmul t n x = @HPow.hPow _ _ _ (@instHPow _ _ (L.pointGroup t).toMonoid.toPow) x n := by
  letI := L.pointGroup t
  induction n with
  | zero => rfl
  | succ n ih => rw [RelativeGroupLaw.nsmul_succ, ih, pow_succ]; rfl

theorem comp_constPt {g : A ⟶ A} (hg : g ≫ f = f) (x : Pt f) :
    GoodReductionJacobian.schemeHomOverComp g hg (constPt f x) = constPt f x := by
  apply Subtype.ext
  simp only [GoodReductionJacobian.schemeHomOverComp_coe, constPt, ← Category.assoc, hg]

end Law4YN

open Law4YN in
theorem solution
    (k : Type) [Field k] {A : Scheme.{0}} (f : A ⟶ Spec (CommRingCat.of k))
    (L : RelativeGroupLaw k f) (hc : L.IsCommutative) (n m : ℕ) (P : L.AlgPoints hc k) :
    L.schemeNsmul (n * m) = L.schemeNsmul m ≫ L.schemeNsmul n ∧
    translation f L (RelativeGroupLaw.AlgPoints.toPoint P) ≫ L.schemeNsmul m =
      L.schemeNsmul m ≫ translation f L (RelativeGroupLaw.AlgPoints.toPoint (m • P)) := by
  letI : Group (SchemeHomOver f f) := L.pointGroup f
  have hcomm : ∀ x y : SchemeHomOver f f, x * y = y * x := fun x y => hc.mul_comm f x y
  letI : CommGroup (SchemeHomOver f f) := { (L.pointGroup f) with mul_comm := hcomm }
  have hpow : ∀ (j : ℕ) (x : SchemeHomOver f f), L.nsmul f j x = x ^ j := fun j x => nsmul_eq_pow f L f j x
  constructor
  ·
    have hcomp : L.schemeNsmul m ≫ L.schemeNsmul n =
        (GoodReductionJacobian.schemeHomOverComp (L.schemeNsmul m) (L.schemeNsmul_over m)
          (L.nsmul f n RelativeGroupLaw.idPoint)).1 := by
      rw [GoodReductionJacobian.schemeHomOverComp_coe]; rfl
    rw [hcomp, L.nsmul_natural]
    have hid : GoodReductionJacobian.schemeHomOverComp (L.schemeNsmul m) (L.schemeNsmul_over m)
        (RelativeGroupLaw.idPoint : SchemeHomOver f f) = L.nsmul f m RelativeGroupLaw.idPoint := by
      apply Subtype.ext
      simp only [GoodReductionJacobian.schemeHomOverComp_coe, Category.comp_id, RelativeGroupLaw.schemeNsmul]
    rw [hid, hpow, hpow, ← pow_mul, mul_comm m n]
    show (L.nsmul f (n * m) RelativeGroupLaw.idPoint).1 = _
    rw [hpow]
  ·
    have hL : translation f L (RelativeGroupLaw.AlgPoints.toPoint P) ≫ L.schemeNsmul m =
        (GoodReductionJacobian.schemeHomOverComp (translation f L (RelativeGroupLaw.AlgPoints.toPoint P)) (translation_over f L _)
          (L.nsmul f m RelativeGroupLaw.idPoint)).1 := by
      rw [GoodReductionJacobian.schemeHomOverComp_coe]; rfl
    have hR : L.schemeNsmul m ≫ translation f L (RelativeGroupLaw.AlgPoints.toPoint (m • P)) =
        (GoodReductionJacobian.schemeHomOverComp (L.schemeNsmul m) (L.schemeNsmul_over m)
          (L.mul f RelativeGroupLaw.idPoint (constPt f (RelativeGroupLaw.AlgPoints.toPoint (m • P))))).1 := by
      rw [GoodReductionJacobian.schemeHomOverComp_coe]; rfl
    rw [hL, hR, L.nsmul_natural, L.mul_natural]
    have h1 : GoodReductionJacobian.schemeHomOverComp (translation f L (RelativeGroupLaw.AlgPoints.toPoint P)) (translation_over f L _)
        (RelativeGroupLaw.idPoint : SchemeHomOver f f) = L.mul f RelativeGroupLaw.idPoint (constPt f (RelativeGroupLaw.AlgPoints.toPoint P)) := by
      apply Subtype.ext
      simp only [GoodReductionJacobian.schemeHomOverComp_coe, Category.comp_id, translation]
    have h2 : GoodReductionJacobian.schemeHomOverComp (L.schemeNsmul m) (L.schemeNsmul_over m)
        (RelativeGroupLaw.idPoint : SchemeHomOver f f) = L.nsmul f m RelativeGroupLaw.idPoint := by
      apply Subtype.ext
      simp only [GoodReductionJacobian.schemeHomOverComp_coe, Category.comp_id, RelativeGroupLaw.schemeNsmul]
    have h3 : constPt f (RelativeGroupLaw.AlgPoints.toPoint (m • P)) = L.nsmul f m (constPt f (RelativeGroupLaw.AlgPoints.toPoint P)) := by
      rw [RelativeGroupLaw.AlgPoints.toPoint_nsmul, constPt_eq, constPt_eq, L.nsmul_natural]
    rw [h1, h2, comp_constPt f (L.schemeNsmul_over m), h3, hpow, hpow, hpow]
    congr 1
    show (RelativeGroupLaw.idPoint * constPt f (RelativeGroupLaw.AlgPoints.toPoint P)) ^ m =
      RelativeGroupLaw.idPoint ^ m * constPt f (RelativeGroupLaw.AlgPoints.toPoint P) ^ m
    exact mul_pow _ _ _
