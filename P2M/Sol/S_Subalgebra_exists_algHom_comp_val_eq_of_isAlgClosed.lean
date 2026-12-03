import Mathlib.Algebra.GradedMonoid
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.Nilpotent
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Limits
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
import Mathlib.CategoryTheory.Action.Basic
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
import Mathlib.GroupTheory.Commutator.Finite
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
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.Topology.Category.Profinite.Basic
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Subalgebra_exists_algHom_comp_val_eq_of_isAlgClosed

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 800000
set_option maxHeartbeats 3200000

theorem solution {R : Type*} [CommRing R] {A : Type*} [CommRing A] [Algebra R A] [Module.Finite R A]
    (S : Subalgebra R A) (k : Type*) [Field k] [IsAlgClosed k] [Algebra R k] (φ : ↥S →ₐ[R] k) :
    ∃ ψ : A →ₐ[R] k, ψ.comp S.val = φ := by
  classical

  haveI : Module.Finite S A := Module.Finite.of_restrictScalars_finite R S A
  haveI : Algebra.IsIntegral S A := Algebra.IsIntegral.of_finite S A

  let 𝔭 : Ideal S := RingHom.ker (φ : S →+* k)
  haveI h𝔭 : 𝔭.IsPrime := RingHom.ker_isPrime _
  obtain ⟨Q, -, hQ, hQover⟩ := Ideal.exists_ideal_over_prime_of_isIntegral 𝔭 (⊥ : Ideal A)
    (Ideal.comap_bot_le_of_injective _ Subtype.val_injective)
  haveI := hQ
  haveI hLO : Q.LiesOver 𝔭 := ⟨hQover.symm⟩

  let φbar : (S ⧸ 𝔭) →ₐ[R] k := Ideal.Quotient.liftₐ 𝔭 φ (fun a ha => ha)
  letI : Algebra (S ⧸ 𝔭) k := φbar.toRingHom.toAlgebra
  haveI : IsScalarTower R (S ⧸ 𝔭) k := IsScalarTower.of_algebraMap_eq fun r => by
    show algebraMap R k r = φbar (algebraMap R (S ⧸ 𝔭) r)
    rw [AlgHom.commutes]
  have hinj : Function.Injective (algebraMap (S ⧸ 𝔭) k) := by
    show Function.Injective φbar
    rw [injective_iff_map_eq_zero]
    intro x hx
    obtain ⟨s, rfl⟩ := Ideal.Quotient.mk_surjective x
    exact Ideal.Quotient.eq_zero_iff_mem.mpr hx
  haveI : IsDomain (S ⧸ 𝔭) := Ideal.Quotient.isDomain 𝔭
  haveI : IsDomain (A ⧸ Q) := Ideal.Quotient.isDomain Q
  haveI : Module.IsTorsionFree (S ⧸ 𝔭) k := (Module.isTorsionFree_iff_algebraMap_injective).mpr hinj
  haveI : Module.IsTorsionFree (S ⧸ 𝔭) (A ⧸ Q) :=
    (Module.isTorsionFree_iff_faithfulSMul).mpr (Ideal.Quotient.instFaithfulSMul Q 𝔭)
  haveI : Algebra.IsIntegral (S ⧸ 𝔭) (A ⧸ Q) := Ideal.Quotient.algebra_isIntegral_of_liesOver Q 𝔭
  haveI : Nontrivial (S ⧸ 𝔭) := Ideal.Quotient.nontrivial_iff.mpr h𝔭.ne_top
  haveI : Algebra.IsAlgebraic (S ⧸ 𝔭) (A ⧸ Q) := Algebra.IsIntegral.isAlgebraic

  let ψ' : (A ⧸ Q) →ₐ[S ⧸ 𝔭] k := IsAlgClosed.lift
  refine ⟨(ψ'.restrictScalars R).comp (Ideal.Quotient.mkₐ R Q), ?_⟩
  apply AlgHom.ext; intro s
  show ψ' (Ideal.Quotient.mk Q (s : A)) = φ s
  have h1 : Ideal.Quotient.mk Q (s : A) = algebraMap (S ⧸ 𝔭) (A ⧸ Q) (Ideal.Quotient.mk 𝔭 s) := rfl
  rw [h1, AlgHom.commutes]
  rfl

end S_Subalgebra_exists_algHom_comp_val_eq_of_isAlgClosed
end P2MW

-- merged from Theorems/Thm_Subalgebra_exists_algHom_comp_val_eq_of_isAlgClosed.lean
section
theorem Subalgebra.exists_algHom_comp_val_eq_of_isAlgClosed {R : Type*} [CommRing R] {A : Type*} [CommRing A] [Algebra R A]
    [Module.Finite R A] (S : Subalgebra R A) (k : Type*) [Field k] [IsAlgClosed k] [Algebra R k] (φ : ↥S →ₐ[R] k) :
    ∃ ψ : A →ₐ[R] k, ψ.comp S.val = φ := by p2m_exact_reverting @_root_.P2MW.S_Subalgebra_exists_algHom_comp_val_eq_of_isAlgClosed.solution

end
