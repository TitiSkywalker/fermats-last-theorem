import Mathlib.Algebra.Azumaya.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.Module.Lattice
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.Subring.Order
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicGeometry.Noetherian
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
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Order
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Etale.Weakly
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Ideal.Quotient.HasFiniteQuotients
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PicardGroup
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleRing.Principal
import Mathlib.RingTheory.TotallySplit
import Mathlib.RingTheory.WittVector.Isocrystal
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
import Mathlib.Topology.Algebra.Nonarchimedean.AdicTopology
import Mathlib.Topology.Algebra.Valued.ValuativeRel
import Lean.Meta.Inductive
import Mathlib.Algebra.Azumaya.Defs
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Symmetric
import Mathlib.Algebra.Central.End
import Mathlib.Algebra.Central.TensorProduct
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.AlgebraicGeometry.Morphisms.FinitePresentation
import Mathlib.AlgebraicGeometry.Morphisms.Immersion
import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Distribution.ContDiffMapSupportedIn
import Mathlib.Analysis.Distribution.DerivNotation
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.InnerProductSpace.Completion
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.FintypeCat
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
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.LinearAlgebra.LinearDisjoint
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
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Ideal.AssociatedPrime.Finiteness
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.UniqueFactorizationDomain.ClassGroup
import Mathlib.RingTheory.WittVector.FrobeniusFractionField
import Mathlib.Topology.Algebra.TopologicallyNilpotent
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Polynomial_nonempty_linearEquiv_of_finrank_torsionBy_cyclotomic_eq

set_option autoImplicit false
universe u v
open Polynomial Module
open scoped DirectSum
set_option maxHeartbeats 4000000

noncomputable section

theorem solution
    {M : Type u} [AddCommGroup M] [Module ℚ[X] M] [Module ℚ M] [IsScalarTower ℚ ℚ[X] M] [FiniteDimensional ℚ M]
    {N : Type v} [AddCommGroup N] [Module ℚ[X] N] [Module ℚ N] [IsScalarTower ℚ ℚ[X] N] [FiniteDimensional ℚ N]
    {n : ℕ} (hn : 0 < n) (hM : Module.IsTorsionBy ℚ[X] M ((X : ℚ[X]) ^ n - 1)) (hN : Module.IsTorsionBy ℚ[X] N ((X : ℚ[X]) ^ n - 1))
    (h : ∀ d, d ∣ n → Module.finrank ℚ (Submodule.torsionBy ℚ[X] M (cyclotomic d ℚ)) =
      Module.finrank ℚ (Submodule.torsionBy ℚ[X] N (cyclotomic d ℚ))) :
    Nonempty (M ≃ₗ[ℚ[X]] N) := by
  classical
  have hprod : ∏ d ∈ n.divisors, cyclotomic d ℚ = (X : ℚ[X]) ^ n - 1 := prod_cyclotomic_eq_X_pow_sub_one hn ℚ
  have hcop : (n.divisors : Set ℕ).Pairwise (Function.onFun IsCoprime fun d => cyclotomic d ℚ) :=
    fun i _ j _ hij => cyclotomic.isCoprime_rat hij

  have hMt : Module.IsTorsionBy ℚ[X] M (∏ d ∈ n.divisors, cyclotomic d ℚ) := by rw [hprod]; exact hM
  have hNt : Module.IsTorsionBy ℚ[X] N (∏ d ∈ n.divisors, cyclotomic d ℚ) := by rw [hprod]; exact hN
  let eM := (LinearEquiv.ofBijective (DirectSum.coeLinearMap fun d : n.divisors =>
      Submodule.torsionBy ℚ[X] M (cyclotomic d ℚ)) (Submodule.torsionBy_isInternal hcop hMt)).symm
  let eN := (LinearEquiv.ofBijective (DirectSum.coeLinearMap fun d : n.divisors =>
      Submodule.torsionBy ℚ[X] N (cyclotomic d ℚ)) (Submodule.torsionBy_isInternal hcop hNt)).symm

  have hcomp : ∀ (Φ : ℚ[X]), Irreducible Φ →
      Module.finrank ℚ (Submodule.torsionBy ℚ[X] M Φ) = Module.finrank ℚ (Submodule.torsionBy ℚ[X] N Φ) →
      Nonempty (Submodule.torsionBy ℚ[X] M Φ ≃ₗ[ℚ[X]] Submodule.torsionBy ℚ[X] N Φ) := by
    intro Φ hΦ hfin
    haveI : Fact (Irreducible Φ) := ⟨hΦ⟩
    letI : Module (AdjoinRoot Φ) (Submodule.torsionBy ℚ[X] M Φ) :=
      inferInstanceAs (Module (ℚ[X] ⧸ Ideal.span {Φ}) (Submodule.torsionBy ℚ[X] M Φ))
    letI : Module (AdjoinRoot Φ) (Submodule.torsionBy ℚ[X] N Φ) :=
      inferInstanceAs (Module (ℚ[X] ⧸ Ideal.span {Φ}) (Submodule.torsionBy ℚ[X] N Φ))
    have hmkM : ∀ (r : ℚ[X]) (x : Submodule.torsionBy ℚ[X] M Φ), (AdjoinRoot.mk Φ r) • x = r • x := fun _ _ => rfl
    have hmkN : ∀ (r : ℚ[X]) (x : Submodule.torsionBy ℚ[X] N Φ), (AdjoinRoot.mk Φ r) • x = r • x := fun _ _ => rfl
    haveI : IsScalarTower ℚ (AdjoinRoot Φ) (Submodule.torsionBy ℚ[X] M Φ) := ⟨fun c k x => by
      obtain ⟨r, rfl⟩ := AdjoinRoot.mk_surjective k
      rw [AdjoinRoot.smul_mk, hmkM, hmkM, smul_assoc]⟩
    haveI : IsScalarTower ℚ (AdjoinRoot Φ) (Submodule.torsionBy ℚ[X] N Φ) := ⟨fun c k x => by
      obtain ⟨r, rfl⟩ := AdjoinRoot.mk_surjective k
      rw [AdjoinRoot.smul_mk, hmkN, hmkN, smul_assoc]⟩
    haveI : Module.Finite ℚ (AdjoinRoot Φ) := (AdjoinRoot.powerBasis hΦ.ne_zero).finite
    haveI : Module.Finite ℚ (Submodule.torsionBy ℚ[X] M Φ) :=
      Module.Finite.of_injective ((Submodule.torsionBy ℚ[X] M Φ).subtype.restrictScalars ℚ) Subtype.val_injective
    haveI : Module.Finite ℚ (Submodule.torsionBy ℚ[X] N Φ) :=
      Module.Finite.of_injective ((Submodule.torsionBy ℚ[X] N Φ).subtype.restrictScalars ℚ) Subtype.val_injective
    haveI : Module.Finite (AdjoinRoot Φ) (Submodule.torsionBy ℚ[X] M Φ) :=
      Module.Finite.of_restrictScalars_finite ℚ (AdjoinRoot Φ) _
    haveI : Module.Finite (AdjoinRoot Φ) (Submodule.torsionBy ℚ[X] N Φ) :=
      Module.Finite.of_restrictScalars_finite ℚ (AdjoinRoot Φ) _

    have hKpos : 0 < Module.finrank ℚ (AdjoinRoot Φ) := Module.finrank_pos
    have hdim : Module.finrank (AdjoinRoot Φ) (Submodule.torsionBy ℚ[X] M Φ) =
        Module.finrank (AdjoinRoot Φ) (Submodule.torsionBy ℚ[X] N Φ) := by
      have h1 := Module.finrank_mul_finrank ℚ (AdjoinRoot Φ) (Submodule.torsionBy ℚ[X] M Φ)
      have h2 := Module.finrank_mul_finrank ℚ (AdjoinRoot Φ) (Submodule.torsionBy ℚ[X] N Φ)
      rw [hfin, ← h2] at h1
      exact Nat.eq_of_mul_eq_mul_left hKpos h1
    let eK := LinearEquiv.ofFinrankEq (Submodule.torsionBy ℚ[X] M Φ) (Submodule.torsionBy ℚ[X] N Φ) hdim

    let f : Submodule.torsionBy ℚ[X] M Φ →ₗ[ℚ[X]] Submodule.torsionBy ℚ[X] N Φ :=
      { toFun := eK
        map_add' := fun x y => eK.map_add x y
        map_smul' := fun r x => by
          show eK (r • x) = r • eK x
          rw [← hmkM r x, eK.map_smul, hmkN] }
    exact ⟨LinearEquiv.ofBijective f eK.bijective⟩
  let ed := fun d : n.divisors => (hcomp (cyclotomic d ℚ) (cyclotomic.irreducible_rat (Nat.pos_of_mem_divisors d.2))
    (h d (Nat.dvd_of_mem_divisors d.2))).some
  exact ⟨eM ≪≫ₗ (DFinsupp.mapRange.linearEquiv ed) ≪≫ₗ eN.symm⟩

end

end S_Polynomial_nonempty_linearEquiv_of_finrank_torsionBy_cyclotomic_eq
end P2MW

-- merged from Theorems/Thm_Polynomial_nonempty_linearEquiv_of_finrank_torsionBy_cyclotomic_eq.lean
section
set_option autoImplicit false
universe u v
open Polynomial Module
open scoped DirectSum
theorem Polynomial.nonempty_linearEquiv_of_finrank_torsionBy_cyclotomic_eq
    {M : Type u} [AddCommGroup M] [Module ℚ[X] M] [Module ℚ M] [IsScalarTower ℚ ℚ[X] M] [FiniteDimensional ℚ M]
    {N : Type v} [AddCommGroup N] [Module ℚ[X] N] [Module ℚ N] [IsScalarTower ℚ ℚ[X] N] [FiniteDimensional ℚ N]
    {n : ℕ} (hn : 0 < n) (hM : Module.IsTorsionBy ℚ[X] M ((X : ℚ[X]) ^ n - 1)) (hN : Module.IsTorsionBy ℚ[X] N ((X : ℚ[X]) ^ n - 1))
    (h : ∀ d, d ∣ n → Module.finrank ℚ (Submodule.torsionBy ℚ[X] M (cyclotomic d ℚ)) =
      Module.finrank ℚ (Submodule.torsionBy ℚ[X] N (cyclotomic d ℚ))) :
    Nonempty (M ≃ₗ[ℚ[X]] N) := by p2m_exact_reverting @_root_.P2MW.S_Polynomial_nonempty_linearEquiv_of_finrank_torsionBy_cyclotomic_eq.solution

end
