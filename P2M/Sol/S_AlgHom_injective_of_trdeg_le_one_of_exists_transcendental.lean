import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.Algebra.Ring.CentroidHom
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.PositiveLinearMap
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.Distribution.TestFunction
import Mathlib.Analysis.InnerProductSpace.Reproducing
import Mathlib.Analysis.Normed.Group.SemiNormedGrp
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Action.Concrete
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Sites.Hypercover.One
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Combinatorics.SimpleGraph.Triangle.Tripartite
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.GroupTheory.SpecificGroups.KleinFour
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basis
import Mathlib.LinearAlgebra.TensorAlgebra.Basis
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.Category.PartOrdEmb
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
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
import Mathlib.Tactic.ReduceModChar
import Mathlib.Topology.Algebra.Category.ProfiniteGrp.Basic
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Submodule
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Subsemiring.Order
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
import Mathlib.Analysis.Normed.Field.Dense
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
import Mathlib.CategoryTheory.Limits.Filtered
import Mathlib.CategoryTheory.Limits.Shapes.Opposites.Products
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Sites.Coverage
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
import Mathlib.LinearAlgebra.FreeAlgebra
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.LinearAlgebra.SymmetricAlgebra.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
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
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.MvPolynomial
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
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

namespace P2MW.S_AlgHom_injective_of_trdeg_le_one_of_exists_transcendental

set_option autoImplicit false

open Polynomial

namespace E87LD

variable {k D L E : Type*} [Field k] [CommRing D] [IsDomain D] [Algebra k D]
  [CommRing L] [Algebra k L] [CommRing E] [Algebra k E]

theorem exists_mem_ne_zero_map_eq_zero (Ψ : D →ₐ[k] E) (A : Subalgebra k D) (b : D) (hb : Ψ b = 0) (hb0 : b ≠ 0) :
    ∀ (n : ℕ) (P : Polynomial A), P.natDegree = n → P ≠ 0 → Polynomial.aeval b P = 0 →
      ∃ c : A, c ≠ 0 ∧ Ψ c = 0 := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    intro P hn hP0 hP
    have hsplit : Polynomial.aeval b P = b * Polynomial.aeval b P.divX + algebraMap A D (P.coeff 0) := by
      conv_lhs => rw [← Polynomial.X_mul_divX_add P]
      rw [map_add, map_mul, Polynomial.aeval_X, Polynomial.aeval_C]
    by_cases h0 : P.coeff 0 = 0
    · have hdiv : P.divX ≠ 0 := by
        intro h
        apply hP0
        rw [← Polynomial.X_mul_divX_add P, h, h0]; simp
      have hev : Polynomial.aeval b P.divX = 0 := by
        rw [hP, h0, map_zero, add_zero] at hsplit
        exact (mul_eq_zero.mp hsplit.symm).resolve_left hb0
      have hdeg : P.divX.natDegree < n := by
        rw [← hn, Polynomial.natDegree_divX_eq_natDegree_tsub_one]
        have : P.natDegree ≠ 0 := by
          intro hz
          apply hP0
          rw [Polynomial.eq_C_of_natDegree_eq_zero hz, h0, map_zero]
        omega
      exact ih _ hdeg P.divX rfl hdiv hev
    · refine ⟨P.coeff 0, h0, ?_⟩
      have := congrArg Ψ hsplit
      rw [hP, map_zero, map_add, map_mul, hb, zero_mul, zero_add] at this

      exact this.symm

theorem injective_of_trdeg_le_one_of_transcendental [IsDomain L]
    (Θ : D →ₐ[k] L) (hΘ : Function.Injective Θ) (hL : Algebra.trdeg k L ≤ 1)
    (Ψ : D →ₐ[k] E) (d : D) (hd : Transcendental k (Ψ d)) : Function.Injective Ψ := by
  classical
  rw [injective_iff_map_eq_zero]
  intro b hb
  by_contra hb0

  have hdT : Transcendental k d := fun halg => hd (halg.algHom Ψ)

  have hx : AlgebraicIndependent k (fun _ : Unit => d) :=
    algebraicIndependent_unique_type_iff.mpr hdT
  have hdep : ¬ AlgebraicIndependent k (fun o : Option Unit => o.elim b (fun _ : Unit => d)) := by
    intro hind
    have h2 := (hind.map' hΘ).lift_cardinalMk_le_trdeg
    have h1 : Cardinal.lift.{0} (Algebra.trdeg k L) ≤ 1 := by
      simpa using (Cardinal.lift_le.{0}).mpr hL
    have h3 : (2 : Cardinal) ≤ 1 := by
      have : Cardinal.lift.{u_3} (Cardinal.mk (Option Unit)) = 2 := by simp
      rw [this] at h2
      exact h2.trans h1
    norm_num at h3

  rw [hx.option_iff_transcendental] at hdep
  have halg : IsAlgebraic (Algebra.adjoin k (Set.range fun _ : Unit => d)) b := by
    unfold Transcendental at hdep; push Not at hdep; exact hdep
  obtain ⟨P, hP0, hP⟩ := halg
  obtain ⟨c, hc0, hc⟩ := exists_mem_ne_zero_map_eq_zero Ψ _ b hb hb0 _ P rfl hP0 hP

  have hrange : (Set.range fun _ : Unit => d) = {d} := by
    ext x; simp [eq_comm]
  have hcmem : (c : D) ∈ Algebra.adjoin k ({d} : Set D) := by rw [← hrange]; exact c.2
  rw [Algebra.adjoin_singleton_eq_range_aeval] at hcmem
  obtain ⟨G, hG⟩ := hcmem
  have hG0 : G ≠ 0 := by
    intro h
    apply hc0
    apply Subtype.ext
    change (c : D) = 0
    rw [← hG, h, map_zero]
  apply hd
  refine ⟨G, hG0, ?_⟩
  rw [Polynomial.aeval_algHom_apply]
  change Ψ ((Polynomial.aeval d).toRingHom G) = 0
  rw [hG, hc]

end E87LD

theorem solution
    {k D L E : Type*} [Field k] [CommRing D] [IsDomain D] [Algebra k D]
    [CommRing L] [IsDomain L] [Algebra k L] [CommRing E] [Algebra k E]
    (Θ : D →ₐ[k] L) (hΘ : Function.Injective Θ) (hL : Algebra.trdeg k L ≤ 1)
    (Ψ : D →ₐ[k] E) (hΨ : ∃ d : D, Transcendental k (Ψ d)) :
    Function.Injective Ψ := by
  obtain ⟨d, hd⟩ := hΨ
  exact E87LD.injective_of_trdeg_le_one_of_transcendental Θ hΘ hL Ψ d hd

end S_AlgHom_injective_of_trdeg_le_one_of_exists_transcendental
end P2MW

-- merged from Theorems/Thm_AlgHom_injective_of_trdeg_le_one_of_exists_transcendental.lean
section
theorem AlgHom.injective_of_trdeg_le_one_of_exists_transcendental
    {k D L E : Type*} [Field k] [CommRing D] [IsDomain D] [Algebra k D]
    [CommRing L] [IsDomain L] [Algebra k L] [CommRing E] [Algebra k E]
    (Θ : D →ₐ[k] L) (hΘ : Function.Injective Θ) (hL : Algebra.trdeg k L ≤ 1)
    (Ψ : D →ₐ[k] E) (hΨ : ∃ d : D, Transcendental k (Ψ d)) :
    Function.Injective Ψ := by p2m_exact_reverting @_root_.P2MW.S_AlgHom_injective_of_trdeg_le_one_of_exists_transcendental.solution

end
