import Mathlib.Algebra.NonAssoc.LieAdmissible.Defs
import Mathlib.Algebra.Order.Floor.Extended
import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Order.Ring.Cone
import Mathlib.Algebra.Ring.BooleanRing
import Mathlib.AlgebraicGeometry.Properties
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
import Mathlib.Data.FinEnum
import Mathlib.Data.NNRat.Floor
import Mathlib.FieldTheory.IsRealClosed.Basic
import Mathlib.Geometry.Euclidean.Altitude
import Mathlib.Geometry.Manifold.Sheaf.LocallyRingedSpace
import Mathlib.Geometry.RingedSpace.LocallyRingedSpace.ResidueField
import Mathlib.GroupTheory.IsPerfect
import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.Height.NumberField
import Mathlib.NumberTheory.Height.Projectivization
import Mathlib.NumberTheory.LucasLehmer
import Mathlib.NumberTheory.SelbergSieve
import Mathlib.Order.CompletePartialOrder
import Mathlib.RingTheory.Bialgebra.Equiv
import Mathlib.RingTheory.Henselian
import Mathlib.RingTheory.LittleWedderburn
import Mathlib.RingTheory.Polynomial.Eisenstein.IsIntegral
import Mathlib.RingTheory.Radical.NatInt
import Mathlib.RingTheory.RegularLocalRing.Defs
import Mathlib.RingTheory.RingInvo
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
import Lean.Meta.Inductive
import Mathlib.Algebra.GroupWithZero.Action.Center
import Mathlib.Algebra.Lie.Basic
import Mathlib.Algebra.Module.SpanRankOperations
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Algebra.NonAssoc.PreLie.Basic
import Mathlib.Algebra.Order.Floor.Semifield
import Mathlib.Algebra.Order.Group.Cone
import Mathlib.Algebra.Ring.Semireal.Defs
import Mathlib.Algebra.Ring.Subsemiring.Order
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
import Mathlib.Data.Nat.Choose.Dvd
import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Geometry.Euclidean.Projection
import Mathlib.Geometry.Manifold.Sheaf.Smooth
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
import Mathlib.RingTheory.Coalgebra.Equiv
import Mathlib.RingTheory.Fintype
import Mathlib.RingTheory.Ideal.KrullsHeightTheorem
import Mathlib.RingTheory.KrullDimension.Field
import Mathlib.RingTheory.KrullDimension.PID
import Mathlib.RingTheory.LocalProperties.Reduced
import Mathlib.RingTheory.Radical.Basic
import Mathlib.RingTheory.SimpleRing.Field
import Mathlib.RingTheory.WittVector.Basic
import Mathlib.Tactic.Algebra.AlgebraNF
import Mathlib.Tactic.NormNum.PowMod
import Mathlib.Tactic.ReduceModChar.Ext
import Std.Data.TreeSet.AdditionalOperations
import Std.Internal.Do
import Std.Sync.Channel
import Std.Tactic.BVDecide.Normalize
import Std.Tactic.BVDecide.Reflect
import P2M.Util

namespace P2MW.S_Polynomial_irreducible_cyclotomic_fractionRing_of_maximalIdeal_eq_span

set_option autoImplicit false

theorem solution
    (A₀ : Type) [CommRing A₀] [IsDomain A₀] [IsDiscreteValuationRing A₀] (q : ℕ) [Fact q.Prime]
    (hA₀q : IsLocalRing.maximalIdeal A₀ = Ideal.span {(q : A₀)}) :
    Irreducible (Polynomial.cyclotomic q (FractionRing A₀)) := by
  classical
  have hqP : q.Prime := Fact.out
  have hq0 : (q : A₀) ≠ 0 := by
    intro h
    apply IsDiscreteValuationRing.not_a_field A₀
    rw [hA₀q, h]
    exact Ideal.span_singleton_eq_bot.mpr rfl
  have hqm : (q : A₀) ∈ IsLocalRing.maximalIdeal A₀ := by rw [hA₀q]; exact Ideal.mem_span_singleton_self _
  have hqnu : ¬ IsUnit (q : A₀) := (IsLocalRing.mem_maximalIdeal _).mp hqm
  have hMtop : (IsLocalRing.maximalIdeal A₀) ≠ ⊤ := Ideal.IsMaximal.ne_top inferInstance

  set g : Polynomial ℤ := (Polynomial.cyclotomic q ℤ).comp (Polynomial.X + 1) with hg
  set f : Polynomial A₀ := (Polynomial.cyclotomic q A₀).comp (Polynomial.X + 1) with hf
  have hfg : f = g.map (Int.castRingHom A₀) := by
    simp only [hf, hg, Polynomial.map_comp, Polynomial.map_cyclotomic, Polynomial.map_add, Polynomial.map_X,
      Polynomial.map_one]
  have hgmon : g.Monic := by
    rw [hg, show (Polynomial.X + 1 : Polynomial ℤ) = Polynomial.X + Polynomial.C 1 by simp]
    exact (Polynomial.cyclotomic.monic q ℤ).comp (Polynomial.monic_X_add_C 1) fun h => by
      rw [Polynomial.natDegree_X_add_C] at h; exact zero_ne_one h.symm
  have hfmon : f.Monic := by rw [hfg]; exact hgmon.map _
  have hdeg : f.natDegree = g.natDegree := by rw [hfg]; exact hgmon.natDegree_map _
  have hgE := cyclotomic_comp_X_add_one_isEisensteinAt q
  have hfE : f.IsEisensteinAt (IsLocalRing.maximalIdeal A₀) :=
    { leading := by rw [hfmon.leadingCoeff]; exact (Ideal.ne_top_iff_one (IsLocalRing.maximalIdeal A₀)).mp hMtop
      mem := fun {n} hn => by
        have hn' : n < g.natDegree := hdeg ▸ hn
        have hmem := hgE.mem hn'
        rw [Ideal.submodule_span_eq, Ideal.mem_span_singleton] at hmem
        obtain ⟨c, hc⟩ := hmem
        rw [hfg, Polynomial.coeff_map, hc, map_mul, hA₀q]
        refine Ideal.mul_mem_right _ _ ?_
        simp
      notMem := by
        have h0 : f.coeff 0 = (q : A₀) := by
          rw [Polynomial.coeff_zero_eq_eval_zero, hf, Polynomial.eval_comp]
          simp [Polynomial.eval_one_cyclotomic_prime]
        rw [h0, hA₀q, Ideal.span_singleton_pow, Ideal.mem_span_singleton]
        rintro ⟨c, hc⟩
        apply hqnu
        have h1 : (q : A₀) * (1 - (q : A₀) * c) = 0 := by linear_combination hc
        rcases mul_eq_zero.mp h1 with h | h
        · exact absurd h hq0
        · exact isUnit_iff_exists_inv.mpr ⟨c, by linear_combination (-1 : A₀) * h⟩ }
  have hfdeg : 0 < f.natDegree := by
    rw [hdeg, hg, Polynomial.natDegree_comp, show (Polynomial.X + 1 : Polynomial ℤ) = Polynomial.X + Polynomial.C 1 by simp,
      Polynomial.natDegree_X_add_C, mul_one, Polynomial.natDegree_cyclotomic, Nat.totient_prime hqP]
    have := hqP.two_le
    omega
  have hfirr : Irreducible f := hfE.irreducible (Ideal.IsMaximal.isPrime inferInstance) hfmon.isPrimitive hfdeg

  have hFirr : Irreducible (f.map (algebraMap A₀ (FractionRing A₀))) :=
    (hfmon.irreducible_iff_irreducible_map_fraction_map).mp hfirr
  have hmap : f.map (algebraMap A₀ (FractionRing A₀)) =
      Polynomial.algEquivAevalXAddC (1 : FractionRing A₀) (Polynomial.cyclotomic q (FractionRing A₀)) := by
    rw [hf, Polynomial.map_comp, Polynomial.map_cyclotomic]
    simp [Polynomial.algEquivAevalXAddC, Polynomial.comp_eq_aeval]
  rw [hmap] at hFirr
  exact (MulEquiv.irreducible_iff (Polynomial.algEquivAevalXAddC (1 : FractionRing A₀))).mp hFirr

end S_Polynomial_irreducible_cyclotomic_fractionRing_of_maximalIdeal_eq_span
end P2MW

-- merged from Theorems/Thm_Polynomial_irreducible_cyclotomic_fractionRing_of_maximalIdeal_eq_span.lean
section
set_option autoImplicit false

theorem Polynomial.irreducible_cyclotomic_fractionRing_of_maximalIdeal_eq_span
    (A₀ : Type) [CommRing A₀] [IsDomain A₀] [IsDiscreteValuationRing A₀] (q : ℕ) [Fact q.Prime]
    (hA₀q : IsLocalRing.maximalIdeal A₀ = Ideal.span {(q : A₀)}) :
    Irreducible (Polynomial.cyclotomic q (FractionRing A₀)) := by p2m_exact_reverting @_root_.P2MW.S_Polynomial_irreducible_cyclotomic_fractionRing_of_maximalIdeal_eq_span.solution

end
