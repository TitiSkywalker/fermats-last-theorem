import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
import Mathlib.Analysis.CStarAlgebra.GelfandNaimarkSegal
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
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.FinBddDistLat
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.MvPolynomial.Ideal
import Mathlib.RingTheory.MvPolynomial.IrreducibleQuadratic
import Mathlib.RingTheory.Radical.NatInt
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
import Mathlib.Topology.Category.LightProfinite.Basic
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.MonoidAlgebra.Ideal
import Mathlib.Algebra.MvPolynomial.NoZeroDivisors
import Mathlib.Algebra.MvPolynomial.Polynomial
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.AlgebraicGeometry.Limits
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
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
import Mathlib.CategoryTheory.Limits.Shapes.Countable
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
import Mathlib.Order.Category.BddDistLat
import Mathlib.Order.Category.FinPartOrd
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.Height
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.Topology.Algebra.LinearMapCompletion
import Mathlib.Topology.Category.Profinite.AsLimit
import Mathlib.Topology.Category.Profinite.CofilteredLimit
import Mathlib.Topology.ClopenBox
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_MvPolynomial_finrank_quotient_span_range_X_pow_eq_prod

set_option autoImplicit false

noncomputable section

p2m_open "MvPolynomial P2MW.S_MvPolynomial_finrank_quotient_span_range_X_pow_eq_prod.MvPolynomial"

universe u v

namespace MvPolynomial
p2m_export "MvPolynomial" "X restrictSupport funext ext support basisRestrictSupport mem_ideal_span_monomial_image monomial coeff_zero mem_support_iff mem_supported mem_restrictSupport_iff X_pow_eq_monomial"
namespace TruncatedBox
p2m_open "MvPolynomial"

variable (k : Type u) [CommRing k] {ι : Type v} (N : ι → ℕ)

def box : Set (ι →₀ ℕ) := {m | ∀ i, m i < N i}

def K : Ideal (MvPolynomial ι k) :=
  Ideal.span (Set.range fun i : ι => (X i : MvPolynomial ι k) ^ N i)

theorem K_eq : K k N = Ideal.span ((fun s => monomial s (1 : k)) ''
    Set.range fun i : ι => Finsupp.single i (N i)) := by
  rw [K, ← Set.range_comp]
  refine congrArg Ideal.span (congrArg Set.range ?_)
  funext i
  exact X_pow_eq_monomial

variable {k N}

theorem mem_K_iff (P : MvPolynomial ι k) : P ∈ K k N ↔ ∀ m ∈ P.support, m ∉ box N := by
  rw [K_eq, mem_ideal_span_monomial_image]
  refine forall₂_congr fun m _ => ?_
  constructor
  · rintro ⟨_, ⟨i, rfl⟩, hle⟩ hm
    have := hm i
    rw [Finsupp.single_le_iff] at hle
    omega
  · intro hm
    simp only [box, Set.mem_setOf_eq, not_forall, not_lt] at hm
    obtain ⟨i, hi⟩ := hm
    exact ⟨_, ⟨i, rfl⟩, Finsupp.single_le_iff.2 hi⟩

theorem mem_restrictSupport_iff (P : MvPolynomial ι k) :
    P ∈ restrictSupport k (box N) ↔ ∀ m ∈ P.support, m ∈ box N :=
  (MvPolynomial.mem_restrictSupport_iff k).trans Iff.rfl

theorem isCompl : IsCompl ((K k N).restrictScalars k) (restrictSupport k (box N)) := by
  classical
  constructor
  · rw [Submodule.disjoint_def]
    intro P hK hbox
    rw [Submodule.restrictScalars_mem, mem_K_iff] at hK
    rw [mem_restrictSupport_iff] at hbox
    ext m
    rw [coeff_zero]
    by_contra hne
    have hm : m ∈ P.support := by rwa [MvPolynomial.mem_support_iff]
    exact hK m hm (hbox m hm)
  · rw [codisjoint_iff, eq_top_iff]
    rintro P -

    set P₁ : MvPolynomial ι k :=
      AddMonoidAlgebra.ofCoeff (Finsupp.filter (fun m => m ∈ box N) (AddMonoidAlgebra.coeff P)) with hP₁
    set P₂ : MvPolynomial ι k :=
      AddMonoidAlgebra.ofCoeff (Finsupp.filter (fun m => m ∉ box N) (AddMonoidAlgebra.coeff P)) with hP₂
    have hsum : P₁ + P₂ = P := by
      apply AddMonoidAlgebra.coeff_injective
      rw [AddMonoidAlgebra.coeff_add]
      exact Finsupp.filter_add_filter_not (AddMonoidAlgebra.coeff P) _
    rw [← hsum, add_comm]
    refine Submodule.add_mem_sup ?_ ?_
    · rw [Submodule.restrictScalars_mem, mem_K_iff]
      intro m hm
      have hm' : m ∈ (Finsupp.filter (fun m => m ∉ box N) (AddMonoidAlgebra.coeff P)).support := hm
      rw [Finsupp.support_filter, Finset.mem_filter] at hm'
      exact hm'.2
    · rw [mem_restrictSupport_iff]
      intro m hm
      have hm' : m ∈ (Finsupp.filter (fun m => m ∈ box N) (AddMonoidAlgebra.coeff P)).support := hm
      rw [Finsupp.support_filter, Finset.mem_filter] at hm'
      exact hm'.2

def boxEquiv [Fintype ι] : box N ≃ (∀ i, Fin (N i)) where
  toFun m := fun i => ⟨m.1 i, m.2 i⟩
  invFun f := ⟨Finsupp.equivFunOnFinite.symm fun i => (f i : ℕ), fun i => by
    rw [Finsupp.coe_equivFunOnFinite_symm]
    exact (f i).isLt⟩
  left_inv m := by
    ext i
    exact congrFun (Finsupp.coe_equivFunOnFinite_symm _) i
  right_inv f := by
    funext i
    exact Fin.ext (congrFun (Finsupp.coe_equivFunOnFinite_symm _) i)

variable (k N) in
theorem finrank_quotient [Nontrivial k] [Fintype ι] :
    Module.finrank k (MvPolynomial ι k ⧸ K k N) = ∏ i, N i := by
  have e₁ : (MvPolynomial ι k ⧸ (K k N).restrictScalars k) ≃ₗ[k] MvPolynomial ι k ⧸ K k N :=
    Submodule.Quotient.restrictScalarsEquiv k (K k N)
  have e₂ : (MvPolynomial ι k ⧸ (K k N).restrictScalars k) ≃ₗ[k] restrictSupport k (box N) :=
    Submodule.quotientEquivOfIsCompl _ _ isCompl
  rw [← e₁.finrank_eq, e₂.finrank_eq, Module.finrank_eq_nat_card_basis (basisRestrictSupport k (box N)),
    Nat.card_congr (boxEquiv (N := N)), Nat.card_pi]
  exact Finset.prod_congr rfl fun i _ => Nat.card_fin (N i)

end MvPolynomial.TruncatedBox

theorem solution
    (k : Type u) [CommRing k] [Nontrivial k] {ι : Type v} [Fintype ι] (N : ι → ℕ) :
    Module.finrank k (MvPolynomial ι k ⧸
      Ideal.span (Set.range fun i : ι => (MvPolynomial.X i : MvPolynomial ι k) ^ N i)) = ∏ i, N i :=
  MvPolynomial.TruncatedBox.finrank_quotient k N

end
end S_MvPolynomial_finrank_quotient_span_range_X_pow_eq_prod
end P2MW

-- merged from Theorems/Thm_MvPolynomial_finrank_quotient_span_range_X_pow_eq_prod.lean
section
universe u v

theorem MvPolynomial.finrank_quotient_span_range_X_pow_eq_prod
    (k : Type u) [CommRing k] [Nontrivial k] {ι : Type v} [Fintype ι] (N : ι → ℕ) :
    Module.finrank k (MvPolynomial ι k ⧸
      Ideal.span (Set.range fun i : ι => (MvPolynomial.X i : MvPolynomial ι k) ^ N i)) = ∏ i, N i := by p2m_exact_reverting @_root_.P2MW.S_MvPolynomial_finrank_quotient_span_range_X_pow_eq_prod.solution

end
