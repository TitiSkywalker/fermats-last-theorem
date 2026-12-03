import Mathlib.Data.Finsupp.Pointwise
import Mathlib.GroupTheory.MonoidLocalization.Order
import Mathlib.RingTheory.HopfAlgebra.MonoidAlgebra
import Mathlib.RingTheory.MvPolynomial
import Mathlib
import Definitions.Def_WeierstrassCurve_ProjModel
import Definitions.Def_WeierstrassCurve_DrinfeldBasisGlobal
import Definitions.Def_WeierstrassCurve_SectionAtOrigin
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
namespace P2MW.S_WeierstrassCurve_DrinfeldGlobal_originChart_rel

set_option autoImplicit false

universe u

open AlgebraicGeometry CategoryTheory WeierstrassProjModel WeierstrassCurve.DrinfeldGlobal IsLocalRing HomogeneousLocalization

attribute [local instance] MvPolynomial.gradedAlgebra

namespace ChartRelAux

open MvPolynomial HomogeneousIdealQuotientGrading

variable {T : Type u} [CommRing T] (W : WeierstrassCurve.Projective T)

lemma coe_algebraMap_zero (t : T) :
    ((algebraMap T ((projModelGradingCR W) 0) t : (projModelGradingCR W) 0) : ProjModelRingCR W) = Ideal.Quotient.mk (projModelHomogeneousIdealCR W).toIdeal (C t) := by
  rw [SetLike.GradeZero.coe_algebraMap]; rfl

noncomputable def sc (t : T) : OriginChartRing W :=
  fromZeroRingHom (projModelGradingCR W) _ (algebraMap T ((projModelGradingCR W) 0) t)

theorem originChart_relation :
    zOverY W + sc W W.a₁ * xOverY W * zOverY W + sc W W.a₃ * zOverY W ^ 2 =
      xOverY W ^ 3 + sc W W.a₂ * xOverY W ^ 2 * zOverY W + sc W W.a₄ * xOverY W * zOverY W ^ 2 +
        sc W W.a₆ * zOverY W ^ 3 := by
  have hY : coord W 1 ∈ projModelGradingCR W 1 := coord_mem W 1
  apply val_injective
  have hu : IsUnit (algebraMap (ProjModelRingCR W) (Localization (Submonoid.powers (coord W 1))) (coord W 1)) :=
    IsLocalization.Away.algebraMap_isUnit (coord W 1)
  have hx : algebraMap (ProjModelRingCR W) (Localization (Submonoid.powers (coord W 1))) (coord W 1) * (xOverY W).val =
      algebraMap _ _ (coord W 0) := by
    show _ * (Localization.mk (coord W 0) ⟨coord W 1 ^ 1, ⟨1, rfl⟩⟩ : Localization.Away (coord W 1)) = _
    have h1 : (Localization.mk (coord W 0) ⟨coord W 1 ^ 1, ⟨1, rfl⟩⟩ : Localization.Away (coord W 1)) *
        algebraMap _ _ (coord W 1 ^ 1) = algebraMap _ _ (coord W 0) := by
      rw [Localization.mk_eq_mk']; exact IsLocalization.mk'_spec _ _ _
    rw [map_pow (algebraMap (ProjModelRingCR W) (Localization (Submonoid.powers (coord W 1)))),
      pow_one ((algebraMap (ProjModelRingCR W) (Localization (Submonoid.powers (coord W 1)))) (coord W 1))] at h1
    rw [mul_comm]; exact h1
  have hv : algebraMap (ProjModelRingCR W) (Localization (Submonoid.powers (coord W 1))) (coord W 1) * (zOverY W).val =
      algebraMap _ _ (coord W 2) := by
    show _ * (Localization.mk (coord W 2) ⟨coord W 1 ^ 1, ⟨1, rfl⟩⟩ : Localization.Away (coord W 1)) = _
    have h1 : (Localization.mk (coord W 2) ⟨coord W 1 ^ 1, ⟨1, rfl⟩⟩ : Localization.Away (coord W 1)) *
        algebraMap _ _ (coord W 1 ^ 1) = algebraMap _ _ (coord W 2) := by
      rw [Localization.mk_eq_mk']; exact IsLocalization.mk'_spec _ _ _
    rw [map_pow (algebraMap (ProjModelRingCR W) (Localization (Submonoid.powers (coord W 1)))),
      pow_one ((algebraMap (ProjModelRingCR W) (Localization (Submonoid.powers (coord W 1)))) (coord W 1))] at h1
    rw [mul_comm]; exact h1
  have hsc : ∀ t : T, (sc W t).val =
      algebraMap (ProjModelRingCR W) (Localization (Submonoid.powers (coord W 1)))
        (Ideal.Quotient.mk (projModelHomogeneousIdealCR W).toIdeal (MvPolynomial.C t)) := by
    intro t
    change Localization.mk _ _ = algebraMap _ _ _
    rw [← Localization.mk_one_eq_algebraMap]
    show Localization.mk ((algebraMap T ((projModelGradingCR W) 0) t : (projModelGradingCR W) 0) : ProjModelRingCR W) _ = _
    rw [coe_algebraMap_zero]
    rfl

  have hrel : (algebraMap (ProjModelRingCR W) (Localization (Submonoid.powers (coord W 1))))
      (Ideal.Quotient.mk (projModelHomogeneousIdealCR W).toIdeal W.polynomial) = 0 := by
    have : Ideal.Quotient.mk (projModelHomogeneousIdealCR W).toIdeal W.polynomial = 0 :=
      Ideal.Quotient.eq_zero_iff_mem.mpr (by rw [projModelHomogeneousIdealCR_toIdeal]; exact Ideal.subset_span rfl)
    rw [this, map_zero]
  have e : W.polynomial = MvPolynomial.X 1 ^ 2 * MvPolynomial.X 2 + MvPolynomial.C W.a₁ * MvPolynomial.X 0 * MvPolynomial.X 1 * MvPolynomial.X 2
      + MvPolynomial.C W.a₃ * MvPolynomial.X 1 * MvPolynomial.X 2 ^ 2
      - (MvPolynomial.X 0 ^ 3 + MvPolynomial.C W.a₂ * MvPolynomial.X 0 ^ 2 * MvPolynomial.X 2
        + MvPolynomial.C W.a₄ * MvPolynomial.X 0 * MvPolynomial.X 2 ^ 2 + MvPolynomial.C W.a₆ * MvPolynomial.X 2 ^ 3) := rfl
  rw [e] at hrel
  simp only [RingHom.map_sub, RingHom.map_add, RingHom.map_mul, RingHom.map_pow] at hrel
  simp only [val_add, val_mul, val_pow, hsc]
  rw [← hx, ← hv] at hrel
  apply (hu.pow 3).mul_left_cancel
  linear_combination hrel

end ChartRelAux

theorem solution
    {T : Type u} [CommRing T] (W : WeierstrassCurve T) {B : Type u} [CommRing B] [Algebra T B]
    (χ : OriginChartRing W →+* B)
    (hsc : ∀ t : T, χ (fromZeroRingHom (projModelGradingCR W) _ (algebraMap T ((projModelGradingCR W) 0) t)) =
      algebraMap T B t) :
    χ (zOverY W) + algebraMap T B W.a₁ * χ (xOverY W) * χ (zOverY W) + algebraMap T B W.a₃ * χ (zOverY W) ^ 2 =
      χ (xOverY W) ^ 3 + algebraMap T B W.a₂ * χ (xOverY W) ^ 2 * χ (zOverY W) +
        algebraMap T B W.a₄ * χ (xOverY W) * χ (zOverY W) ^ 2 + algebraMap T B W.a₆ * χ (zOverY W) ^ 3 := by
  have rel := congrArg χ (ChartRelAux.originChart_relation (W : WeierstrassCurve.Projective T))
  simp only [ChartRelAux.sc, map_add, map_mul, map_pow, hsc] at rel
  exact rel
