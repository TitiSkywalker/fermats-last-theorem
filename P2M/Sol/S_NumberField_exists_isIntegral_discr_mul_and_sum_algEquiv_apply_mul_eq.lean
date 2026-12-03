import Mathlib.Algebra.AffineMonoid.Basic
import Mathlib.Algebra.Category.CommBialgCat
import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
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
import Mathlib.CategoryTheory.Limits.Shapes.ConcreteCategory
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Hopf_
import Mathlib.CategoryTheory.Monoidal.Internal.Types.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Ring
import Mathlib.CategoryTheory.Preadditive.CommGrp_
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.PurelyInseparable.Exponent
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.ModelTheory.Basic
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.NumberField.Discriminant.Defs
import Mathlib.NumberTheory.Padics.Complex
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.DedekindDomain.Different
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.PiTensorProduct
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.SimpleModule.WedderburnArtin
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
import Mathlib.Topology.Category.LightProfinite.Basic
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.CommAlgCat.Monoidal
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.Category.Grp.FiniteGrp
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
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
import Mathlib.CategoryTheory.Limits.Shapes.Countable
import Mathlib.CategoryTheory.Limits.Shapes.Multiequalizer
import Mathlib.CategoryTheory.Limits.Types.Coproducts
import Mathlib.CategoryTheory.Limits.Types.Pullbacks
import Mathlib.CategoryTheory.Linear.LinearFunctor
import Mathlib.CategoryTheory.Monoidal.Bimon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.CommMon_
import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
import Mathlib.CategoryTheory.Monoidal.CommGrp_
import Mathlib.CategoryTheory.Monoidal.Conv
import Mathlib.CategoryTheory.Monoidal.Internal.Types.Grp
import Mathlib.CategoryTheory.Preadditive.SingleObj
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Computability.Encoding
import Mathlib.Computability.TuringMachine.StackTuringMachine
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.Matrix.DMatrix
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.GroupTheory.ClassEquation
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Lean.Elab.Tactic.Basic
import Mathlib.LinearAlgebra.PiTensorProduct.Basic
import Mathlib.LinearAlgebra.Projectivization.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.NumberTheory.AbelSummation
import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.Fermat
import Mathlib.NumberTheory.Height.Northcott
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.NumberField.ProductFormula
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.NumberTheory.Primorial
import Mathlib.NumberTheory.RamificationInertia.Unramified
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Fin.Finset
import Mathlib.Order.Fin.SuccAboveOrderIso
import Mathlib.Order.Interval.Basic
import Mathlib.Order.Monotone.Odd
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Conductor
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.FractionalIdeal.Extended
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleModule.Isotypic
import Mathlib.RingTheory.SimpleRing.Congr
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.SimpleRing.Matrix
import Mathlib.RingTheory.Trace.Quotient
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Category.Profinite.AsLimit
import Mathlib.Topology.Category.Profinite.CofilteredLimit
import Mathlib.Topology.ClopenBox
import Mathlib.Topology.Separation.Connected
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_NumberField_exists_isIntegral_discr_mul_and_sum_algEquiv_apply_mul_eq

set_option autoImplicit false

open NumberField in
theorem solution
    (K : Type) [Field K] [NumberField K] [IsGalois ℚ K] :
    ∃ (n : ℕ) (a b : Fin n → K),
      (∀ j, IsIntegral ℤ (a j)) ∧ (∀ j, IsIntegral ℤ ((NumberField.discr K : K) * b j)) ∧
      (∀ γ : K ≃ₐ[ℚ] K, ∑ j, γ (a j) * γ (b j) = 1) ∧
      ∀ γ δ : K ≃ₐ[ℚ] K, γ ≠ δ → ∑ j, γ (a j) * δ (b j) = 0 := by
  classical
  set ι := Module.Free.ChooseBasisIndex ℤ (𝓞 K) with hι
  set B : Module.Basis ι ℚ K := integralBasis K with hB
  have hnd : (Algebra.traceForm ℚ K).Nondegenerate := traceForm_nondegenerate ℚ K
  set Bd : Module.Basis ι ℚ K := (Algebra.traceForm ℚ K).dualBasis hnd B with hBd
  have hBint : ∀ i, IsIntegral ℤ (B i) := fun i => by
    rw [hB, integralBasis_apply]; exact RingOfIntegers.isIntegral_coe _

  have hpair : ∀ i j, Algebra.trace ℚ K (Bd i * B j) = if j = i then 1 else 0 := fun i j =>
    LinearMap.BilinForm.apply_dualBasis_left hnd B i j

  have hdual : ∀ i, Bd i ∈ Submodule.traceDual ℤ ℚ (1 : Submodule (𝓞 K) K) := by
    intro i
    rw [Submodule.mem_traceDual]
    intro a ha
    obtain ⟨y, rfl⟩ := Submodule.mem_one.mp ha
    have hy : (algebraMap (𝓞 K) K y) ∈ Submodule.span ℤ (Set.range (integralBasis K)) :=
      (mem_span_integralBasis K).mpr ⟨y, rfl⟩
    refine Submodule.span_induction ?_ ?_ ?_ ?_ hy
    · rintro _ ⟨j, rfl⟩
      rw [Algebra.traceForm_apply, ← hB, hpair]
      split_ifs
      · exact ⟨1, by simp⟩
      · exact ⟨0, by simp⟩
    · rw [map_zero]; exact ⟨0, by simp⟩
    · rintro x z _ _ ⟨u, hu⟩ ⟨v, hv⟩
      exact ⟨u + v, by rw [map_add, map_add, hu, hv]⟩
    · rintro n x _ ⟨u, hu⟩
      exact ⟨n • u, by rw [map_zsmul, map_zsmul, hu]⟩
  have hdint : ∀ i, IsIntegral ℤ ((discr K : K) * Bd i) := by
    intro i
    have h := isIntegral_discr_mul_of_mem_traceDual (A := ℤ) (K := ℚ) (L := K) (B := 𝓞 K)
      (I := (1 : Submodule (𝓞 K) K)) (b := B) hBint (a := (1 : K)) (x := Bd i)
      (Submodule.mem_one.mpr ⟨1, map_one _⟩) (hdual i)
    rw [smul_mul_assoc, one_mul, hB, ← coe_discr, Algebra.smul_def, eq_ratCast,
      Rat.cast_intCast] at h
    exact h

  have hexp : ∀ (δ : K ≃ₐ[ℚ] K) (x : K),
      δ x = ∑ γ : K ≃ₐ[ℚ] K, (∑ i, γ (B i) * δ (Bd i)) * γ x := by
    intro δ x
    have hx : x = ∑ i, (Algebra.trace ℚ K (x * B i)) • Bd i := by
      conv_lhs => rw [← Bd.sum_repr x]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [hBd, LinearMap.BilinForm.dualBasis_repr_apply, Algebra.traceForm_apply]
    conv_lhs => rw [hx]
    rw [map_sum]
    have h1 : ∀ i, δ ((Algebra.trace ℚ K (x * B i)) • Bd i) =
        ∑ γ : K ≃ₐ[ℚ] K, γ (B i) * δ (Bd i) * γ x := by
      intro i
      rw [Algebra.smul_def, map_mul, AlgEquiv.commutes, trace_eq_sum_automorphisms, Finset.sum_mul]
      refine Finset.sum_congr rfl fun γ _ => ?_
      rw [map_mul]; ring
    simp_rw [h1]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun γ _ => ?_
    rw [Finset.sum_mul]
  have hli : LinearIndependent K (fun γ : K ≃ₐ[ℚ] K => (γ : K → K)) := by
    have h := linearIndependent_monoidHom K K
    have hinj : Function.Injective (fun γ : K ≃ₐ[ℚ] K => (γ : K →* K)) := by
      intro γ γ' hγ
      apply AlgEquiv.ext
      intro x
      exact DFunLike.congr_fun hγ x
    exact h.comp _ hinj
  have hcoef : ∀ γ δ : K ≃ₐ[ℚ] K, ∑ i, γ (B i) * δ (Bd i) = if γ = δ then 1 else 0 := by
    intro γ δ
    have hrel : ∑ γ' : K ≃ₐ[ℚ] K,
        ((∑ i, γ' (B i) * δ (Bd i)) - if γ' = δ then 1 else 0) • ((γ' : K ≃ₐ[ℚ] K) : K → K) = 0 := by
      funext x
      simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, Pi.zero_apply, sub_mul,
        Finset.sum_sub_distrib]
      simp only [ite_mul, one_mul, zero_mul, Finset.sum_ite_eq', Finset.mem_univ, if_true]
      rw [← hexp δ x, sub_self]
    have h0 := (linearIndependent_iff'.mp hli) Finset.univ _ hrel γ (Finset.mem_univ γ)
    exact sub_eq_zero.mp h0

  obtain ⟨e⟩ : Nonempty (ι ≃ Fin (Fintype.card ι)) := ⟨Fintype.equivFin ι⟩
  refine ⟨Fintype.card ι, fun j => B (e.symm j), fun j => Bd (e.symm j),
    fun j => hBint _, fun j => hdint _, fun γ => ?_, fun γ δ hγδ => ?_⟩
  · rw [Equiv.sum_comp e.symm (fun i => γ (B i) * γ (Bd i)), hcoef, if_pos rfl]
  · rw [Equiv.sum_comp e.symm (fun i => γ (B i) * δ (Bd i)), hcoef, if_neg hγδ]

end S_NumberField_exists_isIntegral_discr_mul_and_sum_algEquiv_apply_mul_eq
end P2MW

-- merged from Theorems/Thm_NumberField_exists_isIntegral_discr_mul_and_sum_algEquiv_apply_mul_eq.lean
section
set_option autoImplicit false

theorem NumberField.exists_isIntegral_discr_mul_and_sum_algEquiv_apply_mul_eq
    (K : Type) [Field K] [NumberField K] [IsGalois ℚ K] :
    ∃ (n : ℕ) (a b : Fin n → K),
      (∀ j, IsIntegral ℤ (a j)) ∧ (∀ j, IsIntegral ℤ ((NumberField.discr K : K) * b j)) ∧
      (∀ γ : K ≃ₐ[ℚ] K, ∑ j, γ (a j) * γ (b j) = 1) ∧
      ∀ γ δ : K ≃ₐ[ℚ] K, γ ≠ δ → ∑ j, γ (a j) * δ (b j) = 0 := by p2m_exact_reverting @_root_.P2MW.S_NumberField_exists_isIntegral_discr_mul_and_sum_algEquiv_apply_mul_eq.solution

end
