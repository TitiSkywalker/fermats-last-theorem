import Mathlib.Algebra.Category.Ring.FilteredColimits
import Mathlib.Algebra.Lie.BaseChange
import Mathlib.Algebra.LieRinehartAlgebra.Defs
import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Quaternion
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Analysis.CStarAlgebra.Classes
import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
import Mathlib.Analysis.SpecialFunctions.Bernstein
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
import Mathlib.Combinatorics.Enumerative.DyckWord
import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
import Mathlib.Data.NNRat.Floor
import Mathlib.Data.Nat.Choose.Multinomial
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.GroupTheory.IsPerfect
import Mathlib.LinearAlgebra.TensorProduct.Graded.External
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.RepresentationTheory.Continuous.TopRep
import Mathlib.RingTheory.Etale.StandardEtale
import Mathlib.RingTheory.Finiteness.ModuleFinitePresentation
import Mathlib.RingTheory.HopfAlgebra.Basic
import Mathlib.RingTheory.Kaehler.TensorProduct
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.TotallySplit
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
import Mathlib.Topology.Sheaves.Init
import Lean.Meta.Inductive
import Mathlib.Algebra.Category.Grp.FilteredColimits
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.TensorProduct
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Algebra.Ring.Subsemiring.Order
import Mathlib.AlgebraicTopology.SimplicialSet.Finite
import Mathlib.AlgebraicTopology.SimplicialSet.NerveNondegenerate
import Mathlib.Analysis.InnerProductSpace.Affine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.CategoryTheory.Abelian.NonPreadditive
import Mathlib.CategoryTheory.Action.Basic
import Mathlib.CategoryTheory.Limits.Constructions.LimitsOfProductsAndEqualizers
import Mathlib.CategoryTheory.Limits.Constructions.Pullbacks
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
import Mathlib.Combinatorics.Enumerative.Catalan.Tree
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Regularity.Lemma
import Mathlib.Combinatorics.SimpleGraph.Triangle.Basic
import Mathlib.Combinatorics.SimpleGraph.Triangle.Counting
import Mathlib.Data.Finset.CastCard
import Mathlib.Data.List.ToFinsupp
import Mathlib.Data.Nat.Factorial.DoubleFactorial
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
import Mathlib.Order.UpperLower.Relative
import Mathlib.RepresentationTheory.Continuous.Basic
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.Coalgebra.Convolution
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.Etale.Field
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Flat.Rank
import Mathlib.RingTheory.Polynomial.Bernstein
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.Smooth.Flat
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Mathlib.Topology.Algebra.NonUnitalStarAlgebra
import Mathlib.Topology.Algebra.StarSubalgebra
import Mathlib.Topology.ContinuousMap.Polynomial
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Algebra_IsUnramifiedAt_baseChange_of_ne_maximalIdeal_of_map_maximalIdeal_eq

set_option autoImplicit false

open TensorProduct

theorem solution
    {R R' S : Type*} [CommRing R] [CommRing R'] [CommRing S] [IsLocalRing R] [IsLocalRing R']
    [Algebra R R'] (hmax : Ideal.map (algebraMap R R') (IsLocalRing.maximalIdeal R) = IsLocalRing.maximalIdeal R')
    [Algebra R S] [Module.Finite R S]
    (hS : ∀ (𝔮 : Ideal S) [𝔮.IsPrime], ¬ 𝔮.IsMaximal → Algebra.IsUnramifiedAt R 𝔮) :
    ∀ (𝔔 : Ideal (R' ⊗[R] S)) [𝔔.IsPrime], ¬ 𝔔.IsMaximal → Algebra.IsUnramifiedAt R' 𝔔 := by
  intro 𝔔 _ h𝔔
  classical
  letI : Algebra S (R' ⊗[R] S) := Algebra.TensorProduct.rightAlgebra

  let 𝔮 : Ideal S := 𝔔.comap (algebraMap S (R' ⊗[R] S))
  haveI h𝔮p : 𝔮.IsPrime := Ideal.IsPrime.comap _
  haveI : Algebra.IsIntegral R S := Algebra.IsIntegral.of_finite R S
  haveI : Algebra.IsIntegral R' (R' ⊗[R] S) := Algebra.IsIntegral.of_finite R' (R' ⊗[R] S)

  have h𝔮 : ¬ 𝔮.IsMaximal := by
    intro hmaxq
    apply h𝔔
    have h1 : (𝔮.comap (algebraMap R S)).IsMaximal :=
      Ideal.isMaximal_comap_of_isIntegral_of_isMaximal 𝔮
    have h2 : 𝔮.comap (algebraMap R S) = IsLocalRing.maximalIdeal R := IsLocalRing.eq_maximalIdeal h1
    have h3 : IsLocalRing.maximalIdeal R' ≤ 𝔔.comap (algebraMap R' (R' ⊗[R] S)) := by
      rw [← hmax, Ideal.map_le_iff_le_comap, Ideal.comap_comap,
        ← IsScalarTower.algebraMap_eq R R' (R' ⊗[R] S),
        IsScalarTower.algebraMap_eq R S (R' ⊗[R] S), ← Ideal.comap_comap]
      exact h2.symm.le
    have hne : 𝔔.comap (algebraMap R' (R' ⊗[R] S)) ≠ ⊤ := Ideal.comap_ne_top _ (Ideal.IsPrime.ne_top ‹_›)
    have h4 : (𝔔.comap (algebraMap R' (R' ⊗[R] S))).IsMaximal := by
      rw [← (IsLocalRing.maximalIdeal.isMaximal R').eq_of_le hne h3]
      exact IsLocalRing.maximalIdeal.isMaximal R'
    exact Ideal.isMaximal_of_isIntegral_of_isMaximal_comap 𝔔 h4

  have hq_unr : Algebra.IsUnramifiedAt R 𝔮 := hS 𝔮 h𝔮
  have hq' : (⟨𝔮, h𝔮p⟩ : PrimeSpectrum S) ∉ Module.support S Ω[S⁄R] := by
    have : (⟨𝔮, h𝔮p⟩ : PrimeSpectrum S) ∈ Algebra.unramifiedLocus R S := hq_unr
    rwa [Algebra.unramifiedLocus_eq_compl_support] at this
  rw [Module.mem_support_iff_of_finite] at hq'
  obtain ⟨s, hs, hsq⟩ := SetLike.not_le_iff_exists.mp hq'

  change (⟨𝔔, ‹_›⟩ : PrimeSpectrum (R' ⊗[R] S)) ∈ Algebra.unramifiedLocus R' (R' ⊗[R] S)
  rw [Algebra.unramifiedLocus_eq_compl_support, Set.mem_compl_iff,
    ← (KaehlerDifferential.tensorKaehlerEquiv R R' S (R' ⊗[R] S)).support_eq,
    Module.mem_support_iff_of_finite]
  intro hle
  apply hsq
  have hann : algebraMap S (R' ⊗[R] S) s ∈
      Module.annihilator (R' ⊗[R] S) ((R' ⊗[R] S) ⊗[S] Ω[S⁄R]) := by
    rw [Module.mem_annihilator]
    intro x
    induction x using TensorProduct.induction_on with
    | zero => rw [smul_zero]
    | tmul b w =>
        rw [TensorProduct.smul_tmul', smul_eq_mul, ← Algebra.smul_def,
          TensorProduct.smul_tmul, Module.mem_annihilator.mp hs w, TensorProduct.tmul_zero]
    | add x y hx hy => rw [smul_add, hx, hy, add_zero]
  have := hle hann
  simp [Ideal.mem_comap] at this
  exact this

end S_Algebra_IsUnramifiedAt_baseChange_of_ne_maximalIdeal_of_map_maximalIdeal_eq
end P2MW

-- merged from Theorems/Thm_Algebra_IsUnramifiedAt_baseChange_of_ne_maximalIdeal_of_map_maximalIdeal_eq.lean
section
set_option autoImplicit false

open TensorProduct

theorem Algebra.IsUnramifiedAt.baseChange_of_ne_maximalIdeal_of_map_maximalIdeal_eq
    {R R' S : Type*} [CommRing R] [CommRing R'] [CommRing S] [IsLocalRing R] [IsLocalRing R']
    [Algebra R R'] (hmax : Ideal.map (algebraMap R R') (IsLocalRing.maximalIdeal R) = IsLocalRing.maximalIdeal R')
    [Algebra R S] [Module.Finite R S]
    (hS : ∀ (𝔮 : Ideal S) [𝔮.IsPrime], ¬ 𝔮.IsMaximal → Algebra.IsUnramifiedAt R 𝔮) :
    ∀ (𝔔 : Ideal (R' ⊗[R] S)) [𝔔.IsPrime], ¬ 𝔔.IsMaximal → Algebra.IsUnramifiedAt R' 𝔔 := by p2m_exact_reverting @_root_.P2MW.S_Algebra_IsUnramifiedAt_baseChange_of_ne_maximalIdeal_of_map_maximalIdeal_eq.solution

end
