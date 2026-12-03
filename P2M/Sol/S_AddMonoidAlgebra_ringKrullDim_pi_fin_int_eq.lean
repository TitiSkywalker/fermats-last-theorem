import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.AffineMonoid.UniqueSums
import Mathlib.Algebra.Group.UniqueProds.VectorSpace
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Unbundled.AlgebraNorm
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
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.KrullDimension.Polynomial
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order
import Mathlib.Analysis.CStarAlgebra.SpecialFunctions.PosPart
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.Normed.Unbundled.RingSeminorm
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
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
import Mathlib.RingTheory.Bialgebra.Hom
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.NonZeroDivisors
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_AddMonoidAlgebra_ringKrullDim_pi_fin_int_eq

set_option autoImplicit false

open Polynomial

namespace DIM22

theorem ringKrullDim_le_of_isLocalization {R : Type*} [CommRing R] (M : Submonoid R) (S : Type*) [CommRing S] [Algebra R S]
    [IsLocalization M S] : ringKrullDim S ≤ ringKrullDim R := by
  apply Order.krullDim_le_of_strictMono (fun p : PrimeSpectrum S => PrimeSpectrum.comap (algebraMap R S) p)
  refine Monotone.strictMono_of_injective (fun p q h => ?_) (PrimeSpectrum.localization_comap_injective S M)
  exact Ideal.comap_mono h

theorem ringKrullDim_laurentPolynomial (R : Type*) [CommRing R] [IsDomain R] [IsNoetherianRing R] :
    ringKrullDim (LaurentPolynomial R) = ringKrullDim R + 1 := by
  apply le_antisymm
  ·
    calc ringKrullDim (LaurentPolynomial R) ≤ ringKrullDim R[X] :=
          ringKrullDim_le_of_isLocalization (.powers (X : R[X])) (LaurentPolynomial R)
      _ = ringKrullDim R + 1 := Polynomial.ringKrullDim_of_isNoetherianRing
  ·
    let φ : LaurentPolynomial R →ₐ[R] R := AddMonoidAlgebra.lift R R ℤ 1
    have hφT : φ (LaurentPolynomial.T 1) = 1 := by
      show AddMonoidAlgebra.lift R R ℤ 1 (AddMonoidAlgebra.single 1 1) = 1
      rw [AddMonoidAlgebra.lift_single]; simp
    have hsurj : Function.Surjective φ := fun r => ⟨algebraMap R _ r, φ.commutes r⟩
    have hne : (LaurentPolynomial.T 1 - 1 : LaurentPolynomial R) ≠ 0 := by
      refine sub_ne_zero.mpr (fun h => ?_)
      have hd := congrArg LaurentPolynomial.degree h
      rw [LaurentPolynomial.degree_T, ← LaurentPolynomial.T_zero, LaurentPolynomial.degree_T] at hd
      exact one_ne_zero (WithBot.coe_injective hd)
    have hr : (LaurentPolynomial.T 1 - 1 : LaurentPolynomial R) ∈ nonZeroDivisors (LaurentPolynomial R) :=
      mem_nonZeroDivisors_of_ne_zero hne
    have := ringKrullDim_succ_le_of_surjective φ.toRingHom hsurj hr (by simp [map_sub, hφT])
    exact this

end DIM22

namespace DIM22

theorem noeth_and_dim (κ : Type*) [Field κ] :
    ∀ t : ℕ, IsNoetherianRing (AddMonoidAlgebra κ (Fin t → ℤ)) ∧ ringKrullDim (AddMonoidAlgebra κ (Fin t → ℤ)) = t
  | 0 => by
      let e : AddMonoidAlgebra κ (Fin 0 → ℤ) ≃+* κ := AddMonoidAlgebra.uniqueRingEquiv (Fin 0 → ℤ)
      refine ⟨isNoetherianRing_of_ringEquiv κ e.symm, ?_⟩
      rw [ringKrullDim_eq_of_ringEquiv e, ringKrullDim_eq_zero_of_field]
      rfl
  | (t + 1) => by
      obtain ⟨hN, hd⟩ := noeth_and_dim κ t
      let e1 : (Fin (t + 1) → ℤ) ≃+ ℤ × (Fin t → ℤ) :=
        { (Fin.consEquiv fun _ : Fin (t + 1) => ℤ).symm with
          map_add' := fun f g => rfl }
      let E : AddMonoidAlgebra κ (Fin (t + 1) → ℤ) ≃+* LaurentPolynomial (AddMonoidAlgebra κ (Fin t → ℤ)) :=
        (AddMonoidAlgebra.domCongr κ κ e1).toRingEquiv.trans AddMonoidAlgebra.curryRingEquiv
      haveI := hN
      haveI : IsNoetherianRing (LaurentPolynomial (AddMonoidAlgebra κ (Fin t → ℤ))) :=
        IsLocalization.isNoetherianRing (.powers (X : (AddMonoidAlgebra κ (Fin t → ℤ))[X])) _ inferInstance
      refine ⟨isNoetherianRing_of_ringEquiv _ E.symm, ?_⟩
      rw [ringKrullDim_eq_of_ringEquiv E, ringKrullDim_laurentPolynomial, hd]
      rfl

end DIM22

theorem solution (κ : Type*) [Field κ] (t : ℕ) :
    ringKrullDim (AddMonoidAlgebra κ (Fin t → ℤ)) = t := (DIM22.noeth_and_dim κ t).2

end S_AddMonoidAlgebra_ringKrullDim_pi_fin_int_eq
end P2MW

-- merged from Theorems/Thm_AddMonoidAlgebra_ringKrullDim_pi_fin_int_eq.lean
section
set_option autoImplicit false

theorem AddMonoidAlgebra.ringKrullDim_pi_fin_int_eq (κ : Type*) [Field κ] (t : ℕ) :
    ringKrullDim (AddMonoidAlgebra κ (Fin t → ℤ)) = t := by p2m_exact_reverting @_root_.P2MW.S_AddMonoidAlgebra_ringKrullDim_pi_fin_int_eq.solution

end
