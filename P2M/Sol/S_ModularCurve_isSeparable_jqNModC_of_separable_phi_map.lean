import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Monoidal.Mon
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.MapCoeffs
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.PowerSeries.PiTopology
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Topology.Algebra.LinearMapCompletion
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_ModularCurve_X0
import Definitions.Def_ModularCurve_JqCoeff
import Definitions.Def_ModularCurve_PhiGen
import Theorems.Thm_ModularCurve_coeffMap_qExpand
import Theorems.Thm_ModularCurve_transcendental_jqModC
namespace P2MW.S_ModularCurve_isSeparable_jqNModC_of_separable_phi_map
p2m_open "ModularCurve P2MW.S_ModularCurve_isSeparable_jqNModC_of_separable_phi_map.ModularCurve"
set_option synthInstance.maxHeartbeats 1600000
set_option maxHeartbeats 6400000

noncomputable section
open HahnSeries Polynomial IntermediateField

namespace ModularCurve
p2m_export "ModularCurve" "ModularPolynomialData jqModC jqNModC jqModC_rat map_jqModC evalAtJ_def EvalSymm coeffMap coeffMap_coeff coeffMap_qExpand transcendental_jqModC"
p2m_open "ModularCurve"
namespace SepFibreGlue

section eval
variable {A B : Type*} [CommRing A] [CommRing B]

def ev (Φ : Polynomial (Polynomial ℤ)) (x y : A) : A := Φ.eval₂ (eval₂RingHom (Int.castRingHom A) x) y

theorem aeval_toRingHom_eq [Algebra ℤ A] (x : A) :
    (Polynomial.aeval (R := ℤ) x).toRingHom = eval₂RingHom (Int.castRingHom A) x :=
  Polynomial.ringHom_ext' (RingHom.ext_int _ _) (by simp)

theorem ev_eq_evalEval (Φ : Polynomial (Polynomial ℤ)) (x y : A) :
    ev Φ x y = (Φ.map (mapRingHom (Int.castRingHom A))).evalEval x y := by
  rw [ev, ← eval₂_eval₂RingHom_apply]

theorem map_ev (φ : A →+* B) (Φ : Polynomial (Polynomial ℤ)) (x y : A) :
    φ (ev Φ x y) = ev Φ (φ x) (φ y) := by
  rw [ev_eq_evalEval, ev_eq_evalEval, ← map_mapRingHom_evalEval φ, Polynomial.map_map, mapRingHom_comp,
    RingHom.ext_int (φ.comp (Int.castRingHom A)) (Int.castRingHom B)]

end eval

section rel
variable {N : ℕ} [NeZero N] (data : ModularPolynomialData N)

theorem coeffMap_injective {R S : Type*} [CommRing R] [CommRing S] {f : R →+* S} (hf : Function.Injective f) :
    Function.Injective (coeffMap f) := fun x y h => by
  ext k
  exact hf (by rw [← coeffMap_coeff, ← coeffMap_coeff, h])

theorem coeffMap_jqModC {R S : Type*} [CommRing R] [CommRing S] (f : R →+* S) : coeffMap f (jqModC R) = jqModC S :=
  map_jqModC f

theorem coeffMap_jqNModC {R S : Type*} [CommRing R] [CommRing S] (f : R →+* S) (N : ℕ) [NeZero N] :
    coeffMap f (jqNModC R N) = jqNModC S N := by
  rw [jqNModC, coeffMap_qExpand, coeffMap_jqModC, jqNModC]

theorem ev_jq_int : ev data.Φ (jqModC ℤ) (jqNModC ℤ N) = 0 := by
  apply coeffMap_injective (f := Int.castRingHom ℚ) Int.cast_injective
  rw [map_ev, coeffMap_jqModC, coeffMap_jqNModC, map_zero, jqModC_rat, jqNModC, jqModC_rat]
  have h0 := data.eval_eq_zero
  rw [evalAtJ_def, aeval_toRingHom_eq] at h0
  exact h0

theorem ev_jq (A : Type*) [CommRing A] : ev data.Φ (jqModC A) (jqNModC A N) = 0 := by
  have h := congrArg (coeffMap (Int.castRingHom A)) (ev_jq_int data)
  rwa [map_ev, coeffMap_jqModC, coeffMap_jqNModC, map_zero] at h

end rel

section slice
variable {A B : Type*} [CommRing A] [CommRing B]

def slice (Φ : Polynomial (Polynomial ℤ)) (x : A) : Polynomial A :=
  (Φ.map (mapRingHom (Int.castRingHom A))).map (evalRingHom x)

theorem eval_slice (Φ : Polynomial (Polynomial ℤ)) (x y : A) : (slice Φ x).eval y = ev Φ x y := by
  rw [slice, map_evalRingHom_eval, ev_eq_evalEval]

theorem slice_map (Φ : Polynomial (Polynomial ℤ)) (x : A) (φ : A →+* B) :
    (slice Φ x).map φ = slice Φ (φ x) := by
  simp only [slice, Polynomial.map_map]
  refine congrArg (fun f : Polynomial ℤ →+* B => Φ.map f) ?_
  exact Polynomial.ringHom_ext' (RingHom.ext_int _ _) (by simp)

end slice

section bridge
variable (K : Type*) [Field K] {N : ℕ} [NeZero N] (data : ModularPolynomialData N)

theorem slice_jqModC_separable_of_ratFunc
    (hsep : ((data.Φ.map (mapRingHom (Int.castRingHom K))).map
      (algebraMap (Polynomial K) (RatFunc K))).Separable) :
    (slice data.Φ (jqModC K)).Separable := by

  have hinj : Function.Injective
      (Polynomial.aeval (R := K) (jqModC K)).toRingHom :=
    (transcendental_iff_injective).mp (transcendental_jqModC K)

  let φ' : RatFunc K →+* LaurentSeries K :=
    IsFractionRing.lift (A := Polynomial K) (g := (Polynomial.aeval (R := K) (jqModC K)).toRingHom) hinj

  have hφ'alg : ∀ p : Polynomial K,
      φ' (algebraMap (Polynomial K) (RatFunc K) p) = Polynomial.aeval (R := K) (jqModC K) p :=
    fun p => IsFractionRing.lift_algebraMap hinj p

  have heq : slice data.Φ (jqModC K)
      = ((data.Φ.map (mapRingHom (Int.castRingHom K))).map
          (algebraMap (Polynomial K) (RatFunc K))).map φ' := by
    simp only [slice, Polynomial.map_map]
    congr 1
    refine Polynomial.ringHom_ext' (RingHom.ext_int _ _) ?_
    change Polynomial.eval (jqModC K) (Polynomial.map (Int.castRingHom (LaurentSeries K)) X)
      = φ' ((algebraMap (Polynomial K) (RatFunc K)) (Polynomial.map (Int.castRingHom K) X))
    rw [Polynomial.map_X, Polynomial.map_X, Polynomial.eval_X, hφ'alg, Polynomial.aeval_X]
  exact heq ▸ hsep.map

end bridge

end SepFibreGlue
end ModularCurve

open _root_.ModularCurve _root_.P2MW.S_ModularCurve_isSeparable_jqNModC_of_separable_phi_map.ModularCurve ModularCurve.SepFibreGlue in
theorem solution (K : Type*) [Field K] (N : ℕ) [NeZero N]
    (data : ModularCurve.ModularPolynomialData N)
    (hsep : ((data.Φ.map (Polynomial.mapRingHom (Int.castRingHom K))).map
      (algebraMap (Polynomial K) (RatFunc K))).Separable) :
    IsSeparable (IntermediateField.adjoin K ({jqModC K} : Set (LaurentSeries K))) (jqNModC K N) := by
  set E := IntermediateField.adjoin K ({jqModC K} : Set (LaurentSeries K))
  let jE : E := ⟨jqModC K, IntermediateField.mem_adjoin_simple_self K (jqModC K)⟩
  have hmap : (slice data.Φ jE).map (algebraMap E (LaurentSeries K)) = slice data.Φ (jqModC K) :=
    slice_map _ _ _
  have hsepE : (slice data.Φ jE).Separable :=
    (separable_map (algebraMap E (LaurentSeries K))).mp
      (hmap ▸ slice_jqModC_separable_of_ratFunc K data hsep)
  have h0 : Polynomial.aeval (jqNModC K N) (slice data.Φ jE) = 0 := by
    rw [Polynomial.aeval_def, ← Polynomial.eval_map, hmap, eval_slice]
    exact ev_jq data K
  exact hsepE.of_dvd (minpoly.dvd E _ h0)
