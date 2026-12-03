import Mathlib
import Definitions.Def_WeierstrassCurve_FormalGroupLaw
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
namespace P2MW.S_WeierstrassCurve_DrinfeldGlobal_exists_section_reducesToOrigin_originParam_eq_X

set_option autoImplicit false

open AlgebraicGeometry CategoryTheory WeierstrassProjModel WeierstrassCurve.DrinfeldGlobal IsLocalRing

attribute [local instance] MvPolynomial.gradedAlgebra

namespace UnivSectionAux
open HomogeneousLocalization WeierstrassProjModel WeierstrassCurve.DrinfeldGlobal

variable {T : Type} [CommRing T] (W : WeierstrassCurve.Projective T)
  {B : Type} [CommRing B] [Algebra T B]

def RelB (x v : B) : Prop :=
  v + algebraMap T B W.a₁ * x * v + algebraMap T B W.a₃ * v ^ 2 =
    x ^ 3 + algebraMap T B W.a₂ * x ^ 2 * v + algebraMap T B W.a₄ * x * v ^ 2 + algebraMap T B W.a₆ * v ^ 3

noncomputable def evalAtB (x v : B) (h : RelB W x v) :
    ProjModelRingCR W →+* B :=
  Ideal.Quotient.lift _ (MvPolynomial.eval₂Hom (algebraMap T B) ![x, 1, v]) fun a ha => by
    refine (Ideal.span_le.mpr ?_ : Ideal.span _ ≤ RingHom.ker _) (projModelHomogeneousIdealCR_toIdeal W ▸ ha)
    simp only [Set.singleton_subset_iff, SetLike.mem_coe, RingHom.mem_ker]
    have e : W.polynomial = MvPolynomial.X 1 ^ 2 * MvPolynomial.X 2 + MvPolynomial.C W.a₁ * MvPolynomial.X 0 * MvPolynomial.X 1 * MvPolynomial.X 2
        + MvPolynomial.C W.a₃ * MvPolynomial.X 1 * MvPolynomial.X 2 ^ 2
        - (MvPolynomial.X 0 ^ 3 + MvPolynomial.C W.a₂ * MvPolynomial.X 0 ^ 2 * MvPolynomial.X 2
          + MvPolynomial.C W.a₄ * MvPolynomial.X 0 * MvPolynomial.X 2 ^ 2 + MvPolynomial.C W.a₆ * MvPolynomial.X 2 ^ 3) := rfl
    rw [e]
    simp only [MvPolynomial.coe_eval₂Hom, map_sub, map_add, map_mul, map_pow, MvPolynomial.eval₂_X, MvPolynomial.eval₂_C,
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.head_cons, Matrix.cons_val_two, Matrix.tail_cons]
    have h' := h
    unfold RelB at h'
    linear_combination h'

lemma evalAtB_mk (x v : B) (h : RelB W x v) (p : MvPolynomial (Fin 3) T) :
    evalAtB W x v h (Ideal.Quotient.mk _ p) = MvPolynomial.eval₂ (algebraMap T B) ![x, 1, v] p := rfl

lemma evalAtB_Y (x v : B) (h : RelB W x v) : evalAtB W x v h (coord W 1) = 1 := by
  rw [show coord W 1 = Ideal.Quotient.mk _ (MvPolynomial.X 1) from rfl, evalAtB_mk, MvPolynomial.eval₂_X]; rfl

noncomputable def chartMapB (x v : B) (h : RelB W x v) : OriginChartRing W →+* B :=
  (IsLocalization.Away.lift (coord W 1) (g := evalAtB W x v h) ((evalAtB_Y W x v h).symm ▸ isUnit_one)).comp
    (algebraMap (OriginChartRing W) (Localization.Away (coord W 1)))

lemma chartMapB_mk_coord (x v : B) (h : RelB W x v) (i : Fin 3) (hi : coord W i ∈ projModelGradingCR W (1 • 1)) :
    chartMapB W x v h (Away.mk (projModelGradingCR W) (coord_mem W 1) 1 (coord W i) hi) =
      MvPolynomial.eval₂ (algebraMap T B) ![x, 1, v] (MvPolynomial.X i) := by
  simp only [chartMapB, RingHom.coe_comp, Function.comp_apply, HomogeneousLocalization.algebraMap_apply, Away.val_mk]
  have h1 : (Localization.mk (coord W i) ⟨coord W 1 ^ 1, ⟨1, rfl⟩⟩ : Localization.Away (coord W 1)) *
      algebraMap _ _ (coord W 1 ^ 1) = algebraMap _ _ (coord W i) := by
    rw [Localization.mk_eq_mk']; exact IsLocalization.mk'_spec _ _ _
  have h2 := congrArg (IsLocalization.Away.lift (coord W 1) (g := evalAtB W x v h) ((evalAtB_Y W x v h).symm ▸ isUnit_one)) h1
  have hY1 : evalAtB W x v h (coord W 1 ^ 1) = 1 := by rw [pow_one, evalAtB_Y]
  rw [map_mul, IsLocalization.Away.lift_eq, IsLocalization.Away.lift_eq, hY1, mul_one] at h2
  rw [h2]
  rfl

lemma chartMapB_xOverY (x v : B) (h : RelB W x v) : chartMapB W x v h (xOverY W) = x := by
  rw [xOverY, chartMapB_mk_coord, MvPolynomial.eval₂_X]; rfl

lemma chartMapB_zOverY (x v : B) (h : RelB W x v) : chartMapB W x v h (zOverY W) = v := by
  rw [zOverY, chartMapB_mk_coord, MvPolynomial.eval₂_X]; rfl

lemma chartMapB_sc (x v : B) (h : RelB W x v) (t : T) :
    chartMapB W x v h (fromZeroRingHom (projModelGradingCR W) _ (algebraMap T ((projModelGradingCR W) 0) t)) =
      algebraMap T B t := by
  simp only [chartMapB, RingHom.coe_comp, Function.comp_apply, HomogeneousLocalization.algebraMap_apply]
  have hval : (fromZeroRingHom (projModelGradingCR W) (Submonoid.powers (coord W 1)) (algebraMap T ((projModelGradingCR W) 0) t)).val =
      algebraMap (ProjModelRingCR W) (Localization.Away (coord W 1)) (algebraMap T (ProjModelRingCR W) t) := rfl
  rw [hval, IsLocalization.Away.lift_eq]
  show MvPolynomial.eval₂ (algebraMap T B) ![x, 1, v] (MvPolynomial.C t) = algebraMap T B t
  exact MvPolynomial.eval₂_C _ _ _

end UnivSectionAux

open UnivSectionAux HomogeneousLocalization WeierstrassProjModel WeierstrassCurve.DrinfeldGlobal AlgebraicGeometry CategoryTheory in
theorem solution
    {A : Type} [CommRing A] (W : WeierstrassCurve A) (i : Fin 2) :
    ∃ (P : Section (W.map (algebraMap A (MvPowerSeries (Fin 2) A))))
      (χ : OriginChartRing (W.map (algebraMap A (MvPowerSeries (Fin 2) A))) →+* MvPowerSeries (Fin 2) A),
      ReducesToOrigin P χ (Ideal.span {(MvPowerSeries.X 0 : MvPowerSeries (Fin 2) A), MvPowerSeries.X 1}) ∧
      originParam χ = MvPowerSeries.X i := by
  classical

  set B := MvPowerSeries (Fin 2) A with hB
  set W' : WeierstrassCurve B := W.map (algebraMap A B) with hW'

  have hXi : PowerSeries.HasSubst (MvPowerSeries.X i : B) := PowerSeries.HasSubst.of_constantCoeff_zero (MvPowerSeries.constantCoeff_X i)
  set w : B := PowerSeries.subst (MvPowerSeries.X i : B) W.formalW with hw

  have hrel : RelB W' (B := B) (-(MvPowerSeries.X i)) (-w) := by
    have e := congrArg (PowerSeries.subst (MvPowerSeries.X i : B)) W.formalW_eq
    simp only [PowerSeries.subst_add hXi, PowerSeries.subst_mul hXi, PowerSeries.subst_pow hXi, PowerSeries.subst_C,
      PowerSeries.subst_X hXi] at e
    unfold RelB
    simp only [hW', WeierstrassCurve.map_a₁, WeierstrassCurve.map_a₂, WeierstrassCurve.map_a₃, WeierstrassCurve.map_a₄,
      WeierstrassCurve.map_a₆, Algebra.algebraMap_self, RingHom.id_apply]
    have hC : ∀ a : A, algebraMap A B a = MvPowerSeries.C a := fun a => rfl
    simp only [hC]
    rw [← hw] at e
    linear_combination (-1 : B) * e

  let χ : OriginChartRing W' →+* B := chartMapB W' (B := B) (-(MvPowerSeries.X i)) (-w) hrel
  have hχsc : ∀ t : B, χ (fromZeroRingHom (projModelGradingCR W') _ (algebraMap B ((projModelGradingCR W') 0) t)) = t :=
    fun t => (chartMapB_sc W' _ _ hrel t).trans (Algebra.algebraMap_self_apply t)
  have hsect : χ.comp ((fromZeroRingHom (projModelGradingCR W') _).comp (algebraMap B ((projModelGradingCR W') 0))) =
      RingHom.id B := RingHom.ext fun t => by simpa using hχsc t
  let P : Section W' := ⟨Spec.map (CommRingCat.ofHom χ) ≫ originChartι W', by
    simp only [originChartι, projModelStrCR, Category.assoc]
    rw [← Category.assoc (Proj.awayι ..), Proj.awayι_toSpecZero, ← Spec.map_comp, ← Spec.map_comp,
      ← CommRingCat.ofHom_comp, ← CommRingCat.ofHom_comp, hsect, CommRingCat.ofHom_id, Spec.map_id]⟩
  have hx : χ (xOverY W') = -(MvPowerSeries.X i) := chartMapB_xOverY W' _ _ hrel
  have hz : χ (zOverY W') = -w := chartMapB_zOverY W' _ _ hrel
  have hwmem : w ∈ Ideal.span {(MvPowerSeries.X 0 : B), MvPowerSeries.X 1} := by

    have hfac : W.formalW = PowerSeries.X * PowerSeries.mk fun n => PowerSeries.coeff (n + 1) W.formalW := by
      have := PowerSeries.eq_X_mul_shift_add_const W.formalW
      rw [W.constantCoeff_formalW, map_zero, add_zero] at this
      exact this
    rw [hw, hfac, PowerSeries.subst_mul hXi, PowerSeries.subst_X hXi]
    refine Ideal.mul_mem_right _ _ ?_
    fin_cases i
    · exact Ideal.subset_span (by simp)
    · exact Ideal.subset_span (by simp)
  refine ⟨P, χ, ⟨rfl, ?_, ?_⟩, ?_⟩
  · show originParam χ ∈ _
    rw [originParam, hx, neg_neg]
    fin_cases i
    · exact Ideal.subset_span (by simp)
    · exact Ideal.subset_span (by simp)
  · show originW χ ∈ _
    rw [originW, hz, neg_neg]; exact hwmem
  · show originParam χ = _
    rw [originParam, hx, neg_neg]
