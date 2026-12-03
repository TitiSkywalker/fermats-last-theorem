import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Order.Category.OmegaCompletePartialOrder
import Mathlib.Tactic.Polynomial.Basic
import Mathlib
import Definitions.Def_CerednikDrinfeld_QMModuli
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
namespace P2MW.S_CerednikDrinfeld_QM_existsUnique_linearMap_forall_eq_pushPt

set_option autoImplicit false

open CategoryTheory AlgebraicGeometry NeronModelInfra GoodReductionJacobian CerednikDrinfeld.QM

namespace DiffExists

variable {B : Type} [CommRing B] {A : Scheme.{0}} {f : A ⟶ Spec (CommRingCat.of B)} (L : RelativeGroupLaw B f)
  (g : A ⟶ A) (hg : g ≫ f = f)
  (hg_hom : ∀ {T : Scheme.{0}} (t : T ⟶ Spec (CommRingCat.of B)) (P Q : SchemeHomOver t f),
    pushPt g hg (L.mul t P Q) = L.mul t (pushPt g hg P) (pushPt g hg Q))

include hg_hom in

theorem pushPt_one {T : Scheme.{0}} (t : T ⟶ Spec (CommRingCat.of B)) :
    pushPt g hg (L.one t) = L.one t := by
  letI := L.pointGroup t
  have h := hg_hom t (L.one t) (L.one t)
  rw [L.one_mul] at h

  have h' : pushPt g hg (L.one t) * pushPt g hg (L.one t) = pushPt g hg (L.one t) * 1 := by
    rw [mul_one]; exact h.symm
  exact mul_left_cancel h'

include hg_hom in

theorem isTangentVector_pushPt (k : Type) [Field k] (sk : B →+* k)
    (P : SchemeHomOver (tangentBase k sk) f) (hP : IsTangentVector L k sk P) :
    IsTangentVector L k sk (pushPt g hg P) := by
  unfold IsTangentVector at hP ⊢
  rw [mapPt_coe, ← Category.assoc, hP, ← mapPt_coe g hg (L.one (geomPoint k sk))]
  exact congrArg Subtype.val (pushPt_one L g hg hg_hom (geomPoint k sk))

end DiffExists

theorem solution
    {B : Type} [CommRing B] {A : Scheme.{0}} {f : A ⟶ Spec (CommRingCat.of B)} (L : RelativeGroupLaw B f)
    (k : Type) [Field k] (sk : B →+* k)
    (V : Type) [AddCommGroup V] [Module k V] (τ : V → SchemeHomOver (tangentBase k sk) f)
    (hinj : Function.Injective τ)
    (hrange : ∀ P, P ∈ Set.range τ ↔ IsTangentVector L k sk P)
    (hadd : ∀ v w, τ (v + w) = L.mul (tangentBase k sk) (τ v) (τ w))
    (hsmul : ∀ (c : k) (v : V), (τ (c • v)).1 = tangentScale k c ≫ (τ v).1)
    (g : A ⟶ A) (hg : g ≫ f = f)
    (hg_hom : ∀ {T : Scheme.{0}} (t : T ⟶ Spec (CommRingCat.of B)) (P Q : SchemeHomOver t f),
      pushPt g hg (L.mul t P Q) = L.mul t (pushPt g hg P) (pushPt g hg Q)) :
    ∃! Φ : V →ₗ[k] V, ∀ v : V, τ (Φ v) = pushPt g hg (τ v) := by

  have hmem : ∀ v : V, pushPt g hg (τ v) ∈ Set.range τ := fun v =>
    (hrange _).2 (DiffExists.isTangentVector_pushPt L g hg hg_hom k sk (τ v) ((hrange _).1 ⟨v, rfl⟩))
  let Φf : V → V := fun v => Classical.choose (hmem v)
  have hΦf : ∀ v, τ (Φf v) = pushPt g hg (τ v) := fun v => Classical.choose_spec (hmem v)
  have hΦ_add : ∀ v w, Φf (v + w) = Φf v + Φf w := fun v w => hinj (by
    rw [hΦf, hadd, hg_hom, ← hΦf, ← hΦf, ← hadd])
  have hΦf' : ∀ v, (τ (Φf v)).1 = (τ v).1 ≫ g := fun v => by rw [hΦf]; rfl
  have hΦ_smul : ∀ (c : k) (v : V), Φf (c • v) = c • Φf v := fun c v => hinj (Subtype.ext (by
    rw [hΦf', hsmul, Category.assoc, ← hΦf', ← hsmul]))
  refine ⟨{ toFun := Φf, map_add' := hΦ_add, map_smul' := hΦ_smul }, hΦf, ?_⟩
  intro Ψ hΨ
  refine LinearMap.ext fun v => hinj ?_
  rw [hΨ v]
  exact (hΦf v).symm
