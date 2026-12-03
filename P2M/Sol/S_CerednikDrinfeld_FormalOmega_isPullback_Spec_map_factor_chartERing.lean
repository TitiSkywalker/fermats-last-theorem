import Definitions.Def_CerednikDrinfeld_FormalUpperHalfPlaneChartRings
import Definitions.Def_LatticeTreeOrbital
import Mathlib.AlgebraicGeometry.Pullbacks
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.Combinatorics.Quiver.ReflQuiver
import Definitions.Def_CerednikDrinfeld_FormalUpperHalfPlaneCharts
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
namespace P2MW.S_CerednikDrinfeld_FormalOmega_isPullback_Spec_map_factor_chartERing

set_option autoImplicit false

open scoped TensorProduct MatrixGroups
open CategoryTheory AlgebraicGeometry LT.LatticeTree CerednikDrinfeld CerednikDrinfeld.FormalOmega

namespace AffineCartAux

open CategoryTheory CategoryTheory.Limits

universe w

theorem isPushout_quotient_pow {R A : Type w} [CommRing R] [CommRing A] (φ : R →+* A) (a : R) {k m : ℕ}
    (hR : Ideal.span {a ^ m} ≤ Ideal.span {a ^ k}) (hA : Ideal.span {φ a ^ m} ≤ Ideal.span {φ a ^ k})
    (q : R ⧸ Ideal.span {a ^ k} →+* A ⧸ Ideal.span {φ a ^ k})
    (hq : q.comp (Ideal.Quotient.mk (Ideal.span {a ^ k})) = (Ideal.Quotient.mk (Ideal.span {φ a ^ k})).comp φ)
    (q' : R ⧸ Ideal.span {a ^ m} →+* A ⧸ Ideal.span {φ a ^ m})
    (hq' : q'.comp (Ideal.Quotient.mk (Ideal.span {a ^ m})) = (Ideal.Quotient.mk (Ideal.span {φ a ^ m})).comp φ) :
    IsPushout (CommRingCat.ofHom q') (CommRingCat.ofHom (Ideal.Quotient.factor hR))
      (CommRingCat.ofHom (Ideal.Quotient.factor hA)) (CommRingCat.ofHom q) := by
  have hq1 : ∀ x : R, q (Ideal.Quotient.mk _ x) = Ideal.Quotient.mk _ (φ x) := fun x => RingHom.congr_fun hq x
  have hq1' : ∀ x : R, q' (Ideal.Quotient.mk _ x) = Ideal.Quotient.mk _ (φ x) := fun x => RingHom.congr_fun hq' x
  have w : CommRingCat.ofHom q' ≫ CommRingCat.ofHom (Ideal.Quotient.factor hA) =
      CommRingCat.ofHom (Ideal.Quotient.factor hR) ≫ CommRingCat.ofHom q := by
    rw [← CommRingCat.ofHom_comp, ← CommRingCat.ofHom_comp]
    congr 1
    apply Ideal.Quotient.ringHom_ext
    ext x
    simp only [RingHom.comp_apply, hq1', Ideal.Quotient.factor_mk, hq1]

  have hker : ∀ (s : PushoutCocone (CommRingCat.ofHom q') (CommRingCat.ofHom (Ideal.Quotient.factor hR))),
      ∀ c ∈ Ideal.span {φ a ^ k}, (s.inl.hom.comp (Ideal.Quotient.mk (Ideal.span {φ a ^ m}))) c = 0 := by
    intro s c hc
    obtain ⟨d, rfl⟩ := Ideal.mem_span_singleton'.mp hc
    have key : s.inl.hom (Ideal.Quotient.mk _ (φ a ^ k)) = 0 := by
      have h1 : Ideal.Quotient.mk (Ideal.span {φ a ^ m}) (φ a ^ k) = q' (Ideal.Quotient.mk _ (a ^ k)) := by
        rw [hq1', map_pow φ a k]
      have h2 := congrArg (fun (F : CommRingCat.of (R ⧸ Ideal.span {a ^ m}) ⟶ s.pt) => F.hom (Ideal.Quotient.mk _ (a ^ k)))
        s.condition
      simp only [CommRingCat.hom_comp, RingHom.comp_apply, CommRingCat.hom_ofHom] at h2
      rw [h1, h2, Ideal.Quotient.factor_mk,
        (Ideal.Quotient.eq_zero_iff_mem.mpr (Ideal.subset_span (Set.mem_singleton (a ^ k))) :
          Ideal.Quotient.mk (Ideal.span {a ^ k}) (a ^ k) = 0), map_zero]
    show s.inl.hom (Ideal.Quotient.mk _ (d * φ a ^ k)) = 0
    rw [map_mul, map_mul, key, mul_zero]
  refine IsPushout.of_isColimit' ⟨w⟩ (PushoutCocone.IsColimit.mk w
    (fun s => CommRingCat.ofHom (Ideal.Quotient.lift (Ideal.span {φ a ^ k})
      (s.inl.hom.comp (Ideal.Quotient.mk (Ideal.span {φ a ^ m}))) (hker s)))
    (fun s => ?_) (fun s => ?_) (fun s m' h1 h2 => ?_))
  · apply CommRingCat.hom_ext
    rw [CommRingCat.hom_comp, CommRingCat.hom_ofHom, CommRingCat.hom_ofHom]
    apply Ideal.Quotient.ringHom_ext
    ext y
    rw [RingHom.comp_apply, RingHom.comp_apply, Ideal.Quotient.factor_mk, Ideal.Quotient.lift_mk, RingHom.comp_apply]
  · apply CommRingCat.hom_ext
    rw [CommRingCat.hom_comp, CommRingCat.hom_ofHom, CommRingCat.hom_ofHom]
    apply Ideal.Quotient.ringHom_ext
    ext x
    have h2 := congrArg (fun (F : CommRingCat.of (R ⧸ Ideal.span {a ^ m}) ⟶ s.pt) => F.hom (Ideal.Quotient.mk _ x)) s.condition
    simp only [CommRingCat.hom_comp, RingHom.comp_apply, CommRingCat.hom_ofHom, Ideal.Quotient.factor_mk, hq1'] at h2
    rw [RingHom.comp_apply, RingHom.comp_apply, hq1, Ideal.Quotient.lift_mk, RingHom.comp_apply, h2, RingHom.comp_apply]
  · apply CommRingCat.hom_ext
    rw [CommRingCat.hom_ofHom]
    apply Ideal.Quotient.ringHom_ext
    ext y
    have h3 := congrArg (fun (F : CommRingCat.of (A ⧸ Ideal.span {φ a ^ m}) ⟶ s.pt) => F.hom (Ideal.Quotient.mk _ y)) h1
    simp only [CommRingCat.hom_comp, RingHom.comp_apply, CommRingCat.hom_ofHom, Ideal.Quotient.factor_mk] at h3
    rw [RingHom.comp_apply, RingHom.comp_apply, Ideal.Quotient.lift_mk, RingHom.comp_apply, h3]

end AffineCartAux

theorem solution
    (𝒪 : Type) [CommRing 𝒪] (π : 𝒪) (r n : ℕ)
    (q : (𝒪 ⧸ Ideal.span {π ^ (n + 1)}) →+* ((chartERing 𝒪 π r) ⧸ (Ideal.span {(algebraMap 𝒪 (chartERing 𝒪 π r) π) ^ (n + 1)})))
    (hq : q.comp (Ideal.Quotient.mk (Ideal.span {π ^ (n + 1)})) =
      (Ideal.Quotient.mk (Ideal.span {(algebraMap 𝒪 (chartERing 𝒪 π r) π) ^ (n + 1)})).comp (algebraMap 𝒪 (chartERing 𝒪 π r)))
    (q' : (𝒪 ⧸ Ideal.span {π ^ (n + 1 + 1)}) →+* ((chartERing 𝒪 π r) ⧸ (Ideal.span {(algebraMap 𝒪 (chartERing 𝒪 π r) π) ^ (n + 1 + 1)})))
    (hq' : q'.comp (Ideal.Quotient.mk (Ideal.span {π ^ (n + 1 + 1)})) =
      (Ideal.Quotient.mk (Ideal.span {(algebraMap 𝒪 (chartERing 𝒪 π r) π) ^ (n + 1 + 1)})).comp (algebraMap 𝒪 (chartERing 𝒪 π r))) :
    IsPullback
      (Spec.map (CommRingCat.ofHom (Ideal.Quotient.factor
        (Ideal.span_singleton_le_span_singleton.mpr (pow_dvd_pow (algebraMap 𝒪 (chartERing 𝒪 π r) π) (Nat.le_succ (n + 1)))))))
      (Spec.map (CommRingCat.ofHom q))
      (Spec.map (CommRingCat.ofHom q'))
      (Spec.map (CommRingCat.ofHom (Ideal.Quotient.factor (Ideal.span_singleton_le_span_singleton.mpr (pow_dvd_pow π (Nat.le_succ (n + 1))))))) := by
  exact AlgebraicGeometry.isPullback_SpecMap_of_isPushout _ _ _ _
    (AffineCartAux.isPushout_quotient_pow (algebraMap 𝒪 (chartERing 𝒪 π r)) π _ _ q hq q' hq')
