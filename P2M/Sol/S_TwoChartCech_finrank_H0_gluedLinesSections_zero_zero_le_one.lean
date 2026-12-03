import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Module.Torsion.Prod
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Noetherian
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.WittVector.Isocrystal
import Mathlib.Tactic.Linarith.NNRealPreprocessor
import Mathlib.Tactic.Monotonicity.Lemmas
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
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Morphisms.FinitePresentation
import Mathlib.AlgebraicGeometry.Morphisms.Immersion
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Monoidal.Skeleton
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.LinearDisjoint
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
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.FrobeniusFractionField
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import Definitions.Def_TwoChartCech_GluedLines
import P2M.Util
namespace P2MW.S_TwoChartCech_finrank_H0_gluedLinesSections_zero_zero_le_one

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 800000

p2m_open "TwoChartCech P2MW.S_TwoChartCech_finrank_H0_gluedLinesSections_zero_zero_le_one.TwoChartCech LaurentPolynomial"

universe u

namespace TwoChartCech
p2m_export "TwoChartCech" "levalUnit polyPart invPolyPart GluedCond gluedLinesSections"
p2m_open "TwoChartCech"
namespace GluedLinesN3c

variable {k : Type u} [Field k] {s : ℕ}

theorem eq_C_of_mem_polyPart_of_mem_invPolyPart {f : k[T;T⁻¹]} (h0 : f ∈ polyPart k) (h1 : f ∈ invPolyPart k) :
    f = LaurentPolynomial.C (f.coeff 0) := by
  apply LaurentPolynomial.ext
  intro n
  rcases eq_or_ne n 0 with rfl | hn
  · rw [← LaurentPolynomial.single_eq_C, AddMonoidAlgebra.coeff_single, Finsupp.single_eq_same]
  · rw [← LaurentPolynomial.single_eq_C, AddMonoidAlgebra.coeff_single, Finsupp.single_apply, if_neg (Ne.symm hn)]
    by_contra hne
    have hmem : n ∈ f.coeff.support := Finsupp.mem_support_iff.mpr hne
    exact hn (le_antisymm (h1 n hmem) (h0 n hmem))

theorem eval_C (u : kˣ) (c : k) : levalUnit k u (LaurentPolynomial.C c) = c := by
  simp [LaurentPolynomial.eval₂_C]

theorem C_mem_polyPart (c : k) : (LaurentPolynomial.C c : k[T;T⁻¹]) ∈ polyPart k := by
  intro n hn
  rw [← LaurentPolynomial.single_eq_C, AddMonoidAlgebra.coeff_single] at hn
  rw [Finset.mem_singleton.mp (Finsupp.support_single_subset hn)]

theorem C_mem_invPolyPart (c : k) : (LaurentPolynomial.C c : k[T;T⁻¹]) ∈ invPolyPart k := by
  intro n hn
  rw [← LaurentPolynomial.single_eq_C, AddMonoidAlgebra.coeff_single] at hn
  rw [Finset.mem_singleton.mp (Finsupp.support_single_subset hn)]

variable (a b lam : Fin s → kˣ)

theorem H0_zero_zero_eq (x : ↥(gluedLinesSections k a b lam 0 0).H0) :
    (x.1.1.1 =
        (LaurentPolynomial.C (x.1.1.1.1.coeff 0),
          LaurentPolynomial.C (x.1.1.1.2.coeff 0))) ∧
      (x.1.2.1 = x.1.1.1) ∧
      (∀ i, x.1.1.1.1.coeff 0 = lam i * x.1.1.1.2.coeff 0) := by
  have hH := ((gluedLinesSections k a b lam 0 0).mem_H0_iff x.1).mp x.2
  have heq : x.1.2.1 = x.1.1.1 :=
    (congrArg Subtype.val hH).symm
  obtain ⟨hcond, hpoly⟩ := x.1.1.2
  obtain ⟨-, hinv1, hinv2⟩ := x.1.2.2
  rw [heq, neg_zero, LaurentPolynomial.T_zero, mul_one] at hinv1 hinv2
  obtain ⟨hp1, hp2⟩ := Subalgebra.mem_prod.mp hpoly
  have h1 := eq_C_of_mem_polyPart_of_mem_invPolyPart hp1 hinv1
  have h2 := eq_C_of_mem_polyPart_of_mem_invPolyPart hp2 hinv2
  refine ⟨Prod.ext h1 h2, heq, fun i => ?_⟩
  have hc := hcond i
  rw [h1, h2, eval_C, eval_C] at hc
  exact hc

def coeffSnd : ↥(gluedLinesSections k a b lam 0 0).H0 →ₗ[k] k where
  toFun x := x.1.1.1.2.coeff 0
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

theorem coeffSnd_injective (hs : 0 < s) : Function.Injective (coeffSnd a b lam) := by
  rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
  intro x hx
  obtain ⟨h1, heq, hcond⟩ := H0_zero_zero_eq a b lam x
  have hx2 : x.1.1.1.2.coeff 0 = 0 := hx
  have hx1 : x.1.1.1.1.coeff 0 = 0 := by rw [hcond ⟨0, hs⟩, hx2, mul_zero]
  have hv : x.1.1.1 = 0 := by rw [h1, hx1, hx2, map_zero]; rfl
  apply Subtype.ext
  apply Prod.ext
  · exact Subtype.ext hv
  · exact Subtype.ext (heq.trans hv)

end GluedLinesN3c
end TwoChartCech

open TwoChartCech.GluedLinesN3c in
theorem solution
    (k : Type u) [Field k] {s : ℕ} (hs : 0 < s) (a b lam : Fin s → kˣ) :
    Module.finrank k ↥(gluedLinesSections k a b lam 0 0).H0 ≤ 1 ∧
      (Module.finrank k ↥(gluedLinesSections k a b lam 0 0).H0 = 1 ↔ ∀ i j, lam i = lam j) := by
  have hinj := coeffSnd_injective a b lam hs
  have hle : Module.finrank k ↥(gluedLinesSections k a b lam 0 0).H0 ≤ 1 := by
    simpa using LinearMap.finrank_le_finrank_of_injective hinj
  haveI : FiniteDimensional k ↥(gluedLinesSections k a b lam 0 0).H0 := Module.Finite.of_injective _ hinj
  refine ⟨hle, ⟨fun h1 i j => ?_, fun hlam => le_antisymm hle ?_⟩⟩
  ·
    obtain ⟨x, hx⟩ := Module.finrank_pos_iff_exists_ne_zero.mp (by rw [h1]; exact zero_lt_one)
    obtain ⟨-, -, hcond⟩ := H0_zero_zero_eq a b lam x
    have hc2 : x.1.1.1.2.coeff 0 ≠ 0 := fun h0 => hx (hinj (by
      change x.1.1.1.2.coeff 0 = (0 : ↥(gluedLinesSections k a b lam 0 0).H0).1.1.1.2.coeff 0
      rw [h0]; rfl))
    have := (hcond i).symm.trans (hcond j)
    exact Units.ext (mul_right_cancel₀ hc2 this)
  ·
    set μ : k := (lam ⟨0, hs⟩ : k) with hμ
    have hcond : GluedCond a b lam (LaurentPolynomial.C μ, LaurentPolynomial.C 1) := fun i => by
      change levalUnit k (a i) (LaurentPolynomial.C μ) = lam i * levalUnit k (b i) (LaurentPolynomial.C 1)
      rw [eval_C, eval_C, mul_one, hμ, hlam ⟨0, hs⟩ i]
    let v0 : (gluedLinesSections k a b lam 0 0).M0 :=
      ⟨(LaurentPolynomial.C μ, LaurentPolynomial.C 1), hcond, Subalgebra.mem_prod.mpr ⟨C_mem_polyPart μ, C_mem_polyPart 1⟩⟩
    let v1 : (gluedLinesSections k a b lam 0 0).M1 :=
      ⟨(LaurentPolynomial.C μ, LaurentPolynomial.C 1), hcond, by
        rw [neg_zero, LaurentPolynomial.T_zero, mul_one]; exact C_mem_invPolyPart μ, by
        rw [neg_zero, LaurentPolynomial.T_zero, mul_one]; exact C_mem_invPolyPart 1⟩
    have hmem : (v0, v1) ∈ (gluedLinesSections k a b lam 0 0).H0 :=
      ((gluedLinesSections k a b lam 0 0).mem_H0_iff (v0, v1)).mpr rfl
    have hne : (⟨(v0, v1), hmem⟩ : ↥(gluedLinesSections k a b lam 0 0).H0) ≠ 0 := by
      intro h0
      have h := congrArg (fun x : ↥(gluedLinesSections k a b lam 0 0).H0 => x.1.1.1.2.coeff 0) h0
      change (LaurentPolynomial.C (1 : k) : k[T;T⁻¹]).coeff 0 = (0 : k[T;T⁻¹] × k[T;T⁻¹]).2.coeff 0 at h
      rw [← LaurentPolynomial.single_eq_C, AddMonoidAlgebra.coeff_single, Finsupp.single_eq_same] at h
      exact one_ne_zero h
    exact Module.finrank_pos_iff_exists_ne_zero.mpr ⟨_, hne⟩
