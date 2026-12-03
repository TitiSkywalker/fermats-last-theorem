import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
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
import Mathlib.NumberTheory.Padics.RingHoms
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.AdicCompletion.RingHom
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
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
import Mathlib.GroupTheory.ClassEquation
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicIntegers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RingTheory.AdicCompletion.Algebra
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_PadicInt_nonempty_ringHom_of_isAdicComplete_of_natCast_mem

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 1600000

theorem solution
    (S : Type) [CommRing S] (I : Ideal S) [IsAdicComplete I S]
    (p : ℕ) [Fact p.Prime] (hp : (p : S) ∈ I) :
    Nonempty (ℤ_[p] →+* S) := by
  classical

  let g : (n : ℕ) → ZMod (p ^ n) →+* S ⧸ I ^ n := fun n =>
    (Ideal.Quotient.lift (Ideal.span {((p ^ n : ℕ) : ℤ)})
      ((Ideal.Quotient.mk (I ^ n)).comp (Int.castRingHom S)) (by
        have h0 : (Ideal.Quotient.mk (I ^ n)) ((Int.castRingHom S) ((p ^ n : ℕ) : ℤ)) = 0 := by
          rw [eq_intCast, Int.cast_natCast, Nat.cast_pow, Ideal.Quotient.eq_zero_iff_mem]
          exact Ideal.pow_mem_pow hp n
        intro a ha
        rw [Ideal.mem_span_singleton] at ha
        obtain ⟨b, rfl⟩ := ha
        simp only [RingHom.comp_apply, map_mul, h0, zero_mul])).comp
    (Int.quotientSpanNatEquivZMod (p ^ n)).symm.toRingHom
  let f : (n : ℕ) → ℤ_[p] →+* S ⧸ I ^ n := fun n => (g n).comp (PadicInt.toZModPow n)
  refine ⟨IsAdicComplete.liftRingHom I f ?_⟩
  intro m n hle
  show ((Ideal.Quotient.factorPow I hle).comp (g n)).comp (PadicInt.toZModPow n)
    = (g m).comp (PadicInt.toZModPow m)
  rw [← PadicInt.zmod_cast_comp_toZModPow m n hle]
  exact congrArg (fun φ : ZMod (p ^ n) →+* S ⧸ I ^ m => φ.comp (PadicInt.toZModPow n))
    (RingHom.ext_zmod ((Ideal.Quotient.factorPow I hle).comp (g n))
      ((g m).comp (ZMod.castHom (pow_dvd_pow p hle) (ZMod (p ^ m)))))

end S_PadicInt_nonempty_ringHom_of_isAdicComplete_of_natCast_mem
end P2MW

-- merged from Theorems/Thm_PadicInt_nonempty_ringHom_of_isAdicComplete_of_natCast_mem.lean
section
set_option autoImplicit false
set_option synthInstance.maxHeartbeats 400000

theorem PadicInt.nonempty_ringHom_of_isAdicComplete_of_natCast_mem
    (S : Type) [CommRing S] (I : Ideal S) [IsAdicComplete I S]
    (p : ℕ) [Fact p.Prime] (hp : (p : S) ∈ I) :
    Nonempty (ℤ_[p] →+* S) := by p2m_exact_reverting @_root_.P2MW.S_PadicInt_nonempty_ringHom_of_isAdicComplete_of_natCast_mem.solution

end
