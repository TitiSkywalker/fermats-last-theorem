import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.DirectSum.Internal
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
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
import Mathlib.RingTheory.Henselian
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
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.DirectSum.Algebra
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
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
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_IntermediateField_minpoly_adjoin_simple_eq_map_of_natDegree_le_finrank
set_option autoImplicit false

p2m_open "Polynomial IntermediateField P2MW.S_IntermediateField_minpoly_adjoin_simple_eq_map_of_natDegree_le_finrank.IntermediateField"

namespace MinpolyOfConjugates

end MinpolyOfConjugates

namespace IntermediateField p2m_export "IntermediateField" "toAlgebra val AdjoinSimple.gen algHomAdjoinIntegralEquiv_symm_apply_gen ext algHomAdjoinIntegralEquiv equivOfEq adjoin.finrank adjoin adjoin_simple_adjoin_simple map_map restrictScalars mem_adjoin_simple_self subset_adjoin map" end IntermediateField
theorem solution
    {L F : Type*} [Field L] [Field F] [Algebra L F]
    (x y : F) (P : Polynomial (Polynomial ℤ)) (hP : P.Monic)
    (hxy : P.eval₂ (Polynomial.eval₂RingHom (Int.castRingHom F) x) y = 0)
    (hdeg : P.natDegree ≤ Module.finrank (↥(IntermediateField.adjoin L ({x} : Set F)))
      (↥(IntermediateField.adjoin (↥(IntermediateField.adjoin L ({x} : Set F))) ({y} : Set F)))) :
    minpoly (↥(IntermediateField.adjoin L ({x} : Set F))) y =
      P.map (Polynomial.eval₂RingHom (Int.castRingHom (↥(IntermediateField.adjoin L ({x} : Set F))))
        ⟨x, IntermediateField.mem_adjoin_simple_self L x⟩) := by
  set K := IntermediateField.adjoin L ({x} : Set F)
  set xK : K := ⟨x, IntermediateField.mem_adjoin_simple_self L x⟩
  have hmonic : (P.map (Polynomial.eval₂RingHom (Int.castRingHom K) xK)).Monic := hP.map _
  have hcomp : (algebraMap K F).comp (Polynomial.eval₂RingHom (Int.castRingHom K) xK) =
      Polynomial.eval₂RingHom (Int.castRingHom F) x := by
    refine Polynomial.ringHom_ext' (RingHom.ext_int _ _) ?_
    simp only [RingHom.coe_comp, Function.comp_apply, Polynomial.coe_eval₂RingHom, Polynomial.eval₂_X]
    rfl
  have haeval : Polynomial.aeval y (P.map (Polynomial.eval₂RingHom (Int.castRingHom K) xK)) = 0 := by
    rw [Polynomial.aeval_def, Polynomial.eval₂_map, hcomp]
    exact hxy
  have hint : IsIntegral K y := ⟨_, hmonic, by rwa [← Polynomial.aeval_def]⟩
  symm
  refine Polynomial.eq_of_monic_of_dvd_of_natDegree_le (minpoly.monic hint) hmonic (minpoly.dvd K y haeval) ?_
  rw [hP.natDegree_map, ← IntermediateField.adjoin.finrank hint]
  exact hdeg

end S_IntermediateField_minpoly_adjoin_simple_eq_map_of_natDegree_le_finrank
end P2MW

-- merged from Theorems/Thm_IntermediateField_minpoly_adjoin_simple_eq_map_of_natDegree_le_finrank.lean
section
set_option autoImplicit false

theorem IntermediateField.minpoly_adjoin_simple_eq_map_of_natDegree_le_finrank
    {L F : Type*} [Field L] [Field F] [Algebra L F]
    (x y : F) (P : Polynomial (Polynomial ℤ)) (hP : P.Monic)
    (hxy : P.eval₂ (Polynomial.eval₂RingHom (Int.castRingHom F) x) y = 0)
    (hdeg : P.natDegree ≤ Module.finrank (↥(IntermediateField.adjoin L ({x} : Set F)))
      (↥(IntermediateField.adjoin (↥(IntermediateField.adjoin L ({x} : Set F))) ({y} : Set F)))) :
    minpoly (↥(IntermediateField.adjoin L ({x} : Set F))) y =
      P.map (Polynomial.eval₂RingHom (Int.castRingHom (↥(IntermediateField.adjoin L ({x} : Set F))))
        ⟨x, IntermediateField.mem_adjoin_simple_self L x⟩) := by p2m_exact_reverting @_root_.P2MW.S_IntermediateField_minpoly_adjoin_simple_eq_map_of_natDegree_le_finrank.solution

end
