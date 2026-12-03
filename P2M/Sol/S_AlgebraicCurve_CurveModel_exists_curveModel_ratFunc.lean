import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.FiberedCategory.BasedCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.FieldTheory.RatFunc.IntermediateField
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.IsPoly
import Mathlib.Tactic.Linarith.NNRealPreprocessor
import Mathlib.Tactic.NormNum.Irrational
import Mathlib.Tactic.NormNum.IsCoprime
import Mathlib.Tactic.NormNum.IsSquare
import Mathlib.Tactic.NormNum.LegendreSymbol
import Mathlib.Tactic.NormNum.ModEq
import Mathlib.Tactic.NormNum.NatFib
import Mathlib.Tactic.NormNum.NatLog
import Mathlib.Tactic.NormNum.NatSqrt
import Mathlib.Tactic.NormNum.Ordinal
import Mathlib.Tactic.NormNum.Parity
import Mathlib.Tactic.NormNum.Prime
import Mathlib.Tactic.NormNum.RealSqrt
import Mathlib.Tactic.Polynomial.Basic
import Mathlib.Tactic.ReduceModChar
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.AlgClosed.Basic
import Mathlib.AlgebraicGeometry.Morphisms.Etale
import Mathlib.AlgebraicGeometry.ValuativeCriterion
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.FiberedCategory.HomLift
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.ModelTheory.Complexity
import Mathlib.ModelTheory.Fraisse
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Valuation.Discrete.IsDiscreteValuationRing
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_AlgebraicCurve_CurveModelConstruction
import Theorems.Thm_AlgebraicCurve_CurveModel_isProper_smooth_places_affineCover_glued
namespace P2MW.S_AlgebraicCurve_CurveModel_exists_curveModel_ratFunc

set_option autoImplicit false
set_option maxHeartbeats 800000
set_option synthInstance.maxHeartbeats 80000
set_option Elab.async false

noncomputable section

open CategoryTheory AlgebraicGeometry IntermediateField

universe u

namespace AlgebraicCurve
p2m_export "AlgebraicCurve" "CurveModel.glued CurveModel.gluedToBase CurveModel.isIntegral_glued CurveModel.gluedFunctionFieldEquiv CurveModel.gluedFunctionFieldEquiv_algebraMap CurveModel.ofGenerator CurveModel Place CurveModel.isProper_smooth_places_affineCover_glued"
p2m_open "AlgebraicCurve"

section InstanceFacts

variable (κ : Type u) [Field κ]

theorem ratFunc_transcendental_X : Transcendental κ (RatFunc.X : RatFunc κ) :=
  RatFunc.transcendental_X

theorem ratFunc_adjoin_X_eq_top : κ⟮(RatFunc.X : RatFunc κ)⟯ = ⊤ := RatFunc.adjoin_X

theorem mem_ratFunc_adjoin_X (f : RatFunc κ) : f ∈ κ⟮(RatFunc.X : RatFunc κ)⟯ := by
  rw [ratFunc_adjoin_X_eq_top]; trivial

scoped instance ratFunc_finiteDimensional_adjoin_X :
    FiniteDimensional κ⟮(RatFunc.X : RatFunc κ)⟯ (RatFunc κ) := by
  refine ⟨⟨{1}, Submodule.eq_top_iff'.mpr fun f => ?_⟩⟩
  rw [Finset.coe_singleton]
  have hf : f = (⟨f, mem_ratFunc_adjoin_X κ f⟩ : κ⟮(RatFunc.X : RatFunc κ)⟯) • (1 : RatFunc κ) := by
    rw [IntermediateField.smul_def, smul_eq_mul, mul_one]
  rw [hf]
  exact Submodule.smul_mem _ _ (Submodule.mem_span_singleton_self 1)

scoped instance ratFunc_isSeparable_adjoin_X :
    Algebra.IsSeparable κ⟮(RatFunc.X : RatFunc κ)⟯ (RatFunc κ) :=
  ⟨fun f => by
    have hf : f = algebraMap κ⟮(RatFunc.X : RatFunc κ)⟯ (RatFunc κ) ⟨f, mem_ratFunc_adjoin_X κ f⟩ :=
      rfl
    rw [hf]
    exact isSeparable_algebraMap _⟩

end InstanceFacts

section Model

variable (κ : Type u) [Field κ] [IsAlgClosed κ] [Fact ((RatFunc.X : RatFunc κ) ≠ 0)]

theorem ratFunc_isProper_smooth_places_affineCover_glued :
    IsProper (CurveModel.gluedToBase κ (RatFunc.X : RatFunc κ)) ∧
    SmoothOfRelativeDimension 1 (CurveModel.gluedToBase κ (RatFunc.X : RatFunc κ)) ∧
    (∃ P : closedPoints (CurveModel.glued κ (RatFunc.X : RatFunc κ)) → Place κ (RatFunc κ),
      Function.Bijective P ∧
      ∀ x : closedPoints (CurveModel.glued κ (RatFunc.X : RatFunc κ)),
        (((CurveModel.gluedFunctionFieldEquiv κ (RatFunc.X : RatFunc κ)).symm :
              (CurveModel.glued κ (RatFunc.X : RatFunc κ)).functionField ≃+* RatFunc κ).toRingHom.comp
            (algebraMap ((CurveModel.glued κ (RatFunc.X : RatFunc κ)).presheaf.stalk x.1)
              (CurveModel.glued κ (RatFunc.X : RatFunc κ)).functionField)).range =
          (P x).toValuationSubring.toSubring) ∧
    (∀ F : Finset (CurveModel.glued κ (RatFunc.X : RatFunc κ)),
      ∃ U : (CurveModel.glued κ (RatFunc.X : RatFunc κ)).Opens, IsAffineOpen U ∧ ∀ x ∈ F, x ∈ U) :=
  CurveModel.isProper_smooth_places_affineCover_glued κ (RatFunc.X : RatFunc κ)
    (ratFunc_transcendental_X κ)

scoped instance ratFunc_isProper_gluedToBase :
    IsProper (CurveModel.gluedToBase κ (RatFunc.X : RatFunc κ)) :=
  (ratFunc_isProper_smooth_places_affineCover_glued κ).1

scoped instance ratFunc_smoothOfRelativeDimension_one_gluedToBase :
    SmoothOfRelativeDimension 1 (CurveModel.gluedToBase κ (RatFunc.X : RatFunc κ)) :=
  (ratFunc_isProper_smooth_places_affineCover_glued κ).2.1

def ratFuncCurveModel : CurveModel κ (RatFunc κ) where
  C := CurveModel.glued κ (RatFunc.X : RatFunc κ)
  toBase := CurveModel.gluedToBase κ (RatFunc.X : RatFunc κ)
  ffEquiv := CurveModel.gluedFunctionFieldEquiv κ (RatFunc.X : RatFunc κ)
  ffEquiv_algebraMap := CurveModel.gluedFunctionFieldEquiv_algebraMap κ (RatFunc.X : RatFunc κ)
  placeOfPoint := (ratFunc_isProper_smooth_places_affineCover_glued κ).2.2.1.choose
  placeOfPoint_bijective := (ratFunc_isProper_smooth_places_affineCover_glued κ).2.2.1.choose_spec.1
  range_stalk_eq := (ratFunc_isProper_smooth_places_affineCover_glued κ).2.2.1.choose_spec.2
  finset_subset_affineOpen := (ratFunc_isProper_smooth_places_affineCover_glued κ).2.2.2

@[scoped simp]
theorem ratFuncCurveModel_C :
    (ratFuncCurveModel κ).C = CurveModel.glued κ (RatFunc.X : RatFunc κ) := rfl

end Model

end AlgebraicCurve
p2m_reactivate "P2MW.S_AlgebraicCurve_CurveModel_exists_curveModel_ratFunc.AlgebraicCurve"

p2m_open "AlgebraicCurve P2MW.S_AlgebraicCurve_CurveModel_exists_curveModel_ratFunc.AlgebraicCurve"

theorem solution
    (κ : Type u) [Field κ] [IsAlgClosed κ] [Fact ((RatFunc.X : RatFunc κ) ≠ 0)] :
    ∃ (M : CurveModel κ (RatFunc κ)) (e : M.C ≅ CurveModel.glued κ (RatFunc.X : RatFunc κ)),
      e.hom ≫ CurveModel.gluedToBase κ (RatFunc.X : RatFunc κ) = M.toBase :=
  ⟨ratFuncCurveModel κ, Iso.refl _, Category.id_comp _⟩

end
p2m_reactivate "P2MW.S_AlgebraicCurve_CurveModel_exists_curveModel_ratFunc.AlgebraicCurve"
