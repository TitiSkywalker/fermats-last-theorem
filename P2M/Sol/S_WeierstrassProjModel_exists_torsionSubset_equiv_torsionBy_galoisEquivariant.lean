import Definitions.Def_WeierstrassCurve_ProjModel
import Mathlib.Algebra.Azumaya.Basic
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Definitions.Def_GaloisRep_Flat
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
namespace P2MW.S_WeierstrassProjModel_exists_torsionSubset_equiv_torsionBy_galoisEquivariant

set_option autoImplicit false

noncomputable section

open AlgebraicGeometry CategoryTheory NeronModelInfra WeierstrassProjModel
open WeierstrassCurve
open scoped WeierstrassCurve.Affine

section IsPointsEvalEngine

universe u

variable {R : Type u} [CommRing R] {V : WeierstrassCurve.Projective R}
  {G : RelativeGroupLaw R (projModelStrCR V)}
  {ev : ∀ (F : Type u) [Field F] [DecidableEq F] [Algebra R F],
    SchemeHomOver (Spec.map (CommRingCat.ofHom (algebraMap R F))) (projModelStrCR V) ≃
      (V.baseChange F).toAffine.Point}
  (h : IsPointsEval V G ev)
  (F : Type u) [Field F] [DecidableEq F] [Algebra R F]

include h in
private theorem map_one' : ev F (G.one (Spec.map (CommRingCat.ofHom (algebraMap R F)))) = 0 := by
  have h1 := h.1 F (G.one _) (G.one _)
  rw [G.one_mul] at h1
  have h2 : ev F (G.one (Spec.map (CommRingCat.ofHom (algebraMap R F)))) +
      ev F (G.one (Spec.map (CommRingCat.ofHom (algebraMap R F)))) =
      ev F (G.one (Spec.map (CommRingCat.ofHom (algebraMap R F)))) + 0 := by
    rw [add_zero]; exact h1.symm
  exact add_left_cancel h2

include h in
private theorem map_nsmul' (d : ℕ)
    (x : SchemeHomOver (Spec.map (CommRingCat.ofHom (algebraMap R F))) (projModelStrCR V)) :
    ev F (G.nsmul (Spec.map (CommRingCat.ofHom (algebraMap R F))) d x) = d • ev F x := by
  induction d with
  | zero => rw [RelativeGroupLaw.nsmul_zero, map_one' h F, zero_nsmul]
  | succ n ih => rw [RelativeGroupLaw.nsmul_succ, h.1 F, ih, succ_nsmul]

include h in
private theorem mem_torsionSubset_iff' (d : ℕ)
    (x : SchemeHomOver (Spec.map (CommRingCat.ofHom (algebraMap R F))) (projModelStrCR V)) :
    x ∈ G.torsionSubset (Spec.map (CommRingCat.ofHom (algebraMap R F))) d ↔
      ev F x ∈ Submodule.torsionBy ℤ (V.baseChange F).toAffine.Point (d : ℤ) := by
  rw [Submodule.mem_torsionBy_iff, Nat.cast_smul_eq_nsmul, ← map_nsmul' h F, ← map_one' h F]
  exact (ev F).injective.eq_iff.symm

include h in
private def torsionEquiv' (d : ℕ) :
    ↥(G.torsionSubset (Spec.map (CommRingCat.ofHom (algebraMap R F))) d) ≃
      ↥(Submodule.torsionBy ℤ (V.baseChange F).toAffine.Point (d : ℤ)) :=
  Equiv.subtypeEquiv (ev F) (mem_torsionSubset_iff' h F d)

end IsPointsEvalEngine

private theorem pointMap_restrictScalars' (W : WeierstrassCurve ℤ) (p : ℕ)
    (σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)
    (P : ((W.map (algebraMap ℤ (GaloisRep.ratLocalizedAt p))).toProjective.baseChange
      (AlgebraicClosure ℚ)).toAffine.Point) :
    WeierstrassCurve.Affine.Point.map
        ((σ.restrictScalars (GaloisRep.ratLocalizedAt p) :
            AlgebraicClosure ℚ ≃ₐ[GaloisRep.ratLocalizedAt p] AlgebraicClosure ℚ) :
          AlgebraicClosure ℚ →ₐ[GaloisRep.ratLocalizedAt p] AlgebraicClosure ℚ) P =
      WeierstrassCurve.Affine.Point.map (W' := W.map (Int.castRingHom ℚ)) σ.toAlgHom P := by
  cases P <;> rfl

theorem solution
    (W : WeierstrassCurve ℤ) (p : ℕ)
    (G : RelativeGroupLaw (GaloisRep.ratLocalizedAt p)
      (projModelStrCR (W.map (algebraMap ℤ (GaloisRep.ratLocalizedAt p))).toProjective))
    (ev : ∀ (F : Type) [Field F] [DecidableEq F] [Algebra (GaloisRep.ratLocalizedAt p) F],
      SchemeHomOver (Spec.map (CommRingCat.ofHom (algebraMap (GaloisRep.ratLocalizedAt p) F)))
          (projModelStrCR (W.map (algebraMap ℤ (GaloisRep.ratLocalizedAt p))).toProjective) ≃
        ((W.map (algebraMap ℤ (GaloisRep.ratLocalizedAt p))).toProjective.baseChange
            F).toAffine.Point)
    (hev : IsPointsEval (W.map (algebraMap ℤ (GaloisRep.ratLocalizedAt p))).toProjective G ev)
    (d : ℕ) :
    ∃ e : ↥(G.torsionSubset (Spec.map (CommRingCat.ofHom
              (algebraMap (GaloisRep.ratLocalizedAt p) (AlgebraicClosure ℚ)))) d) ≃
        ↥(Submodule.torsionBy ℤ
            ((W.map (Int.castRingHom ℚ))⁄(AlgebraicClosure ℚ)).Point (d : ℤ)),
      (∀ (x y : ↥(G.torsionSubset (Spec.map (CommRingCat.ofHom
              (algebraMap (GaloisRep.ratLocalizedAt p) (AlgebraicClosure ℚ)))) d))
          (hxy : G.mul (Spec.map (CommRingCat.ofHom
              (algebraMap (GaloisRep.ratLocalizedAt p) (AlgebraicClosure ℚ)))) x.1 y.1 ∈
            G.torsionSubset (Spec.map (CommRingCat.ofHom
              (algebraMap (GaloisRep.ratLocalizedAt p) (AlgebraicClosure ℚ)))) d),
          e ⟨_, hxy⟩ = e x + e y) ∧
      ∀ (σ : AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ)
        (x : ↥(G.torsionSubset (Spec.map (CommRingCat.ofHom
              (algebraMap (GaloisRep.ratLocalizedAt p) (AlgebraicClosure ℚ)))) d))
        (hx : galTwist (σ.restrictScalars (GaloisRep.ratLocalizedAt p)) x.1 ∈
            G.torsionSubset (Spec.map (CommRingCat.ofHom
              (algebraMap (GaloisRep.ratLocalizedAt p) (AlgebraicClosure ℚ)))) d),
        e ⟨_, hx⟩ = σ • e x := by
  refine ⟨torsionEquiv' hev (AlgebraicClosure ℚ) d, fun x y hxy => ?_, fun σ x hx => ?_⟩
  · exact Subtype.ext (hev.1 (AlgebraicClosure ℚ) x.1 y.1)
  · exact Subtype.ext
      ((hev.2 (AlgebraicClosure ℚ) (σ.restrictScalars (GaloisRep.ratLocalizedAt p)) x.1).trans
        (pointMap_restrictScalars' W p σ (ev (AlgebraicClosure ℚ) x.1)))

end
